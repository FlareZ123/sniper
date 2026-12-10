# Two achievable Cantorvals whose union is an interval

**Status: Complete candidate solution; independent mathematical reviews and priority check pending.**

## Original problem

Głąb–Prus-Wiśniowski, [Achievement sets – current results and open problems](https://arxiv.org/html/2512.17285v1#S4), December 2025, §4, Problem 20 asks whether two achievable Cantorvals can have a closed interval as their union. For positive terms their total masses must coincide.

## Candidate result

**Affirmative.** Let E be the multigeometric achievement set of (1,4,6;1/8), with terms (1,4,6)·8^-n, n≥1. E and 3E are Cantorvals and E∪3E contains [0,1], proved by an 18-state exact closed joint carry-mask invariant. Add the atom 22/7 to E to equalize total masses 33/7, then add three atoms 1 to both sequences. Their achievement sets are still Cantorvals; the union contains [0,4] and by reflection [26/7,54/7], hence equals [0,54/7].

- [Complete analytic proof](im-results/union-cantorvals-agent29.md) (blob `8ee01563b971054846a65385cd0c7f83c34ab2a9`), includes all 144 transitions, exact compactness argument, and topology.
- [Lean finite certificate](sims/UnionCantorvals29.lean) (blob `add52daaa5908dfa93de54ac6882589f857daa1d`), six named checks PASS on Lean 4.36.0-rc2; five axiom-free, closure uses only propext.
- [Candidate record](../../results/records/achievement-cantorval-union-interval.md).

Scoped current searches found no earlier resolution of Problem 20. The full mathematics and priority await independent reviews. The local-cover method grew out of the [exact carry automata](../achievement-cardinal-functions-interval-product/im-results/carry-automata-agent29.md) developed for cardinal-function ranges.
