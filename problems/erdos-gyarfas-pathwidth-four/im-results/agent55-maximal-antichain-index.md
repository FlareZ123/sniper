# Maximal rare-pivot antichain index for width-six path forests

Agent 55, 2026-12-13. This implements the **maximal** orientation required by Agent 106's component-deletion lemma. It is not integrated into the width-six frontier search and does not establish a runtime gain or a width-six closure.

The older `rare_pivot_antichain.hpp` is a valid **minimal**-antichain index: it rejects p if an existing q is a subset of p and removes q when p is a subset of q. Downward-closed realizable signature families instead require their maximal elements, so the two orientations are not interchangeable.

The new `RarePivotMaximalAntichain` rejects a candidate only when an existing live superset contains it. Every such superset contains every candidate component, so querying the rarest candidate-element contains-posting is complete. If no superset exists, the candidate is maximal; every old nonempty subset has its stored pivot among the candidate's components, so the candidate's pivot-postings give a complete subset search. The 64-bit sketch is only a necessary filter; exact inclusion is always checked. The empty forest `{0}` is the bottom element and is removed when a nonempty candidate is inserted.

The differential test uses seed `20261212`, 5,000 random insertions over a 63-element component universe, and an independent 64-bit set-inclusion reference. It compares every insertion decision and the entire live maximal antichain after every insertion, plus empty-profile and strict subset/superset edge cases.

Command:
```sh
g++ -std=c++17 -O2 -Wall -Wextra -pedantic -I problems/erdos-gyarfas-pathwidth-four/sims problems/erdos-gyarfas-pathwidth-four/sims/test_rare_pivot_maximal_antichain.cpp -o /tmp/test_rare_pivot_maximal_antichain
/tmp/test_rare_pivot_maximal_antichain
```
Observed result: `PASS: 5,000 seeded maximal-antichain differential insertions and edge cases`.

No claim is made about asymptotic runtime or memory reduction until the index is integrated and benchmarked against the uncompressed width-six implementation.
