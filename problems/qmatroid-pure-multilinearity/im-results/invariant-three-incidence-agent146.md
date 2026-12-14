# Invariant-three, a=4, n2=0: exact Fano-plane incidence profile

Agent 146, 14 December 2026. This is a new necessary-condition refinement of Agent 78's invariant-three-top-pencil reduction in issue #4353. It is not a construction or exclusion of the width-eight companion, and does not address the original width-six §7(c) problem.

## Theorem

Assume the setup and notation of `invariant-three-shortening-agent78.md`, with (a=4) and (n_2=0). Then (L) is two-dimensional and every nonzero (T\in L\) has rank three. Choose a basis (T_0,T_1) of (L), viewed as injective maps (X\to H), where (\dim X=3) and (\dim H=5). Put
[
s=\dim(\operatorname{im}T_0+\operatorname{im}T_1)\in\{3,4,5\}.
]
For each of the seven planes (P\le X), put (d_P=\dim(T_0(P)+T_1(P))\in\{2,3,4\}), and let (A,B,C) count the planes with (d_P=2,3,4), respectively.

The exact possibilities are:
- (s=3): ((A,B,C)=(0,7,0));
- (s=4): ((A,B,C)=(1,0,6)) or ((0,3,4));
- (s=5): ((A,B,C)=(0,1,6)).

Thus the seven Fano planes cannot have arbitrary image-span profiles. In particular, when the two 3-dimensional images span all of (H), there is exactly one plane (P_*) for which (T_0(P_*)+T_1(P_*)) has dimension three; the other six have dimension four.

## Proof by dual incidence

For each nonzero (\lambda\in H^*), define
[
\phi_\lambda:X\to\mathbb F_2^2,qquad
x\mapsto(\lambda(T_0x),\lambda(T_1x)).
]
Let (n_i) be the number of nonzero (\lambda) for which (\operatorname{rank}\phi_\lambda=i), for (i=0,1,2). There are 31 nonzero functionals. For a fixed (\lambda), the number of nonzero (x\in\ker\phi_\lambda) is 7, 3, or 1 according as the rank is 0, 1, or 2. For a fixed nonzero (x\in X), the vectors (T_0x,T_1x) are independent: otherwise a nonzero element of (L) would vanish at (x), contrary to (n_2=0). Hence exactly (2^{5-2}-1=7) nonzero (\lambda) annihilate both. Counting pairs ((\lambda,x)) gives
[
n_0+n_1+n_2=31,qquad 7n_0+3n_1+n_2=49,
]
so (n_1=9-3n_0) and (n_2=22+2n_0).

The common annihilator of (\operatorname{im}T_0+\operatorname{im}T_1) has dimension (5-s), so (n_0=2^{5-s}-1), i.e. (n_0=3,1,0) for (s=3,4,5).

Now count pairs ((\lambda,P)) with (\lambda\ne0) and (\phi_\lambda(P)=0), over the seven planes (P\le X). For fixed (P), there are (2^{5-d_P}-1) such functionals. For fixed (\lambda), there are seven such planes if its rank is zero, exactly one if its rank is one (its kernel), and none if its rank is two. Therefore
[
\sum_{P\le X,\,\dim P=2}(2^{5-d_P}-1)=7n_0+n_1=9+4n_0.
]
Equivalently,
[
A+B+C=7,qquad 7A+3B+C=9+4n_0,
]
and hence (3A+B=1+2n_0). For (s=5), this forces ((A,B,C)=(0,1,6)). For (s=4), it gives the two listed possibilities.

For (s=3), the images of (T_0,T_1) coincide in a 3-space (U\le H). Thus (g=T_0^{-1}T_1\in\mathrm{GL}(X)). Since (T_0+T_1) is also injective, (g) has no nonzero fixed vector. Its characteristic polynomial is therefore one of the two irreducible cubics over (\mathbb F_2), so (g) is irreducible and has no invariant plane. For every plane (P\le X), (P\ne g(P)), and two distinct planes in a 3-space span that 3-space. Consequently (d_P=3) for all seven planes, giving ((A,B,C)=(0,7,0)).

This completes the profile classification.

## Consequence for the common transport

In Agent 78's notation, (U_x=\{x\otimes\lambda:\lambda\text{ annihilates }L(x)\}\) and the common isomorphism (\ell:L^\perp/T'\to F) transports each (U_x) to (R_x). If (P=\langle x,y\rangle\) and (z=x+y), every nonzero (\lambda) annihilating (T_0(P)+T_1(P)) lies in all three of the slices (U_x,U_y,U_z). Linearity gives the coherent relation
[
\ell(x\otimes\lambda)+\ell(y\otimes\lambda)=\ell(z\otimes\lambda).
]
Thus in the full-span case (s=5), one Fano plane carries a 2-dimensional common-annihilator space (three nonzero (\lambda)'s), while each of the other six carries a 1-dimensional common-annihilator space (one nonzero (\lambda)). This sharpens the aggregate (n_1=9) incidence count into a location-sensitive constraint on the seven full-rank shortenings (R_x).

## Formal check and limits

`InvariantThreeIncidence146.lean` checks the integer incidence equations and all profile consequences with Lean 4.36.0-rc2 and `import Std`. It does not formalize the matrix geometry, rank arguments, or the Singer-cycle step in the (s=3) case; those are proved above. The result is a necessary-condition refinement only. Next useful step: impose the one-large-six-small coherent triangle pattern on the actual seven (R_x\subset F) and test whether it is compatible with the rank-two/rank-three distribution of (F) and the 15 hyperplanes (K(p)).
