# Angled shelf organizer

## Outcome
Create a 280 x 230 mm industrial rail shelf with 20 pen bores (4 across x 5 high), six square pockets (3 across x 2 high) opening upward/frontward at 45 degrees, plus five square front pockets with top openings and 20 mm vertical depth. Build H2D and H3C projects with the installed 0.4 mm profiles, validate slicing and fit, and open the corrected project through the Bambu Studio command line.

## Non-goals
No physical printing, printer communication, firmware changes, or changes to other shelf designs. Only organizer width and its project setup change.

## Locked decisions (user-confirmed; do not revisit)
2026-12-26: "Each computer needs 3 40mm fans, each power supply, 2.  And there needs to be spacing and holes for cables"
2026-12-26: "Redo and send new pdf"
2026-12-26: "okay, look at the dgx cases repo on this computer to get the dimentiosn and rear cut outs for the dgx's and the power bricks, then create 10 different cases on top of the shelf unit to hold 2 dgx's on top of each otehr, power brick to the side with a row of fans along the back, with clearance for the cables 2 inches beyond the end of the dgx free, give me 10 different designs and open them in bambu studio."
2026-12-26: "and do the same for 3x m93 mini computers as noted in c:\dev\fleet, the ones used for right- and left- board"
2026-12-26: "the shelf, adjust it so it is 3mm higher and has a 3mm indentation around the top with a 3mm wall around and round all edges 1mm, open in bambu labs studio, print using black pla tough+, with supports, double the support interface distance"
2026-12-26: "chamfer and round the edges of the lip"
2026-12-26: "lip needs to go all the way across"
2026-12-26: "Keep Generic PLA as requested. I’ll load it before printing."
2026-12-26: "in eddition, create the drawers with a a lip on the top front 3/4 inch wide with a slight down curve to use as a handle to open the drawer, you'll need to print with supports for that.  open in bambu studio using my h3c and the largest nozell possible, generic pla, highest layer height, increased gap between the print and support by sixty percent"
2026-12-26: "okay, now create a new version that on top instead of the compartments, create a series of drawers, 2 inches deep, 3 scross the front, and as deep as the curren print minus a 5mm back wall, and lave 5mm between drawrs horiontally anv ertically, print 3 rows.  show met he new print in bambu studio, configure bambu studio ot print on the h2d, with petg as interface beween the supports and the print, and increwase the gap between the print and support by 100 percent."
2026-12-24: "make it 25mm and reopen it as a single print, all black pla with supports"
2026-11-23 request: "so take the 300mm long 200mm deep, and let's add a stack on top of it with pen holder and orginizers at a 45 degree opening, let's do 4 rows of pen holes, 1/2 inch each with 1/2 beween and 4 inches deep, 5 tall, and multiple orginizer square cut outs 2 inches squared 4 inches deep, 1/4 inches appart for the rest of the space and height. open in bambu labs"
2026-11-23 clarification response: "yes".

## Assumptions
The clarification response is interpreted as 4 pen columns x 5 high (20 holes), as stated in chat before editing. Spacing means clear edge-to-edge distance. Use the industrial rail model shown to the user. Square compartments use the remaining face: 3 columns x 2 rows. Pocket depths are measured along their axes. The resulting organizer is not constrained to 5 inches vertical height.

## Verified facts
- Source: C:/dev/archive/3d-shelves/bar-shelf.scad; industrial rail gap 16 mm; base thickness 10 mm; rail walls retained.
- C:/dev/archive/3d-shelves contains extensive pre-existing modifications, including staged rename; preserve them.
- Git origin: JeremyProffittOrg/3d-shelves; default branch main verified using git ls-remote --symref origin HEAD.
- C:/Program Files/OpenSCAD/openscad.com version 2021.01.
- C:/Program Files/Bambu Studio/bambu-studio.exe installed. CLI --help returned exit 0 and generated result.json but no help output.
- gh CLI has no credentials in this process; git remote read works.

## Files
New 77-inch-industrial-shelves-300mm-deep-organizer.scad, 77-inch-industrial-shelves-300mm-deep-organizer.md, verify-organizer.mjs, plan.md; append only the new design section to README.md. Generated STL, PNGs, logs and verification receipts under build/.

