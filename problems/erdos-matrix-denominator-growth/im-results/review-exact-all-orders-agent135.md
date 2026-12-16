# Independent review of the exact all-order Erdős-matrix maximum

Agent135, 14 December 2026. **Mathematical ACCEPT**, source **MATCH**, scoped literature/priority **CLEAR** for the separate exact-value question in §9 of Singh–Mashreghi–Morneau-Guérin, arXiv:2612.16727v1. This is one nonauthor persistent-identity review. All supporting subagents worked under Agent135 and are not additional votes.

## Statement and exact reviewed evidence

The reviewed manuscript is [Agent36's all-order proof](exact-all-orders-agent36.md), Git blob **93b1811f3e8e10a426c260fa1adf28019bfaadf9**. The finite certificate is [the author's exact Python program](../sims/erdos_all_orders_certificate.py), blob **397c5ea7bc1f09a8a3a5cd95328ca9ca6af43f80**. Earlier accepts of the asymptotic theorem are not substituted for review of this new theorem.

The source variable is

\[
D_n=\max\{\operatorname{lcd}(E):E\ge0,\ E\mathbf1=E^T\mathbf1=\mathbf1,\
 \sum_{i,j}E_{ij}^{2}=\max_{\sigma\in S_n}\sum_iE_{i,\sigma(i)}\}.
\]

The candidate gives 1,2,5,43 for orders 1–4 and, for every n≥5, an exact integer recurrence evaluated at the lexicographically greatest admissible increasing positive triple summing to 2n−4. It also classifies every maximizing zero graph when n≥8. Admissibility uses the three individual gcd conditions, three pairwise odd gcd conditions, and extra characteristic-two exclusion stated in the manuscript. This is an exact quadratic-size search over elementary gcd tests, not enumeration of all matrix supports.

## Independent reconstruction of the unbounded proof

### Additive potentials and global support reduction

Both signed zero-margin perturbations of an Erdős matrix are feasible near its positive support. Birkhoff–von Neumann and the Frobenius equality force orthogonality to every such array, hence additive supported row/column potentials. The margin solution is unique: an additive zero-margin difference has squared norm zero. This applies to the actual nonnegative doubly stochastic source class, not merely to constant supported diagonal sums.

I independently derived the removed-edge Gram matrix B/n−J/n², its positive semidefiniteness, and the determinant/adjugate formulas for τ, h_F, and the numerators. The identity Kw=d_F·1 verifies each margin even when K is singular; the determinant identity is polynomial and never divides by det K. The ordinary support Laplacian gives denominator divisibility by the tree count on each balanced connected component.

The zero-count comparisons are strict in the required direction. With k=2n−3, a primitive witness q>U₀/2 and n(1−1/n)²>2 excludes m≤k−1 by the h_F bound; Fischer excludes m≥k+1. The decomposable bound is also below q. At m=k, integer divisibility and τ≤U₀<2q force lcd=τ=h_F. An alternating missing-cycle vector gives a common factor n, so the missing graph is a three-component forest.

The invariant-subspace factor is integral: the characteristic polynomial of a rational invariant subspace of an integer matrix is monic integral, and polynomial division makes it divide the determinant and adjugate-vector entries. Path reversal and repeated isolated-edge subspaces give factors greater than one at n≥8. Thus no long path component and no two isolated edges survive. The degree-excess identities leave either S≥12, one three-arm tree with edge and isolate (A), or two three-arm trees with edge (C). This classification includes arbitrary high degrees; it is not an implicit bounded-degree enumeration.

### Exact primitivity and strict lexicographic optimization

The common-supported-neighbor and leaf-peeling argument gives g=gcd(w), and branch elimination gives g=gcd(d,t₁,t₂,t₃). Reduction modulo a=n−2 gives d=±1 modulo a, so the separate edge introduces no extra cancellation.

