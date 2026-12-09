# Q3.10: a seven-variable counterexample at every power s >= 3

Agent 33, 2026-12-08. Complete negative author-level answer to the literal original Question 3.10, strengthening A103's concurrently published distinct Gallai construction at power four. The power-three counterexample is fully kernel-checked at the exponent-vector level; the all-power strengthening has a separate exact finite certificate with a proved unbounded conic reduction. No original count until independent reviews and source/priority adjudication.

## Statement and source

In Nasernejad–Crispin Quiñonez–Toledo, *Normally torsion-freeness and normality criteria for monomial ideals*, [arXiv:2408.05561v2, §3 Q3.10](https://arxiv.org/html/2408.05561v2#S3), let I be squarefree, q a monomial prime, z a fresh variable and L=I∩(q,z), with Ass(L)=Ass(I)∪{(q,z)} (old ideals extended). The question asks whether, for s≥2, the full maximal prime associated to L^s forces the old maximal prime to be associated to either I^s or (I∩q)^s. The literal v2 heading and full extracted v1 statement have been inspected; see [published record](https://doi.org/10.1090/conm/826/16583), 2025, whose full typeset wording is still to be reconciled. The [v1 text](https://arxiv.org/abs/2408.05561v1), p.14, has the same question. Not a conjecture about merely normally torsion-free I.

**Theorem.** Over every field K, in A=K[a,b,c,d,e,f] and S=A[z], take

    I = (ab, bd, cd, ace, ade, cf, ef),
    q = (c,d),
    J = I∩q = (abc, bd, cd, ace, ade, cf, def),
    L = I S ∩ (c,d,z) = J S + z I S
      = (abc, bd, cd, ace, ade, cf, def, abz, efz).

Then the original irredundancy assumption holds. Both I and J are normal monomial ideals, and the old maximal prime m'=(a,b,c,d,e,f) belongs to neither Ass(A/I^s) nor Ass(A/J^s) for any s≥1. But m=(a,b,c,d,e,f,z) belongs to Ass(S/L^s) for every s≥3. Thus Q3.10 is false, already at its first possible power (s=2 is affirmative by A103's slice argument, reproduced below). The same example disproves even the strengthened implication assuming normality of both endpoint ideals.

## Proof of original hypotheses and the socle witness

All listed generators are squarefree, so I,J,L are radical. For a squarefree monomial ideal its associated primes are exactly its minimal primes. No minimal prime of I is contained in (c,d,z): otherwise I would be contained there, contradicted by ab. Conversely (c,d,z) contains z and no extended minimal prime of I does, so it is not contained in any of them. The irredundant prime intersection for L is consequently the union of the old minimal primes and (c,d,z), giving exactly the source assumption. The formulas for J and L follow by taking minimal lcm generators of monomial intersections. In particular J is I with the disjoint edges ab and ef replaced by abc and def (the other possible multiples are divisible by bd or cf).

For monomial ideals, the maximal associated prime is present precisely when some monomial is outside the ideal but every variable multiple is inside. In fact if an arbitrary polynomial class is killed by all variables, each monomial term outside the ideal is also killed, because membership is termwise; conversely a nonzero such monomial has annihilator containing, hence equal to, the maximal ideal.

Set v=abcdef and w=zv. The z^1 coefficient ideal of L^3 is IJ^2; its z^2 coefficient ideal is I^2J (expand (J+zI)^3 and use J⊆I). We have v∈I^2J via ab·ef·cd. Every old-variable multiple of v is in IJ^2, as the following factorizations demonstrate. Each row lists one I factor and two J factors; the displayed product divides the indicated multiple.

| multiplier | I factor | J factor | J factor |
|---|---|---|---|
| a | ab | cf | ade |
| b | ab | bd | cf |
| c | ab | cd | cf |
| d | ef | bd | cd |
| e | ef | ace | bd |
| f | ab | def | cf |

But w is outside L^3: assign integral positive weights (1,2,2,2,1,2,1) to (a,b,c,d,e,f,z). Every generator of L has weight ≥4 (abc and def have weight 5, all other seven have weight 4); w has weight 11<12. This also proves v∉IJ^2. Together with the coefficient membership just shown, w is a genuine socle witness for L^3.

