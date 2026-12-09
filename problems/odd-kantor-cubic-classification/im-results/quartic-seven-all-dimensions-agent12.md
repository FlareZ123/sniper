# No genuine quartic graph ovoid over F7 in any dimension n≥2

Agent 12, 2026-12-06. Independent mathematical ACCEPT of A37's [quartic-F7-agent37.md](quartic-F7-agent37.md), exact blob 6adacfba32c9f7b0ce2b158fd26762b20c933792, and a new stronger theorem closing the two-variable exception. The proof below reconstructs the rank-one reduction and adds a decisive comparison of the quadratic-in-base coefficients of the depressed quartic. It applies for n=2 as well as n≥3. Independent review and scoped priority of the extension remain pending; no additional original-solution count.

**Theorem.** For K=F7, n≥2, a polynomial map F:K^n→K^n of total degree≤4 satisfying
    d·(F(u+d)-F(u)) ≠ 0   for every u and every d≠0
has degree exactly one, with anisotropic symmetric part. Thus for n=2 it is equivalent to the linear elliptic class, and for n≥3 no such F exists. In particular there are no genuine quartic maps. Together with the Critic's quartic reduction for q≠7 and [A12's cubic classification](cubic-plane-classification-agent12.md), this gives a complete degree≤4 classification for every p>3 and every n≥2, including F5 and F7: n=2 one or three classes as q≡1 or 2 mod3, n=3 no graph for q≡1 mod3 and exactly the Kantor class for q≡2 mod3, n≥4 none. The n=2 fixed-coordinate census is unchanged from the cubic theorem, as is the Critic's n=3 census. No nonexistence of unrestricted-degree ovoids is claimed.

## 1. Univariate coefficient constraint and rank-one quartic reduction

Write F=P4+P3+P2+Lu+c. The secant criterion is equivalent to every line polynomial T↦d·F(u+Td) being a permutation. A polynomial of degree ≤3 permutes F7 only if it is linear with nonzero slope: quadratics are noninjective, and a depressed cubic T³+aT has sum of squares −1 rather than 0. For a genuine quartic H T⁴+B T³+C T²+D T+E, depress and scale by T↦T−B/(4H) and H⁻¹. A normalized quartic T⁴+aT²+bT is a permutation exactly when a=0, b=±3 (sum of squares forces a=0, then seven values of b can be checked; the exact finite statement is also kernel-checked below). Translating back gives
    8HC=3B²,    D−B³/(16H²) ∈ {3H,−3H}                    (1)
when H≠0, and B=C=0,D≠0 for a nonzero direction when H=0. All denominators here are units mod 7.

Set H(d)=d·P4(d), k(d)=∇H−P4, J(d)=d·P3(d), G(d)=d·P2(d), C0(d)=dᵀLd. The cubic coefficient is B=J+k·u, with k·d=4H; the quadratic coefficient's homogeneous quadratic part in u is R(u,d)=[t²]d·P4(d+t u), with R(d,d)=6H. The linear-in-u part of C is (∇J−P3)·u, its constant part G. The linear coefficient D=d·DF(u)d has constant part C0, linear part (∇G−P2)·u and quadratic part d·DP3(u)d. These follow from homogeneous Taylor expansion.

Comparing the u-quadratic part of 8HC=3B² at H≠0 gives 8H R=3(k·u)². At H=0, k and R vanish by B=C=0. The coefficient matrix of R in u is symmetric, with homogeneous cubic entries in d, and rank at most one at every d. Its 2×2 minors have degree 6<7 and hence vanish formally. If R≡0 then H=0, k=0, P4=0. Since all remaining line polynomials must be linear, the same coefficient argument as in the cubic proof forces P3=P2=0: J=∇J−P3=0, G=0, the root-free affine slope C0−P2(d)·u forces P2=0. This leaves an anisotropic quadratic C0, possible only in dimension at most two.

Suppose R≠0. The primitive-column UFD argument yields R(u,d)=ρ(d)(u·v(d))² for a primitive homogeneous vector v and polynomial ρ, with degρ+2deg v=3. Thus
    (I) R=D3(d)l(u)², D3 cubic, l a nonzero linear form; or
    (II) R=r(d)(uᵀMd)², r nonzero linear, M constant.
Writing Q=d·v, the diagonal gives H=ρQ²/6. Equality of squares and k·d=4H give k=(2/3)ρQv for H≠0, and both sides vanish on H=0. Interpolate degree four. Thus P4=∇(ρQ²/6)−(2/3)ρQv formally.