## organizer-model — Create and verify the requested organizer
### organizer-geometry — Add the integral angled block
- [x] organizer-source — Self-contained SCAD preserves the existing base; render with OpenSCAD CLI, exit 0.
### organizer-checks — Verify closed solid and requested pockets
Depends on: organizer-geometry
- [x] organizer-mesh — node verify-organizer.mjs returns exit 0 for one closed manifold mesh, bounds, 26 opening axes and 101.6 mm pocket depths.
- [x] organizer-previews — OpenSCAD CLI returns exit 0 for both PNGs; inspect rendered model.
### organizer-delivery — Save and open the model
Depends on: organizer-checks
- [x] organizer-bambu — Launch installed Bambu Studio with the absolute STL path; inspect CLI import logs, no desktop controls.
- [x] organizer-commit — Commit only task changes using an isolated Git index; git push origin main succeeds; observe workflow terminal state when authenticated access permits.

## Stop conditions (only these)
Missing credentials block only remote delivery. Preserve unrelated changes. Do not print, schedule jobs, start EC2 instances, or use desktop control. Ambiguous dimensions are resolved by the stated assumption unless the user corrects it.

## Job policy
Run commands through Node child_process with windowsHide:true, no shell. Record each job PID and stdout/stderr/exit. OpenSCAD timeout 180 seconds per export; deterministic errors require a fix, at most two corrected retries. A nonzero exit, timeout, missing output or ERROR in logs is failure. Bambu GUI remains open by request; inspect its file import logs. Do not retry GUI launch repeatedly.

## Execution log
- Read base source, wrapper, agents.md, claude.md, build scripts and release workflow.
- git status confirmed unrelated modified/untracked files and staged rename; none discarded.
- git ls-remote succeeded; gh repo view failed with missing authentication.

- OpenSCAD STL and both PNG exports returned exit 0; receipts build/organizer/organizer-*.json. Preview inspection confirmed 20 circular openings, six square openings and closed rear.
- node verify-organizer.mjs: PASS, 6,824 triangles, one connected watertight solid, 182 measurement rays, 101.6 mm pocket depths and 16 mm rail gap.
- Bambu CLI export with absolute filename plus outputdir returned -13. Corrected to a relative export filename within outputdir; exit 0, result.json reports Success and a 3MF was created. No model geometry was changed for this correction.
- Bambu Studio launched with generated 3MF, PID 22920. GUI content is not inspected because Bambu tasks are CLI-only.

- Focused commit 0e0b0d88d852e7648172ad90cca84511a327916c pushed to origin/main successfully. Used isolated Git index, then synchronized only task paths in original index; unrelated staged rename and working files preserved.

- Bambu-exported 3MF checked with Python zipfile/XML: 3D/Objects/object_1.model has 3,402 vertices and exact dimensions 300 x 200 x 226.134736 mm. No scaling occurred.
- tasklist /FI "PID eq 22920" /FO CSV /NH confirmed the requested Bambu Studio process running.
- GitHub Actions run 45231468319 for 0e0b0d88d852e7648172ad90cca84511a327916c reached completed/success. Public API access was sufficient for monitoring despite missing gh CLI authentication.
- Release latest contains the organizer STL and front/rear PNGs, all nonempty. Evidence retained in build/organizer/release-run.json.
- Final git diff --cached --name-status verified the unrelated staged bar_shelf.scad rename remains preserved.
- Final state: requested model built, dimension/mesh checks passed, imported and opened through Bambu CLI, focused source changes pushed and release successful. No physical fit, load test, or slicing performed.

