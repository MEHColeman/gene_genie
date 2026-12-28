# Optimisation — stories

## Use cases

**UC-1 — Find good values.** Actor: Developer. Goal: values that score well. Main flow: 1. the developer, on Ruby 3.1 or later with no other gem, writes a template and a fitness function; 2. creates a `Genie`; 3. calls `run` or `optimise`; 4. reads `best` and `best_fitness`. Variations: the developer minimises, or gives stopping conditions; a wrong argument raises `ArgumentError`. Serves: REQ-F-1, REQ-F-2, REQ-F-3, REQ-F-4, REQ-F-5, REQ-F-6, REQ-N-2.

**UC-2 — Watch and repeat a run.** Actor: Developer. Goal: see progress and get the same run again. Main flow: 1. the developer creates a `Genie` with a seed; 2. registers a listener; 3. runs it. Variations: without a seed each run differs. Serves: REQ-F-7, REQ-N-1.

## User stories

- **UC-S-1** (serves REQ-F-1, REQ-F-2, REQ-F-3, REQ-N-2; from UC-1) — As a developer, I want to describe values and a score, so that I need not write a genetic algorithm.
- **UC-S-2** (serves REQ-F-4, REQ-F-5, REQ-F-6; from UC-1) — As a developer, I want to say when a run stops and what it did, so that I can control its cost.
- **UC-S-3** (serves REQ-F-7, REQ-N-1; from UC-2) — As a developer, I want to watch and repeat a run, so that I can test and debug it.
