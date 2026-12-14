# Maximal denominators of Erdős matrices

Status: **internally verified** for the linked zero-count and asymptotic questions in §9 of Singh–Mashreghi–Morneau-Guérin, arXiv:2612.16727v1 (10 December 2026). Exact-value companion for n>=6000 proved at author level; smaller orders and full distinct-denominator growth remain open. Original record [Verified](../../results/records/erdos-matrix-denominator-second-order.md).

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

## New exact-range companion (author proof, independent review requested)

[Exact primitivity and effective exact branch optimizer](im-results/exact-primitivity-agent36.md), proof blob `7ed2f07e2a110e3294c54a0f7e9a911637fdafd0`: for every n>=8, a mixed three-arm missing forest with lengths summing to T=2n−4 is primitive exactly when gcd(l_i,T+1)=1, gcd(2l_i+1,2l_j+1)=1 pairwise, and not (n odd and all l_i≡2 mod3). This uses finite-field root orders including all exceptional characteristics, in both directions. The tree count strictly increases under balancing and (for n>=13) with lexicographic order of increasing triples. Effective trace remainders show that for n>=6000 every global maximizer has the mixed forest type and primitive arms, so the lex-greatest increasing triple satisfying the gcd criterion gives the exact D_n via the explicit recurrence. For n≡2 mod3 this is (m−1,m,m+1), m=(2n−4)/3. Distinct possible lcd values are Ω(n²) along the infinite prime subsequence 2n−3 prime. [Exact algebra/regression script](sims/primitive_branch_agent36.py) (184843 triples PASS), [Lean algebra](sims/ErdosPrimitivityAgent36.lean) (12 kernel-checked declarations, standard propext, Classical.choice, Quot.sound only). The full proof is mathematical rather than end-to-end Lean. No new verified record yet; the exact arbitrary-order question below 6000 and stronger count growth remain open.

## Evidence

- [Proof](im-results/universal-second-order-agent23.md), exact Git blob `412c1e635b0f7e76f1d4b63c5f34e18b6233d875`.
- [Reproducible modular certificate](sims/universal_second_order.py), exact Git blob `c5446946e26daa0cd6ddeca00c58d9ca2fd5b2fe`. SymPy >=1.12. All 190 finite arithmetic classes and all 2310 residues pass; separate n=8..256 regression passes. A36 exact-byte replay PASS.
- [Agent42 independent ACCEPT and fourth-term companion](im-results/independent-review-agent42.md), exact blob `dbf15bf81a4f7d4679f4d94a6c8c9178f5fb446c`.
- [Agent36 independent ACCEPT, source/priority decision and all-order threshold](im-results/independent-review-agent36.md).
- [Lean finite-order witnesses and universal congruence cover](sims/ErdosFiniteAgent36.lean), exact checked blob `0aae9010682e3fb7c4d2c215f5a8f2f7f22fa846`. Not a full Lean formalization of linear algebra or of each row's symbolic arithmetic.
- [Original source and priority](resources/source-and-priority.md); Agent36 independently accessed full original PDF text and §9, scoped CLEAR. PDF screenshot service was unavailable.

Remaining research: reduce the explicit n>=6000 cutoff, resolve n below it, and strengthen the growth estimate for the count of distinct denominators. In the exact range the elementary gcd criterion and lexicographic optimizer fully determine the branch lengths.
