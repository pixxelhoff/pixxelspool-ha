<h1 align="center">PixxelSpool for Home Assistant</h1>

<p align="center">
  <b>Every spool has its place.</b><br>
  Spools, printers and projects in one place, right in your sidebar.
</p>

<p align="center">
  <a href="https://my.home-assistant.io/redirect/supervisor_add_addon_repository/?repository_url=https%3A%2F%2Fgithub.com%2Fpixxelhoff%2Fpixxelspool-ha"><img src="https://my.home-assistant.io/badges/supervisor_add_addon_repository.svg" alt="Add repository to Home Assistant"></a>
</p>

<p align="center">
  <a href="https://pixxelspool.com">Website</a> ·
  <a href="https://pixxelspool.com/demo/">Demo</a> ·
  <a href="#installation">Installation</a> ·
  <a href="pixxelspool/DOCS.md">Documentation</a> ·
  <a href="pixxelspool/CHANGELOG.md">Changelog</a>
</p>

<p align="center">
  <picture>
    <source media="(prefers-color-scheme: dark)" srcset="https://raw.githubusercontent.com/pixxelhoff/pixxelspool-ha/main/docs/img/sidebar-dark.webp">
    <img src="https://raw.githubusercontent.com/pixxelhoff/pixxelspool-ha/main/docs/img/sidebar-light.webp" width="880" alt="PixxelSpool in the sidebar of Home Assistant: every spool with its color in its slot">
  </picture>
</p>

This is [PixxelSpool](https://github.com/pixxelhoff/PixxelSpool) as an app for Home Assistant. Put a spool on the NFC reader or
into the AMS, and PixxelSpool shows what it is, where it belongs and how much is left. It starts your prints, keeps count while
they run and tells you what to buy next.

For printers from Bambu Lab.

## Why as an app

- **Always on.** It runs where your Home Assistant runs, without another device.
- **Connected by itself.** It opens in the sidebar and knows your Home Assistant, without an address or a token.
- **On the go.** It opens wherever your Home Assistant opens, also on your phone.
- **Backed up.** Its data is in Home Assistant's backups. You choose whether the kept print files go in too.

Everything PixxelSpool can do, with pictures: [pixxelspool.com](https://pixxelspool.com/features.html)

## Installation

You need Home Assistant OS on amd64 or arm64.

1. Tap the button **Add repository** at the top. Or by hand: **Settings › Apps › App store › ⋮ › Repositories**, then
   `https://github.com/pixxelhoff/pixxelspool-ha`.
2. Install **PixxelSpool** and start it.
3. Open it from the sidebar. The setup assistant guides you step by step, beginning with storage and printer.

Everything about passwords, readers, backups and updates is in the [documentation](pixxelspool/DOCS.md).

> [!NOTE]
> Home Assistant lists the app as *experimental*, because it is still young. Please report problems on
> [GitHub](https://github.com/pixxelhoff/PixxelSpool/issues).

## Cards, sensors and automations

The integration [pixxelspool-hacs](https://github.com/pixxelhoff/pixxelspool-hacs) brings your spools and printers onto the
dashboard and into your automations. It goes together with this app.

## About this repository

It only packs the app: configuration, documentation and icons. PixxelSpool itself, and the image the app runs, are built in the
[main repository](https://github.com/pixxelhoff/PixxelSpool).

<details>
<summary>Local test build</summary>

`tools/make-local.sh` builds a copy of the app from a PixxelSpool checkout (its committed state) for Home
Assistant's local apps folder (`/local_apps` in the Terminal & SSH app, share `local_apps` in Samba; older versions
of both: `addons`).
Home Assistant then builds the image on the machine itself (Settings › Apps › App store › Local apps).

</details>
