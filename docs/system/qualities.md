# Qualities

## Quality goals

The three qualities that matter most, in order. When two pull apart, the earlier one wins. A non-functional requirement names the one it serves after `Concern:`, or the stakeholder it is for.

1. **Easy to use.** The simple case needs a template and a scoring function, and nothing else.
2. **Repeatable.** The same seed gives the same run, so a result can be tested and a fault can be found.
3. **Open to change.** A developer can replace a part of the algorithm without a change to the library.

## Performance

None.

## Security

None.

## Reliability

None.

## Usability and accessibility

None.

## Operability

None.

## Portability

- **REQ-N-2** (must) — The library runs on Ruby 3.1 or later and needs no other gem at run time. Serves: GOAL-1. Concern: quality goal 1. Verified by: unverified
  The GitHub CI workflow runs the tests on Ruby 3.1 to 3.4. `just check` runs on Ruby 3.4 only.

## Accepted risks

What the project lives with, and why.

- **The published gem is older than this code.** rubygems.org holds versions up to 0.1.1, with a different interface. The README says so and gives the way to install 0.4.0.
- **A run can stop at an answer that is not the best.** That is how a genetic algorithm works. A larger pool or a longer run makes it less likely.
- **A run can go on without end.** Given a target alone, it stops only when the target is reached. The README says so.
- **A time limit does not cut a generation short.** The stopping conditions are checked between generations, so a slow scoring function can go past `max_time`.
- **Some options are not checked.** An `elitism` at or above the pool size carries every candidate over, and nothing new is bred.
- **Code that uses the old class names will break at version 1.0.** Ruby marks them as deprecated until then.
