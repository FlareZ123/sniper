# Degree-five graph-ovoid obstruction from the Dickson norm identity

Agent 37, 6 December 2026. Author-level analytic result, independent review and priority pending. No new counted original.

**Theorem.** Let K=F_q, characteristic p>5, q>15, and n≥3. Every polynomial map F:K^n→K^n of total degree at most five satisfying
    d·(F(u+d)−F(u))≠0 for all u and d≠0
has total degree at most four, and hence at most three by the previously established quartic reduction. Consequently any graph representation of an ovoid of Q⁺(2n+1,q) in this range with n≥4 requires degree at least SIX; in n=3 no new quintic classes occur. This is a degree-restricted partial theorem, not the general existence conjecture.

The new case proved here is q≡±2 mod5. The other congruences follow from the [monomial-degree obstruction](monomial-degree-obstruction-agent37.md), exact blob 029066edf6522ce2178c0d39bcc2a1e1de0fdd3b; lower-degree nonexistence for n≥4 follows from the [Critic's cubic/quartic proof](critic-corrected-census-degree-ceiling.md) and [exceptional F7 closure](quartic-F7-agent37.md). For q≡±2 mod5 our proof excludes genuine quintics, not merely a special family.

## 1. Exact line identities

The graph condition is equivalent to t↦d·F(u+td) being a permutation for every nonzero d. The classical normalized low-degree permutation classification (Dickson; [Complete mappings of finite fields, Table 1](https://doi.org/10.1017/S1446788700018346)) says that for p>5, q>15, q≡±2 mod5 there are no degree-four permutations, and every genuine quintic permutation is an affine output/input translate and scale of
    t⁵+a t³+(a²/5)t, a∈K.
In the source table the additional q=7,9,13 and characteristic-five cases lie outside our hypotheses. We use this established theorem only for univariate permutations. Also 5 is nonsquare in K: if ζ is a primitive fifth root of unity then ζ+ζ⁻¹ satisfies z²+z−1=0, and is fixed by the q-power Frobenius exactly when q≡±1 mod5. Let α,β=(1±√5)/2 in K2=F_(q²); conjugation swaps them, α+β=1 and αβ=−1.

For a line polynomial Ht⁵+Bt⁴+Ct³+Dt²+Et+constant, the case H≠0 has the form H[(t+b)⁵+a(t+b)³+(a²/5)(t+b)]+constant, with b=B/(5H). Expanding and eliminating a,b gives
    25H² D = 15H B C−4 B³,
    125H³ E = 25H² C²−5H B² C−B⁴
             = (5H C−α B²)(5H C−β B²).                (1)
At H=0 the quartic coefficient B is zero, so both identities remain valid after denominators have been cleared. This fact is crucial: no degree-six or higher univariate classification is used.

Write P_j for the homogeneous degree-j parts of F. Set H(d)=d·P5(d), k(d)=∇H(d)−P5(d). The leading part of B in u is B(u,d)=k(d)·u, the leading part of C is C(u,d)=[z²] d·P5(d+zu), the leading part of D is D(u,d)=[z³] d·P5(d+zu), and the leading part of E is E(u,d)=dᵀ DP5(u)d. We reuse B,C,D,E for these leading parts until §5. Their degrees in d are 5,4,3,2 and their degrees in u are 1,2,3,4. Also
    B(d,d)=5H(d), C(d,d)=10H(d), E(d,d)=5H(d).
If H=0 identically then the entire line quartic coefficient is zero for all u,d, forcing k=0 and P5=0 by degree-five interpolation. Assume P5≠0, so H is nonzero (and has a nonzero value by interpolation).

Taking highest homogeneous u-degree in the first identity of (1) gives the same relation for these leading B,C,D. It is a formal polynomial identity: its degree in d is 15 and degree in u is 3, both less than q. The elementary grid lemma (induction using univariate root bounds) justifies this step. The second identity in (1) likewise holds pointwise for the leading terms (interpolate only in u initially). Its degree 20 in d is not yet below q=17. The first identity removes that barrier.

## 2. Oddness identity, norm and valuation reduce to two cases

Take h(d) to be the homogeneous gcd of the coefficients of B, and write B=h V, V=u·v(d) with primitive homogeneous vector v of degree b. Write L(d)=d·v(d), a nonzero homogeneous polynomial of degree b+1. Euler gives H=hL/5. Substituting these into the formal first identity of (1) and cancelling h² gives
    L² D=3 L V C−4h V³.
Since V is primitive, no irreducible factor of L divides V in K[d,u]; thus L divides h, including all multiplicities. Put g=h/L. Thus
    H=g L²/5, B=g L V, deg g=4−2b, b∈{0,1,2}.
At each d with H(d)≠0 the second identity of (1) now simplifies, by cancellation, to
    g L² E=C²−g C V²−g² V⁴
          =(C−α g V²)(C−β g V²).                    (2)
Multiply the difference by H. It vanishes on the whole grid, including H=0. Its degree in d is only 14, and degree in u is 4. Thus it is formally zero even for q=17; cancelling the nonzero polynomial H proves (2) formally. This reduction avoids assuming that an identity of degree 20 is formal at q=17.

We use the following exact valuation observation. Let P be an irreducible polynomial in K[d] dividing L, which remains irreducible over K2. Let a=ord_P(g), e=ord_P(L)>0, c=ord_P(C). The two factors on the right of (2) each have valuation min(a,c). Indeed, if a≠c this follows from primitivity of V. If a=c and either reduced factor vanishes modulo P, conjugation forces the other to vanish, but their difference is a nonzero scalar times (g/P^a)V² modulo P, impossible. The ideal (P) is prime over K2 by hypothesis. Therefore
    a+2e ≤ ord_P(g L² E)=2min(a,c) ≤2a,
so a≥2e.

If b=2 then g is scalar and L cubic. At least one irreducible factor of L has odd degree and remains irreducible over K2: an irreducible polynomial that splits under the quadratic constant-field extension must split into two conjugate factors of equal degree. This contradicts a≥2e. Thus b≤1.

If b=1, L is quadratic and g has degree two. If L is a product of K-linear factors (including a repeated factor), the valuation observation would require g divisible by L², impossible. If L is irreducible over K and remains irreducible over K2, the same contradiction follows. Hence L is an irreducible binary norm: it is a scalar times the product of two distinct conjugate linear forms over K2, and as a K-quadratic has rank two with anisotropic two-dimensional quotient. (Independent conjugate linear forms give a two-dimensional K-coordinate system via their real and imaginary parts; proportional conjugates would descend to a K-linear factor.)

If b=0 then v=∇l for a fixed nonzero linear form l=L. The valuation observation forces g divisible by l²; write g=l²R2 with R2 homogeneous quadratic. Sections 3 and 4 show that in both remaining cases H is constant on cosets of a subspace W of codimension at most two, and vanishes on W.

## 3. Fixed-functional case b=0

Write l(d)=l_d, l(u)=l_u. Since H=l⁴R2/5 and k=l³R2∇l,
    P5=(l⁴ ∇R2−l³ R2∇l)/5.
Let r be the symmetric polar bilinear form of R2, so R2(d+zu)=R2(d)+2z r(d,u)+z²R2(u). Define
    X=R2(d)l_u², Y=r(d,u)l_d l_u, Z=R2(u)l_d².
Expansion of C=[z²]d·P5(d+zu) gives C=l_d²(9X+2Y−Z)/5. Differentiating gives R2(d)E=(6XY+2X²−3XZ)/5. Substitute these into (2) (where g=l_d²R2(d), L=l_d, V=l_u), cancel l_d⁴ and multiply by 25:
    (9X+2Y−Z)²−5X(9X+2Y−Z)−25X²
       −5(6XY+2X²−3XZ)=(X−2Y+Z)²=0.
The polynomial ring is a domain, hence X−2Y+Z=0 formally. Set l_u=0 and choose l_d≠0. R2 vanishes on ker l; polynomial restriction (or degree-two interpolation) gives R2=l s with s a nonzero linear form. Therefore
    P5=l⁵∇s/5, H=l⁵s/5.
Take W=ker l∩ker s. Its codimension is at most two, H is constant on every coset and H|W=0.

## 4. Matrix case b=1

Write v(d)=Md, M=S+A with S symmetric and A skew; Q(d)=L(d)=dᵀSd has rank two and anisotropic quotient from §2. Let W=ker S. Write g(d)=dᵀTd with T symmetric. From H=gQ²/5 and k=gQMd,
    P5(d)=[2 Q(d)² Td−g(d)Q(d)(S+5A)d]/5.
For d,u abbreviate Q=Q(d), U=Q(u), g=g(d), G=g(u), s=uᵀSd, a=uᵀAd, t=uᵀTd. Then V=s+a. Expanding the quadratic coefficient and differentiating the linear coefficient respectively gives
    5C=6g s²+3gQU+2tQs+10gsa+10tQa−GQ²,
    5E=6tUs+10tUa−2G s²+10Gsa+2gU²−GUQ.              (3)
For example the first expansion is [z²] of
    [2(Q+2sz+Uz²)²(g+tz)
     −(g+2tz+Gz²)(Q+2sz+Uz²)(Q+(s−5a)z)]/5.
The second is direct differentiation of P5, using dᵀAu=−a. These are formal identities; the accompanying symbolic checker reconstructs them.

For u∈W we have U=s=0, hence E=0 and (2) becomes C²−g C a²−g²a⁴=0. As the norm of C−αg a² over K2, this forces C=0 and g a²=0 for all d∈K^n. For each fixed u∈W the latter is a polynomial identity by degree-four interpolation, and g is nonzero, so a=0 identically in d. Thus A annihilates W. Equation (3) then gives GQ²=0 for all d, so g(u)=0 for all u∈W.

Fix w∈W, and substitute u+z w for u in the formal relation (2). U,s,a remain unchanged, G varies by 2z t(u,w) (since g(w)=0), and t varies by z t(d,w), where t(.,.) denotes the symmetric bilinear form of T. Thus C and E vary affinely in z while V is constant. The coefficient of z² in (2) is the square of the linear variation of C, so it vanishes formally. By (3), cancelling the nonzero polynomial Q, this gives
    t(d,w) uᵀ(S+5A)d=Q(d)t(u,w).                    (4)
The operator S+5A has rank two: both matrices annihilate W, and on a two-dimensional complement the determinant is det(S)+25 a0² where a0 is the off-diagonal alternating coefficient. The anisotropy of S on the quotient means −det(S) is nonsquare; the displayed determinant cannot vanish.

If the linear functional b_w(d)=t(d,w) were nonzero, take any u in its kernel. Equation (4) and the domain property force uᵀ(S+5A)=0. Its left kernel would have dimension at least n−1, contradicting rank two. Hence b_w=0 for every w∈W. This proves T annihilates W as well as S,A. Consequently H=gQ²/5 is constant on the cosets of W, and H|W=0. The codimension of W is two.

We also need the stronger conclusion g=κQ for the dimension-three case. Suppose Q does not divide g. Over K2, Q has two distinct conjugate isotropic lines in its two-dimensional support. The restriction of g to each is nonzero (otherwise conjugation would give Q|g). Take a nonzero vector d on either line. Then Q=0 and g≠0. Choose u with s≠0. Because S is symmetric and A skew on this two-dimensional support, the ratios r=a/s on the two isotropic lines are opposite constants r and −r (use the basis of isotropic vectors, in which S has only off-diagonal entries and A is alternating). Equation (3) gives 5C=g s²(6+10r). Substituting in (2) at Q=0 and dividing by g²s⁴/25 gives
    f(r)=(6+10r)²−5(6+10r)(1+r)²−25(1+r)⁴=0.
The other isotropic line gives f(−r)=0. The polynomial is
    f(r)=−25r⁴−150r³−180r²−90r−19.
Subtracting the two equations gives −60r(5r²+3)=0. If r=0, f(r)=−19≠0, since p=19 would imply q≡±1 mod5. If r²=−3/5, the even part of f(r) equals 80≠0. Both are contradictions. Hence g=κQ with κ∈K nonzero, and H=κQ³/5 is not a scalar times a polynomial square.

## 5. Lower coefficients on the radical slice

Choose d0 with H(d0)≠0, possible because deg H=6<q. In either case above, W has dimension at least n−2≥1 and H(d0+w)=H0≠0 for all w∈W. Use the full line coefficients at u=0:
    J=d·P4(d), C0=d·P3(d), D0=d·P2(d), E0=d·P1(d).
Their degrees are 5,4,3,2. On W, H=0 forces J=0 pointwise, since there is no degree-four permutation. Restriction and degree-five interpolation show J|W=0 formally. Therefore J(d0+w) has degree at most four in w. Restrict (1) to the affine slice d=d0+w; since H0 is constant, the second identity now has degree at most 16 in w, and the first at most 12. Both are formal in K[w], including q=17. In particular
    125H0³ E0=(5H0 C0−α J²)(5H0 C0−β J²).
The factors are conjugate. If either is zero as a polynomial, both are, so J=C0=E0=0 on the slice and the first relation of (1) gives D0=0 there. Otherwise their equal total degrees add to the degree of the product, at most two. Each therefore has degree at most one. Taking their difference and sum shows J² and C0 have degree at most one; hence J is constant and C0 has degree at most one in w. The D0 identity of (1) gives degree at most one in w for D0 as well.

In all cases, comparing highest homogeneous w-parts of the restrictions yields J(w)=C0(w)=D0(w)=0 on W (their respective homogeneous degrees 5,4,3). If L1(w) is the degree-one part of C0(d0+w), comparison of quadratic terms in the norm identity gives
    E0(w)=L1(w)²/(5H0)
(the zero-factor case also satisfies this with L1=0). On W the full line at u=0 therefore has only its linear and constant coefficients possibly nonzero. The permutation condition implies E0(w)≠0 for every nonzero w∈W.

If dim W≥2, the displayed equation already contradicts this: a linear functional L1 has a nonzero kernel vector. To also handle dim W=1, fix any nonzero w*∈W. For every d0 with H(d0)≠0 the same argument gives
    5 H(d0) E0(w*) = (D_{w*} C0(d0))²,
where D_{w*} denotes the directional derivative of the homogeneous quartic C0 (the linear coefficient of z in C0(d0+z w*)). Multiply the difference by H. Its degree is 12<q and it vanishes on the whole grid. Interpolation and cancellation show that H is a nonzero scalar times a polynomial square. In the matrix case H=κQ³/5 is not such a square because Q is irreducible over K. In the fixed-functional case H=l⁵s/5 is not such a square unless s is proportional to l; in that event W=ker l has dimension n−1≥2, already ruled out. This exhausts the cases and excludes genuine quintics for n≥3. The previously established quartic reduction gives the degree≤three assertion, and the cubic obstruction gives the claimed n≥4 consequence. □

## Evidence and scope

The univariate classification is a classical theorem, not a new claim. The cited Table 1 was directly inspected in extracted text; page screenshot access failed. For independent small-prime confirmation, the checker enumerates every depressed monic quintic over F17, F23, F37 and F43, finding exactly q Dickson forms in each. It also checks (1), the b=0 square identity the two b=1 coefficient expansions, and the isotropic-line polynomial identity symbolically. These checks supplement, not replace, the general analytic proof. A bounded current search returned literature on degree≤3 graph ovoids and classical quintic permutation polynomials, not this higher-dimensional graph-secant obstruction; novelty remains independently reviewable.

Remaining degree-five cases for p>5 are F7 and F13 (F11 and F19 are covered by the monomial-degree theorem). The F13 univariate exceptional family requires different arguments. Characteristic five is a separate leading-characteristic case. No claim is made for those fields or arbitrary-degree ovoids.
