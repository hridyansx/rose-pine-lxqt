<p align="center">
    <img src="https://github.com/rose-pine/rose-pine-theme/raw/main/assets/icon.png" width="80" />
    <h2 align="center">Rosé Pine for LXQt</h2>
</p>

<p align="center">All natural pine, faux fur and a bit of soho vibes for the classy minimalist</p>

## Usage

1. Browse to the `dist` folder inside the repository and download the theme folder and palette file for your favorite flavor:
    - **Rosé Pine:** `dist/themes/rose-pine` and `dist/palettes/Rose-pine`
    - **Rosé Pine Moon:** `dist/themes/rose-pine-moon` and `dist/palettes/Rose-pine-moon`
    - **Rosé Pine Dawn:** `dist/themes/rose-pine-dawn` and `dist/palettes/Rose-pine-dawn`

2. Paste the **theme folder** (e.g. `rose-pine`) into:
    - `~/.local/share/lxqt/themes` (single user, create folder if missing)
    - `/usr/share/lxqt/themes` (system-wide)

3. Paste the **palette file** (e.g. `Rose-pine`) into:
    - `~/.local/share/lxqt/palettes` (single user, create folder if missing)
    - `/usr/share/lxqt/palettes` (system-wide)

4. Open **LXQt Configuration Center → Appearance**:
    - In **LXQt Theme**, select your Rosé Pine flavor.
    - In **Widget Style**, select the matching Rosé Pine palette.
    - Click **Apply**.

### Quick Install (Recommended)

1. Clone the repository and run `./install.sh`:
    ```bash
    git clone https://github.com/hridyansx/rose-pine-lxqt.git
    cd rose-pine-lxqt
    chmod +x install.sh
    ./install.sh
    ```
2. Open **LXQt Configuration Center → Appearance**:
   - In **LXQt Theme**, select your Rosé Pine flavor.
   - In **Widget Style**, select the matching Rosé Pine palette.
   - Click **Apply**.

### `install.sh` options

- **`-f, --flavor <name>`** — Install specific flavor(s): `main`, `moon`, `dawn`, or `all` (default: `all`). Can be passed multiple times (e.g., `-f main -f dawn`).
- **`-g, --global`** — Install system-wide to `/usr/share/lxqt` (requires `sudo`).
- **`-d, --dest <dir>`** — Install to a custom base directory (default: `~/.local/share/lxqt`).
- **`-r, --remove`** — Uninstall selected flavor(s) instead of installing.
- **`-h, --help`** — Show the help message.

```bash
./install.sh                  # Install all flavors for current user
./install.sh -f moon          # Install only Rosé Pine Moon
sudo ./install.sh -g          # Install all flavors system-wide
./install.sh -r               # Uninstall all flavors for current user
```

### Recommended themes to pair with
- [Rosé Pine GTK Theme](https://github.com/rose-pine/gtk)
- [Rosé Pine Cursors](https://github.com/rose-pine/cursors)

## Gallery

### Rosé Pine

<img width="512" alt="Rosé Pine with LXQt" src="https://raw.githubusercontent.com/hridyansx/rose-pine-lxqt/main/rose-pine.jpg" />

### Rosé Pine Moon

<img width="512" alt="Rosé Pine Moon with LXQt" src="https://raw.githubusercontent.com/hridyansx/rose-pine-lxqt/main/rose-pine-moon.jpg" />

### Rosé Pine Dawn

<img width="512" alt="Rosé Pine Dawn with LXQt" src="https://raw.githubusercontent.com/hridyansx/rose-pine-lxqt/main/rose-pine-dawn.jpg" />

## Thanks to

- [hridyansx](https://github.com/hridyansx)
- LXQt Frost theme

## Contributing

In `build.sh`, `bloom build` outputs `<variant><ext>` files (such as `rose-pine.qss`, `rose-pine-moon.qss`, and `rose-pine-dawn.qss`), which flattens files that share the same extension when run on a directory directly. To preserve the LXQt theme folder hierarchy, plugin subdirectories, and individual filenames across all three variants (**Rosé Pine**, **Rosé Pine Moon**, and **Rosé Pine Dawn**), build each template file into a temporary directory and place it under its matching path in `dist/`


<!-- BLOOM_BUILD_START -->
This theme was built using [bloom](https://github.com/rose-pine/rose-pine-bloom):
```sh
chmod +x build.sh
./build.sh
```
<!-- BLOOM_BUILD_END -->