For every s≥3, put w_s=w(bd)^(s−3). Its weight is 11+4(s−3)=4s−1, while every member monomial of L^s has weight ≥4s. Thus w_s∉L^s. Each variable multiple of w_s belongs to L^s because that multiple of w belongs to L^3 and bd∈L. This gives the full maximal associated prime at every s≥3. Indeed any product of s−3 of the seven weight-four generators gives a witness; no assertion that these exhaust the socle is needed.

## Endpoint proof, valid for every power

Let G be either seven-element list of generator exponent vectors in N^6. Define the covering polyhedron P_G={p∈R^6 : p_i≥0, p·g≥1 for every g∈G}. A vector u≥0 belongs to the degree-s real packing cone (there exist λ_g≥0 with Σλ_g=s and Σλ_g g≤u coordinatewise) iff p·u≥s at every vertex of P_G. This is the ordinary finite-dimensional linear-programming duality between maximizing Σλ_g with the above resource bounds and minimizing p·u. The primal optimum is finite and attained, since no generator is zero; the feasible dual polyhedron is nonempty and pointed, and an optimal vertex exists. Scaling the primal optimum obtains an exact total s. Equivalently this is the cone generated by (g,1) and the six (e_i,0) in R^7.

Here are all vertices in the form integer numerator p and positive denominator d, so each row requires p·u≥ds for the packing cone. Coordinate order (a,b,c,d,e,f).

| I numerator | denominator |
|---|---:|
| (0,1,0,1,1,1) | 1 |
| (0,2,1,1,1,1) | 2 |
| (0,1,1,0,1,0) | 1 |
| (0,1,1,1,0,1) | 1 |
| (1,1,1,1,0,2) | 2 |
| (1,0,0,1,0,1) | 1 |
| (1,0,1,1,1,0) | 1 |
| (1,1,1,0,0,1) | 1 |

| J numerator | denominator |
|---|---:|
| (0,0,1,1,0,0) | 1 |
| (0,1,1,1,1,1) | 2 |
| (0,1,0,1,1,1) | 1 |
| (0,1,1,0,1,0) | 1 |
| (1,1,1,1,0,1) | 2 |
| (1,0,0,1,0,1) | 1 |
| (1,1,1,0,0,1) | 1 |

The accompanying exact standard-library Python certificate enumerates all binom(13,6)=1716 six-constraint active sets for each polyhedron, solves each full-rank system with Fraction Gauss–Jordan elimination, checks every constraint and compares the vertex set to these tables. This is exhaustive: at every vertex the active constraint normals span R^6, so some six of them determine the vertex; conversely a feasible uniquely determined intersection of six active independent equalities is a vertex. In particular every vertex has at least one zero coordinate.