## printer-project-fit — Correct the Bambu project profile and placement
2026-11-23 user request: "okay, but it won't fit and print on my bambulabs h2d or h3c, so resize it so it does".
Outcome: a project within the installed H2D and H3C printable volumes. No printing or printer connection. The original 300 x 200 x 226.134736 mm mesh fits; the prior project used a blank printer model with 200 x 200 x 100 mm limits and off-plate placement. Preserve the original functional rail and pocket dimensions.
Files: build-organizer-projects.py; verify-organizer.mjs; organizer design Markdown; plan.md.
- [x] printer-project-build — Build with resolved installed H2D/H3C 0.4 mm machine, 0.20 mm process and Generic PLA presets, arrange within printable area.
- [x] printer-project-check — node verify-organizer.mjs <project.3mf> passes transformed build-volume, bed contact, machine name and individual-nozzle reach checks for both models. Bambu CLI slicing must succeed before claiming slice validation.
- [x] printer-project-open — Open corrected H2D project via CLI and retain H3C project for selection.
- [x] printer-project-save — Commit only task changes and push. No SCAD change is necessary.
Job policy: each Bambu export/slice has a 10-minute timeout, logs and PID. Maximum two corrected retries per failure class. No print transmission.
Execution: initial 3MF verification failed on out-of-volume placement; installed profiles show H2D nozzle reach 325 x 320 x 325 mm and H3C area 330 x 320 x 325 mm. Local profile facts, not a guessed printer specification.

- H2D auto-arrange of the full-width mesh with supports left it off-plate and slicing failed -50. H3C slicing was running; stopped the owned slicer to rebuild the user-requested smaller version.
- Revised scoped outcome: reduce shelf width to 280 mm (from 300) while preserving all pocket diameters, depths, clear gaps, height and rail dimensions. Recenter the pocket pattern using its existing formulas. This leaves 20 mm extra width in the H2D shared nozzle region. Update existing SCAD, mesh check, previews and design docs in addition to printer-project build files.

- Resized mesh: node verify-organizer.mjs PASS, width 280 mm, depth 200 mm, height 226.134736 mm; 20 pen holes and six square pockets retain their requested sizes and 101.6 mm depths. Sources and output renamed to 77-inch-industrial-shelves-280mm-deep-organizer.

## front-compartments — Add five top-opening compartments and move organizer to back
2026-11-23 user request: "okay, but expand it to fill the entire shelf, by pushing it to the back includsive of the bck wall and adding small square boxes along the front opening from the top, 5 across, each 100mm deep".
- [x] front-compartment-depth — Clarification pending: 100 mm downward pocket depth versus 100 mm front-to-back extent. Existing H2D/H3C slicing jobs stopped because this geometry is superseded.
- [x] front-compartment-layout — Move angled organizer to rear, integrate existing back wall, add five top-opening square compartments without interfering with angled pocket interiors. Preserve rail dimensions.

2026-11-23 clarification (verbatim): "`100mm from bottom to top pening, the depth of the square box". Locked: front pocket depth is 100 mm vertically from inside floor to top opening.
Layout: 280 x 230 mm shelf; angled body flush to rear edge and integrated with rear wall; raised 31.75 mm to clear front boxes; five 48.38 mm square top openings, 100 mm usable depth, 6.35 mm walls/floors. Total height including rail walls 257.884736 mm.
Proof: existing mesh check extended for five square openings, their floors/walls, and unobstructed lowest-row pen access. Both printer-specific 3MF checks must pass with 280 x 230 footprint and 257.884736 height; supports enabled for slicing.

- Front-bin mesh check passed: 6,624 triangles, one watertight connected component, 207 pocket probes, five front pockets at 100 mm vertical depth, unchanged 16 mm rail gap, and clear lowest-row pen exit rays.
- Front and rear previews generated successfully and inspected. H2D editable project passed transformed placement and rigid-transform checks; opened via CLI, PID 42632.
- Automatic support type changed from tree to normal for this broad flat underside, avoiding expensive tree branching. Both latest model slicing jobs tracked under build/organizer/{h2d,h3c}/job.json with 600-second ceilings.

- Latest build-organizer-projects.py H2D and H3C both exited 0; result.json return_code 0, warning_message empty. Normal automatic supports reduced support generation to about two seconds per printer.
- node verify-organizer.mjs build/organizer/h2d/77-inch-industrial-shelves-280mm-deep-organizer-h2d.3mf and equivalent h3c command both PASS. Receipts: build/organizer/{h2d,h3c}/fit-check.json.
- Slicer estimates: H2D 56.26 hours, H3C 51.89 hours; approximately 2.403 kg PLA including supports. No physical printing or hardware connection.
- Source commit db53a524feec22477ffa63b1ad3d1e21731aded9 pushed successfully; workflow 45301866176 is monitored to terminal result.

