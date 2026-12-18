setup() {
    load '../test_helper/common-setup'
    _common_setup

    # Run a copy of the script in a throwaway repo, with all external commands stubbed
    repo="${BATS_TEST_TMPDIR}/repo"
    stubs="${BATS_TEST_TMPDIR}/stubs"
    flag="${repo}/.STOP_SERVER"
    webhook="https://discord.invalid/api/webhooks/1/secret"
    export CALLS="${BATS_TEST_TMPDIR}/calls"
    export REAL_GIT="$(command -v git)"
    mkdir -p "${repo}/cronjobs" "${repo}/server-config/survival" "${stubs}"
    cp "${PROJECT_ROOT}/cronjobs/periodicrestart.sh" "${repo}/cronjobs/"
    # Might be set when running from a git hook
    unset "${!GIT_@}"
    git init --quiet "${repo}"
    touch "${CALLS}"

    local cmd
    for cmd in docker sleep curl; do
        cat >| "${stubs}/${cmd}" <<'EOS'
#!/usr/bin/env bash
printf '%s %s\n' "${0##*/}" "${*}" >> "${CALLS}"
[ "${0##*/}" != curl ] || exit "${CURL_EXIT:-0}"
EOS
    done
    cat >| "${stubs}/git" <<'EOS'
#!/usr/bin/env bash
case "${1}" in
  pull|submodule) printf 'git %s\n' "${*}" >> "${CALLS}" ;;
  *) exec "${REAL_GIT}" "${@}" ;;
esac
EOS
    chmod +x "${stubs}"/*
    PATH="${stubs}:${PATH}"
}

run_restart() {
    run "${repo}/cronjobs/periodicrestart.sh" survival
    assert_success
    run cat "${CALLS}"
    assert_line 'docker compose stop survival'
    assert_line 'git pull --ff-only --autostash'
}

@test "Starts servers when flag is missing" {
    echo "WEBHOOK_URL=${webhook}" > "${repo}/.env"
    run_restart
    assert_line 'docker compose up -d --build survival website'
    refute_line --partial 'curl'
}

@test "Flag skips startup once and sends notification" {
    echo "WEBHOOK_URL=${webhook}" > "${repo}/.env"
    touch "${flag}"
    run_restart
    refute_line --partial 'docker compose up'
    assert_line --partial '{"content": "Server stopped for manual intervention"}'
    assert_line --partial "${webhook}"
    assert [ ! -e "${flag}" ]

    run_restart
    assert_line 'docker compose up -d --build survival website'
}

@test "Quoted webhook URL is unquoted" {
    echo "WEBHOOK_URL=\"${webhook}\"" > "${repo}/.env"
    touch "${flag}"
    run_restart
    assert_line --regexp " ${webhook}\$"
}

@test "Flag works without webhook configured" {
    touch "${flag}"
    run_restart
    refute_line --partial 'docker compose up'
    refute_line --partial 'curl'
    assert [ ! -e "${flag}" ]
}

@test "Flag is removed even if notification fails" {
    echo "WEBHOOK_URL=${webhook}" > "${repo}/.env"
    touch "${flag}"
    export CURL_EXIT=22
    run_restart
    refute_line --partial 'docker compose up'
    assert [ ! -e "${flag}" ]
}

@test "Webhook URL is not leaked to the output" {
    echo "WEBHOOK_URL=${webhook}" > "${repo}/.env"
    touch "${flag}"
    run "${repo}/cronjobs/periodicrestart.sh" survival
    assert_success
    assert_output --partial 'Server stopped for manual intervention'
    refute_output --partial "${webhook}"
}
