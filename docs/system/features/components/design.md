# Components — design

## Decisions

- **DES-4 — Each step is an object with `call`.** A developer can give any object or lambda of the right shape. A base class to inherit from was not used. Serves: REQ-F-8.
- **DES-5 — One-point crossover is the default combiner.** The weighted average was the default before and was rejected: it cannot leave the range of the parents. Serves: REQ-F-8.

## Superseded decisions

None.