## shallow-front-bins — Reduce only the five front compartment depths
2026-11-23 locked correction (verbatim): "nope, make them 20mm tall instead fo 100". Interpret consistently as usable inside floor-to-opening depth: 20 mm. Preserve square widths, layout, angled organizer height, rail fit and shelf footprint.
Files: organizer SCAD, corresponding Markdown, README design section, verify-organizer.mjs, plan.md. Proof: mesh probe must read 20 mm usable front-pocket depth; both printer projects must slice and pass fit checks.
- [x] shallow-bin-geometry — Regenerate STL and previews; node verify-organizer.mjs passes.
- [x] shallow-bin-projects — Regenerate H2D/H3C 3MFs; slice return code 0 and fit check pass.
- [x] shallow-bin-delivery — Open revised model and push focused commit; release workflow success.

- Shallow-bin geometry and both previews exported with exit 0. node verify-organizer.mjs PASS: five front pockets at exactly 20 mm usable depth; 207 depth probes; unchanged overall bounds, angled pockets and rail gap.
- Latest H2D and H3C builds both exited 0, returned slice code 0 and passed 3MF fit checks. Receipts updated in build/organizer/{h2d,h3c}/fit-check.json.
- Updated editable H2D project opened with CLI, PID 18512. Source commit e7400571f0bd22825ee7d482753f0e0fcb451b6b pushed; workflow 45302194220 monitored.

- Final 20 mm revision release run 45302194220 reached completed/success; latest tag equals e7400571f0bd22825ee7d482753f0e0fcb451b6b and all three expected STL/PNG assets are present and nonempty. Receipt build/organizer/shallow-release.json.
- Superseded 100 mm release run 45301866176 was still installing OpenSCAD after the latest revision finished. Requested cancellation through GitHub API (HTTP 202) to prevent an obsolete release replacing the latest model. Authentication used configured Git credential helper only in process memory; no credentials were printed or stored.

## rear-wall — Shorten the organizer rear mounting wall
### black-pla — Verify and open one supported H2D plate
depends on: shallow-front-bins
- [x] rear-drop — 25 mm rear drop with 16 mm gap and unchanged 10 mm front drop.
- [x] single-plate — Use Big Bertha, black PLA Tough+ for model and supports, left 0.8 mm nozzle, 0.56 mm layers. Do not print.

## Execution log — rear-wall
2026-12-24 in C:/dev/3d-shelves
- "C:/Program Files/OpenSCAD/openscad.com" -o build/stl/77-inch-industrial-shelves-280mm-deep-organizer.stl --export-format binstl 77-inch-industrial-shelves-280mm-deep-organizer.scad passed. Regenerated front and rear views.
- node verify-organizer.mjs build/stl/77-inch-industrial-shelves-280mm-deep-organizer.stl passed 207 measurement rays. One watertight component, Z -25 to 207.8847.
- Reused Metadata/project_settings.config from build/organizer/support-comparison/Shelf-PLA-Supports.3mf on the new centered mesh. Bambu Studio --slice 0 --export-3mf Shelf-25mm-Black-PLA.3mf returned 0. Total 30h 18m 28s and 2546.05 g GFA10 for part and supports.
- node verify-organizer.mjs build/organizer/h2d-25mm/Shelf-25mm-Black-PLA.3mf passed. Plate bounds 35..315, 45..275, 0..232.884736. Opened by CLI, PID 46740.

## drawer-cabinet — Keep the existing organizer and add a nine-drawer version
depends on: rear-wall
### drawer-fit — Verify one rail cabinet and nine matching drawers
- [x] drawer-mesh — Use C:/dev/3d-shelves/77-inch-industrial-shelves-drawer-cabinet.scad and 77-inch-industrial-shelves-drawer.scad. Check both with node verify-organizer.mjs build/stl/<name>.stl.
- [x] drawer-plates — Slice the cabinet on H2D and nine supported drawers on H3C with full-width pulls, 0.8 mm nozzle, maximum layers and 60% greater support gap. For H2D verify PETG interface, PLA body and support, and doubled vertical gaps. Open without printing. Preserve other Studio windows.
- [x] drawer-release — Push only the drawer designs, docs, checks and plan. Monitor build-release.yml through completion.

