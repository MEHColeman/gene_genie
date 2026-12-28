# Charter

## Purpose

gene_genie is a Ruby gem that finds good values for a set of variables with a genetic algorithm. The developer gives the possible values and a function that scores them. [fact: README.md, "Usage"]

## The problem

- Some problems have too many combinations of values to try them all. [judgement]
- A developer who wants a genetic algorithm would otherwise have to write one. [fact: docs/system/features/optimisation/stories.md UC-S-1]
- A run that depends on chance is hard to test, unless it can be repeated. [fact: README.md, "Reproducible runs"]

## Who it is for

- Ruby developers who use the gem in their own programs. [fact: docs/system/context.md]
- Developers who want to experiment with the parts of a genetic algorithm. [fact: docs/system/features/components/stories.md UC-S-4]

## Motivation

- The author wrote it to have fun. [fact: README.md]
- It should be easy and intuitive to use, and open to extension and experimentation. [fact: README.md]

## Constraints

- It runs on Ruby 3.1 or later and needs no other gem at run time. [fact: docs/system/qualities.md REQ-N-2]
- It has the MIT licence, and the repository is public. [fact: docs/system/context.md]
- From version 1.0 a change that breaks a caller needs a new major version, because the project follows Semantic Versioning. [fact: CHANGELOG.md]

## How success is measured

- A developer gets an answer from a template and a scoring function alone. [fact: docs/backlog/goals.md GOAL-1]
- Each step of a generation can be replaced with no change to the library. [fact: docs/backlog/goals.md GOAL-2]
- Version 1.0 is on rubygems.org. [fact: docs/backlog/goals.md GOAL-3]
- A problem with a known best answer is solved in a run of ordinary length. [judgement]
