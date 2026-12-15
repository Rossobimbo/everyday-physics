# AGENTS.md

Project: EverydayPhysics, open Modelica models of everyday physics questions.
The owner is a marine and controls engineer, not a software engineer:
explain any command before running it, and prefer simple solutions over clever ones.

## Layout
- `EverydayPhysics/` Modelica library, one sub-package per post (Components, Examples, Validation)
- `data/<post>/` optional supporting data files, if any
- `docs/specs/NN-name.md` the spec for each post (copy `TEMPLATE.md`)
- `scripts/` `.mos` check scripts and Python figure scripts

## Modelling rules
- Modelica Standard Library 4.0.0. Use SI units and `Modelica.Units.SI` types.
- Every parameter has a unit, a description and a source, or is marked "assumed".
- Never invent physical constants or data. If a value is unknown, say so and ask.
- Every post sub-package needs an Examples model and a Validation model. The validation must
  compare the simulation against an independent analytical solution or analytical limit, and
  plot both on the same axes.
- Check the physics independently (analytical limit, energy balance) before trusting a result.

## Working rules
- `make check` must pass before every commit. Never claim a model works without running it.
- Work on a branch named `post/NN-name`. Never commit to `main`.
- Do not push, open pull requests or merge unless asked.
- Commit messages: conventional style, e.g. `feat(coffee): add slosh model`.
- Ask before installing dependencies, changing configuration or deleting files.
- Never add secrets, tokens, employer material or personal data to the repo.
- Write in English.