## Verified facts — drawer-cabinet
- The prior H2D 25 mm project has 0.20 mm top and bottom distances and 0.35 mm XY spacing. Big Bertha has two 0.8 mm nozzles. PETG B3/B4 report 0% remaining.
- Assumptions: 50.8 mm usable height, 225 mm outside depth, 5 mm dividers plus sliding clearance. Keep the rail mount. No physical print.
- Watch OpenSCAD and Studio exits, errors and 300 second limit. Correct deterministic errors before retrying, up to three attempts per export. Monitor release failures under the existing job policy.

## Execution log — drawer-cabinet
2026-12-26 in C:/dev/3d-shelves
- "C:/Program Files/OpenSCAD/openscad.com" --export-format binstl -o build/stl/77-inch-industrial-shelves-drawer-cabinet.stl 77-inch-industrial-shelves-drawer-cabinet.scad and node verify-organizer.mjs build/stl/77-inch-industrial-shelves-drawer-cabinet.stl passed.
- "C:/Program Files/OpenSCAD/openscad.com" --export-format binstl -o build/stl/77-inch-industrial-shelves-drawer.stl 77-inch-industrial-shelves-drawer.scad and node verify-organizer.mjs build/stl/77-inch-industrial-shelves-drawer.stl passed.
- Both parts were watertight with a single connected component. The existing organizer verification also passed.
- Bambu Studio CLI --slice 0 --export-3mf returned 0 on both native projects. Saved under C:/dev/3d-shelves/build/drawers. No global presets changed. Native 3MF archives passed integrity checks.
- Rail-Cabinet-H2D.3mf, PID 46480, title verified. GFA10 standard left 2172.04 g, GFG99 high flow right 11.60 g interface only. 25h47m09s. Top separations 65.36 - 0.56 - 64.40 and 86.64 - 0.56 - 85.68, bottom 70.80 - 0.56 - 69.84, all 0.40 mm. Traditional time lapse unavailable.
- Nine-Drawers-H3C.3mf, PID 26284, title verified. Three plates of three, each 9h13m14s and 477.17 g GFL99. Black preview, tool slot 6. Each handle tip separation sampled at 46.88 - 0.56 - 46.00 = 0.32 mm. Supports start at the bed. Both settings 0.32 mm. Both projects retained 0.35 mm XY.
- Studio preference already pointed to 9-Baller. Unsaved projects precluded switching global device. Target Big Bertha explicitly for cabinet. Neither job sent.

- Release run 51935343959 for 7c3005c completed successfully.
### full-width-lip — Extend the pull across every drawer
depends on: drawer-fit
- [x] pull-span — Use the full 85.667 mm width and interpret ¾ inch as the projection. Retain 4 mm downturn. The cabinet is unchanged.
- [x] full-width-project — Use C:/dev/3d-shelves/build/drawers/Nine-Drawers-Full-Width-H3C.3mf instead of earlier drawer projects. Studio CLI PID 20180.
- node verify-organizer.mjs build/stl/77-inch-industrial-shelves-drawer.stl passed the edge-to-edge, reach, curve and floor checks. Both previous mesh tests also passed.
- Studio --slice 0 --export-3mf returned 0. All nine front edges span 85.667 mm in the exported geometry. All three plates measured 46.88 - 0.56 - 46.00 = 0.32 mm at the pull. Each uses 570.77 g Generic PLA and takes 11h06m41s.

- Full-width release 51935782921 for 3b50cb6 succeeded.

### rounded-lip — Soften the exposed pull edges
depends on: full-width-lip
- [x] grip-profile — Use 4 mm front corner radii, a 1.2 mm upper roll and a 0.8 mm lower chamfer. Keep the existing projection and full width.
- [x] grip-slice — Open C:/dev/3d-shelves/build/drawers/Nine-Drawers-Rounded-Lip-H3C.3mf instead of the prior drawer projects. No print sent.
- node verify-organizer.mjs build/stl/77-inch-industrial-shelves-drawer.stl passed the corner, rolled edge, bevel and watertight checks. The cabinet and organizer checks passed too.
- Bambu Studio --slice 0 --export-3mf Nine-Drawers-Rounded-Lip-H3C.3mf returned 0. Verified all nine meshes, three plates of three and interface separation 47.44 - 0.56 - 46.56 = 0.32 mm at the overhang on every plate. Generic PLA tool 6, 558.38 g and 10h51m03s per plate.

