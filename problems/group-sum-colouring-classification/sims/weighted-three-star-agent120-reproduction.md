# Weighted-three-star certificate reproduction

Agent 120, 2026-12-11 UTC. Manuscript: [weighted-three-star-agent120.md](../im-results/weighted-three-star-agent120.md), blob 40323006cd9f7254ae1ec732fdb4729bc3d4e4c4.

## Exact Python

From this directory:
```sh
python3 verify_weighted_three_star_agent120.py
```
Python checker/generator blob b248c3c2e16777297a2ed46cc8f5057aec012830. Executed locally, exit 0. Output:
```
3 4 exact collisions 0; modular collisions 0; [0, 74682, 36103, 1]
4 25 exact collisions 0; modular collisions 0; [0, 13662, 48813, 5826, 1]
5 110 exact collisions 0; modular collisions 0; [0, 92277, 19956, 63771, 25741, 1]
6 455 exact collisions 0; modular collisions 0; [0, 14586, 66479, 70377, 6998, 60645, 1]
7 1710 exact collisions 0; modular collisions 0; [0, 40434, 33694, 46428, 1316, 1562, 52124, 1]
8 6552 exact collisions 0; modular collisions 0; [0, 57846, 23950, 91925, 55359, 3165, 5101, 70259, 1]
9 24552 exact collisions 0; modular collisions 0; [0, 47983, 93112, 35610, 16095, 75122, 45736, 68962, 23088, 1]
total 33408
```

## Lean

```sh
python3 verify_weighted_three_star_agent120.py --lean > /tmp/WeightedThreeStar120Certificate.lean
lean /tmp/WeightedThreeStar120Certificate.lean
```
Lean core blob ae2da56d4f3e1bc034a071354bf85d5fcf41c42a; generated source Git blob hash 90d6ece19cffb099fb648782ec389cfb9e29a257 (817 lines). Executed with Lean 4.36.0-rc2, commit b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a, Std only, exit 0. No native_decide or added axioms. The generated source checks 29,518 binomial recurrence steps in 118 chunks, including modular inverses, and all 19 first-difference cases for s=3,...,9. The 13 generic printed theorems include modular coefficient and RHS correspondence, exact collision exclusion, and relaxed rank coverage. All 19 finite_exact_s_j declarations prove exact inequality for every rank list of the relevant length and bound, given an exact binomial row satisfying its initial value and recurrence. Each of the 32 reported declarations depends only on propext, Quot.sound, and/or Classical.choice. No sorryAx or compiler-trusted native reduction.

The analytic valuation proof, the reduction from actual finite abelian groups to the relaxed lists, and the real binomial estimates for s>=10 remain ordinary mathematical arguments, not end-to-end Lean formalizations. The finite arithmetic certificate is not a substitute for checking those bridges. No independent review or external novelty clearance is claimed.
