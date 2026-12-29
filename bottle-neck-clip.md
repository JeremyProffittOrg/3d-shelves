# bottle-neck-clip

## Overview
A snap-on clip for the neck of a standard 750 ml wine bottle.

## Dimensions

| Variable | Value | Controls |
|---|---|---|
| `clip_inner_dia_mm` | 28.5 | Inside diameter (assumed neck: about 29 mm) |
| `clip_wall_mm` | 2.4 | Arm thickness |
| `clip_width_mm` | 25 | Length along the neck |
| `clip_arm_end_deg` | -20 | Arc end, below horizontal |
| `tip_length_mm` | 4.5 | Flared tip length |
| `tip_flare_deg` | 32 | Tip angle from vertical |

## Front view

```
      .-------.
     /         \
    |   neck    |
     \         /
     /         \   flared tips
```

## Components
- `clip_arc`: arc around the neck.
- `flared_tips`: guides that open the clip.

## Assembly notes
Print flat on the back face, with no supports. The layers then run around the arms, which is the strong direction for flexing. Use PETG or PLA Tough+.

## Changelog
- 2026-12-29: First version.
