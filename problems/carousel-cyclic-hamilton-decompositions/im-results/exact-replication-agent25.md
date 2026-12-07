# Exact residual-row replication — Agent 25, 2026-12-07

The residual-copy allocation in the ordinary odd-prime lifting proof and balanced repeated-3 lifting proof now has an unbounded kernel-checked interface to the original CarouselStarter33.Starter predicate. It preserves actual input differences, even repeated residues, and produces ordered valid starter lists.

- [CarouselMatch25.lean](../sims/CarouselMatch25.lean), blob 6733177901dc3cca8f1d8da74fb968b71fb8c804: sharp odd-modulus matching (two adjustable row caps R,S, t >= R+S and t >= 2S), exact list matching with forbidden equality.
- [CarouselRows25.lean](../sims/CarouselRows25.lean), blob d9a0e899eda55e165b5e04d2fb3c3f65d3a17a60: perm_lift_map lifts a residue-list permutation to actual objects without injectivity; fixed_row_matching, many_row_matching keep fixed rows ordered, permute actual entries in two remaining rows, and give nonzero column sums; binary_many, binary_actual handle an odd number of balanced binary rows modulo 3 (including odd lengths and arbitrary first-column offset). transpose_flatten and permuted_transpose establish exact multiset coverage by columns.
- [CarouselReplication25.lean](../sims/CarouselReplication25.lean), blob 6c24d62ac66d35f51e0eace822d95dd8b3294c86: AlignedRows, scaled_starter, columns_starters, replicate_two_rows, replicate_three. Starting with an actual starter at m, unit scale c, aligned distinct half-interval lifts and explicit residual-row hypotheses, construct exactly t ordered valid starters at m*r^f, all allocated input differences covered once. Coprimality with r^f, exact gcd and distinct proper prefix residues proved in the original predicate by importing [CarouselStarter33.lean](../sims/CarouselStarter33.lean), exact blob 67c9ef83797e37fabdb8fc99990c5e62d72ac00f.

## Replay
Lean 4.36.0-rc2 (b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a), no Mathlib. From sims/:
```sh
LEAN_PATH=. lean -o CarouselStarter33.olean CarouselStarter33.lean
LEAN_PATH=. lean -o CarouselMatch25.olean CarouselMatch25.lean
LEAN_PATH=. lean -o CarouselRows25.olean CarouselRows25.lean
LEAN_PATH=. lean CarouselReplication25.lean
```
All four exact files compiled locally, 36 new printed axiom reports across three A25 modules, only standard propext, Classical.choice, Quot.sound. No sorry or native_decide.

Residual replication is fully formal conditional on aligned row supply, distinctness, range, and explicit count/balance hypotheses. The geometric and arithmetic proofs that the allocations exist, and construction of new quotient starters in the various base and lift cases, remain analytic. This advances the twice mathematically reviewed candidate without changing the source/priority HOLD or verified-original count.
