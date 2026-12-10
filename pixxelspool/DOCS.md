# PixxelSpool

Filament companion for Bambu Lab printers: storage, NFC tags, AMS sync, print checks and statistics.
This app runs PixxelSpool inside Home Assistant. It opens in the sidebar, connects to Home Assistant by itself and
keeps its data in Home Assistant's backups.

> **Experimental.** The app is new and PixxelSpool 1.2 is an alpha version. Please report problems on
> [GitHub](https://github.com/pixxelhoff/PixxelSpool/issues).

## Installation

1. Add this repository to the app store: **Settings › Apps › App store › ⋮ › Repositories**, then
   `https://github.com/pixxelhoff/pixxelspool-ha`.
2. Install **PixxelSpool** and start it.
3. Open it from the sidebar (PixxelSpool adds the entry at its first start; you can switch it off on the app's Info
   page) or with **Open web UI**. The setup assistant guides you through storage, printer and reader.

## Opening PixxelSpool

- **Sidebar:** Home Assistant has signed you in already; PixxelSpool asks for no password there (changing or turning
  off the password still asks for the current one). Only administrators see the sidebar entry, but treat PixxelSpool
  as open to everyone who can sign in to Home Assistant.
- **Directly in the home network:** `http://<your-home-assistant>:8000`. The phone, the QR codes on labels and the
  wireless reader use this address. **Set an app password** in PixxelSpool (Options › System › Password): everyone in
  your network can reach port 8000. If you do not need the direct address, switch off *Direct access in the home
  network* in the app's configuration; PixxelSpool then only opens in the sidebar.
- **On the go:** through Home Assistant (the companion app or your remote access). PixxelSpool's own remote access
  (Tailscale) is not available in the app.

Port 8000 is fixed. It must be free on your Home Assistant machine.

## Printer

The app uses the host network, so PixxelSpool finds your printers in the home network like on any other computer.
Connect them under Options › Printer and devices › Printer.

## NFC reader

In Home Assistant, PixxelSpool works with the **wireless reader**: pair it under Options › Printer and devices › NFC
reader. It talks to the direct address on port 8000, so *Direct access* must stay on. Readers on a USB cable are not
supported here. Without a reader, the AMS of your printer can read Bambu Lab spools too.

## Home Assistant sensors

PixxelSpool reads temperature and humidity sensors for your storage straight from Home Assistant: no address and no
token to enter. Assign them under Options › Printer and devices › Home Assistant.

The app asks for `homeassistant_api`. That access is wide (like an administrator token); PixxelSpool only reads
sensor states with it.

## Moving from a Raspberry Pi, Mac, Windows or Docker

1. Check that it fits: a reader on a USB cable does not work in the app, the wireless reader does.
2. In your current PixxelSpool: Options › System › Backup, switch on *Include credentials* (printer connection) and
   choose a password, then **Download backup**.
3. Install the app and open it. On the first page of the setup assistant tap **Restore from a backup** and pick the file
   (later: Options › System › Backup › Restore). It replaces what is in the app at that moment.
4. Switch off the old PixxelSpool, so that two don't run side by side.
5. The address is a new one: pair the wireless reader again, print labels with QR codes again and set the app password
   again.

## Backups

Home Assistant backups include PixxelSpool's data. PixxelSpool stops for a few seconds while its part of the backup is
made, so the database is saved whole, and starts again by itself. PixxelSpool's own nightly backups stay as they are.

## Updates

New versions come through Home Assistant (Settings › Apps). PixxelSpool's own update function is switched off in
the app.

## Forgotten password

In Home Assistant open **Settings › Apps › PixxelSpool › Configuration**, switch on *Reset password* and restart the
app. The password is removed, your data stays as it is, and the option switches itself off again.