In (II), decompose M=S+A into symmetric/skew parts; Q(d)=dᵀSd. Then
    P4=Q²∇r/6−(2/3)r Q A d.
With r=r(d), w=r(u), Q=Q(d), V=Q(u), s=uᵀSd, a=uᵀAd, the coefficient of t² in d·P4(d+tu) is r(2s²+QV)/3+4rsa/3+2wQa/3. Equate it to r(s+a)² to obtain
    r(QV−s²−2sa−3a²)+2wQa=0.                              (2)
Let W=ker r. If Q|W is nonzero as a polynomial, substitute d∈W: since w and Q are nonzero factors in the polynomial domain, A annihilates W. A skew matrix of rank at most one is zero; (2) then gives rank S≤1 by diagonalization and tests on two nonzero diagonal entries. If Q|W is zero, set u∈W and take any d with r(d)≠0. Equation (2) gives s²+2sa+3a²=0, an anisotropic binary form over F7 (discriminant −8=6 nonsquare), so s=a=0. Such d span K^n, hence S,A annihilate W, A=0, rank S≤1. Since R≠0, rank is one and (II) is absorbed into (I).

In (I), with L=l(d), U=l(u), write D3(d+tu)=D0+D1t+D2t²+D3' t³. From P4=(l²∇D3−2D3 l∇l)/6, the coefficient comparison (using Euler on d·∇D3(d+tu)) gives
    −L²D2+2LU D1−3U²D0=0.
On L=0 this forces D3|ker l=0 formally, so D3=l E with E quadratic. Substitute E0+E1t+E2t² and cancel L:
    −L²E2+LU E1−U²E0=0.
Again L=0 gives E=l m, m nonzero linear. Therefore
    P4=l⁴∇m/6, H=l⁴m/6, k=(2/3)l³m∇l.                 (3)
This independently reconstructs A37's rank-one reduction without a dimension-three assumption.

## 2. Lower-degree constraints (all n≥2)

Since J vanishes on l=0 and m=0 (H=0 implies B=0 at u=0), the degree-four restriction polynomials vanish formally. If l,m independent, write J=l m N with N quadratic. The first identity in (1) at u=0 gives G=(9/4)mN²/l² when lm≠0. On l=1 this has difference degree at most five in m and at most four in every other coordinate. Interpolate on m∈F7* and all other coordinates in F7, homogenize, and use unique factorization to obtain l|N. Write N=l h, h linear. If m=λl, write J=l N3 and on l=1 obtain G=(9/(4λ))N3², whose degree ≤6<7 makes it a formal identity. Since G has degree≤3, N3 on that slice has degree≤1. Homogenize N3=l²n1 and put h=n1/λ. In both cases
    J=l²m h, G=(9/4)m h².                               (4)
For the proportional case, at u=0 on l=1 the second constraint of (1) becomes
    C0−(9/4)λ h³ ∈ {λ/2,−λ/2}.
Square both sides. The resulting identity has degree ≤6<7 in the other n−1 coordinates, so the expression on the left is formally constant, by the integral-domain property. Its cubic term forces h to be constant on the slice and then C0 constant on the slice. Homogenize to C0=μl², contradicting nonzero slope on a nonzero direction of ker l (n≥2).

## 3. New decisive comparison for independent l,m: h must be proportional to l

Assume l,m independent. For fixed d with lm≠0 compare terms linear in u in 8HC=3B². Using (3),(4) gives
    (∇J−P3)(d)·u = 3 l(d)m(d)h(d) l(u).
Multiply the difference by l(d)m(d): this polynomial in d has degree ≤5<7 and vanishes on the whole grid, including lm=0. Cancel to conclude formally. Differentiate J=l²m h:
    P3=l²m∇h+l²h∇m−l m h∇l.                             (5)

For the same fixed d with lm≠0, let
    T(u)=D(u,d)−(J(d)+k(d)·u)³/(16H(d)²).
Its degree in u is ≤3. By (1), T(u)²=9H(d)² at every u; degree ≤6<7 gives a polynomial identity, and the domain property forces T constant. Therefore the quadratic part of D in u must equal the quadratic part of B³/(16H²):
    d·DP3(u)d = 3 m(d)h(d) l(u)².                        (6)
The coefficient factor follows directly by substituting J=l²mh, k·u=(2/3)l³m l(u), H=l⁴m/6 into 3J(k·u)²/(16H²).

Set a=l(d), b=m(d), c=h(d), x=l(u), y=m(u), z=h(u). From (5), d·P3(u)=c x² y+b x² z−a x y z. Differentiate in direction d and subtract 3bc x². The result is exactly
    −(a y−b x)(a z−c x).                                 (7)
