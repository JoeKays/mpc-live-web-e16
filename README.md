# Live Web E16

The layout editor for the OXI E16 on the MPC, in a browser: which channel, parameter or Q-Link every encoder controls, what a press and a hold do, labels
and colors. With a live view of the E16 and your own order of the Q-Links for every screen of the MPC.

```
http://<address of the MPC>:8616/e16layout/
```

How to use it: [the guide](docs/EDITOR.md).

![The editor](https://raw.githubusercontent.com/JoeKays/mpc-oxi-e16/main/docs/images/editor.png)

> **It is only the editor.** What the E16 does on the MPC is the work of the scripts of [mpc-oxi-e16](https://github.com/JoeKays/mpc-oxi-e16), and they work without this
> editor too. Without them you can make and save a mapping, but nothing uses it.

> **Do not install it next to mpc-oxi-e16 v1.9.3 or older.** Those bring a web server of their own on the same port, and an editor.
> Update to [v2.0.0](https://github.com/JoeKays/mpc-oxi-e16/releases/latest) with its `OXIE16Setup` first, that one works with it.

> **There is no password.** Who can open the page can change the mapping and turn encoders. After the installation only the MPC itself can open it,
> until you [open it for your network](https://github.com/JoeKays/mpc-live-web-server#who-can-open-the-pages).

## Install

You need an MPC with 64-bit software (Gen2) and root access over SSH. It is tested on an MPC Live III with MPC OS 3.11.

1. [Live Web Server](https://github.com/JoeKays/mpc-live-web-server) 0.1.1 or newer. Its installer asks whether your network may open the pages
2. Live Web E16: unpack the zip of a [release](https://github.com/JoeKays/mpc-live-web-e16/releases) on the MPC and run `sh install.sh` in its folder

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
