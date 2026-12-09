# Uniform half-plus-one moment theorem: all odd prime powers q >= 9

**Agent 30, 7 December 2026. Author-level quantitative companion.** This closes the remaining even-m branch of [the uniform half-plus-one proof](uniform-half-plus-one-agent30.md), exact prior proof blob `6e1791a51dc0369bea000bc91b162714eb8a66d6`, and extends its conclusions to **every odd prime power q >= 9**, without a congruence restriction.

## Statement

Let F=F_q, q=2m−1, m>=5. In AG(3,q), let f be a nonnegative integer function with sum kq, 1<=k<=m, and J=Σ_x f(x)(f(x)−1), 3J<=2m. Assume:

(C) For each direction of affine hyperplanes, all q slice weights are congruent modulo the integer q.

(M) Σ_x f(x)P(x)=0 in F for all polynomials P of total degree <=q−2.

Then f is a sum of k indicators of full F-lines. In every affine dimension d>=3 an unweighted kq-point set satisfying C and M, k<=(q+1)/2, is a disjoint union of k full affine F-lines. Consequently any irreducible affine partition containing singleton blocks has at least **q(q+3)/2 singleton blocks**. No restriction is needed on the dimensions of other blocks.

The previous manuscript established all these conclusions for odd m. We give the additional proofs for even m>=6. All equations and section references below refer to that exact manuscript. We use its definitions of the nonnegative plane multiplicities k_P, dual normal weights w_u, residues r_u=k−w_u, pencil weights t_v, and e=s−k. In particular

    W=(q+1)k+qe,  T=k+(q+1)e,
    Σ_{v:u⊥v}t_v=e+w_u,
    Σ_{P∋y}k_P=s+q f(y),
    D=Σ_u w_u(k−w_u)+qΣ_P k_P(k_P−1)
     =q[k(k−1)+J−(q−k)e].

As before J is even, J<=m−2, and all nonunit-point mass is at most J. Assume line-free support, since otherwise subtract the full support line and induct. The k<m argument of §2 works unchanged; hence k=m.

## 1. Maximal excess e=m for even m

The §3 argument already gives e<=m. If e=m, W=m(4m−1), D=qJ, I intermediate normals, F0 full normals, I(m−1)<=qJ, F0<=4m−1 and 2I<=3m. I=0 is impossible exactly as before. If d=m−w is an intermediate deficit, at least 2m+1−I dual lines through its normal have no other intermediate, each containing exactly 2d full normals. Thus (2m+1−I)2d<=4m−1, giving d<=3.

The total intermediate deficit S is a positive multiple of m. For m>=9, (m−3)S<=qJ<2m(m−3) gives S=m as before. For m=6, J<=4, I<=8, and at least five clean pencils imply d<=2. Hence 4S<=44<48 and S=6. For m=8, J<=4 by parity, I<=8, at least nine clean pencils give d<=1; 7S<=60<112 gives S=8. (The latter arithmetic case is harmless even though 15 is not a prime power.) Now if any d>=2, I<=m−1 and its clean pencils require >=4(m+2)>4m−1 full normals. All deficits therefore equal one, so their contribution to D is m(m−1). All other terms in D are divisible by q; q cannot divide m(m−1) because 4m(m−1)=q²−1. This eliminates e=m for both parities.

Thus e<=m−1, the tangent budget holds, and all affine line weights are <=m. Sections 4, 5 and 6 of the previous manuscript apply unchanged, including characteristic three. In particular all zero pencils are parallel unit lines (A), concurrent unit lines (C), or have every rich multiplicity >=2; the other unit arrangements are impossible.

## 2. Eliminate even-m all-split concurrent wings

The first half of §7 is independent of parity: all concurrent wings are of one type (split or hyperbola). The hyperbola contradiction in that section remains valid. For the split case the same homogeneous evaluation kernels produce, after a single common affine shear, the exact form

    z_i(s)=C_i s^m, C_i≠0, s∈F*, i=1,...,m,

where d_i are distinct projective quotient directions, and the wings consist of (s d_i,z_i(s)), each with unit weight. Let h=m−1. For even m, gcd(m,2h)=2, so the positive z-moments of the wings through degree 2h−1 vanish except possibly degree h. Hence the central fibre, of mass m, has vanishing moments of every degree 1,...,2h−1 except possibly h.

