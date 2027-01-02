# Changelog

The full changelog of PixxelSpool: [CHANGELOG.md](https://github.com/pixxelhoff/PixxelSpool/blob/main/CHANGELOG.md).

## 1.5.2

- **Projects:** plan an order or a gift with its colors and print files, see what is finished, and put the rest into the queue with one tap.
- **A schedule for a project:** it spreads the prints over your printers, around the hours you are there. Confirm that the build plate is empty, and the next print starts by itself.
- **Messages through Telegram,** and the running print on the lock screen of your phone through the Home Assistant app.
- **Dynamic electricity prices:** choose a sensor with your price, and every print costs what the electricity cost while it ran.
- **The plug of a printer** can switch off by itself after a print, once the printer has cooled down. Off until you turn it on.
- **Storages without exact slots:** it is enough to know the rod, the level or the box.
- **In Home Assistant:** version 0.7.1 of the [integration](https://github.com/pixxelhoff/pixxelspool-hacs) shows when a printer calibrates. Update it as well.
- New: [pixxelspool.com](https://pixxelspool.com), with a demo to try out in the browser.
- Your data stays, a backup is made before the update.

## 1.5.1

- **Medals:** 49 of them for what you print, your prints so far included.
- **Put in the spools:** when a filament is missing in the AMS, PixxelSpool leads you from spool to spool. The queue says which spools the next prints need.
- **What happened?** After a print that was not finished, PixxelSpool asks for the reason and gives you a piece of advice.
- **The plug of a printer:** after a tap its button could jump back, so that the next tap switched the wrong way. This is fixed.
- **In Home Assistant:** unopened spools have their full weight instead of “unknown”. The sensor “Filament printed” comes with version 0.7.0 of the [integration](https://github.com/pixxelhoff/pixxelspool-hacs). Update it as well.
- Your data stays, a backup is made before the update.

## 1.5.0

- **A new design:** printers, AMS and reader are in the same place on every device, and the running print grows live in 3D.
- **Prints at a set time** from the queue. If you like, the AMS dries the filament before.
- **Electricity** of prints and drying per month, with a measuring plug in Home Assistant.
- **In Home Assistant:** camera and picture of the print as entities, with version 0.6.0 of the [integration](https://github.com/pixxelhoff/pixxelspool-hacs). Update it as well.
- Security gaps are closed. Your data stays, a backup is made before the update.

## 1.4.1-beta.3

- **Push through Home Assistant:** the camera picture shows on the iPhone.

## 1.4.1-beta.2

- Minor bug fixes.

## 1.4.1-beta.1

- **More control over your printer:** print options and calibration, skipping objects during a print, the K value for each
  AMS slot, and the print recordings of the X1 and H2 series next to the timelapses.
- **Pixel clock with AWTRIX NG** (TC001, TC002): shows spools, weights, prints and notices between its own apps.
- **PixxelScale neo:** a window after weighing, with "Undo". The final version is on
  [MakerWorld](https://makerworld.com/en/models/3860877).
- **In Home Assistant:** push messages about a print show the camera picture, and a tap opens what the message is about.
  One sensor for each spool comes with version 0.6.0 of the [integration](https://github.com/pixxelhoff/pixxelspool-hacs).
- Your data stays, a backup is made before the update.

## 1.4.0-beta.1

- **Security update:** gaps in sign-in, files and backups are closed. Please update soon.
- **PixxelScale neo (beta):** a spool holder to build yourself that reads the spool and weighs it.
- **New in Home Assistant:** cards for your dashboard (printers, AMS, your storage as a shelf of colors, shopping) with
  version 0.5.0 of the [integration](https://github.com/pixxelhoff/pixxelspool-hacs). Update it as well.
- Watch the timelapses of your printers, read the invoices of your orders from the PDF, power cost per print, camera as
  picture-in-picture. Orders, colors, storage, statistics and options are tidied up.
- Your data stays, a backup is made before the update.

## 1.3.1-alpha.1

- The alpha of 1.3.1. **New: PixxelSpool in Home Assistant** with an integration of its own
  ([Marketplace](https://github.com/pixxelhoff/pixxelspool-hacs)): entities, events, a "Next print" button and a plug per
  printer. Also a print queue, "Check 3MF" with picture, 3D and cost, and a virtual printer for Bambu Studio (alpha,
  not for beginners). Your data stays, a backup is made before the update.
- Advanced control and remote access now need an app password.

## 1.3.0-beta.1

- The beta of 1.3: tidying up in three steps, a reworked bulk inventory, a print archive with 3D preview and
  "Print again" with filament matching, extended printer control (LAN-only mode with developer mode), a USB reader on
  the Home Assistant server, and French and Dutch. Your data stays, a backup is made before the update.
- Prices from the Bambu Lab store (EU); "Reset to factory settings" now deletes everything.
- If you use a password, you sign in once more after the update.

## 1.2.0-beta.1

- The beta of 1.2. Coming from 1.1.0-beta.4: PixxelSpool now runs in Home Assistant, storages are set up graphically,
  cans, dry boxes and drying, two printers, deliveries scanned without a tap and a wireless reader to build yourself.
  Your data stays, a backup is made before the update.
- Tidying up puts the colors in a sensible row: white, colors, browns, metals, grey to black.
- Leaving "Set up storage" asks before unapplied changes are lost.
- Wireless reader: new build page with three ways to build it, firmware 0.5.4 finds a loose wire ("Wiring test").

## 1.2.0-alpha.4

- Scan a delivery without a tap: "Store automatically" in the delivery bar. Or "Sort in later": scan everything first,
  then "Suggest order" puts old and new spools in order in one go.
- A spool scanned too quickly no longer gets lost, and the delivery bar shows the colors in full.
- "All done" when tidying up, and a clear message when no NFC reader is connected.
- The page no longer stays empty after the last spool is tidied up.

## 1.2.0-alpha.3

- "Spools in the AMS give their slot free" takes effect right away, also for spools that are already in the AMS. If it was
  switched on already, the update catches up on it. Thanks to @mohoel for the report.
- Status menu easier to read, and a clearer "Lies in" window for cans and boxes.

## 1.2.0-alpha.2

- Notifications through the Home Assistant app on your phone: Options › Push notifications (off until you switch on a phone).
- New option *Sidebar icon*, also with the PixxelSpool mark in one color (see the Documentation tab). Thanks to
  @flotomation for the idea.
- If another service already uses port 8000, PixxelSpool says so in Home Assistant's notifications. Thanks to
  @flotomation for the report.
- A1 and A1 mini: spools in the AMS lite no longer jump to 100 %; prints are counted off.
- Home Assistant app on the iPhone: no more empty strip at the top, or on the right of the iPhone Duo.

## 1.2.0-alpha.1

**This is an alpha version.** It brings many new features, so new bugs may have crept in. Please report what you notice on
[GitHub](https://github.com/pixxelhoff/PixxelSpool/issues).

- First version as a Home Assistant app (experimental): sidebar, connection to Home Assistant without a token,
  included in Home Assistant backups (the app pauses for a few seconds), updates through Home Assistant.
- Moving from the Raspberry Pi, Mac, Windows or Docker version: see the Documentation tab.
- Storage redesigned: set up in pictures, levels with different numbers of slots, boxes, reserves, materials per
  storage, locked slots and a suggested order.
- Drying: cans, dry boxes and vacuum bags, and a hint when a spool should be dried.
- Camera support for A1 and P1, country and units, orders and credits that can be edited.
