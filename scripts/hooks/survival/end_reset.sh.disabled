#!/usr/bin/env bash
set -euo pipefail

: "${end_reset_backup_dir:="${end_reset_backup_base_dir:-/backups}/end_reset_backup_$(date +%F_%H%M%S)"}"
: "${end_reset_dimension_dir:=world/dimensions/minecraft/the_end/}"
: "${mcaversion:=2.9}"

_script_dir="$( cd -- "$( dirname -- "${BASH_SOURCE[0]}" )" &> /dev/null && pwd )"

readonly mcafile="cache/mcaselector-${mcaversion}.jar"
readonly mcarepo="Querz/mcaselector"
readonly mcaselector_release_url="https://github.com/${mcarepo}/releases/download/${mcaversion}/mcaselector-${mcaversion}.jar"
readonly reset_script="${_script_dir}/end_reset.py"
readonly minimal_time_between_runs="$(( 7*24*60*60 ))"

# A failed End reset should never stop the server from starting: report it and carry on.
fail() {
  notify "The End reset failed: ${*}" || true
  exit 0
}

# Run on first Tuesday of each odd month
# https://crontab.guru/#*_*_1-7_1/2_2
matches_cron "* * 1-7 1/2 2" || exit 0
mod_time="$(file_mod_time "restart_guard")"
current_time="$(date +%s)"
(( (current_time - mod_time) >= minimal_time_between_runs )) || exit 0

[ -d "${end_reset_dimension_dir}/region" ] || {
  echo "The End has not been generated yet (no region dir) - nothing to reset"
  exit 0
}

[ -x "${reset_script}" ] || fail "the reset script is missing or not executable: ${reset_script}"

if ! [ -f "${mcafile}" ]; then
  echo "Downloading mcaselector version ${mcaversion} to ${mcafile}"
  mkdir -p "$(dirname "${mcafile}")" || fail "could not create $(dirname "${mcafile}")"
  # Download to a temporary name, so a failed download doesn't leave a broken jar behind
  wget -O "${mcafile}.part" "${mcaselector_release_url}" || {
    rm -f "${mcafile}.part"
    fail "could not download mcaselector ${mcaversion}"
  }
  mv "${mcafile}.part" "${mcafile}" || fail "could not save mcaselector ${mcaversion}"
fi

echo "Backing up dimension to ${end_reset_backup_dir}..."
cp -r "${end_reset_dimension_dir}" "${end_reset_backup_dir}" || fail "could not back up the End to ${end_reset_backup_dir}"

echo "Running prune script..."
"${reset_script}" reset-end --dimension-dir "${end_reset_dimension_dir}" --mcaselector-jar "${mcafile}" \
  || fail "the prune script errored - the End may be partially reset, backup is in ${end_reset_backup_dir}"

# Only record the run once it succeeded, so a failed reset can be retried on the next restart
touch_file "restart_guard"

# TODO: Add 'schedule command' to hook utils and integrate with mc-server-runner
notification=(
  "The end has been reset."
)

notify "${notification[@]}" || true
