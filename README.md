# clipwin

Windows-style clipboard history for GNOME on Wayland. Press `Super+V`, pick a text or image entry, and it is back on your clipboard.

<!-- Add a screenshot of the popup here -->

## Why

I wanted the Windows `Win+V` popup on GNOME, and the usual options fell short:

- **`cliphist` with `wl-paste --watch`** needs the `zwlr_data_control` Wayland protocol. GNOME's compositor, Mutter, does not implement it.
- **GPaste** tracks the clipboard reliably because it hooks into GNOME Shell itself, but on my GNOME version its popup pasted text and silently failed on images.

clipwin keeps the part of GPaste that works, the tracking, and replaces the part that doesn't.

## How it works

```mermaid
flowchart LR
    A[GNOME Shell clipboard] --> B[GPaste daemon]
    B -- "text, over D-Bus" --> C[clipwin popup, GTK4]
    B -- "images, from its on-disk history" --> C
    C -- wl-copy --> A
```

The popup is a single Python file, `clipwin-popup.py`. It reads history from GPaste and writes your choice back with `wl-copy`, which avoids GPaste's own paste path.

## Features

- Text and image history, with image thumbnails
- Search as you type
- Delete one entry, or clear everything
- Closes on `Esc` or when it loses focus

## Install

You need GNOME on Wayland and a distribution that uses `apt`, plus GTK 4 with its Python bindings (`python3-gi` and `gir1.2-gtk-4.0`).

```sh
git clone https://github.com/vijayaprm/clipwin.git
cd clipwin
./install.sh
```

The installer adds `wl-clipboard` and the GPaste extension if they are missing, then binds `Super+V`. Your other custom shortcuts are kept.

## Use

Press `Super+V`, click an entry, then paste with `Ctrl+V` as usual.

## Uninstall

```sh
./uninstall.sh
```

## License

[MIT](LICENSE)
