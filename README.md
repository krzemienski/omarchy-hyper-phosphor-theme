# Hyper Phosphor for Omarchy

Phosphor green over flat black, with three moving backgrounds. One of the ten Hyper themes.

![Hyper Phosphor on an Omarchy desktop](preview.png)

## Install

```bash
omarchy theme install https://github.com/krzemienski/omarchy-hyper-phosphor-theme
```

It switches to the theme at once. `omarchy theme bg next` shows the next background.

## The backgrounds

| ![phosphor rain](media/01-phosphor-rain.webp) | ![scope sweep](media/02-scope-sweep.webp) | ![signal ridges](media/03-signal-ridges.webp) |
|---|---|---|
| **Phosphor rain.** Sparse dot-matrix glyph columns in phosphor green with warm heads (no other theme has it). | **Scope sweep.** A radar sweep turning over a polar graticule, lighting blips that fade like phosphor. | **Signal ridges.** Stacked line profiles of a drifting signal, each hiding the one behind it, green with lime peaks. |

Each is a 4K loop of 20 seconds, 24 frames a second, with no visible seam. The video stops while a window is full screen; the first frame is also there as a still picture.

## Colours

| | |
|---|---|
| Background | `#000000` |
| Text | `#EFFFF2` |
| Main colour | `#2BFF6E` |
| Second colour | `#B6FF3B` |

Every text colour has a contrast of at least 4.5:1 on the background.

## Extras: Claude Code, Oh My Pi and Ghostty

Omarchy colours its own apps. These files are for using the theme elsewhere, or for keeping it in one app when you change Omarchy's theme. Omarchy keeps the whole repository in `~/.config/omarchy/themes/hyper-phosphor` when you install it with the address above; if you installed it by name, clone the repository to get them.

```bash
cd ~/.config/omarchy/themes/hyper-phosphor/extras

# Claude Code: then choose it with /theme
mkdir -p ~/.claude/themes && cp claude/hyper-phosphor.json ~/.claude/themes/

# Oh My Pi
mkdir -p ~/.omp/agent/themes && cp omp/hyper-phosphor.json ~/.omp/agent/themes/
omp config set theme.dark hyper-phosphor

# Ghostty, with a dim moving glow behind the text: then put "theme = hyper-phosphor" in ~/.config/ghostty/config
mkdir -p ~/.config/ghostty/themes ~/.config/ghostty/shaders
cp ghostty/hyper-phosphor ~/.config/ghostty/themes/ && cp ghostty/hyper-phosphor.glsl ~/.config/ghostty/shaders/
```

For Ghostty without the glow, leave out the last line of the theme file (`custom-shader`).

## License

MIT, see [LICENSE](LICENSE). The backgrounds are drawn by code written for these themes; no photographs or artwork of others are in them.
