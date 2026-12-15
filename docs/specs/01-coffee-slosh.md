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

The Example models use the assumed values in the table below.
`Examples.WalkChocolate` is identical except ζ = 0.3 (instead of 0.02):
a viscous fluid is represented only through that larger lumped damping,
as an illustrative assumed value — no viscosity correlation is assumed,
and density does not enter ω1.

## Parameters
| Name | Value | Unit | Source |
|---|---|---|---|
| g | 9.80665 | m/s² | standard gravity (`Modelica.Constants.g_n`) |
| ξ1 | 1.841183781 | – | first root of J1'(ξ) = 0, computed and checked |
| R | 0.04 | m | assumed example value |
| h | 0.08 | m | assumed example value |
| Freeboard | 0.03 | m | assumed example value; the spill threshold |
| ζ | 0.02 | – | assumed example value |
| Leq = g/ω1² | 0.0218 | m | derived from the assumed values above |
| f1 = ω1/2π | 3.38 | Hz | derived from the assumed values above |
| ax(t) | 0.8·sin(2π·1.8·t) | m/s² | assumed sinusoidal walking acceleration |

## Analytical check
`Validation.WalkAnalytical` compares the simulated pendulum response with
the independent closed-form steady-state response to the same sinusoidal
forcing, plotting simulated and analytical run-up on the same axes. They
coincide once the simulation's start-up transient has decayed. The deep-
and shallow-fill limits of ω1 above provide a second, independent check.

## Acceptance criterion
For the assumed example values: simulated peak run-up within 15% of the
analytical steady-state amplitude after the transient, and f1 given by the
first-mode formula. (In the check run both agreed to about 1%.)

## Known limitations
Linear small-amplitude theory is least trustworthy exactly near spilling,
where amplitudes grow and waves break. A real mug tapers, the hand moves
in three dimensions and rotates, and the carrier reacts to the sloshing,
none of which a one-direction pendulum captures. ζ lumps together
viscosity, surface and contact-line damping, none of which this model
separates.
