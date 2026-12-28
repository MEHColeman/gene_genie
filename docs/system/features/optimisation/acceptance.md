# Optimisation — acceptance

No feature file checks these entries. `just check` runs the RSpec files named.

## AC-3 — A seed repeats a run (REQ-N-1)

- `spec/gene_genie/genie_spec.rb` runs twice with a seed, with the library's parts and with the caller's seeded parts.

## AC-2 — Running, stopping and results (REQ-F-4, REQ-F-5, REQ-F-6, REQ-F-7)

- `spec/gene_genie/genie_spec.rb` checks `Result`, each stopping condition through `run`, the default limits, `optimise` and listeners.
- `spec/gene_genie/termination_spec.rb` checks each stopping condition and `|`.

## AC-1 — Template, fitness and direction (REQ-F-1, REQ-F-2, REQ-F-3)

- `spec/gene_genie/genie_spec.rb` checks hash templates, block fitness, rejected arguments and minimising, with the history in the caller's scale.
- `spec/gene_genie/fitness_adapter_spec.rb` checks the kinds of fitness function and the direction.
