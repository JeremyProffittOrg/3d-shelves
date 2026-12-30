# bottle-neck-clip-label

## Overview
A snap-on clip for a wine bottle neck of about 29 mm. It has flush EVO or BV wording in a second color, optional flush lines, and optional TPU grip bands inside.

## Options

| Variable | Value | Controls |
|---|---|---|
| `label_text` | `EVO` or `BV` | Wording |
| `label_style` | `bauhaus` | One of 20 styles in `label_styles` (Windows and Office fonts) |
| `line_under`, `line_over` | true or false | 2 mm lines, 180 degrees around |
| `grip_on` | true or false | Two TPU bands inside |
| `part` | `body`, `inlay`, `grip`, `all` | Exports one part per filament |

## Dimensions

| Variable | Value | Controls |
|---|---|---|
| `clip_inner_dia_mm` | 28.5 | Inside diameter |
| `clip_wall_mm` | 2.4 | Arm thickness |
| `clip_width_mm` | 25 | Height along the neck |
| `clip_arm_end_deg` | -31 | Arm end, for a 242 degree wrap |
| `tip_cylinder_dia_mm` | 4 | Round arm ends |
| `label_height_mm` | 10 | Tallest wording |
| `inlay_depth_mm` | 1 | Wording and line depth |
| `line_height_mm` | 2 | Line height |
| `grip_height_mm` | 5 | TPU band height |
| `grip_proud_mm` | 0.2 | TPU band, out from the inner wall |
| `grip_recess_mm` | 0.6 | TPU band, into the wall |

The opening between the arm ends is 24.0 mm.

## Wall section

```
 bottle side        label side
      | black          |
   ##=|        +-------|   line, 1 mm deep
   ##=|        +-------|
   ##=|                |
      |        +-------|
      |        | word  |
      |        +-------|
  TPU band, 0.2 mm out, wider at the back
```

## Components
- `body`: the clip, with pockets for the other parts.
- `inlay`: wording and lines, level with the outside.
- `grip`: two TPU bands.

## Assembly notes
Print upright with no supports. Use the Arachne wall generator, because the wall behind the wording and bands is 0.8 mm. Use PLA Tough+ for the clip and wording, and TPU for AMS for the bands. The bottle fit and the grip are not tested yet.

## Changelog
- 2026-12-30: First version.
