# EverydayPhysics

Open Modelica models of everyday physics questions. Each model is built from first principles,
then checked against a simple measurement made at home. Every model has a validation that
overlays the simulation on the measured data.

## Models

- [ ] Coffee slosh while walking
- [ ] Broom vs pencil balancing (human reaction delay)
- [ ] Oven temperature swings
- [ ] Christmas roast cooking model
- [ ] Milk first or last in coffee
- [ ] Run or walk in the rain
- [ ] Champagne spray
- [ ] Soft-boiled egg timing
- [ ] Slowest checkout lane (Python Monte Carlo)
- [ ] Swing pumping

## Requirements

- OpenModelica (https://openmodelica.org), Modelica Standard Library 4.0.0
- Python 3 (only for figure and Monte Carlo scripts)

## Usage

```
make check     # compiles the library and checks every listed model
```

Open `EverydayPhysics/package.mo` in OMEdit to browse and simulate the models.

## Layout

- `EverydayPhysics/`  the Modelica library, one sub-package per post
- `data/`             measured data (CSV) and test photos, one folder per post
- `docs/specs/`       one short spec per post (question, equations, test protocol)
- `scripts/`          check and figure-generation scripts

## Licence

MIT, see LICENSE.
