# PixxelSpool for Home Assistant

App repository for [PixxelSpool](https://github.com/pixxelhoff/PixxelSpool), your spools, printers and
projects in one place, for printers from Bambu Lab. What it can do, with a demo to try out: [pixxelspool.com](https://pixxelspool.com).

[![Add repository to Home Assistant][repo-badge]][repo-link]

Or add it by hand: **Settings › Apps › App store › ⋮ › Repositories** and enter
`https://github.com/pixxelhoff/pixxelspool-ha`.

## Apps

- [PixxelSpool](pixxelspool/) – storage, NFC, AMS sync and statistics in the Home Assistant sidebar (experimental)

This repository only packs the app (configuration, documentation, icons). PixxelSpool itself, and the image the app
runs, are built in the [main repository](https://github.com/pixxelhoff/PixxelSpool).

## Local test build

`tools/make-local.sh` builds a copy of the app from a PixxelSpool checkout (its committed state) for Home
Assistant's local apps folder (`/local_apps` in the Terminal & SSH app, share `local_apps` in Samba; older versions
of both: `addons`).
Home Assistant then builds the image on the machine itself (Settings › Apps › App store › Local apps).

[repo-badge]: https://my.home-assistant.io/badges/supervisor_add_addon_repository.svg
[repo-link]: https://my.home-assistant.io/redirect/supervisor_add_addon_repository/?repository_url=https%3A%2F%2Fgithub.com%2Fpixxelhoff%2Fpixxelspool-ha