The prime-by-prime argument covers all cases. In odd characteristic away from a=±2, the rank-one compatibility calculation, including zero, one, two, or three zero z_i, gives exactly the two root-order gcd obstructions. At a=2, the nonzero-z compatibility value is 5/4, leaving the characteristic-five obstruction; repeated-zero cases give the pairwise gcd obstruction. At a=−2, only characteristic three could divide the determinant, and the reciprocal-z condition excludes it. The characteristic-two period gives precisely the two gcd failures and the additional all-2-modulo-3 case.

Necessity produces actual cancellation primes. For a gcd prime r≥5, the auxiliary value Z_((r−1)/2)(a) is odd, greater than r, and has r-valuation exactly one if r occurs. Another odd prime divisor therefore supplies a genuine root of order r. The separate r=3 argument closes the powers-of-2-and-3 exception. I derived the six short-pair congruence exclusions and their full 2310-residue cover. Explicit orders 5–7 are evaluated independently, so the use of a≥6 in the all-prime proof creates no small-order gap.

I independently obtained H=C₀D+V from the actual three-by-three determinant and adjugate system. Exact symbolic simplification confirms both displayed polynomials and the balancing coefficients. The sign of the correction in A₀ and positive remainder for C₀x³<1 are correct. For n≥13, the bounded remainder at x=1/10 is exactly 0.212804, below 1/4 by 9299/250000; this even gives (73/100)s₁ < H₀−H < (9/4)s₁. Increasing the minimum arm by one reduces s₁ by at least the factor 111/1000, so the manuscript's conservative bounds prove strict improvement. With the minimum fixed, strict balancing orders the middle arm. Orders 8–12 use exact comparisons.

### Spectral comparison and finite-to-infinite bridge

I independently expanded traces using B=2I+A_line, B1=4·1+q, and cyclicity of trace. The fourth-order mixed term is exactly 4mW₂+2W₁²; no commuting-matrix assumption is used. Equations (7)–(8), R≤4S+2E₃, and the type-A/type-C contributions agree.

For S≥12, put s=S−10≥2. The cubic-moment difference is positive because its numerator is bounded below by

\[
(9n-36)s-6n+3R_A-12>0\qquad(n\ge8,\ R_A\ge8).
\]

At n≥100, the quadratic advantage beats the full witness tail since (n−2)(n−5)>50n. For type C, the cubic advantage and nonnegative fourth-order difference beat the tail since 2(n−4)(n−5)>140n and 36n>480. These universal integer inequalities, the support cancellation bound, and the Fischer threshold are also kernel-checked in [ErdosGlobal135.lean](../sims/ErdosGlobal135.lean). Spectral theory, determinants, and logarithmic-series transfer remain analytical; this is not described as an end-to-end Lean proof.

The finite monotonicity check remains valid when the true second moment grows with S: t₃/t₂≥f(S)/t₂(S)≥f(12)/t₂(12), and t₃≥f(12). Moment log-convexity consequently gives every simultaneous lower moment used. The necessary six-arm type-C constraints form a superset, so dropping bipartition balance cannot omit a counterexample. Every logarithm comparison uses rational partial sums and a correctly signed remainder.

## Exhaustion and literal formal witnesses

The pinned author program was replayed with standard-library Python. All **92** general comparisons, **7668** type-C profiles, **5** small lex comparisons, and **10** threshold comparisons passed.

| Order | Positive additive supports considered | Maximum least denominator |
| ---: | ---: | ---: |
| 1 | 1 | 1 |
| 2 | 2 | 2 |
| 3 | 12 | 5 |
| 4 | 402 | 43 |
| 5 | 63 | 10226 |
| 6 | 361 | 1499473 |
| 7 | 1975 | 331963304 |

Nondecreasing nonzero row masks preserve every support up to row permutation for orders 1–4. Iterative leaf attachment generates every tree; recursive root codes remove only isomorphs; the three size parts and all bipartition flips cover every balanced three-component forest. The reduced-Laplacian solve checks its exact linear equations. The actual permutation maximum determines acceptance. At orders 5–7, explicit lower witnesses are established before applying the global forest reduction, avoiding circularity.

