# bowed-puck

## Overview
A 2.90 inch round, 1 inch tall puck with a 1 inch center hole. The hole wall bows outward and is widest at mid-height.

## Dimensions

| Variable | Value | Controls |
|---|---|---|
| `puck_dia_mm` | 73.66 | Outside diameter (2.90 in) |
| `puck_height_mm` | 25.4 | Height (1 in) |
| `hole_end_dia_mm` | 25.4 | Hole diameter at both faces (1 in) |
| `hole_mid_dia_mm` | 31.75 | Hole diameter at mid-height (1.25 in, assumed) |
| `hole_arc_steps` | 64 | Smoothness of the bowed wall |

## Section view

```
   ____________         ____________
  |            \       /            |
  |             )     (             |
  |____________/       \____________|
```

## Components
- `half_section`: half of the section, with the arc wall.
- `bowed_puck`: the section revolved around Z.

## Assembly notes
Print flat, with no supports. PLA or PETG, 20-30 % infill.

## Changelog
- 2026-12-29: First version.
- 2026-12-30: Diameter reduced by 1/4 inch, from 3.15 to 2.90 inch.
