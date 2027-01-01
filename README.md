# Live Web E16

The layout editor for the OXI E16 on the MPC, in a browser: which channel, parameter or Q-Link every encoder controls, what a press and a hold do, labels
and colors. With a live view of the E16 and your own order of the Q-Links for every screen of the MPC.

```
http://<address of the MPC>:8616/e16layout/
```

How to use it: [the guide](docs/EDITOR.md).

![The editor](docs/images/editor.png)

> **It is only the editor.** What the E16 does on the MPC is the work of the scripts of [mpc-oxi-e16](https://github.com/JoeKays/mpc-oxi-e16), and they work without this
> editor too. Without them you can make and save a mapping, but nothing uses it.

> **Do not install it next to mpc-oxi-e16 v1.9.3 or older.** Those bring a web server of their own on the same port, and an editor.
> Update to [v2.0.0](https://github.com/JoeKays/mpc-oxi-e16/releases/latest) with its `OXIE16Setup` first, that one works with it.

> **There is no password.** Who can open the page can change the mapping and turn encoders. After the installation only the MPC itself can open it,
> until you [open it for your network](https://github.com/JoeKays/mpc-live-web-server#who-can-open-the-pages).

## Works together with

This is one of seven projects for the MPC. Take only what you need, they find each other. All are in the [Open MPC catalog](https://open-mpc.github.io/).

| Project | What it does | Needs |
| --- | --- | --- |
| [Live Track Recorder](https://github.com/JoeKays/mpc-live-track-recorder) | an insert that records tracks live, one file each | - |
| [Live Output Recorder](https://github.com/JoeKays/mpc-live-output-recorder) | records the outputs live, and gives mixer and E16 their meters | - |
| [Live Web Mixer](https://github.com/JoeKays/mpc-live-web-mixer) | mixer and clips of the MPC in a browser | Live Library, Live Web Server |
| [OXI E16 for MPC](https://github.com/JoeKays/mpc-oxi-e16) | the OXI E16 as a controller for mixer and Q-Links | Live Library |
| **Live Web E16** (this one) | the layout editor for the OXI E16, in a browser | Live Web Server |
| [Live Library](https://github.com/JoeKays/mpc-live-library) | what the script API of the MPC does not offer, for scripts | - |
| [Live Web Server](https://github.com/JoeKays/mpc-live-web-server) | one web server for the pages of all of them | - |

## Install

You need an MPC with 64-bit software (Gen2) and root access over SSH. It is tested on an MPC Live III with MPC OS 3.11.

### With the Plugin Manager

> **The Plugin Manager on the MPC does not install what this one needs.** Install **Live Web Server** there yourself.

1. Install Live Web Server and Live Web E16. For the E16 itself also Live Library and OXI E16 for MPC
2. The MPC asks on its screen whether your network may open the pages. Press `OK`, and once more in the second window. Then it shows the address.
   There is no password: everybody in the network can use them then. The button `MENU` means no.
   It is the script of OXI E16 for MPC that asks, with the E16 connected, or the Live Web Mixer. With the editor alone nobody asks:
   [how to open the pages by hand](https://github.com/JoeKays/mpc-live-web-server#who-can-open-the-pages)
3. Open `http://<address of the MPC>:8616/e16layout/`

### By hand

1. [Live Web Server](https://github.com/JoeKays/mpc-live-web-server) 0.2.0 or newer. Its installer asks whether your network may open the pages
2. Live Web E16: unpack the zip of a [release](https://github.com/JoeKays/mpc-live-web-e16/releases) on the MPC and run `sh install.sh` in its folder

### Good to know

`sh /data/mpc-addins/e16layout/uninstall.sh` removes it. Your `mapping.json` and `qlinks.json` stay in `MPC Documents/Devices/OXIE16/`.

On the Live III add-ins are not loaded after a reboot, unless the patch *restore addins after a reboot* of OpenMPC is installed. Without it the
server, and with it this page, starts with the first script that uses it: the one of the E16 or the [Live Web Mixer](https://github.com/JoeKays/mpc-live-web-mixer).

## How it works

The editor is the page in `web/`, plain JavaScript without a build step. The Live Web Server delivers it and reads and writes the two files that `web/web.conf`
names. `live-web-e16.so`, the part the MPC preloads, makes the folder for them and does nothing else.

## Build and test

```
sh build.sh arm64             # live-web-e16.so, with docker
bash test_starter.sh          # Linux with gcc
node tests/test_web_core.js && node tests/test_qlinks.js
```

The font in `web/font.js` is from the E16 launcher by Charles Vestal, MIT (`web/LICENSE-e16-launcher`).

## Not from Akai

No software or firmware of Akai Professional or inMusic is in this repository. This project is not connected with Akai Professional or inMusic and not
endorsed by them. Akai Professional and MPC are trademarks of inMusic Brands, Inc.