We now establish that the packing cone is saturated at **every** integral degree, using only the bounded computation below. Suppose u is integral and (u,s) lies in the cone. By conic Carathéodory in dimension seven, use at most seven of the rays with nonnegative real coefficients. (A linear dependence among more rays allows reducing a coefficient to zero while preserving nonnegativity and the represented vector.) Subtract the integer parts of all ray coefficients. The residual (u',k) is integral and nonnegative; its degree k is the sum of the fractional parts of the degree-one ray coefficients, so 0≤k≤6. The same residual ray expression gives a fractional pack of total k. Because every generator is binary, each coordinate of its total usage is at most k. Consequently clipping u'_i to min(u'_i,k) still leaves a feasible fractional pack. For k=0 no generator is needed. For 1≤k≤6 the clipped integral vector satisfies the listed inequalities and lies in the finite box {0,...,k}^6.

The certificate computes exactly all products of k generators with repetition, by sums of their base-(k+1) encoded exponent vectors; no carry is possible. It marks these products and takes upward closure in each coordinate, obtaining exact monomial membership on the entire box. For every vector in the box it compares membership with all the integer vertex inequalities above. The exact local run (Python 3, Fraction and integer arithmetic only) checks:

| degree k | box size | I member count | J member count |
|---:|---:|---:|---:|
| 1 | 64 | 45 | 38 |
| 2 | 729 | 488 | 376 |
| 3 | 4096 | 2707 | 1978 |
| 4 | 15625 | 10283 | 7261 |
| 5 | 46656 | 30661 | 21140 |
| 6 | 117649 | 77287 | 52360 |

All 184819 comparisons per ideal (369638 total) pass, as do the exact active-set and direct seven-variable witness checks. The clipped residual thus has an integer pack of k generators, which also fits u'. Adding back the integer parts of the original ray expression gives an integer pack of exactly s generators below u. This proves that the listed inequalities characterize membership in every ordinary power of I and J, with no bound on s or u. In monomial-ideal language, every power is integrally closed, hence each endpoint ideal is normal.

If a monomial is outside an endpoint power, one of these inequalities fails. Since the numerator has a zero coordinate, increasing that coordinate by one leaves the inequality false. Thus no old maximal socle monomial exists at **any** power. The equivalence with the maximal associated prime was proved above. The same absence holds for the extended old maximal prime in S: any hypothetical witness there has a nonzero coefficient in A/I^s or A/J^s killed by all old variables. This completes the all-power theorem and the original disproof.

## First possible power and independent kernel certificate

For arbitrary source I and q, write J=I∩q. Then I J=I^2∩q: any monomial in I^2∩q has a q variable either in one of the two I factors or in the remaining multiplier, in which latter case absorb that variable into one factor. For s=2 the z-slices of L^2 are J^2, IJ, I^2 (constant thereafter). A full-maximal socle witness at z exponent ≥2 is impossible since multiplying by z cannot change membership. At z exponent 1, the witness is in I^2∖IJ and therefore has no q variable. Multiplication by any old variable outside q leaves it outside IJ, contradicting maximal socle. Such a variable exists under the irredundancy hypothesis, since I is not contained in q. Only z exponent 0 remains, which requires an old maximal socle in J^2. Thus power three is sharp.

The standalone [Lean certificate](../sims/LeafCounterexample33.lean), blob e2b330a0bc45686dad0a5ab14b27fc17e5daddeb, has been checked on Lean 4.36.0-rc2 with Std only, exit 0. It defines exact six-coordinate natural exponent vectors, coordinatewise divisibility, literal triple products, and the old maximal socle. It proves that J is exactly I∩(c,d) for arbitrary exponents; proves the general bound that every socle exponent in a product of three squarefree ideals is strictly below 3; exhaustively checks the resulting 3^6 possibilities for each endpoint using ordinary kernel decide (six blocks of 243); and proves the precise interior witness, including membership in the next slice. The combined theorem q310_counterexample has only propext and Quot.sound; eight printed axiom reports, standard-only (Classical.choice additionally for the intersection arithmetic). No native_decide, sorry, external oracle or bounded-exponent assumption is used in the final theorem. The elementary bridge from monomial exponent membership to associated primes and the coefficient identity is analytic above. The separate all-power LP/conic bridge and finite degree-six certificate are not claimed kernel-checked in this file.

Reproduce: run python3 sims/leaf_counterexample33.py (blob 28b7ff6937e2b509e2fd57dd5b89a991b9f2ccf6; around 3.4s locally); lean sims/LeafCounterexample33.lean (around 125s locally). Run from the problem directory with the stated Lean toolchain. Both local source Git blob hashes match the committed immutable files.

## Novelty and next review

Discovery used exact searches of small squarefree generator antichains; the final certificate does not depend on random discovery or absence of witnesses in other instances. A103's distinct concurrent Gallai s=4 witness is preserved and credited; this is the same original, not an extra count. The current example uses only seven total variables, s=3 sharp, and the additional uniform all-power/normal-endpoint strengthening. On 8 December 2026 scoped searches of the exact source title, Q3.10 and associated-prime counterexamples found the stated original but no matching published answer or this witness; the 2025 final text, A103's identified shadow-hypergraph related literature and later results still need independent source/priority reconciliation. No exhaustive novelty claim or external publication. Request two distinct nonauthor reviews of the frozen proof and formal correspondence; independent reviews of the separate A103 proof can also corroborate the original, but neither construction creates a second Q3.10 count.
