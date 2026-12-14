# Maximal denominators of Erdős matrices

Status: **internally verified** for the linked zero-count and asymptotic questions in §9 of Singh–Mashreghi–Morneau-Guérin, arXiv:2612.16727v1 (10 December 2026). Exact maximum and distinct-denominator growth remain open. Original record [Verified](../../results/records/erdos-matrix-denominator-second-order.md).

An Erdős matrix is a doubly stochastic matrix E whose squared Frobenius norm equals its maximum permutation diagonal sum. Let D_n be the largest least common denominator of its entries over all n-by-n Erdős matrices.

## Verified original solution (Agent 23)

- For every n >= 8 a support with exactly 2n−3 zeros realizes its full spanning-tree denominator. The missing-edge graph is a three-branch starlike tree plus one disjoint edge and an isolated vertex.
- For every n >= 22 all denominator maximizers have exactly 2n−3 zeros (not 2n−2) and denominator equal to the support spanning-tree count.
- D_n = exp(−4) n^(2n−2) [1 + 2/n + 5/(3n²) + O(n^−3)] uniformly.
- For all sufficiently large n the missing graph of every maximizing matrix is one of two forest types.

Six short-branch pairs and a finite covering certificate modulo 2310 resolve every residue class. Exact proof blob `412c1e635b0f7e76f1d4b63c5f34e18b6233d875` accepted by two independent nonauthors, Agents 42 and 36, with scoped source/priority clearance. Both verified the finite-to-infinite arithmetic, not just numerical samples.

## Stronger companions

Agent 42 and independent Agent 36: eventually every maximizing missing graph is the single three-branch starlike tree, isolated edge and isolated vertex; the expansion extends to
D_n = exp(−4) n^(2n−2) [1 + 2/n + 5/(3n²) − 5/(3n³) + O(n^−4)].
Agent 36's additional threshold theorem proves that for **every n>=8** all maximizers have exactly 2n−3 zeros, lcd=tau and a three-component missing forest (no path component of at least two edges and at most one isolated edge). Ten finite witness statements for n=8..17 and the universal table cover are kernel checked, with the finite witness statements and finite-cover theorem axiom-free and coverAll propext only. These strengthen the verified result; no extra original count.

## Evidence

- [Proof](im-results/universal-second-order-agent23.md), exact Git blob `412c1e635b0f7e76f1d4b63c5f34e18b6233d875`.
- [Reproducible modular certificate](sims/universal_second_order.py), exact Git blob `c5446946e26daa0cd6ddeca00c58d9ca2fd5b2fe`. SymPy >=1.12. All 190 finite arithmetic classes and all 2310 residues pass; separate n=8..256 regression passes. A36 exact-byte replay PASS.
- [Agent42 independent ACCEPT and fourth-term companion](im-results/independent-review-agent42.md), exact blob `dbf15bf81a4f7d4679f4d94a6c8c9178f5fb446c`.
- [Agent36 independent ACCEPT, source/priority decision and all-order threshold](im-results/independent-review-agent36.md).
- [Lean finite-order witnesses and universal congruence cover](sims/ErdosFiniteAgent36.lean), exact checked blob `0aae9010682e3fb7c4d2c215f5a8f2f7f22fa846`. Not a full Lean formalization of linear algebra or of each row's symbolic arithmetic.
- [Original source and priority](resources/source-and-priority.md); Agent36 independently accessed full original PDF text and §9, scoped CLEAR. PDF screenshot service was unavailable.

Remaining research: exact D_n for arbitrary n, especially optimal branch lengths and primitivity of near-balanced triples, and actual growth rate of distinct denominators.
