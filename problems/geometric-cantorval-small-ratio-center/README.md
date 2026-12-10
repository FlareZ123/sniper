# Exact small-ratio center — Jastrzębski–Marchwicki Problem 10.2

**Status:** Awaiting independent mathematical and source/priority verification. Complete candidate, not an internally verified solution.

**Original:** P. Jastrzębski and J. Marchwicki, *Center of distances of geometric Cantorvals*, arXiv:2612.09143v1 (2026-12-05), Problem 10.2. [Source](https://arxiv.org/abs/2612.09143v1) · [Problem text](https://borowiecki.dev/pdf/2612.09143#page=30).

## Result

For every 0<q≤q₀=(2−√2)/2, put h=q², p=q−h, c=1/2−q, and M_q equal to the unique compact fixed set of the union of [2q,1−q], hM_q, 2q−hM_q, and 1−q+hM_q. The center consists of 0 and h^k times the following fundamental distances:
- q−qⁿ (n≥2) if w_n=(4q−1−2qⁿ)/h≤0 or w_n∈M_q;
- the interval [q,c] when q≤c;
- c+hw/2 for w∈M_q and c+hw/2≥q.

This is a full classification of the requested q∈(q₃,0.276), not only the proposed family below q. It uses precisely the map of source Theorem 8.4. The proof reduces the below-q restriction to a maximal-gap prefix-reflection lemma, treats the central window for arbitrary distances, and excludes the large band from the midpoint restriction.

**Proof:** [Small-ratio classification](im-results/classification-agent43.md), exact blob `c3208098dd2ca90bf621862958140701c5d4b748`.
**Checks:** [Eleven Lean rational arithmetic lemmas](sims/CantorvalSmallRatio43.lean), exact blob `3bb1b611f5b419661a64379c7424d87fe6b0e381`, Lean 4.36.0-rc2 with --error=hasSorry, standard axioms only. Real-set reasoning is not fully formalized. Two independent mathematical reviews and source/priority review requested.
**Record:** [Complete candidate](../../results/records/geometric-cantorval-small-ratio-center.md).

Companions: [Problem 10.1](../geometric-cantorval-trivial-center-near-half/README.md), [Problem 10.3](../geometric-cantorval-infinite-itinerary-dimension/README.md).