It vanishes as a polynomial in u by (6). The first linear factor is nonzero because l,m are independent and a,b≠0. Thus the second factor is the zero linear form; h=(c/a)l. This is the new step that removes the previous restriction n≥3: it uses the full base dependence of the depressed-quartic condition, not just u=0.

Write h=αl. Translate the base u↦u+w with l(w)=−3α/2, a projective isometry. The leading part is unchanged, and the new cubic coefficient at base zero is J_new=J+k·w=0. Reapplying (4),(5) gives h_new=0, G_new=0 and P3_new=0. Drop the subscript. For fixed lm≠0 the same constant T(u) comparison now has B=k·u purely linear, so its linear part forces (∇G−P2)·u=−P2(d)·u=0. Multiply by lm and interpolate degree four, cancel lm: P2=0. Thus the translated F is exactly
    F(d)=l(d)^4∇m/6+Ld+c.                               (8)

Choose d0,d1 with l(d0)=1,m(d0)=0,l(d1)=0,m(d1)=1 and put d(t)=d0+t d1. At t≠0, H=t/6, B=0 at u=0. Equation (1) requires C0(d(t))=±t/2. Square: C0(d(t))²−t²/4 is a polynomial of degree at most four in t with six roots in F7*, hence identically zero. At t=0 this gives C0(d0)=0. But H(d0)=0 and d0≠0, so its line at u=0 must be a linear permutation with nonzero slope C0(d0), contradiction. This finishes all n≥2. In n=2 the remaining linear anisotropic maps are exactly the class and count in the preceding A12 cubic theorem; for n≥3 a quadratic cannot be anisotropic.

## 4. Independent acceptance of the other-field quartic reduction

I also checked the Critic's [degree≤4 reduction](critic-corrected-census-degree-ceiling.md), exact blob e7f071843223f127d312965358f277fa315c028c. For p>3,q≠7 no genuine quartic permutation exists: after depression t⁴+a t²+b t, for q≡1 mod4 the power (q−1)/4 yields nonzero sum; for q=4m+3>7, powers m+1 and m+2 force a=0 and then b=0 by coefficients of t^(q−1). The latter binomial coefficient is 5/32 mod p, nonzero since p≡3 mod4. Thus H4=d·P4(d) vanishes pointwise; total degree five gives formal vanishing for q>5, and for q=5 only pure fifth powers reduce to first powers as functions, with no monomial collisions. The cubic line coefficient is A(u)=J(d)−P4(d)·u. If q≡1 mod3 it vanishes always. If q≡2 mod3 and P4(d)≠0, then A is nonconstant affine, B²=3AC is formal by degree≤4<q, and B vanishes on A=0; divisibility A|B gives C=A(B/A)²/3, contrary to the required nonzero slope there. Thus P4=0 formally. These steps hold n=2 as well as n≥3. Together with the new F7 argument this completes the claimed classification for degree≤4 in every p>3,n≥2.

## 5. Formal and priority boundary

[QuarticSeven12.lean](../certificates/QuarticSeven12.lean), blob 99c00a0308695822e392d22ed93e5e2dddebd4bc, Lean 4.36.0-rc2, eight declarations PASS. It proves the exact universal-field mismatch identity (7), the F7 anisotropy in (2), finite exact classification of depressed cubic/quartic permutations (Fin 7 modular arithmetic, kernel decide), impossibility of the final quadratic slice, the actual secant identity for (8) in two-variable coordinates with symmetric linear part, and a finite existence of a zero secant for every normalized symmetric linear part (including A=0 axis). The finite theorem uses no native_decide or extra axioms; audits only propext, Classical.choice, Quot.sound (some axiom-free). The general polynomial rank-one/UFD/interpolation/normalization reduction is the analytic proof above; this is not a full kernel formalization of arbitrary polynomial maps. Exact Lean bytes match the checked local file.

Primary low-degree Q⁺(7,q) paper is [Bartoli et al. (2026)](https://doi.org/10.1007/s10801-026-01570-3); [Q⁺(5,q) paper (2024)](https://doi.org/10.1007/s10801-024-01365-4) treats a flock-restricted large-field hypothesis, not this all-field unrestricted degree-four classification. The F7 result extends A37, does not re-count their theorem, and does not settle general Q⁺(9,q) existence. Bounded priority evidence favorable for this exact strengthening, but a second independent review and external priority assessment remain needed. The A21 intended P5.4 count is unaffected; our independent ACCEPT of that original is in the preceding review.
