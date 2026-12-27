# gene_genie — architecture

The project is one Ruby library. It has no program, service or stored data of
its own. It runs inside the caller's Ruby process.

## Context

```mermaid
C4Context
    title gene_genie — who uses it
    Person(developer, "Developer", "Writes a program that optimises values")
    System(gem, "gene_genie", "Genetic algorithm library")
    System_Ext(rubygems, "rubygems.org", "Holds published versions up to 0.1.1")
    System_Ext(github, "GitHub", "Holds the code and issues, and runs CI")
    Rel(developer, gem, "Calls from Ruby")
    Rel(developer, rubygems, "Installs a published version from")
    Rel(gem, github, "Is kept in")
```

## Containers

```mermaid
C4Container
    title gene_genie — its parts
    Person(developer, "Developer")
    System_Boundary(gem, "gene_genie") {
        Container(library, "Library", "Ruby", "Optimises values inside the caller's process")
    }
    Rel(developer, library, "Requires and calls")
```

## Components of the library

```mermaid
C4Component
    title gene_genie — the library
    Container_Boundary(library, "Library") {
        Component(genie, "Genie", "Ruby class", "Simple interface and stopping")
        Component(pool, "GenePool", "Ruby class", "Holds and evolves the population")
        Component(parts, "Selectors, combiners, mutators", "Ruby classes", "Replaceable steps of one generation")
        Component(adapter, "FitnessAdapter", "Ruby class", "Calls the fitness function")
    }
    Rel(genie, pool, "Evolves")
    Rel(genie, adapter, "Builds")
    Rel(pool, parts, "Calls")
    Rel(pool, adapter, "Scores genes with")
```

## Component map

| File under `lib/gene_genie/` | Holds |
|---|---|
| `genie.rb` | `Genie`: builds the pool, runs it until a stopping condition is met, reports |
| `gene_pool.rb` | `GenePool`: the population, elitism, the best gene seen, listeners |
| `gene.rb` | `Gene`: one candidate and its remembered fitness |
| `gene_factory.rb` | `GeneFactory`: random genes from a template |
| `template_evaluator.rb` | `TemplateEvaluator`: counts combinations, suggests a pool size, checks values |
| `fitness_adapter.rb` | `FitnessAdapter`: objects or callables, maximise or minimise, evaluation count |
| `termination.rb` | The stopping conditions |
| `result.rb` | `Result`: what a run returns |
| `selector/`, `combiner/`, `mutator/` | Choosing parents, combining them, changing the child |
| `listener/logging_listener.rb` | Writes pool figures to a logger after each generation |

## Deployment view

The gem has no server and no service.

| Part | Where it is | What puts it there |
|---|---|---|
| The library | Inside the caller's own Ruby process | `require 'gene_genie'` |
| The code of version 0.4.0 | GitHub, on the branch `master` | A merge |
| Published versions, up to 0.1.1 | rubygems.org | The owner, by hand |
| Tests on Ruby 3.1 to 3.4, and lint | GitHub Actions | A pull request, or a push to `master` |
| `just check` | A container made from `containers/check/Containerfile` | A pushed commit |

`docs/system/runbook.md` gives the steps to publish a version and to take one back.

## Data flow

1. `Genie` wraps the fitness function in a `FitnessAdapter` and builds a `GenePool`.
2. `GeneFactory` makes the first population from the template.
3. For each generation, the pool keeps the best genes. For each other place, a
   selector picks two parents, a combiner makes a child and a mutator changes it.
4. The pool calls its listeners. The stopping condition is checked before the
   next generation.

## Layering rules

- `GenePool` always maximises. `FitnessAdapter` negates scores to minimise.
- Inside the pool a template is an array of hashes. `Genie` wraps a single hash
  and unwraps it in what it returns.
- Every random part takes a `Random` instance. The seed reaches the parts the
  library builds. A part the caller builds needs its own seeded `Random`.
