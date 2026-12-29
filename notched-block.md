# notched-block

## Overview
A 2 x 4 x 1/2 inch block with a 90 degree V notch on each 1/2 x 2 inch end face. Each notch runs the full 2 inch width.

## Dimensions
Notch angles are measured between each notch wall and the end face.

| Variable | Value | Controls |
|---|---|---|
| `block_w_mm` | 50.8 | Width, X (2 in) |
| `block_d_mm` | 101.6 | Length, Y (4 in) |
| `block_h_mm` | 12.7 | Height, Z (1/2 in) |
| `center_notch_angle_deg` | 45 | Both walls of the center notch |
| `center_notch_opening_mm` | 12.7 | Center notch opening, the whole end |
| `offset_notch_top_angle_deg` | 60 | Top wall of the offset notch |
| `offset_notch_bottom_angle_deg` | 30 | Bottom wall of the offset notch |
| `offset_notch_drop_mm` | 4 | Solid lip above the offset notch |

Derived: the center notch is 6.35 mm deep. The offset notch has an 8.7 mm opening and is 3.77 mm deep.

## Side view

```
   Y=0                                Y=101.6
   ______________________________________
   \                                     |  4 mm lip
    \                                 __/   60 deg top wall
    /                                 \     30 deg bottom wall
   /___________________________________\
```

## Components
- `side_profile`: the 2D side outline with both notches.
- `notched_block`: the profile extruded across the 2 inch width.

## Assembly notes
Print on the 4 x 1/2 inch side, with the 2 inch width vertical. The notches then need no supports. Use a brim, PLA or PETG, and 20-30 % infill.

## Changelog
- 2026-12-29: First version.
- 2026-12-29: Center notch fills the end. Corner cut replaced by a 60/30 degree notch 4 mm below the top.
