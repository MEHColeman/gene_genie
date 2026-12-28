# Goals and strategy

The goals are in `docs/backlog/goals.md`, and each names its driver. This page says how the project means to reach them. [fact: docs/backlog/goals.md]

## Which goals come first

GOAL-1 comes first, then GOAL-2. When a new option would make the simple case harder, the simple case wins. [judgement]

GOAL-3 needs both, because version 1.0 fixes the interface. [judgement]

## How

- **STRAT-1** — Give every part a sensible default, so that a template and a scoring function are enough. Serves: GOAL-1. [fact: README.md, "Advanced Use"]
- **STRAT-2** — Pass one seeded random source to every part that uses chance, so that a run can be repeated. Serves: GOAL-1. [fact: docs/system/features/optimisation/design.md DES-3]
- **STRAT-3** — Make each step an object that answers `call`, so that a developer can write one without a base class. Serves: GOAL-2. [fact: docs/system/features/components/design.md DES-4]
- **STRAT-4** — Keep old names working until version 1.0, and mark them as deprecated. Serves: GOAL-3. [fact: CHANGELOG.md]
- **STRAT-5** — Follow the order of the roadmap, in which each step gives something that can be released. Serves: GOAL-3. [fact: docs/record/2026-07-06-review.md, "7. Roadmap — the plan"]

## What is given up

- Speed on large problems. The scoring function runs for one candidate at a time, in one process. [judgement]
- Support for older versions of Ruby. [fact: CHANGELOG.md]

## Known gaps

- Version 0.4.0 is not on rubygems.org, which holds versions up to 0.1.1. A developer who follows the usual install command gets the older interface. [fact: README.md, "Installation"]
- Versions 0.3.0 and 0.4.0 have no tag on GitHub, so a developer cannot ask for either by its name. [fact: https://github.com/MEHColeman/gene_genie/tags]
