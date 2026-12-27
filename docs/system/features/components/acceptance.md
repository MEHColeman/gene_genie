# Components — acceptance

No feature file checks these entries. `just check` runs the RSpec files named.

## AC-4 — Parts, elitism, pool size and old names (REQ-F-8, REQ-F-9, REQ-F-10, REQ-F-11)

- The files under `spec/gene_genie/selector/`, `spec/gene_genie/combiner/` and `spec/gene_genie/mutator/` check each part, and that the weighted average combiner refuses choices that are not numbers.
- `spec/gene_genie/genie_spec.rb` checks that `Genie.new` breeds with a given selector, combiner and mutator, that elitism carries that many genes, one by default and all of them at or above the pool size, and the pool size taken from the template.
- `spec/gene_genie/gene_pool_spec.rb` checks that the best gene is carried over, and that `GenePool.new` uses 10.
- `spec/gene_genie/template_evaluator_spec.rb` checks the pool size calculation.
- `spec/gene_genie_spec.rb` checks the old names and that each is marked deprecated.
