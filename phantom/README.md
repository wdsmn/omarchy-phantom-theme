# Phantom

Dark zero-gap theme for Omarchy with hard edges and minimal blur. It blends selected elements from favorite themes.

## Highlights

- Mode: Dark
- Accent: `#88a0b8`
- Style: 0px rounding, 0px gaps, minimal blur
- Waybar: uses standard Omarchy layout with theme colors (`waybar.css`)
- Wallpapers: included in `backgrounds/`

## Install

If you cloned the multi-theme repo:

```bash
cp -r phantom ~/.config/omarchy/themes/
omarchy-theme-set phantom
```

If this theme is in its own repo:

```bash
omarchy-theme-install <repo-url>
```

## Files

- `colors.toml` for template-driven colors
- `hyprland.conf`, `hyprlock.conf` for compositor + lockscreen styling
- `waybar.css` for bar styling
- `walker.css`, `mako.ini`, `swayosd.css` for launcher/notifications/OSD
- terminal configs: `alacritty.toml`, `kitty.conf`, `ghostty.conf`
- `backgrounds/` wallpapers
