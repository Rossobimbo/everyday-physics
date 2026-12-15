# Coffee slosh — measured data (to measure)

No measurements have been taken yet. Nothing in this folder is invented
data; the first real home test (see `docs/specs/01-coffee-slosh.md`) goes
here.

Expected contents once measured:

- `walk-YYYY-MM-DD-NN.csv` — raw phone accelerometer export, one normal-pace
  walk per file, including a few still seconds before and after the walk.
  Keep the phone app's own columns and header; add a note of which phone
  axis pointed in the fore–aft walking direction and the sampling rate.
- `walk-YYYY-MM-DD-NN-notes.md` — mug, measured `R`, `h`, freeboard, fill
  level used, pace description, and the times of any spill or near-spill.
- Side-view video of the surface (second phone) for the same passes, so
  run-up at the wall can be compared with the simulation.

Until these files exist, the Modelica Validation model can only be checked
against the analytical solution, not against real walking data.
