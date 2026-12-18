# Periodic restarts

`cronjobs/periodicrestart.sh` stops the servers, takes a backup, pulls the latest changes and starts everything back up.

## Keeping the servers down after a restart

If you need to do some manual work while the servers are down, create the `.STOP_SERVER` file in the root of the repo:

```sh
touch .STOP_SERVER
```

The next restart will run as usual, but instead of starting the servers it will send a Discord notification, delete the file and exit.
Once you're done, start the servers manually with `docker compose up -d --build`.

The flag works only once - following restarts will bring the servers up, unless you create the file again.

The notification is sent to `WEBHOOK_URL` from the `.env` file. If it's not set, the notification is skipped.
