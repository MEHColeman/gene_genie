# gene_genie — seed

A Ruby gem that optimises a set of values with a genetic algorithm. The caller
gives a template of the values and a fitness function that scores them.

**Stack:** Ruby 3.1 or later, a gem with no runtime dependencies.

The repository is public.

## Directory map

| Path | Holds |
|---|---|
| `lib/gene_genie.rb` | The single require that loads the whole library |
| `lib/gene_genie/` | The library. `genie.rb` is the simple interface, `gene_pool.rb` the engine |
| `spec/` | RSpec tests |
| `examples/` | Demonstration scripts |
| `features/` | The acceptance features that `just features` runs |
| `containers/check/` | The image the check runs in |
| `.github/workflows/ci.yml` | GitHub CI: tests on Ruby 3.1 to 3.4, and lint |
| `docs/system/` | How the project is now |
| `docs/backlog/goals.md` | What the project is for |
| `docs/record/` | The journal, and the review and roadmap of the 0.1.1 code |

## Commands

| Command | Does |
|---|---|
| `bundle install` | Installs the development gems |
| `bundle exec rspec` | The tests |
| `bundle exec rubocop` | The linter |
| `just check` | Tests, linter and features. It needs `rspec`, `rubocop` and `cucumber` on the path, as in the check image |

## Where each document is

- `docs/system/features/` — one folder for each feature.
- `docs/system/context.md` — who it is for, and what limits it.
- `docs/system/architecture.md` — the parts, and how they fit together.
- `docs/system/actors.md` and `docs/system/qualities.md`.
- `docs/system/business/` — why it exists, for whom, its scope and strategy.
- `docs/system/runbook.md` — install, publish, take back and restore.
- `docs/record/test-results.md` — the test that covers each acceptance entry.
- `CHANGELOG.md` — what changed, by version.

## Conventions

- `.project-type` names the kind of project, and so which documents it owes.
- `.task-backend` says that the tasks are issues on GitHub.
- `.check-service` turns on the check of each pushed commit.

## Identifiers

| Prefix | Defined in | Covers |
|---|---|---|
| `GOAL` | `docs/backlog/goals.md` | goals |
| `REQ-F`, `REQ-U`, `REQ-N` | the `requirements.md` of a feature, and `docs/system/qualities.md` | functional, UI and non-functional requirements |
| `UC`, `UC-S` | the `stories.md` of a feature | use cases and user stories |
| `AC` | the `acceptance.md` of a feature | acceptance entries |
| `DES` | the `design.md` of a feature | design decisions |
| `DRV` | `docs/system/business/environment.md` | drivers, the reasons for the goals |
| `STK` | `docs/system/business/stakeholders.md` | stakeholders |
| `SCOPE` | `docs/system/business/scope.md` | what is in scope and what is out |
| `STRAT` | `docs/system/business/strategy.md` | how each goal is reached |
