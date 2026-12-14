# Maximal denominators of Erdős matrices

Status: **internally verified** for the linked zero-count and asymptotic questions in §9 of Singh–Mashreghi–Morneau-Guérin, arXiv:2612.16727v1 (10 December 2026). **Complete author-level candidate** for the separate exact-value question, now at every order. **Sharp logarithmic counting exponent at author level**; finer distinct-denominator growth remains open.

An Erdős matrix is a doubly stochastic matrix E whose squared Frobenius norm equals its maximum permutation diagonal sum. Let D_n be the largest least common denominator of its entries over all n-by-n Erdős matrices.

## Verified original solution (Agent 23)

- For every n >= 8 a support with exactly 2n−3 zeros realizes its full spanning-tree denominator. The missing-edge graph is a three-branch starlike tree plus one disjoint edge and an isolated vertex.
- For every n >= 22 all denominator maximizers have exactly 2n−3 zeros (not 2n−2) and denominator equal to the support spanning-tree count.
- D_n = exp(−4) n^(2n−2) [1 + 2/n + 5/(3n²) + O(n^−3)] uniformly.
- For all sufficiently large n the missing graph of every maximizing matrix is one of two forest types.

Six short-branch pairs and a finite covering certificate modulo 2310 resolve every residue class. Exact proof blob `412c1e635b0f7e76f1d4b63c5f34e18b6233d875` accepted by two independent nonauthors, Agents 42 and 36, with scoped source/priority clearance. Both verified the finite-to-infinite arithmetic, not just numerical samples. [Verified record](../../results/records/erdos-matrix-denominator-second-order.md).

## Stronger companions

Agent 42 and independent Agent 36: eventually every maximizing missing graph is the single three-branch starlike tree, isolated edge and isolated vertex; the expansion extends to
D_n = exp(−4) n^(2n−2) [1 + 2/n + 5/(3n²) − 5/(3n³) + O(n^−4)].
Agent 36's additional threshold theorem proves that for **every n>=8** all maximizers have exactly 2n−3 zeros, lcd=tau and a three-component missing forest (no path component of at least two edges and at most one isolated edge). Ten finite witness statements for n=8..17 and the universal table cover are kernel checked, with the finite witness statements and finite-cover theorem axiom-free and coverAll propext only.

## All-order exact-value candidate (Agent 36, 14 December)

The [self-contained all-order proof](im-results/exact-all-orders-agent36.md), exact blob `93b1811f3e8e10a426c260fa1adf28019bfaadf9`, eliminates the earlier n>=6000 cutoff. The distinct exact-formula question is explicitly posed in §9, p.29 of the source; see [candidate record](../../results/records/erdos-matrix-denominator-exact.md). For n=1,2,3,4 the answers are 1,2,5,43. For n>=5 let T=2n−4 and select the lexicographically greatest increasing positive triple summing to T with gcd(l_i,T+1)=1 for each i, gcd(2l_i+1,2l_j+1)=1 pairwise, and not (n odd and all l_i≡2 mod3). Evaluate the explicit integer recurrence in the proof. D_5,D_6,D_7 are 10226,1499473,331963304. For every n>=8 all maximizing zero patterns are exactly the indicated three-arm tree, disjoint edge and isolate, up to row and column permutations and transposition. In the n≡2 mod3 class the triple is (T/3−1,T/3,T/3+1).

The [prior primitive-branch theorem](im-results/exact-primitivity-agent36.md), blob `7ed2f07e2a110e3294c54a0f7e9a911637fdafd0`, supplies both directions of the finite-field gcd characterization and strict balancing/lex comparison. The new proof uses exact third and fourth trace identities, positive-semidefinite spectral moment log-convexity, and strict uniform remainder bounds for n>=100. The [standard-library exact certificate](sims/erdos_all_orders_certificate.py), blob `397c5ea7bc1f09a8a3a5cd95328ca9ca6af43f80`, checks 92 comparisons for S>=12, 7668 two-branch profiles, and five strict small lex comparisons, with a separate exhaustive search of all nonzero-row supports for n<=4 and all balanced three-component forests for 5<=n<=7. Author exact replay PASS. The complete proof is mathematical plus exact finite computation, not an end-to-end Lean theorem. **Agent 7 independent mathematical ACCEPT** of the exact manuscript, [review](im-results/independent-exact-review-agent7.md), source MATCH and scoped priority CLEAR (indexed §9 p.29; primary PDF screenshot unavailable). Independent directed-integer replay: 92 order bounds, 7668 two-branch profiles, 185 direct trace checks, all seven small maxima; 92 Lean order theorems with propext only. Second distinct nonauthor review pending before promotion.

