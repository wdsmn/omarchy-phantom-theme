# Phantom

A dark, dense, editorial theme for [Omarchy](https://omarchy.org/) — designed for focus.

![Phantom Screenshot](phantomsc.png)

## About

Phantom is a zero-gap, hard-edge desktop theme built around a muted blue-gray palette (`#88a0b8` accent). Every element — from the terminal to the status bar to the lock screen — is tuned for a compact, distraction-free workspace. No rounded corners, no gaps between windows, minimal borders. The desktop disappears so the work stays front and center.

## Design

| Property | Value |
|----------|-------|
| Mode | Dark |
| Accent | `#88a0b8` (muted steel blue) |
| Background | `#000000` / `#141418` |
| Foreground | `#c8c8cc` |
| Gaps | 0 (zero gaps in, zero gaps out) |
| Borders | 1px, subtle white gradient |
| Rounding | 0 |
| Blur | Enabled (subtle, behind waybar/walker/terminals) |
| Shadows | Enabled (soft, offset downward) |
| Animations | Snappy slides and popins |
| Inactive opacity | 0.91 |

## Influences

Phantom borrows ideas from two Omarchy themes:

- **[Spectra](https://omarchy.org/)** — Animation style and bezier curves. Spectra's snappy, fluid window animations (`macspring`, `overshot`) and its approach to blur settings (vibrancy, noise, contrast tuning) were adapted for Phantom. The shadow styling (range, offset, render power) is closely based on Spectra's treatment.

- **[Felix](https://omarchy.org/)** — Zero-gap, borderless layout philosophy. Felix pioneered the `gaps_in = 0 / gaps_out = 0 / border_size = 1` approach that gives Phantom its dense, tiled feel. The groupbar configuration (height, indicator style, font sizing) is derived from Felix's compact tab design.

## What's Included

```
phantom/
  alacritty.toml        # Terminal colors (Alacritty)
  btop.theme            # System monitor theme
  colors.toml           # Base16 color palette (drives all templates)
  ghostty.conf          # Terminal colors (Ghostty)
  gtk.css               # GTK app styling
  hyprland.conf         # Window manager: layout, blur, animations, borders
  hyprlock.conf         # Lock screen appearance
  icons.theme           # Icon theme selection
  kitty.conf            # Terminal colors (Kitty)
  mako.ini              # Notification styling
  neovim.lua            # Editor color scheme
  starship.toml         # Custom shell prompt (box-drawing wireframe style)
  swayosd.css           # On-screen display styling
  walker.css            # App launcher styling
  waybar/config.jsonc   # Status bar layout and modules
  waybar.css            # Status bar styling
  backgrounds/          # Curated dark wallpapers
```

## Installation

```bash
git clone https://github.com/wdsmn/omarchy-phantom-theme.git
cd omarchy-phantom-theme
cp -r phantom ~/.config/omarchy/themes/
omarchy-theme-set Phantom
```

To update later:

```bash
cd omarchy-phantom-theme
git pull
cp -r phantom ~/.config/omarchy/themes/
omarchy-theme-set Phantom
```

## Waybar

The status bar layout uses a grouped island design with collapsible system drawers:

- **Left:** Omarchy menu, numbered workspaces (1-5 persistent)
- **Center:** Active window title with app-specific icons
- **Right:** System tray (collapsible), system stats (collapsible), network/backlight/bluetooth/audio, clock, battery

Waybar structure and styling adapted from [HANCORE's waybar-themes](https://github.com/HANCORE-linux/waybar-themes).

## Starship Prompt

Phantom includes a custom Starship prompt with a blueprint-style wireframe layout using box-drawing characters:

```
┌─ ~/project ├ main +2 ~1 ├ 3s
└─ ▸
```

Colors are pulled from the theme palette — teal for paths, purple for branches, yellow for git status.

## Tips

- Wallpapers are numbered for predictable cycling order with `omarchy-theme-bg-next`.
- If you edit Waybar files, restart with `omarchy-restart-waybar`.
- Hyprland config changes auto-reload on save.
- For blur and animation performance tuning on lower-end GPUs, you can override settings in `~/.config/hypr/looknfeel.conf` without modifying the theme directly.

## Credits

- [Omarchy](https://omarchy.org/) by DHH
- Waybar layout adapted from [HANCORE](https://github.com/HANCORE-linux/waybar-themes)
- Inspired by the Spectra and Felix Omarchy themes

## License

Free to use, modify, and share.
