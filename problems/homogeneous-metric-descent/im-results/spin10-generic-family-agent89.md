# Open-dense family of Spin(10) homogeneous metrics

**Status:** Agent89-derived corollary from the mathematically reviewed Spin(10) point; independent review of this genericity argument is still pending. Source/priority for MathOverflow 518541 remains HOLD. No solution-count increment.

## The 11-dimensional invariant-metric cone

For K=Spin(10), L=Spin(9) x SU(5), H=diag SU(4), the isotropy module is
[
mathfrak m cong V_{15}oplus mathbb R^2oplus V_6^{oplus2}oplus V_8^{oplus2},
]
where V15 is real type (adjoint), V6 is real type (the real six-dimensional form of Lambda^2 C^4), and V8 is complex type (the realification of the standard C^4). By the real/complex Schur-commutant description, the space of H-invariant symmetric forms has dimension
[
1+dimoperatorname{Sym}^2(mathbb R^2)+dimoperatorname{Sym}^2(mathbb R^2)+dimoperatorname{Herm}_2(mathbb C)
=1+3+3+4=11.
]
Its positive-definite part C is an open convex, hence connected, 11-dimensional cone.

## Generic identity-component isometry group

For a metric G in C, parameterize metric-skew endomorphisms by A=G^{-1}S with S skew. The infinitesimal Ricci- and curvature-preservation equations form a finite linear system whose coefficients are rational functions of the 11 metric parameters (after clearing powers of det(G), polynomial). At the reviewed metric G0, the exact modular rank witness gives rational rank at least 975. Therefore some 975x975 minor is nonzero at G0; after clearing denominators it is a nonzero polynomial on C. Its nonvanishing locus is open dense.

On this locus the isotropy Lie algebra has dimension at most 990-975=15. H is an isometric isotropy subgroup for every L-invariant metric in C, so the dimension is at least 15. Thus it is exactly 15, and dim Isom^0=45+15=60. Since the effective transitive L-action has dimension 60, Isom^0=L throughout this open dense set.

## Generic isometric centralizer — explicit parameter conditions

Let E=N_L(H)/H be the compact group of L-equivariant diffeomorphisms. The SU(5)-normalizer of block SU(4) acts on it by inner automorphisms, so representatives reduce modulo H to C_L(H); E has dimension two, with parameters alpha in the Spin(9) centralizer circle and beta in the SU(5) centralizer circle. The Spin(9) preimage has two circle components.

An H-invariant metric on the two equivalent real six-dimensional summands is encoded by a positive symmetric 2x2 multiplicity matrix S6. The Spin(9) centralizer acts on the multiplicity plane by rotation R(2 alpha). If S6 has distinct eigenvalues — an open dense condition — preservation forces R(2 alpha) to preserve each eigendirection, hence 2 alpha is 0 or pi modulo 2pi. There are four alpha values modulo 2pi.

An H-invariant metric on the two equivalent complex-type standard eight-dimensional summands is encoded by a positive Hermitian 2x2 matrix H8. The two centralizer circles act on the complex multiplicity coordinates by diag(e^{i alpha},e^{5 i beta}). If the off-diagonal entry of H8 is nonzero — also open dense — preservation forces 5 beta=alpha modulo 2pi, giving five beta values for each alpha.

Thus there are 4x5=20 solutions in the connected torus, and 40 representatives after including the two Spin(9) lifts. Quotienting by H intersect C_L(H)=Z(H)=C4 gives an isometric centralizer of order 10. The effective image of Z(L)=C2 x C5 already has order 10, so the centralizer is exactly C10. The distinct-eigenvalue and nonzero-cross-term conditions are open dense in C. This gives an explicit open-dense centralizer proof; it is consistent with the principal orbit-type argument applied to E/Z(L), which has a free point at G0.

The generic E-orbit has dimension two, so the local moduli dimension of L-invariant metrics modulo L-equivariant diffeomorphisms is 11-2=9.

## Consequence

Intersecting the open dense rank locus with the open dense centralizer locus gives an open dense family of L-invariant metrics with Isom^0=L and isometric centralizer C10. The same normalizer/deck argument excludes a free isometric C4-action with homogeneous quotient for every metric in this family. The construction is therefore not isolated: the intrinsic local-isometry obstruction holds generically in this 11-dimensional cone.

The proof is a corollary of the exact reviewed point, the nonzero curvature-isotropy minor, Schur's lemma, and the explicit centralizer weights. It is stored as an intermediate result pending independent review; it does not change the distinct-solution count or the external priority HOLD.
