# Components — stories

## Use cases

**UC-3 — Change how the algorithm works.** Actor: Developer. Goal: suit the algorithm to a problem. Main flow: 1. the developer builds or writes a selector, combiner or mutator; 2. passes it to `Genie.new`; 3. runs as before. Variations: the developer sets the pool size or elitism, or uses `GenePool` directly; old class names still work. Serves: REQ-F-8, REQ-F-9, REQ-F-10, REQ-F-11.

## User stories

- **UC-S-4** (serves REQ-F-8, REQ-F-9, REQ-F-10, REQ-F-11; from UC-3) — As a developer, I want to replace parts of the algorithm, so that I can experiment with it.
