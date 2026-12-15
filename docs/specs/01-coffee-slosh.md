# 01. Why does coffee spill when you walk?

## Question
Why does coffee spill when you walk with a mug, even when you are trying to be careful?

## Hypothesis
The liquid has a natural sloshing frequency. Walking shakes the cup
horizontally, mainly at the step rhythm. When that forcing has content near
the natural frequency, the first slosh mode is amplified, the surface run-up
at the cup wall grows, and coffee spills once the run-up exceeds the
freeboard (the height from the still liquid surface to the rim). Even away
from resonance, horizontal acceleration tilts the surface quasi-statically.

## Model
Liquid in the cup is modelled as a cylindrical tank of inner radius `R` (m),
filled to depth `h` (m). The first antisymmetric slosh mode has circular
frequency

    ω1² = (g·ξ1/R)·tanh(ξ1·h/R),   ξ1 = 1.841183781

where ξ1 is the first root of J1'(ξ1) = 0 (verified numerically from the
Bessel-function series before use). Sanity limits, checked independently:
deep fill (ξ1·h/R ≫ 1): ω1² → g·ξ1/R; shallow fill (ξ1·h/R ≪ 1):
ω1² → g·ξ1²·h/R². Density cancels, so coffee and water slosh identically
in this model.

For the everyday model the mode is reduced to an equivalent pendulum of
length `Leq = g/ω1²`. With θ the equivalent pendulum angle (small, so the
surface is treated as a slightly tilted plane) and `ax(t)` the horizontal
fore–aft acceleration of the cup while walking:

    θ'' + 2·ζ·ω1·θ' + ω1²·θ = -ax(t)/Leq

Approximate surface rise at the wall is `R·θ`. Spill is predicted when
`|R·θ|` exceeds the freeboard.

Assumptions: rigid cylindrical cup; small-amplitude linear sloshing; one
horizontal direction of motion; damping lumped into the ratio ζ; liquid
properties (density, viscosity) do not enter ω1.

Left out deliberately: tapered real mugs, higher slosh modes, vertical and
rotational hand motion, the curved Bessel-shaped surface beyond the
pendulum reduction, meniscus and contact-line effects, and waves breaking
or splashing. The model predicts run-up against freeboard, not the splash
itself.

The Modelica Examples use explicitly marked *assumed placeholder* parameter
values and an assumed sinusoidal walking acceleration so the model can be
simulated. Those placeholders are not measurements and must be replaced by
the home-test values below before any claim about a real walk is made.

## Parameters
| Name | Value | Unit | Source |
|---|---|---|---|
| g | 9.80665 | m/s² | standard gravity (`Modelica.Constants.g_n`) |
| ξ1 | 1.841183781 | – | first root of J1'(ξ) = 0, computed and checked |
| R | to measure | m | inner radius at the surface height, ruler/caliper |
| h | to measure | m | still-liquid depth, bottom to surface |
| Freeboard | to measure | m | still surface to rim; also the spill threshold |
| ζ | to measure | – | damping ratio of the first mode, from observed decay |
| Leq = g/ω1², f1 = ω1/2π | derived | m, Hz | formula above, from measured R and h |
| ax(t) | to measure | m/s² | phone accelerometer taped to the mug while walking |

## Home test
Equipment: mug/cup, ruler or caliper, tape, the phone (accelerometer logging
app), a second phone for video, notebook.

1. Mark the fill level with a tape line outside the mug and use it for every
   trial. Measure inner diameter at the surface height (twice, across),
   still depth `h`, and freeboard. Average the diameters and halve for `R`.
   Photograph the mug next to the ruler.
2. Tape the phone rigidly to the outside of the mug. Photograph/sketch which
   phone axis points in the fore–aft walking direction, so that axis can be
   picked out of the logged 3-axis acceleration later.
3. Log timestamped 3-axis acceleration. Record the actual sampling rate from
   the exported file — do not assume it. Stand still a few seconds before
   and after each walk (baseline, includes gravity on each axis).
4. Walk a straight line at a normal comfortable pace carrying the mug
   naturally, phone taped on. A second person films the surface from the
   side (second phone) so run-up at the wall can be read against the rim.
   Note the time of any spill or near-spill. Repeat several passes, checking
   the fill level before each.
5. Save the raw phone export and the notes under `data/coffee-slosh/`
   (one walk per file, plus a short note: date, mug, fill level, pace,
   axes orientation, sampling rate, any spill). See
   `data/coffee-slosh/README.md` for the expected file format.

## Acceptance criterion
Not yet validated — no measured data exists yet. When the home test above
has been run, the model is accepted if:

- f1 computed from measured `R` and `h` is within 10% of the dominant
  slosh-response frequency observed in the video, and
- predicted peak wall run-up is within 15% of the observed peak, and spill
  is correctly predicted (run-up crossing freeboard) on each pass.

Until then, the runnable Modelica Validation compares the simulated
pendulum response against the independent analytical steady-state solution
for the same assumed forcing — a check of the equations, not of real coffee.

## Known limitations
Linear small-amplitude theory is least trustworthy exactly near spilling,
where amplitudes grow and waves break. A real mug tapers, the hand moves
in three dimensions and rotates, and the carrier reacts to the sloshing, so
the phone measures the cup's actual motion rather than an ideal walking
rhythm. Phone axis misalignment leaks gravity into the fore–aft component.
ζ lumps together viscosity, surface and contact-line damping, none of
which this model separates.
