# Graded Ehrhart rationality at equality of width squared and normalized area

**A45, 2026-12-12.** Author-level theorem with full proof and strict Lean arithmetic companion; independent review requested. This completes the equality case left open by [A44's strict-width theorem](strict-width-rationality-agent44.md). It does not claim general rationality beyond the covered triangles.

## Theorem

Let P be a nondegenerate lattice triangle in dimension two. Suppose some primitive integral linear projection has positive width W and W²=2 area(P). Over every field of characteristic zero, both the closed and interior graded Ehrhart series of Reiner–Rhoades are rational, and admit integer polynomial numerators over a common denominator of exactly three binomial factors
$
 (1-t)(1-tq^W)(1-t^K q^{WK})
$
for some positive integer K (repeated factors allowed). The minimum common number of binomial denominator factors is three. No finite-generation, semiampleness, normal-bundle torsion, smoothness of the zero curve, or contiguity of nonempty columns is assumed. Combined with A44's strict-width result, this establishes the rationality preamble and integral-numerator clause of the original conjecture on all triangles possessing a primitive projection with W²≤2 area(P). It makes no claim of positivity or reciprocity.

## 1. Coordinates and exact support

A primitive functional extends to a lattice basis. We may translate a vertex and change signs of coordinates by unimodular maps; this preserves the degree filtration of polynomial evaluations on lattice points. For distinct projected vertices translate the middle one to (0,0), and, by changing the sign of the vertical coordinate if needed, put the joining edge of the outer vertices above it. Let the endpoints be A=(a,y_A) and B=(-b,y_B), a,b>0, a+b=W. The top edge has equation y=c x+h, with c rational, h>0. Twice the area is hW, so h=W. The lower boundary is piecewise linear homogeneous, equal to (c+W/a)x on the right and (c-W/b)x on the left. If two projected vertices coincide, reflect the horizontal coordinate if necessary and translate the lower of the tied vertices to (0,0); the other is (0,W), the far endpoint is (W,y_A), and the same top/lower formulas hold on x≥0 (with a=W, plus a vertical wall).

Set T=P/W, a rational triangle of width 1. For integers r≥0 use S_c(r)=rT∩Z², S_i(r)=int(rT)∩Z² (S_i(0)=empty). For r<0 define both sets empty. In particular S_c(0) is the singleton origin. Vertical lower bounds at fixed integer i are independent of r, while the top is c i+r; the closed integer upper bound is floor(c i)+r, the interior one ceil(c i)+r-1. Thus decreasing r by 1 erodes precisely one lattice point from the top of every nonempty column. For a strict vertical wall impose i>0 instead of i≥0. Actual mP corresponds to r=Wm.

For finite S, let F_S(d) be the dimension of Laurent polynomials supported on S vanishing to order ≥d at (1,1). The coefficient of q^d in its orbit-harmonic Hilbert polynomial is F_S(d)-F_S(d+1), since the coefficient of u^j v^k in x^i y^l at x=1+u,y=1+v is binom(i,j)binom(l,k). These generalized binomial polynomials span precisely the polynomials of total degree <d for j+k<d, by triangular leading monomials with nonzero factorial denominators. Their evaluation rank is the jet rank. This matches the original source's filtered quotient Hilbert function, not an alternative enumerator. All ranks are identical over any characteristic-zero field, so for geometry below we may work over C.

Write F_σ(r,d)=F_{S_σ(r)}(d), for σ=c,i.

## 2. Two jet lemmas and uniform width bounds

Let N_σ(r) be the number of nonempty columns. For a fixed column i with n_i lattice points and bottom exponent ell_i, use the basis x^i y^ell_i (y-1)^s, 0≤s<n_i.

**Forced erosion:** if d≥N_σ(r)>0, evaluation at y=1 is zero for every order-d element. Indeed for any N distinct integers i_j the matrix of the first N Taylor coefficients of x^{i_j} is invertible: it is the evaluation matrix of the binomial polynomial basis of degrees 0,...,N-1, whose determinant is a nonzero Vandermonde times nonzero factorial factors. This does not require consecutive integer exponents. Division by y-1 is then a bijection onto the order≥d-1 space on S_σ(r-1), since it reduces each column's upper exponent by one and lowers the order exactly by one. For empty support the dimension is zero.

**Full jet surjectivity:** if N_σ(r-s)≥d-s for every 0≤s<d, solve the Taylor rows in increasing powers v^s of v=y-1. At row s, the available coefficients from the displayed basis are the x^i on the surviving columns. The Vandermonde argument gives arbitrary d-s first Taylor coefficients in x-1; earlier rows are unchanged. Thus the jet map is onto and F_σ(r,d)=#S_σ(r)-d(d+1)/2.

For r≥1 we have the exact uniform inequalities
$
 r-1\le N_c(r)\le r+1,\qquad r-2\le N_i(r)\le r.
$
To see this in the distinct-projection case put α=a/W, β=b/W, α+β=1. The closed projection is [-βr,αr], of length r. Every integer i in [-β(r-1),α(r-1)] has real vertical gap ≥1 and hence a lattice point in its closed column. The inner closed interval has integer length r-1 and contains at least r-1 integers; the outer interval contains at most r+1. For the interior, the projection is open (-βr,αr). Every integer strictly inside (-β(r-1),α(r-1)) has vertical gap >1, hence an integer strictly between its vertical endpoints. The inner open interval contains at least r-2 integers, the outer at most r. If r=1 the inner open interval is empty and the lower bound is automatic. In the tied case the closed projection is [0,r] and every i=0,...,r-1 has gap ≥1. The strict interior projection is (0,r), and i=1,...,r-2 have gap >1. The same bounds follow (including small r). More explicitly for the distinct case the counts of the closed and open intervals of length s are floor(as/W)+floor(bs/W)+1 and floor((as-1)/W)+floor((bs-1)/W)+1, respectively (open count formula for s≥1). Their arithmetic bounds are kernel-checked in the accompanying Lean file.

The two lemmas imply:
* Closed: full jets for 0≤d≤r-1; no order≥r+1 nonzero polynomial. For the latter, erode successively from (r,d) to (0,d-r); the last space is a singleton with positive order, hence zero.
* Interior: full jets for 0≤d≤r-2; no order≥r nonzero polynomial. Erode down to r=0, where support is empty.

Indeed at each low-band row use the lower column bound with r-s≥1; at each high-band nonempty stage use the upper bound. These arguments allow gappy projected columns and all orders, not just finite dilations.

## 3. Closed critical band: elementary semigroup proof

Set f_r=F_c(r,r). For r≥1 the map f↦f(x,1) on the space of order≥r has kernel exactly the multiple of y-1 times the order≥r-1 space on S_c(r-1). The image has dimension at most max(N_c(r)-r,0)≤1 by the same Vandermonde rank. Thus f_r=f_{r-1}+a_r with a_r∈{0,1}, and f_0=1. Set a_0=1 and A={r≥0:a_r=1}. An r belongs to A precisely when there is a supported order≥r Laurent polynomial whose specialization at y=1 is nonzero (including r=0).

A is additive: the product of witnesses has support in (r+s)T by convexity, order at least r+s, and nonzero specialization in the Laurent domain. If A={0}, f_r=1 for all r. Otherwise choose p>0 in A. In each residue class modulo p either no member exists, or its least member generates every larger integer in that class by addition of p. With finitely many residues, the indicator a_r is eventually p-periodic. Hence f_{r+p}-f_r is constant for all sufficiently large r. Sampling r=Wm preserves a constant step difference in the dilation index m. This establishes closed critical-band periodic linear growth without algebraic geometry, including the case that no positive multiple of the zero curve moves.

## 4. A thickening lemma (including nonreduced neighborhoods)

Let C be a reduced integral proper effective Cartier divisor in a smooth separated characteristic-zero Deligne–Mumford surface, with coarse curve C_0 projective integral. We require H^0(C,O_C)=k, and that every nonzero section of any positive tensor power of its conormal line bundle L=O(-C)|_C is nowhere vanishing. (For the application these assertions are proved below.) Let nC denote the subscheme/closed substack cut out by I^n for I=O(-C), n≥1.

If L has infinite order in Pic(C), then
$
 h^0(O_{nC})=1\quad(n\ge1).
$
Otherwise write p for its order. Define D to be the supremum of the positive integers ℓ such that O(-pC)|_{ℓ C} is trivial. The set is an initial interval, nonempty since ℓ=1 works; D may be infinity. Then, exactly for every n≥1,
$
 h^0(O_{nC})=1+\#\{a:1\le a<n,\ p\mid a,\ n-a\le D\}.
$
Thus if D=infinity the dimension is 1+floor((n-1)/p); if D is finite and n>D, it is 1+floor((n-1)/p)-floor((n-D-1)/p). In particular the sequence has eventually constant step difference at step p (1 in the infinite case, 0 in the finite case).

**Proof.** Filter H^0(O_{nC}) by its subspaces H^0(I^a/I^n), a=0,...,n. The successive quotient injects into H^0(C,I^a/I^{a+1})=H^0(C,L^a). At a=0 it has dimension one, since constants lift. For a>0, any nonzero section of L^a is nowhere vanishing, trivializes L^a and is unique up to scalar. Consequently nonzero graded pieces are possible only for p|a (none if L has infinite order). For ℓ=n-a, the sheaf I^a/I^n is the invertible sheaf O(-aC)|_{ℓ C}, considered on ℓ C. A section with nonzero leading term trivializes that line bundle on ℓ C: its reduction is a trivialization, so it is a unit in every local ring by nilpotence/Nakayama. Conversely a trivial line bundle has such a section. Thus the graded piece is one-dimensional exactly when this line bundle is trivial.

It remains to show that for a=kp, k≥1, triviality on ℓ C is independent of k. The kernel of Pic(ℓ C)→Pic(C) is torsion-free. In fact J=I/I^ℓ is nilpotent, and
$
 1→1+J→O_{ℓ C}^{\times}→O_C^{\times}→1.
$
On the étale site (nilpotent thickenings have the same étale site), the finite logarithm and exponential give an isomorphism of abelian sheaves 1+J≅J, because the base field has characteristic zero. All global units on C are scalar and lift as constants. The long exact sequence therefore identifies the kernel of Pic restriction with H^1(ℓ C,J), an additive k-vector space. It has no nonzero finite-order element. The class of O(-pC)|_{ℓ C} is in this kernel, so its k-th tensor power is trivial iff it is itself trivial. This proves the claimed description of all graded pieces, hence the dimension formula. The argument works without C smooth or normal and without any assumption that a multiple of C induces a fibration. This explicit torsion-free lifting argument is related to the classical Ueda-type obstruction theory but uses only nilpotent units and the Picard sequence.

## 5. Interior critical band via the zero curve

Let Y be the normal projective toric surface of P, H its ample Cartier polygon divisor and X its blowup at the identity of the dense torus, E exceptional. The surface X has only finite quotient singularities: every 2-dimensional toric cone is simplicial and the blowup center is smooth. It is rational, has rational singularities, and H^1(O_X)=H^2(O_X)=0, either by resolution and rationality or by toric cohomology and the smooth-point blowup. It is normal Cohen–Macaulay (normal surfaces are S2), with reflexive dualizing sheaf O(K_X), so Serre duality for line bundles applies even if K_X is not Cartier.

The section (y-1)^W of H has Newton segment [(0,0),(0,W)] inside P. This segment meets every edge: in the distinct-projection case it meets both lower edges at the origin and the top edge at (0,W); in the tied case it is the vertical edge and meets both remaining edges at its endpoints. Therefore the section has no toric boundary component: along each toric prime boundary the vanishing order is the minimum facet slack of its Newton exponents, which is zero. Its torus zero set is the irreducible primitive binomial y=1 with multiplicity W. At the blowup center its order is exactly W, so the strict transform C_0 of the binomial closure satisfies
$
 D_0:=W C_0\sim H-WE
$
as an effective Cartier divisor. (No other components.) Since H²=W², H·E=0 and E²=-1, D_0²=0, hence D_0·C_0=0.

We address explicitly the possible non-Cartier nature of C_0. Let π:𝓧→X be the canonical smooth Deligne–Mumford stack of the quotient surface; it is an isomorphism over the smooth locus, with finite linearly reductive stabilizers. This standard construction is described in Fantechi–Mann–Nironi, *Smooth toric Deligne-Mumford stacks*, Remark 4.9 (also Geraschenko–Satriano, *A Bottom Up Characterization of Smooth Deligne–Mumford Stacks*, §2). Equivalently one can take the smooth canonical toric stack of Y and blow it up at the same smooth torus point. Let C be the reduced inverse-image divisor of C_0. It is integral (the underlying topological map of a coarse space of a finite-inertia stack identifies geometric points, and the dense smooth generic point of C_0 has trivial stabilizer). It is Cartier on smooth 𝓧, since on the regular étale atlas each reduced codimension-one divisor is locally principal. The pullback of D_0 is W C: the multiplicity along each codimension-one branch is W because π is an isomorphism at the generic point, and equality of Cartier divisors is determined in codimension one on the normal atlas.

We spell out the two descent facts used. The stack is tame in characteristic zero, so π_* is exact on quasi-coherent sheaves and π_*O_𝓧=O_X (Abramovich–Olsson–Vistoli, *Tame stacks in positive characteristic*, Theorem 3.2). Locally these are the exactness of finite-group invariants by averaging. Hence π_*O_{mW C}=O_{mD_0}, by the short exact sequence for the pullback of the Cartier divisor mD_0 and the projection formula. Also the invariant quotient of the reduced inverse image is the reduced coarse curve C_0: on a quotient chart the ideal of the reduced inverse image contracts to the prime/radical ideal of C_0, and invariants are exact. Thus π_*O_C=O_{C_0} and H^0(C,O_C)=k.

The conormal L=O(-C)|_C has L^W=π^*(O_X(-D_0)|_{C_0}), a pullback of degree zero on the projective integral curve C_0 because D_0·C_0=0. If s is a nonzero section of L^a, a>0, then s^W is a nonzero section of the pullback of O_X(-aD_0)|_{C_0}. It descends by the projection formula and π_*O_C=O_{C_0} to a nonzero section of a degree-zero line bundle on C_0. Such a section is nowhere vanishing: its zero scheme would be an effective Cartier divisor of positive length/degree, contradicting degree zero. Thus s^W, and therefore s, is nowhere vanishing. All hypotheses of §4 hold. It follows that
$
 g_m:=h^0(O_{mD_0})=h^0(O_{mW C})
$
has eventually constant step difference in m (sample the formulas of §4 at n=Wm). This controls singular curves and the non-semiample cases, not just torsion and moving divisors.

We now identify the interior order space. Interior lattice points of mP are the monomial sections of O_Y(K_Y+mH) because K_Y is minus the sum of toric boundary primes. Vanishing to order d at the smooth center yields sections of O_X(K_X+mH-(d+1)E), using K_X=π_blowup^*K_Y+E. This is a rank-one reflexive sheaf; no assumption of Cartier K_X is made. For d=Wm-1 it is O_X(K_X+mD_0). The Cartier sequence
$
 0→O_X(-mD_0)→O_X→O_{mD_0}→0
$
and H^1(O_X)=H^2(O_X)=0 give H^1(O_{mD_0})≅H^2(O_X(-mD_0)). Serre duality identifies the dimension of the latter with h^0(O_X(K_X+mD_0))=F_i(Wm,Wm-1). Since O_{mD_0} is supported in dimension one,
$
 F_i(Wm,Wm-1)=g_m-1+\chi(O_X(K_X+mD_0)).
$
Indeed χ(O_X)=1 and χ(O_X(-mD_0))=χ(O_X(K_X+mD_0)) by duality in dimension two.

For all sufficiently large m, the last Euler characteristic is exactly
$
 \#(\operatorname{int}(mP)\cap\mathbb Z^2)-\binom{Wm}{2}.
$
To see this, push the sheaf to Y as O_Y(K_Y+mH) tensored with the ideal of the smooth point to power Wm-1, with no higher direct images: the usual blowup formula for O_X(-dE), d≥0, holds on the smooth neighborhood where the canonical sheaf is invertible, and elsewhere the blowup is an isomorphism. The quotient has length d(d+1)/2 on a regular 2-dimensional local ring. Serre vanishing for the ample H gives the untwisted Euler characteristic equal to the interior lattice count. By Pick, writing B for the number of boundary lattice points of P, this is ((W-B)m)/2+1. Therefore the interior critical value is
$
 F_i(Wm,Wm-1)=((W-B)m)/2+g_m
$
for sufficiently large m. It has an eventual constant step difference (possibly zero), as required.

## 6. Exact form of the denominator

Write r=Wm and z=tq^W. For m≥1 the closed and interior lattice counts are L_c(m)=(W²m²+Bm+2)/2, L_i(m)=(W²m²-Bm+2)/2. The closed coefficients h_c(m,d)=F_c(r,d)-F_c(r,d+1) are d+1 for d≤r-2, zero for d>r, and at d=r-1,r are respectively
$
 ((B+W)m)/2+1-f_r,\qquad f_r.
$
For interior, at all sufficiently large m (so r≥2), coefficients are d+1 for d≤r-3, zero for d≥r, and at d=r-2,r-1 respectively
$
 ((3W-B)m)/2-F_i(r,r-1),\qquad F_i(r,r-1).
$
These follow by subtracting successive full-jet dimensions in the low band. For r=1 or m=0 use the actual finite Hilbert polynomial instead; finitely many such changes cannot affect the denominator.

The base sum of the coefficients d+1 for 0≤d<Wm, m≥1, has denominator (1-t)(1-z)^2: write d=Wj+b with 0≤b<W, so m≥j+1, and sum
$
 \sum_{b=0}^{W-1} q^b\frac{t}{1-t}\sum_{j\ge0}(Wj+b+1)z^j.
$
Each actual series differs from this base sum only in finitely many rays d=Wm+e, e∈{-2,-1,0}, plus finite initial terms. On every such ray the correction has eventually constant step difference for some positive integer period; take a common multiple K of the finitely many periods for both series. For any integer sequence b_m satisfying b_{m+K}-b_m=constant for m≫0, multiplication of its generating series by (1-z)(1-z^K) kills all sufficiently late coefficients: the coefficient is the difference of two consecutive step differences. The same holds for a ray with monomial factor q^e; starting at m sufficiently large ensures polynomial exponents, and multiplication by the displayed binomial factors never introduces negative exponents. Thus all corrections have integer polynomial numerators over (1-z)(1-z^K). Since (1-z) divides (1-z^K), the base denominator divides (1-t)(1-z)(1-z^K). This proves the stated common denominator over Z[t,q]. At q=1 each series specializes to the ordinary Ehrhart series with pole of order three at t=1, by its quadratic lattice count; any binomial factor with positive t-exponent contributes only one. Hence three is minimal.

## 7. Lean evidence and scope

[EqualityWidth45.lean.gz.b64](EqualityWidth45.lean.gz.b64) decodes to Lean source Git blob c560eb80b29748a38f8ee26aff3ffa3760f14fc6. The encoded blob is 607cf304ef1458d22e0065939bf802f2d4b832db. Reproduce:

    base64 -d EqualityWidth45.lean.gz.b64 | gzip -d > EqualityWidth45.lean
    lean --error=hasSorry -DwarningAsError=true EqualityWidth45.lean

Tested Lean 4.36.0-rc2 b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a, Std only, strict PASS; 13 printed axiom reports, each among propext, Classical.choice, Quot.sound. The module proves the variable-integer floor/count bounds, low/high order inequalities, arbitrary additive-set eventual periodicity (finite residue threshold argument), cumulative constant step difference, finite/infinite thickening floor-period formulas, sampling and eventual numerator cancellation. The Vandermonde bridge, actual algebraic geometry, Picard exact sequence, descent, and Serre duality are analytic proofs above, not claimed end-to-end kernel-checked. In particular no numerical ranks on finite dilations stand in for the all-order argument.

Sources: [Reiner–Rhoades arXiv:2407.06511v3](https://arxiv.org/abs/2407.06511), Conjecture 1.1 and definitions (8),(9); Cavey [arXiv:2508.19176](https://arxiv.org/abs/2508.19176) for the closed section identification; [Fantechi–Mann–Nironi DOI 10.1515/CRELLE.2010.084](https://doi.org/10.1515/CRELLE.2010.084), Remark 4.9 for canonical stacks; [Geraschenko–Satriano](https://academic.oup.com/imrn/article/2017/21/6469/3061093) for the same construction; [Abramovich–Olsson–Vistoli](https://aif.centre-mersenne.org/item/?id=AIF_2008__58_4_1057_0), Definition 3.1 and Theorem 3.2 for exact tame descent. The finite-neighborhood argument is closely related to Ueda's classical torsion-normal-bundle obstruction theory; the proof is supplied directly and no priority over this older mechanism is claimed. Focused 2026-12-12 searches for equality-width graded Ehrhart rationality and thickenings found no earlier exact common three-factor theorem. This is scoped search evidence, not absolute priority or independent review. A44's strict-width/negative-curve results are credited as the starting point. General rationality remains open for triangles outside those and this equality-width class; this is a partial result, not a counted complete original solution.