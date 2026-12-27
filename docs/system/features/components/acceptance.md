# Components — acceptance

No feature file checks these entries. `just check` runs the RSpec files named.

## AC-4 — Parts, elitism, pool size and old names (REQ-F-8, REQ-F-9, REQ-F-10, REQ-F-11)

- The files under `spec/gene_genie/selector/`, `spec/gene_genie/combiner/` and `spec/gene_genie/mutator/` check each part.
- `spec/gene_genie/genie_spec.rb` passes parts, size and elitism through.
- `spec/gene_genie/gene_pool_spec.rb` checks that the best gene is carried over.
- `spec/gene_genie/template_evaluator_spec.rb` checks the pool size.
- `spec/gene_genie_spec.rb` checks the old names.
