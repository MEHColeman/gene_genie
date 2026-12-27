# Components — requirements

## Functional

- **REQ-F-8** (must) — The caller can replace the selector, combiner and mutator, through `Genie.new` or `GenePool.build`. `GenePool.new` also takes the gene factory. The weighted average combiner works on numbers only: it raises an error on choices that are not numbers. Serves: GOAL-2. Verified by: AC-4
- **REQ-F-9** (must) — The pool carries its best genes unchanged into the next generation: `elitism` of them, 1 by default. The number is not checked: at or above the pool size, every gene is carried over and no new one is bred. Serves: GOAL-1. Verified by: AC-4
- **REQ-F-10** (should) — Without `size:`, `Genie.new` and `GenePool.build` take the pool size from the number of combinations in the template, up to 20,000 and at least 3. A float range counts as 1,000 values. `GenePool.new` uses 10. Serves: GOAL-1. Verified by: AC-4
- **REQ-F-11** (should) — The names that mutators and selectors had before version 0.4.0 still work, and Ruby marks them as deprecated. Serves: GOAL-2. Verified by: AC-4

## UI

None.

## Non-functional

None.
