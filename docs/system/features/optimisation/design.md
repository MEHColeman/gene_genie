# Optimisation — design

## Decisions

- **DES-1 — The engine only maximises.** `FitnessAdapter` negates scores to minimise, and negates them back for the caller. The alternative was a direction test in the pool and in each selector. Serves: REQ-F-2.
- **DES-2 — Stopping conditions are objects that answer `call(pool)`.** They combine with `|`, and a lambda works too. A fixed improvement threshold was rejected: it stopped after one flat generation. Serves: REQ-F-5.
- **DES-3 — One seeded `Random` is passed to every random part the library builds.** A part the caller builds keeps the `Random` the caller gave it. The global random number generator was rejected, because a run could not be repeated. Serves: REQ-N-1.

## Superseded decisions

None.