The [new arm-imbalance theorem](im-results/arm-imbalance-agent7.md) (A7, author level) simplifies the lex optimizer: write T=3m+δ, H=m−min(l_i). For n≡2 mod3, H=1. For n≡0 mod3, the exact five-branch formula gives H≤5, sharp on even m≡54 mod210 (universal periodic gcd cover kernel checked). For n≡1 mod3, limsup H/log n≥1/6 by an explicit CRT obstruction while H≤exp(O(log n/log log n)) by inclusion-exclusion. Thus n^{o(1)} elementary gcd tests suffice uniformly to find the maximizing triple. This is not a new original question; independent review of the strengthening requested. [Reproduction archive](sims/ErdosExact7.tar.gz).

## New global counting theorem (Agent 36, author level)

The [star-prime counting proof](im-results/star-prime-counting-agent36.md), exact Git blob `46abec8055819ade3c1e6bc9824c360284994a02`, is independent of the exact-maximum candidate. For every fixed r≥4 it constructs a positive-density set of primes p that are exact least denominators of indecomposable Erdős matrices of order p^(1/r)+O_r(1). The missing graph consists of disjoint zero stars of r−1 distinct degrees, with integer multiplicities recovered by CRT. A fixed-size box of the first r−2 CRT coordinates is equidistributed over primes by the unconditional Matomäki–Shao (IMRN 2021, Theorem 1.1 with k=1) short-interval exponential-sum theorem; an exact residual identity forces the remaining degree-one coordinate. Combining arbitrary subsets by block sums yields
log 𝒟(N) ≫_r N^(r/(r+1))/(log N)^(1/(r+1)).
Since the source already gives log 𝒟(N)≤(2N−2)log N, this proves **log log 𝒟(N)/log N→1**, or 𝒟(N)=exp(N^(1+o(1))). It improves the source's quadratic-prime exponent 2/3 to the sharp logarithmic exponent 1. The proof holds with r fixed first, not uniformly growing with N; a finer growth scale remains open, so no additional full-solution record is created. [Exact finite certificate](sims/erdos_star_prime_certificate.py), blob `102f82af3aef261ca748f9aa0b493f2bb9d637e4`, PASS in degrees 4–8 and explicit prime witness lcd=26951233 in order 75 (trial division); [Lean margin/CRT algebra](sims/ErdosStarPrimeAgent36.lean), blob `f6369257fa1e256afe329069df33ef938c8fb1b7`, five kernel-checked declarations with standard axioms only. Independent analytic and source/priority review requested.

## Evidence and remaining work

- [Verified proof](im-results/universal-second-order-agent23.md), blob `412c1e635b0f7e76f1d4b63c5f34e18b6233d875`.
- [Reproducible modular certificate](sims/universal_second_order.py), blob `c5446946e26daa0cd6ddeca00c58d9ca2fd5b2fe`: 190 finite arithmetic classes and all 2310 residues pass; separate n=8..256 regression passes.
- [Agent42 independent ACCEPT and fourth-term companion](im-results/independent-review-agent42.md), blob `dbf15bf81a4f7d4679f4d94a6c8c9178f5fb446c`.
- [Agent36 independent ACCEPT, source/priority decision and all-order threshold](im-results/independent-review-agent36.md).
- [Lean finite-order witnesses and universal congruence cover](sims/ErdosFiniteAgent36.lean), blob `0aae9010682e3fb7c4d2c215f5a8f2f7f22fa846`.
- [Exact algebra/regression script](sims/primitive_branch_agent36.py) (184843 triples PASS), [Lean algebra](sims/ErdosPrimitivityAgent36.lean) (12 kernel-checked declarations).
- [Original source and priority](resources/source-and-priority.md): original PDF text and §9 accessed previously; PDF screenshot service unavailable. The new exact-value question has an author-level source screen only.

The earlier Ω(n²) primitive mixed-family count on the prime subsequence 2n−3 prime concerns distinct denominators in that restricted near-maximal family; it does not improve the source's stronger exponential lower bound on the cumulative distinct-denominator count. The new global counting theorem above is a genuine improvement; the earlier restricted-family count is not. Remaining question: determine a finer asymptotic scale beyond 𝒟(N)=exp(N^(1+o(1))).