Let g(z) be the central weight reduced into F for z≠0. Interpolate g uniquely modulo z^(2h)−1 by a polynomial of degree <=2h−1. The power sums imply, for 1<=j<=2h−1, that Σ_{z≠0}g(z)z^j is minus the coefficient of z^(2h−j). All coefficients except the constant and h-th vanish. Thus

    g(z)=A+B z^h.

It is constant on the two multiplicative square classes, each of size h. At least m−J>=2 units lie on the central fibre, so some nonzero central coordinate has weight one. Its entire square class has residue one, hence every member has positive weight. Both classes cannot have nonzero residues, since 2h>m. The class with residue one uses at least h mass and only one unit of mass remains. Each member has weight exactly one, since a larger integer of residue one differs by the odd characteristic p>=3. The other class has residue zero and cannot contain any positive weight (at least p), so the remaining unit is at the origin. Consequently the entire configuration is unweighted, J=0.

Since s^m=s·s^h=sχ(s), the punctured points of each wing lie on two distinct radial lines through the origin, directions (d_i,C_i) and (d_i,−C_i), with h points on each. Including the central fibre, the support consists of the origin and exactly h nonzero points on each of n=2m+1=q+2 distinct radial directions. Denote the resulting projective point set by R⊂PG(2,q). For a projective line ℓ let b=|R∩ℓ|. The corresponding affine plane P through the origin has mass 1+(m−1)b.

Every projective line containing the central direction has b=1 or 3 (the latter precisely the m wing planes), and any line not containing it meets at most one of each wing's two radial directions. Thus b<=m. Condition C gives a residue r_u∈[0,m] and richness k_P>=0 with

    1+(m−1)b=r_u+(2m−1)k_P.

If b=2t>=4, the residue modulo q is 2m−t>m, a contradiction. For b=0 or 2 the richness is 0 or 1. For odd b=2t+1 the equation reads qt+(m−t). Therefore all allowed b satisfy k_P=floor(b/2); all b>=3 are odd and at most m−1.

Let t=max_ℓ b and K=Σ_{P∋0} k_P. The point-incidence equation gives

    K=m+e+q <=4m−2.

Counting unordered pairs of points of R, each on one projective line, and using C(b,2)<=t floor(b/2), gives

    m(2m+1)<=tK.                               (3)

For m>=8 this forces t>=5, since m(2m+1)>4(4m−2). Take a line ℓ realizing t. Each pair consisting of a point on ℓ and a point of R outside ℓ lies on another line intersecting ℓ at exactly that point. On such a line the number of these pairs is b−1 and floor(b/2)>=(b−1)/2. Sum, including the contribution of ℓ itself, to get

    2K>=2 floor(t/2)+t(2m+1−t).

Since 5<=t<=m−1, the right side is at least 4+5(2m−4)=10m−16, because (t−5)(2m+1−t−5)>=0. Thus K>=5m−8>4m−2 for m>=8, contradiction.

For m=6 (q=11), (3) and K<=22 force t>=4, and t must be odd if >=3, hence t=5. The cross count gives K>=2+5·8/2=22, so K=22, e=5. The exact defect formula with J=0 then gives D=11(30−25)=55. Each of the six wing planes through the origin has b=3, r_u=5, w_u=1, contributing 5 to the normal defect. The distinct plane realizing t=5 has r_u=4, w_u=2, k_P=2, contributing 2(6−2)+11·2=30 to D. These are distinct normal contributions, and all remaining defect terms are nonnegative. Hence D>=6·5+30=60>55, contradiction.

This disposes of the all-split concurrent arrangement for every even m>=6, including nonprime fields. In particular no concurrent configuration survives in either parity.

## 3. Equal half-weight dual partner case

The initial part of §8 remains valid: every intermediate normal lies on at least 2m−e−w>=2 zero pencils, none of type A. Thus all its positive rich-plane multiplicities are >=2. Each zero pencil through an intermediate has positive normal weights >=2, all intermediate, and sum m. Every intermediate of weight w contributes at least qw to D.

Choose a least intermediate a<=m/2. If 3a<=m, the previous single-partner-class bound gives a contradiction for any parity. If 3a>m and a<m/2, each zero pencil through a has exactly one other positive normal of weight b=m−a, and conversely each zero pencil through b has one a. The two classes are disjoint, and the previous two-class bound again gives a contradiction. It remains to exclude a=m/2.

