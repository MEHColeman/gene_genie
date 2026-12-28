# Business environment

The drivers are why the goals exist. Each goal in `docs/backlog/goals.md` names one. [fact: docs/backlog/goals.md]

## Motivations

- **DRV-1** — A developer wants good values without writing a genetic algorithm or learning how one works. [fact: docs/system/features/optimisation/stories.md UC-S-1]
- **DRV-2** — Problems differ, so one fixed algorithm does not suit them all, and a developer wants to try other parts. [fact: docs/system/features/components/stories.md UC-3]
- **DRV-3** — A developer who installs the published gem gets an older library with a different interface from the one described here. [fact: README.md, "Installation"]

## Factors outside the project

- **DRV-4** — Ruby releases a new version each year and stops supporting old ones, so the versions that are tested must move too. [judgement]
- **DRV-5** — Other Ruby gems do the same job. The project's review found that most of them are no longer worked on, and that evolvable is. [fact: docs/record/2026-07-06-review.md, "7. Roadmap — the plan"]
- **DRV-6** — The linter used in the checks is always the newest release, so a new rule can fail a change that is not at fault. [fact: https://github.com/MEHColeman/gene_genie/issues/2]
- **DRV-7** — Publishing a version needs an account on rubygems.org with a second sign-in step. [fact: gene_genie.gemspec]

## Rules that bind it

- A change that a user can notice is written in the changelog. [fact: CHANGELOG.md]
- The library loads no other gem at run time. [fact: docs/system/qualities.md REQ-N-2]