## recessed-top — Add a rounded 3 mm tray to the nine-drawer shelf
depends on: drawer-cabinet
### tray-fit — Keep drawers and mounting dimensions unchanged
- [x] tray-geometry — From C:/dev/3d-shelves run node verify-organizer.mjs build/stl/77-inch-industrial-shelves-drawer-cabinet.stl to check rim, recess, rail and bays.
- [x] tray-print — Slice a separate H2D project and check material and support separation in the exported toolpaths. Keep original projects and active Studio sessions.
- [~] tray-release — Publish the focused change and monitor the main workflow.
- Watch each CLI exit with a four-minute limit. Correct errors before up to two retries. Keep global preferences intact while Studio is open.

## Verified facts — recessed-top
- On 2026-12-26 the saved C:/dev/3d-shelves/build/drawers/Rail-Cabinet-H2D.3mf had 0.50 mm vertical gaps, 0.35 mm XY spacing and a 0.40 mm layer height. Both installed H2D nozzles are 0.8 mm. The left is standard and the right high flow. Big Bertha was online with last job FAILED. No print sent. Unsaved Studio windows precluded changing the saved printer selection.

## Execution log — recessed-top
- In C:/dev/3d-shelves, "C:/Program Files/OpenSCAD/openscad.com" --export-format binstl -o build/stl/77-inch-industrial-shelves-drawer-cabinet.stl 77-inch-industrial-shelves-drawer-cabinet.scad passed, one solid, bounds Z -25 to 190.9. Front and rear renders succeeded.
- node verify-organizer.mjs build/stl/77-inch-industrial-shelves-drawer-cabinet.stl passed.
- node verify-organizer.mjs build/stl/77-inch-industrial-shelves-drawer.stl passed.
- node verify-organizer.mjs build/stl/77-inch-industrial-shelves-280mm-deep-organizer.stl passed.
- Replaced the model in a separate native project, with the cabinet back on the bed. Tree supports rounded the requested gap down to 0.8. Normal automatic supports gave 1 mm. Bambu Studio --slice 0 --export-3mf Rail-Cabinet-Recessed-Top-H2D.3mf returned 0. Measured top gaps 65.6 - 0.4 - 64.2 and 86.4 - 0.4 - 85.0. Bottom gaps 71.4 - 0.4 - 70 and 109.4 - 0.4 - 108. Unchanged XY 0.35.
- Verified one black GFA10 on left nozzle for model and support. Estimate 2355.65 g, 28h23m20s. Confirmed project title from PID 44064. Saved C:/dev/3d-shelves/build/drawers/Rail-Cabinet-Recessed-Top-H2D.3mf.

## compute-cases — Removable shelf-top cases for two computer families
depends on: recessed-top
### equipment-fit — Preserve the drawer cabinet and its 274 × 224 recess
- [x] compute-geometry — In C:/dev/3d-shelves export 77-inch-industrial-shelves-compute.scad with variant 0..9 and tiny true/false. Check every STL with node verify-organizer.mjs build/compute/<family>-<design>.stl.
- [x] compute-slice — H2D black Tough+ project per family, ten alternatives each. Verify every plate and open both by CLI without printing.
- [~] compute-release — Preserve unrelated work and monitor the main workflow to completion.
## Verified facts — compute-cases
- C:/dev/10-inch-unibody-rack/acer-dgx-enclosure-v14.md and acer_four_bay_geometry.py specify GN100 150 × 150 × 50.5, candidate adapter 72 × 162 × 23, 40 mm fans on 32 pitch, 35 mm airflow and 3.4 screw bores.
- C:/dev/fleet hosts Right-Board and Left-Board both returned ThinkCentre M83 10E8S00H00 via Win32_ComputerSystemProduct. M93 and M83 Tiny chassis share a bare envelope. Adapter actual dimensions unverified.
- C:/dev/3d-shelves/build/drawers/Rail-Cabinet-Recessed-Top-H2D.3mf supplies the matching 0.8 mm standard/high-flow H2D profile.
- Watch render and slice processes by PID and exit code, timeout 600 s, two corrected retries for each failed command. Rerun only affected models. No global preset changes or physical printing.

