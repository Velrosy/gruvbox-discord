# Gruvbox for Discord

<table align="center">
  <tr>
    <th>Dark</th>
    <th>Light</th>
  </tr>
  <tr>
    <td><img src="assets/gruvbox-dark.png" alt="Gruvbox Dark preview" width="400"></td>
    <td><img src="assets/gruvbox-light.png" alt="Gruvbox Light preview" width="400"></td>
  </tr>
</table>

A Gruvbox theme for Discord with dark and light modes. It recolours Discord through its own colour variables and adds a moon home icon, a short splash, soft hover movement and an optional warm reading layer.

## Install

**Vencord or Vesktop**

1. Download `Gruvbox.theme.css`.
2. Open **Settings → Themes**, choose **Upload Theme** and select the file. Or open **Online Themes** and add this link:

   ```
   https://raw.githubusercontent.com/velrosy/gruvbox-discord/main/Gruvbox.theme.css
   ```

3. Enable it, and turn off other themes and the **ClientTheme** plugin.
4. Pick **Dark** or **Light** in **Settings → Appearance**. *Sync with computer* follows your system.

**BetterDiscord:** place `Gruvbox.theme.css` in your themes folder. It uses the standard header but has not been tested there.

## Options

Add these to QuickCSS to change the defaults.

| Variable | Default | Effect |
|---|---|---|
| `--gb-splash` | `1` | `0` turns off the splash on start and when the appearance changes |
| `--gb-motion` | `1` | `0` turns off hover movement |
| `--gb-comfort` | `1` | Warm reading layer, from `0` (off) to `1` |

```css
:root { --gb-comfort: 0.5; }
```

Colours can be overridden per mode. Links and muted text follow.

```css
.theme-dark  { --gb-accent: #fabd2f; }
.theme-light { --gb-accent: #b57614; }
```

Available names: `--gb-bg`, `--gb-bg2`, `--gb-surface`, `--gb-fg`, `--gb-accent`, `--gb-second`.

To use your own home icon, run `sh scripts/set-icon.sh icon.png` with a small PNG that has a transparent background, or set `--gb-icon: url("data:image/png;base64,...")` in QuickCSS.

## Palette and contrast

| | bg | sidebar | cards | text | accent | second |
|---|---|---|---|---|---|---|
| Dark | `#1d2021` | `#282828` | `#32302f` | `#ebdbb2` | `#fe8019` | `#b8bb26` |
| Light | `#f2e5bc` | `#ebdbb2` | `#fbf1c7` | `#3c3836` | `#af3a03` | `#79740e` |

Contrast ratios of the defaults. WCAG asks for 4.5 or more for normal text.

| Pair | Dark | Light |
|---|---|---|
| Text on background | 12.0 | 9.2 |
| Muted text on background | 6.2 | 5.4 |
| Link on background | 7.9 | 5.0 |
| Button text on accent | 6.5 | 5.4 |

The reading layer tints the screen slightly and lowers contrast a little.

## Limits

- Profiles with their own custom theme keep their colours on purpose.
- Discord's client theme gradient is ignored while the theme is on.
- `src/35-discord-classes.css` and the hover effects use Discord's generated class names. If Discord renames them, those rules stop applying. The colours do not depend on them.
- Motion is turned off when the system asks for reduced motion.

## Development

Edit the files in `src/`, then run:

```
sh build.sh
sh scripts/check.sh
```

`check.sh` rebuilds the theme and fails on unbalanced braces, `@import`, `:has()`, external URLs, colours defined outside `src/10-palette.css`, and variables that are used but not defined. See `CONTRIBUTING.md` for the rules and the file map, and `CHANGELOG.md` for releases.

## Havix Labs

Questions, bug reports, feedback, or release notes — hop into:

- **Discord:** [discord.gg/MHVXCwJKbT](https://discord.gg/MHVXCwJKbT)
- **GitHub:** [Havix Labs](https://github.com/Havix-Labs)

## Credits

- Hover motion adapted from [midnight](https://github.com/refact0r/midnight-discord) by refact0r (MIT).
- The moon icon is part of this repository and covered by the MIT licence in `LICENSE`.
- All the [contributors](https://github.com/velrosy/gruvbox-discord/graphs/contributors)!
