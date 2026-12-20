# Contributing

Thanks for helping improve Gruvbox for Discord. By contributing you agree that your work is released under the MIT licence in `LICENSE`.

## Reporting a problem

Open an issue with the bug template. Say which client and Discord release channel you use, the mode, the page where it happens and add a screenshot. Include anything you set in QuickCSS.

## Making a change

1. Fork the repository and create a branch.
2. Edit the files in `src/`. Never edit `Gruvbox.theme.css` by hand.
3. Run `sh build.sh`, then `sh scripts/check.sh`. Commit the sources and the built file together.
4. Open a pull request with before and after screenshots in dark and light mode.

## Rules

- Colours are defined only in `src/10-palette.css`. Everywhere else use the `--gb-*` variables.
- Prefer Discord's own colour variables (`src/20-tokens.css`) over element selectors.
- Selectors that use Discord's generated class names go in `src/35-discord-classes.css`, so a Discord update only affects that file.
- Do not use `:has()`, `@import`, `backdrop-filter`, `will-change` or external URLs. `check.sh` fails on them.
- Animate only `transform` and `opacity`, and respect the options and reduced motion.
- Keep comments short and about why, not what.

## Files

| Path | Purpose |
|---|---|
| `src/00-header.css` | Theme header, must stay first |
| `src/10-palette.css` | Colours for dark and light |
| `src/20-tokens.css` | Mapping onto Discord's colour variables |
| `src/30-components.css` | Rules that do not use generated class names |
| `src/35-discord-classes.css` | Rules that use generated class names |
| `src/40-options.css` | User options |
| `src/50-effects.css` | Splash, hover movement, reading layer |
| `src/90-icon.css` | Home icon, written by `scripts/set-icon.sh` |
| `build.sh` | Joins `src/` into `Gruvbox.theme.css` |
| `scripts/check.sh` | Checks the build and the rules above |