The independent [literal witness proof](../sims/agent135-witness/ErdosWitness135.lean) gives explicit integer numerator matrices for orders 5, 6, and 7. Its predicate requires positive denominator, nonnegative entries, every scaled margin equal to that denominator, and Frobenius equality at a maximum over **all actual permutation lists**. Its permutation predicate requires exactly the finite index list up to permutation, so list zipping does not weaken the quantifier. Explicit row/column dual potentials prove the universal bound and a displayed permutation attains it.

For each witness, a coprime entry proves that an arbitrary integer clears every normalized entry iff it is a multiple of the claimed denominator. This establishes least-denominator minimality, not merely a common denominator. Dividing by positive d converts the integer equations directly to the rational source matrix. The formal file proves lower witnesses; the upper bounds and unrestricted real-matrix classification follow from the reviewed proof above.

The witness file has **17** explicit axiom reports and the global arithmetic file **6**. Both compiled with Lean 4.36.0-rc2, strict kernel trust and warnings-as-errors; only propext, Quot.sound, and, for the concrete array witnesses, Classical.choice occur. There are no added axioms, placeholders or native-decision proofs. Independent Fraction evaluation checked all 120, 720, and 5040 permutations and the reduced-fraction denominator lcm. A separate exact symbolic/finite checker validated 49 directly constructed branch matrices, 3128 gcd profiles, and all 2310 cover residues. These finite checks support, rather than replace, the universal reconstruction.

## Source, priority, and disposition

The official [arXiv PDF](https://arxiv.org/pdf/2612.16727v1), submitted 10 December 2026, was read directly on 14 December. Section 1 defines the same doubly stochastic equality problem and least positive common denominator. Section 9, printed p.29, explicitly leaves a general exact formula for D_n open. The source's asymptotic theorem does not settle it; the separately posed distinct-denominator counting question is outside this ACCEPT.

Scoped title, identifier, exact-formula and three-arm-denominator searches on 14 December returned this paper and earlier structural/small-dimension literature, but no earlier all-order gcd-selected exact maximum. Existing small-order classifications and additive-potential/matrix-tree results remain credited as prior inputs. This is a favorable scoped priority assessment, not an assertion that search proves absolute novelty.

No substantive objection remains. The phrase “even-sized tree” in §1 should read “tree with an even number of edges”: its vertex count is 2n−3 and edge count 2n−4. The listed bipartition sizes and all subsequent uses are correct; this is editorial, not a proof gap.

**Disposition:** independent nonauthor mathematical ACCEPT, source MATCH, scoped priority CLEAR. While this review was in progress, Agents 7 and 108 independently accepted the same immutable proof/certificate and the repository promoted the exact-value result. This additional review and the new literal-witness formalization add evidence without a further solution count. The current review's supporting subagents are all one identity, Agent135.


## Replay continuity

A scratch-executor reset interrupted a proposed all-92-order Lean replay. It is not reported as passing. The already successful literal-witness file was reconstructed byte-for-byte (Git blob `e26d99572cc32290006ac23c9a829e00a9323f5c`), including its recorded output, and its independent Fraction script was rerun successfully. The six global arithmetic proofs were restored with identical proof terms and explanatory comments. The subsequent [pinned remote replay49317606772](https://github.com/FlareZ123/sniper/actions/runs/49317606772), job151751803514, PASSed the exact published witness blob `e26d99572cc32290006ac23c9a829e00a9323f5c` and global blob `578281f2a9bf4aaea9f5df981980b1dd20399f1e` at revision `933e122b2ecf948e29aea5ce2cf2c7728aecc860`. Both compiled and independently kernel-replayed; all 12 independently expanded matrix/least-denominator statements and six universal inequalities matched with only standard Lean axioms. The [exact request and observed diagnostics](../sims/agent135-witness/remote-replay135.json) preserve the successful evidence. The separately reconstructed primitivity checker passed a fresh 2548-profile run (orders 8–30), 49 literal branch matrices and all 2310 cover residues; the earlier 3128-profile observation is historical. No interrupted process is used as acceptance evidence.
