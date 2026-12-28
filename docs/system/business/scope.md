# Scope

What the gem does and does not do. The requirements are under `docs/system/features/`. [fact: docs/system/features/README.md]

## In

- **SCOPE-1** (in) — Finding values that give the highest or the lowest score, from whole numbers, decimal numbers and lists of choices. Serves: GOAL-1. [fact: docs/system/features/optimisation/requirements.md REQ-F-1]
- **SCOPE-2** (in) — Stopping conditions, a report of each run, and runs that a seed repeats. Serves: GOAL-1. [fact: docs/system/features/optimisation/requirements.md]
- **SCOPE-3** (in) — A choice of selectors, combiners and mutators, and a place for the developer's own. Serves: GOAL-2. [fact: docs/system/features/components/requirements.md REQ-F-8]
- **SCOPE-4** (in) — The work left before version 1.0: problems where the order of the values matters, a narrower selector interface, and documentation of each class. Not built yet. Serves: GOAL-3. [fact: docs/backlog/goals.md GOAL-3]

## Out

- **SCOPE-5** (out) — A promise to find the best answer. A genetic algorithm searches by chance, and can stop at a good answer that is not the best. [judgement]
- **SCOPE-6** (out) — A program, a service or stored data. The gem runs inside the caller's own program. [fact: docs/system/architecture.md]
- **SCOPE-7** (out) — Any version of Ruby before 3.1. [fact: gene_genie.gemspec]
- **SCOPE-8** (out) — Other ways to optimise, such as gradient methods. [judgement]
