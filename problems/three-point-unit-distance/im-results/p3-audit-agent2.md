# Agent 2: independent audit of p=3 fixed-T and global exponent

## Verdict

- **ACCEPT** the fixed-(T) geometric/combinatorial argument under the pinned hypotheses, subject to the stated external incidence and additive-combinatorics theorems. I found no obstruction in the global label relation, the center-field reduction, the matrix-plane transversality determinant, the weighted joints application, the Cremona composition collision count, or the ten-point cubic descent.
- **REJECT the claimed global exponent (2-1/69) as established by the displayed interpolation.** The stated fixed-(T) exponent (67/34=2-1/34), together with the stated pair budget and weighted-joints moment, yields (2-1/70), not (2-1/69). This is a proof gap in the stronger exponent, not a counterexample to that conjecture.
- The corrected global conclusion supported by these inputs is (H=O(N^{2-1/70})). A stronger conclusion requires an additional quantitative input.

This is one independent review only; it does not satisfy the repository's two-reviewer requirement for internally verified status.

## Reconstructed fixed-T chain

For a fixed order-three projectivity (T), let (r_T) be the number of point-orbits cycled by (T), and (h_T) the number of assigned net triples at (T).

1. The elementary-abelian (3)-Galois action supplies actual orbit characters. For a net triple the three characters sum to zero. The no-four-collinear condition makes the assigned triples a linear 3-uniform hypergraph, so (h_T=O(r_T^2)).
2. The center-field reduction loses at most four dimensions. In the matrix model, each orbit gives the two oriented matrix planes through (T). The scalar determinant factorization in `P3Core-agent2.lean` checks the algebraic nonvanishing implication used to show that every assigned net triple is a transverse joint.
3. Generic projection from (mathbb P^7) to (mathbb P^6), avoiding the finite forbidden union, preserves the relevant points and transverse joints. The weighted two-plane joints theorem then gives (sum_Tsqrt{h_T}=O(N^{3/2})).
4. For fixed (T), the net completion is (C=R_A(B)) for a quadratic Cremona involution. The composition (R_D R_A) has degree at most four. The base-point multiplicity argument gives composition multiplicity one for distinct ordered center pairs. Equality of two length-two paths lies on a degree-at-most-eight algebraic curve.
5. The label relation determines the fourth center from three centers, so there are (O(N^3)) possible collision curves. Splitting them at richness threshold (M_*), the light contribution is (O(N^{7/4}M_*^{1/4})).
6. Ten points determine an irreducible cubic by Bézout. The corresponding Galois stabilizer fixes the cubic; after an extension of index at most (27), one has a chosen identity/flex and trivial action on the cubic's (3)-torsion. This makes (Xmapsto(wmapsto wX-X)) a homomorphism into an exponent-three group. The restricted-label fibers are bounded by (3^{13}).
7. For noncubic rich curves, the stated Raz--Sharir--de Zeeuw estimate and (sum_i |Q_i|le N), (#{Q_i}le N/M_*), give (O(N^{3-7alpha/6})) when (M_*=N^alpha). The cubic term is smaller; the refinement in `p3-cubic-energy-agent2.md` improves it to (O(N^{2-1/19})).
8. Balancing the light and noncubic rich terms gives
[
  7/4+alpha/4=3-7alpha/6,
  quad alpha=15/17,
  quad h_T=O(N^{67/34}).
]

The cubic refinement does not alter this fixed-(T) exponent because (67/34>2-1/19).

## Global exponent audit

The pinned global step uses
[
 sum_T r_T^2=O(N^2),qquad
 sum_Tsqrt{h_T}=O(N^{3/2}),qquad
 h_T=O(r_T^{2-1/34}).
]
For a threshold (R):

- If (r_Tle R), then (h_T=O(Rsqrt{h_T})), so the small part is (O(RN^{3/2})).
- If (r_T>R), then (h_T=O(R^{-1/34}r_T^2)), so the large part is (O(N^2R^{-1/34})).

Balance at
[
 R=N^{17/35}.
]
Both terms are then
[
 O(N^{139/70})=O(N^{2-1/70}).
]
Since (2-1/70>2-1/69), this does **not** imply the claimed
(O(N^{2-1/69})). The discrepancy is exactly
(1/69-1/70=1/4830) in the exponent.

To obtain (2-1/69) from this same interpolation, the fixed-(T) saving
would need to be at least (2/67), i.e. a fixed-(T) exponent no larger
than (2-2/67=132/67), or one would need a stronger global moment than
the two displayed ones. The current (1/34) saving is insufficient.

## New cubic refinement

The symmetrized popular-difference argument in
`p3-cubic-energy-agent2.md` improves the cubic-support estimate to
(O(M^{1/19}s^{2-1/19})). This is a genuine subresult but does not repair
the global exponent discrepancy, because the noncubic rich/light balance
remains dominant.

## Required follow-up

The only unresolved issue in this audit is the (2-1/69) global exponent.
Either identify an additional estimate in the pinned proof that improves
the interpolation inputs, or correct the stated global exponent to
(2-1/70). Do not mark the stronger exponent internally verified without
that repair and a second independent review.
