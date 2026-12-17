<img src="https://github.com/vehchain/UtaGrubTheme/blob/main/img/preview.png" width="100%" />

# UtaGrubTheme

A GRUB theme inspired by *Sakura no Uta*.
This theme was designed for a 1920x1080 display. If you use a different resolution, set `GRUB_GFXMODE` in `/etc/default/grub` to match your screen and adjust the layout values in `uta/theme.txt` as needed.

# Installation
```bash
git clone --depth=1 https://github.com/vehchain/UtaGrubTheme && cd UtaGrubTheme && ./install.sh
```

### Manual installation
1. Clone this repo:
> [!NOTE]
> You can also download the compressed files from the [latest release](https://github.com/vehchain/UtaGrubTheme/releases/latest).
```bash
git clone --depth=1 https://github.com/vehchain/UtaGrubTheme.git
cd UtaGrubTheme
```
2. Copy ```uta/``` into ```/boot/grub/themes/```:
```bash
sudo cp -rf uta /boot/grub/themes/
```
3. In ```/etc/default/grub```, uncomment the line that says "GRUB_THEME" and add the path to ```theme.txt```:
```bash
sudoedit /etc/default/grub

    # It should look like this:
    GRUB_THEME="/boot/grub/themes/uta/theme.txt"
```
4. Set ```GRUB_GFXMODE=``` to the correct resolution:
```bash
GRUB_GFXMODE=1920x1080
```
5. Optionally, make Grub remember the last option selected by modifying ```GRUB_DEFAULT=``` and ```GRUB_SAVEDEFAULT=```:
```bash
GRUB_DEFAULT=saved
GRUB_SAVEDEFAULT=true # Make sure to uncomment this one.
```

# Patch GRUB entries
There are some limitations to what a GRUB theme can do. By default, some GRUB entries have really long names and no icons (e.g. os-prober entries and Advanced options). To change this, we need to edit some GRUB scripts located in `/etc/grub.d/`. Run `patch_entries.sh` to apply the changes automatically:

```bash
./patch_entries.sh
```

### Patching manually
If you prefer to apply the changes yourself, `patch_entries.sh` does the following:
- Removes partition names from os-prober entries (`/etc/grub.d/30_os-prober`).
- Uses the short OS name for os-prober entries (e.g. "Windows" instead of "Windows Boot Manager").
- Moves os-prober entries before Linux entries by renaming `30_os-prober` to `05_os-prober`.
- Renames "Advanced options for ..." to "Options for ..." and adds the `advanced_options` icon class (`/etc/grub.d/10_linux`).
- Adds the `uefi_firmware_settings` icon class to the UEFI Firmware Settings entry (`/etc/grub.d/30_uefi-firmware`).
- Regenerates `/boot/grub/grub.cfg` with `grub-mkconfig`.

# Customizing
- **Resolution:** update `GRUB_GFXMODE` in `/etc/default/grub` and tweak positions/sizes in `uta/theme.txt` to fit your display.
- **Background/banner:** replace the images in `uta/assets/` (for example `background.png` and `banner.png`).
- **Fonts/colors/menu:** edit `uta/theme.txt` to change fonts, colors, spacing, and menu layout.
- **Icons:** add or replace PNG icons in `uta/icons/` (the filename should match the GRUB menu class/name).

After making changes, copy the theme again and regenerate the GRUB config:

```bash
sudo cp -rf uta /boot/grub/themes/
sudo grub-mkconfig -o /boot/grub/grub.cfg
```

# Special thanks
- [uiriansan/LainGrubTheme](https://github.com/uiriansan/LainGrubTheme): Original project this theme is based on;
