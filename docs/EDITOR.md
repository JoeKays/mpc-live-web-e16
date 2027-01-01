# Live Web E16, the layout editor

Looking for the faders on a tablet? See the [Live Web Mixer](https://github.com/JoeKays/mpc-live-web-mixer).

The editor decides what every encoder of the E16 does: which channel, which parameter, what a press and a hold do,
the label and the color. It runs in the browser, on a computer or a tablet. You do not need it to use the mixer: without
a mapping the 16 default pages are in use. The E16 needs neither the editor nor the web server, both can be left out.

![The editor](https://raw.githubusercontent.com/JoeKays/mpc-oxi-e16/main/docs/images/editor.png)

## Open it

**From the MPC (recommended).** [Install it](../README.md#install), connect the MPC to your network and open

    http://<address of the MPC>:8616/e16layout/

in a browser in the same network. Without the last part you get a list of all pages on the MPC. The address is in the network settings of the MPC and looks like `192.168.1.20`.
The editor loads the mapping that is on the MPC, if there is one.

**Without the MPC.** Open `web/index.html` of this repository on a computer. `Save for MPC` gives you a `mapping.json`. Copy it to
`MPC Documents/Devices/OXIE16/` on the MPC. This editor cannot connect to the MPC.

> There is no password. Everybody in the same network can open the editor, turn encoders and save a mapping. Do not use
> it in a network you do not trust, and never forward port 8616 to the internet.
> [Who can open the page](#who-can-open-the-page) shows how to close it or give it a password.

## Who can open the page

That is a setting of the web server, for all pages at once: [who can open the pages](https://github.com/JoeKays/mpc-live-web-server#who-can-open-the-pages).

## Your first own page

1. Pick a place under `Pages`. They are the same places as in the page picker of the E16.
2. A dashed page is a default page that is not in your mapping. `Make it mine` in the `Page` tab copies it so that you
   can change it, or choose a template below.
3. Click an encoder and set its channel, `Turn`, `Press` and `Hold` in the `Encoder` tab.
4. `Try out` shows how it feels, without an MPC.
5. `Save to MPC`. The MPC uses it within two seconds. The file before stays there as `mapping.json.bak`.

`Undo` brings back everything, also after loading or deleting. `Open` and `Save` read and write a mapping as a file on
your computer.

## Useful to know

- **Several encoders at once:** Ctrl+click, `Select several`, or the arrows for whole rows and columns. `Fill selection
  in sequence` then assigns channels in one go.
- **Copy a page:** `Duplicate page` with an offset of 4 turns channels 1-4 into a page for 5-8.
- **Free encoders:** with `Hybrid` in the `Page` tab, encoders whose channel does not exist in the project show the
  Q-Link of the same place.
- **Q-Links on any encoder:** choose `Q-Link` as the channel. All Q-Links of a page come from the same mode, because the
  MPC has only one at a time. `last opened` shows the mode that was open last and does not switch the MPC.
- **Title bar, short names and colors** for all pages are in the `Mapping` tab, together with `Load default`.
- **Labels** have 4 characters. `{name}`, `{send}`, `{param}` and `{index}` are filled in by the MPC.

## Live

`Live` shows what the E16 shows right now, with the full names of the 16 Q-Links next to it. Turn, press, hold and page
changes there reach the MPC and the E16: it is the real mixer, not a preview. It needs a connected E16, everything else on the page does not.

`Live`, `Q-Links` with the MPC and `Save to MPC` need the editor that the MPC serves. One opened as a file
cannot connect, use `Save for MPC` there.

## Q-Links: your own order for each MPC screen

1. Open `Q-Links` in the editor and the screen you want on the MPC, for example a plugin.
2. Drag a parameter onto another encoder, the two swap places. Click one to give it a label or a color, or to leave the
   encoder dark.
3. `Save to MPC`.

From then on the layout is used whenever that screen is open. The screen is recognized by the names of the ticked
Q-Links, the first two to begin with. The layouts are in `qlinks.json`, next to `mapping.json`.

## Quick learn on the E16

This works without the editor, on Q-Link encoders of Project 1, Project 2 and Track:

1. Hold the encoder until the title says `LEARN: MOVE A CONTROL`.
2. Move a control on the MPC.
3. Let go. The Q-Link now moves that control, what was on it before is replaced.

It needs the [library](https://github.com/JoeKays/mpc-live-library) on the MPC, and the script of the E16.

## If something does not work

| What you see | What helps |
| --- | --- |
| The address does not open | Is the MPC in the same network, and is this version installed? After an update let the MPC restart once |
| `Waiting for the E16` or `it does not hear the E16` | Check the MIDI connection, start the scene on the E16 |
| Labels or pages are wrong after an update | The MPC script and the scene `e16mixer.lua` must be from the same version |
| The mapping is not used | `Live` shows the reason below the picture. The last good mapping stays in use |
| Back to the default | Delete or rename `mapping.json` on the MPC |
| The page picker on the E16 shows the old names | Needs a launcher firmware with `page.setPageName`, see [Requirements](https://github.com/JoeKays/mpc-oxi-e16#requirements) |
