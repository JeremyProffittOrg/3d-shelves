# Shelf-top computer cases

One case fits the 274 × 224 × 3 mm top recess in the [drawer cabinet](77-inch-industrial-shelves-drawer-cabinet.md). The 270 × 220 × 4 mm locating foot has 2 mm clearance per side. Place the front edge of the foot 2 mm behind the front of the recess. The deck clears the rim by 1 mm. Keep the area behind the shelf free for the overhang and fan bodies. The insert is removable.

Select one plate. Each plate is a complete alternative. Read left and right from the front. Each level carries three 40 mm computer fans, two 40 mm power supply fans and separate rounded cable exits for the computer and adapter.

| OpenSCAD variant | Design | Brick side from front |
| --- | --- | --- |
| 0 | Portal | Right |
| 1 | Crossbrace | Left |
| 2 | Louver | Right |
| 3 | Porthole | Left |
| 4 | Chevron | Right |
| 5 | TwinArch | Left |
| 6 | Honeycomb | Right |
| 7 | Fin | Left |
| 8 | Orbit | Right |
| 9 | Diagonal | Left |

## Fit and installation

- Dual GN100, tiny=false. Case 270 W × 222 D × 169 H mm. Two 150 × 150 × 50.5 mm machines with a 72 × 162 × 23 mm adapter per level. The candidate brick size is from acer-dgx-enclosure-v14.md. Confirm the actual adapter. The 5 mm rear corner stops leave 140 mm for system connectors and 62 mm for power brick cables. The fan plate begins 63 mm behind the computer and 51 mm behind the brick.
- Triple ThinkCentre, tiny=true. Case 270 W × 246 D × 249 H mm. Both [M83 Tiny](https://psref.lenovo.com/syspool/Sys/PDF/ThinkCentre/ThinkCentre_M83_Tiny/ThinkCentre_M83_Tiny_Spec.PDF) and [M93/M93p Tiny](https://psref.lenovo.com/syspool/Sys/PDF/ThinkCentre/ThinkCentre_M93_M93p_Tiny/ThinkCentre_M93_M93p_Tiny_Spec.pdf) use the 179 × 182 × 34.5 mm bare chassis. Remove external VESA and optical accessories. Allow up to 64 × 162 × 40 mm per adapter. The rear openings are 169 and 54 mm. There is 55 mm behind each computer before the fan plate. The adapter envelope is an allowance, not a measurement.
- Front to rear, each bay has a 3 mm partial stop, a computer beside its brick, two 5 mm rear returns per device and an open area for cable bends. Lift the device over the 10 mm stops, slide in and lower into the guides. There is 0.6 mm lateral clearance per side. Each level has 75 mm clear height, giving 24.5 mm above a GN100 or 40.5 mm above a ThinkCentre. Check connector and antenna positions before printing.
- Cable windows start 12.7 mm beyond each body. The GN100 openings in the decks are 120 × 38.1 mm and 57.6 × 26.1 mm. The Lenovo equivalents are 143.2 × 38.1 mm and 51.2 × 26.1 mm. The solid locating foot closes the floor of the lowest bay. Each rear panel has a 116 × 26 mm computer port and a 62 × 26 mm adapter port per level, with 4 mm corner radii. Their lower edges sit 3 mm above the deck. Route leads through these ports below the fans. Check plug dimensions and bend radius before printing.
- Install 40 × 40 × 20 mm fans externally on the 5 mm rear panel. Each has a 35 mm air opening and four 3.4 mm through holes on a 32 mm square. The GN100 case has 10 fans and four exits. The ThinkCentre case has 15 fans and six exits. Fan frames have at least 6 mm lateral clearance and 3 mm between the frames and cable exits. Fan hardware is separate.
- Print on the rear face with supports. The H2D projects use black PLA Tough+ on the left 0.8 mm nozzle. The base cabinet and computer cases are separate prints. Geometry checks do not establish the load rating of the rail shelf, printed strength, adapter fit or cooling performance. Verify those before use.

## Export

From the repo root create build/compute, then select tiny and variant using OpenSCAD. The default release STL is Portal for the GN100. The two local Studio projects each contain all ten designs.

    openscad --export-format binstl -D tiny=false -D variant=1 -o build/compute/five-fans-per-level/DGX-Crossbrace.stl 77-inch-industrial-shelves-compute.scad
    node verify-organizer.mjs build/compute/five-fans-per-level/DGX-Crossbrace.stl
    openscad --export-format binstl -D tiny=true -D variant=6 -o build/compute/five-fans-per-level/Tiny-Honeycomb.stl 77-inch-industrial-shelves-compute.scad
    node verify-organizer.mjs build/compute/five-fans-per-level/Tiny-Honeycomb.stl