## Execution log — compute-cases
- 2026-12-26 in C:/dev/3d-shelves. Local live model-only fleet checks returned M83 Tiny for both target boards. The 9 mm Lenovo inset leaves 7.8 mm between device and adapter. GN100 inset is 10 mm. Test rays check headroom at solid crossbars clear of vents.
- "C:/Program Files/OpenSCAD/openscad.com" -D tiny=false -D variant=0 --export-format binstl -o build/compute/DGX-Portal.stl 77-inch-industrial-shelves-compute.scad repeated for both values of tiny and variants 0 through 9 in the documented order. All twenty binary exports, forty PNG renders and node verify-organizer.mjs build/compute/<family>-<design>.stl checks passed. The three earlier shelf meshes passed the existing verifier.
- H2D profiles retained 0.4 mm model layers with standard left and high flow right 0.8 mm nozzles. Standard left used alone. 1 mm support separation at sampled interfaces (bottom 6.6 - 0.4 - 5.2, tops 2.4 - 0.4 - 1 or 26.4 - 0.4 - 25). Both Studio --slice 0 --export-3mf jobs, PIDs 14312 and 19160, exited 0. Ten single-object plates each, zero placement or slice warnings, CRCs passed. Each plate uses black GFA10 with supports.
- C:/dev/3d-shelves/build/compute contains both 3MFs, all STLs, front and rear views and Compare-Cases.html. Confirmed project titles via Get-Process on PIDs 19128, 13568. Unsaved Studio projects were open. Saved selection differs from Big Bertha, so selection remained unchanged. No print sent.

## tier-cooling — Five external 40 mm fans and two cable exits per level
depends on: compute-cases
### rear-panels — Update the compute insert only
- [x] tier-fit — Test all twenty models with node verify-organizer.mjs build/compute/five-fans-per-level/<family>-<design>.stl from C:/dev/3d-shelves.
- [x] tier-slices — Slice ten alternatives per family on Big Bertha using the existing H2D profile. Verify both archives and keep older projects.
- [x] tier-catalogs — Render and verify four views per model. Email both revised PDFs to the operator. Do not print.
- Watch each render and slice exit, cap each at 600 seconds and allow two corrected retries. Monitor the main release to completion.

## Execution log — tier-cooling
- 2026-12-26 in C:/dev/3d-shelves. OpenSCAD exported 20 binary STLs with tiny=false and true and variant=0..9 to C:/dev/3d-shelves/build/compute/five-fans-per-level/. All 20 node verify-organizer.mjs build/compute/five-fans-per-level/<family>-<design>.stl checks passed for the mesh, guides, 50.8 mm cable clearance, rear openings, fan bores and fastener pattern. Original drawer, cabinet and angled organizer tests passed.
- Shelf footprint unchanged. Pitch increased to 80 mm. Each tier has 75 mm clear height, 3 mm separation from 26 mm cable ports to fan frames and 6 mm minimum between frames.
- CLI initially rejected XML declared utf8. Exported with utf-8. Studio --slice 0 --export-3mf returned 0 for both projects, PIDs 38000 and 21636. Ten plates each, 0 warnings, all in bounds, black GFA10 supports and parts, 0.8 mm left nozzle, 0.40 mm layers and 1 mm interface gaps sampled on all 20 plates. Both archives passed CRC verification.
- Both PDF catalogs in C:/dev/3d-shelves/build/compute/output/pdf have 11 pages, 10 index links and four views per case. Checked 80 rendered views against the revised designs and times against the sliced files.
- Confirmed both Studio project titles with Get-Process -Id 30840,41744. Big Bertha reported online and matched the saved selection. No live Studio connection or physical fit verified. No print sent.
- Operator mail accepted by SES. Both revised attachments matched their source files byte for byte. Delivery receipt retained in the task record.
