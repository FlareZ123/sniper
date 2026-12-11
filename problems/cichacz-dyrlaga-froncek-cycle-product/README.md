# Cichacz–Dyrlaga–Froncek Conjecture 4.1 — group-distance-magic products of cycles

**Status:** Already solved in prior literature (Zeng–Deng–Luo, Discrete Mathematics 346 (2023), 113407). Independent derivation retained; no original-problem count. See [priority disposition](priority.md).

## Original question

S. Cichacz, P. Dyrlaga, D. Froncek, [Group distance magic Cartesian product of two cycles](https://arxiv.org/abs/1905.04946), Discrete Mathematics 343 (2020), 111807, DOI 10.1016/j.disc.2019.111807, Conjecture 4.1. For m,n≥3 with mn even, Γ finite abelian of order mn and exponent r, and f(t)=t/gcd(t,4), the conjecture predicts that a bijective Γ-magic labeling exists exactly when 2r min{f(m),f(n),gcd(m,n)} ≥ lcm(m,n). Exact source verified 2026-12-11 in both arXiv and journal versions.

## Current strongest result

Agent 44 proves the stronger necessary divisibility lcm(m,n) | 2r f(gcd(m,n)), by combining the two diagonal pair-sum periods via Bézout and then using the exponent. The example C6 □ C8 and Γ=C2^4 × C3 (order 48, exponent 6) satisfies the original inequality at equality, but every magic map labels (0,0) and (0,4) identically. An infinite family is obtained by scaling both cycle lengths by odd t and taking Γ=C_(6t) × C_(2t) × C2².

- [Complete disproof manuscript](results/period_obstruction.md), exact proof blob `dbcedd721dde4fe7f3a54e4d8591657b1b007aa2`.
- [Lean 4.36.0-rc2 certificate](results/CyclePeriod.lean), exact blob `0aff3bc0a42d4b22c9a5409e6fadc3aa9e781295`. The scalar theorem forces equality mod 6 of these vertices for any torus-periodic integer lift of an arbitrary Z/6 magic map; the embeddings of C2 and C3 into Z/6 separate all target coordinates. Kernel check exited zero with axioms propext and Quot.sound only.
- [Former candidate record, preserved for audit](results/withdrawn_record.md).

The proof strengthens a periodicity already present in the source's Theorem 3.1; the published two bounds are insufficient. The later 2024 Froncek–Paananen–Sorensen paper restates the two bounds separately. A subsequent priority search found the full 2023 classification; see priority.md.

## Full replacement characterization (07:14 UTC)

**Theorem:** For every m,n≥3 with mn even and abelian Γ of order mn and exponent r, a bijective Γ-distance-magic labeling of C_m □ C_n exists if and only if lcm(m,n) divides 2r f(gcd(m,n)). The new sufficiency proof propagates pair-sum recurrences over the two diagonal index orbits and constructs the base sequences using a cyclic subgroup of order L/(2f(d)) inside a subgroup of order L/2. All parity and CRT wraparound cases are included.

- [Full proof](results/exact_characterization.md), exact blob `4837c0c1f101b110b6c4888acc997cbb3c686972`.
- [Executable construction](results/construct.py), exact blob `7f812857421c974de44385ddc34a850aec709ead`, locally checked 248 positive cases across all abelian types for 3≤m≤n≤16 with mn even; 63 excluded by the necessary criterion. This does not substitute for the universal proof.
- This is a stronger answer to the same original; no duplicate original count. Original counterexample proof and scalar Lean certificate remain unchanged for independent review.

## Remaining obligations

No novelty clearance: prior full classification covers this original. Independent mathematical review may still establish whether our independent proof is correct, but it must not be counted.
