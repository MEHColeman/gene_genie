# Optimisation — requirements

## Functional

- **REQ-F-1** (must) — `Genie.new` takes a template, a hash or an array of hashes. Each value is an integer range, a float range or an array of choices. It takes one fitness function: an object with `fitness`, a callable or a block. With none, or with two, it raises `ArgumentError`. Serves: GOAL-1. Verified by: AC-1
- **REQ-F-2** (must) — A run maximises the fitness, or minimises it with `direction: :minimise`. `best_fitness`, the target and the history are in the caller's own scale. Serves: GOAL-1. Verified by: AC-1
- **REQ-F-3** (must) — `best` has the same shape as the template: a hash for a hash, an array for an array. Serves: GOAL-1. Verified by: AC-1
- **REQ-F-4** (must) — `run` returns a `Result` with the best values, best fitness, generations, evaluations, elapsed seconds and a history of best and average fitness for each generation. Serves: GOAL-1. Verified by: AC-2
- **REQ-F-5** (must) — `run` stops when any given condition is met: `max_generations`, `target_fitness`, `patience`, `max_time` or a custom `termination`. With none given, it stops after 15 generations without improvement, or after 100. Given conditions replace both of those, so a target that is never reached, given alone, runs without end. Serves: GOAL-1. Verified by: AC-2
- **REQ-F-6** (must) — `optimise` runs and returns true when the best fitness improved. A positive number of generations is used as `max_generations`. Serves: GOAL-1. Verified by: AC-2
- **REQ-F-7** (should) — A registered listener is called after each generation with the `GenePool`. The pool's fitness values are negated when the run minimises. Serves: GOAL-1. Verified by: AC-2

## UI

None.

## Non-functional

- **REQ-N-1** (must) — Two runs with the same seed, template and fitness function give the same result when the library builds the selector, combiner and mutator. A part the caller builds takes no seed from `Genie`: it needs its own seeded `random:`. A stop on `max_time` depends on the clock, so it is outside this. Serves: GOAL-1. Concern: quality goal 2. Verified by: AC-3