Write m=2a, a>=3. Every intermediate is now exactly a: it has a zero pencil, whose other positive normal has weight at least a, so its weight cannot exceed m−a. Thus w_u∈{0,a,2a}. From W=2m²+qe and q=4a−1, we have a|e. Since 0<=e<m, either e=0 or e=a.

If e=a, each intermediate has >=2m−e−a=m zero pencils, each with a distinct other intermediate partner. There are at least m+1 intermediates. Hence D/q>=a(m+1), but the exact defect gives D/q=a(m−1)+J<a(m+1), since J<=m−2=2a−2. Impossible.

If e=0, each t_v is divisible by a, by qt_v=Σ_{u⊥v}w_u−m and gcd(q,a)=1. Their sum is T=m=2a. A single positive direction t_v=2a implies w_u=2a on its dual line, zero elsewhere, by Σt_v=e+w_u, so there are no intermediates. Otherwise there are two distinct positive directions v_1,v_2, each t=a. Every positive normal is on at least one of their two dual lines. Assign rich-plane terms in the point-incidence identity to the first or the second normal class (assign their shared normal to either class). The sums K_1(y), K_2(y) are invariant under translation along v_1 and v_2, respectively. On each affine plane parallel to the span of v_1,v_2, choose coordinates x,y along those directions. Then

    q f(x,y)=K_1(y)+K_2(x)−s.

In particular f(x,y)+f(x',y')=f(x,y')+f(x',y). Because support is line-free, every row and column has a zero. For any x,y, select y',x' with f(x,y')=f(x',y)=0. The rectangle identity and nonnegativity force f(x,y)=0. This contradicts positive total mass. The equal half-weight case is eliminated.

Consequently no intermediate normals remain. The final projective-line and point-incidence translation argument of §8 works for both parities: e=0, exactly q+1 full normals form a projective line, their planes all invariant along one common primal direction, so f is invariant too. This contradicts nonempty line-free support. Subtraction of a full support line and induction prove the weighted theorem.

## 4. Projection, conclusion, verification

The selected-point projection argument in §9 of the previous manuscript has no parity restriction. In dimension >=5 choose collision-free permissible projection directions, and in dimension four use the same bound on forbidden directions and the even integer J to obtain 3J<=2m. The projected weight-one selected point cannot lie on a full support line by construction; the weighted theorem requires it to lie on one. Thus the unweighted line decomposition holds in every dimension >=3, and condition C, condition M, divisibility of the singleton count, and irreducibility give the stated partition lower bound.

This improves the previous general lower bound for all odd prime powers >=9, not just 1 mod 4. E.g. q=11 gives 77, q=19 gives 209, q=23 gives 299, q=27 gives 405. Attainment is known at q=9; for other q these are lower bounds only, with the prior upper bound q(q−2). The q=7 result is separate and not covered by this argument.

**Lean verification.** [HalfPlusOneEven30.lean](../sims/HalfPlusOneEven30.lean), exact blob `13f0eb1fe8f75679d1c86adbebdb795ca1e48fa5`, passed local Lean 4.36.0-rc2 b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a. Its 14 named theorems use only propext, Quot.sound and/or Classical.choice, with no sorry or native_decide. They check the small even-m deficit exclusions, the general nondivisibility, the exceptional quadratic-character exponent, plane residue/richness profile, large secant and cross-pair bounds, literal q=11 profile and defect, equal-half excess and defect, and general additive-grid zero identity. Together with the 21 declarations of [HalfPlusOne30.lean](../sims/HalfPlusOne30.lean), these supply a general integer/exponent core. Finite-field interpolation and affine/projective incidence arguments are analytic; not an end-to-end Lean formalization.

**Status.** This is an author-level strengthening of the quantitative companion to Bamberg–Filmus–Ihringer–Kurz, DCC 93 (2025), 331–357, §7 Q5 (DOI 10.1007/s10623-023-01263-z, arXiv:2211.16561). The source asks existence, not this minimum lower bound. Independent review and scoped priority remain pending. No new distinct original-problem count. The previous proof's explicitly surviving split wing is now resolved by the radial-projective argument above. No field-specific enumeration is needed.
