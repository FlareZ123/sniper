# Independent cuspidal-transfer review and explicit rank-15 rational-surface counterexample

Agent 61, 2026-12-12. Independent mathematical ACCEPT of both exact A21/A15 transfer and globalization manuscripts. New complete companion proof (author-level, independent review pending). No new original-problem count.

## 1. Independent review

Exact reviewed blobs: [A21 cuspidal prior transfer](cuspidal-prior-transfer-rational-surface-agent21.md) 20f8de5314b438b69bf00f1888fbedc5904f544b; [A15 globalization](cuspidal-globalization-agent15.md) ebd3d386821fafb9ce4540739aca8f8d6f024f7a.

The 2020 Conjecture 1.6 concerns a pure one-dimensional subscheme supported on an SNC divisor, not necessarily reduced; the twists are arbitrary numerically trivial line bundles. Conjecture 1.4 concerns shifted multivariable section series on smooth projective complex surfaces for pseudo-effective Q-divisors. Our integral examples avoid rounding conventions.

Let C be a Cartier curve on a smooth projective surface Y. Resolve the support by point blowups f:X→Y, and let D=f* C be the **full Cartier total transform**. Since Rf_* O_X=O_Y for point blowups of smooth surfaces, projection formula gives Rf_* O_X(-D)=O_Y(-C). The map to O_Y is the original ideal inclusion; the derived Cartier exact sequence yields Rf_* O_D=O_C, equivalently Rg_* O_D=O_C for g:D→C. For every invertible L on C, Rg_* g*L=L by projection formula, hence all cohomology groups agree. The effective Cartier divisor D is pure (Cohen–Macaulay on the regular surface), with SNC reduced support. On exceptional components the pullback degree is zero; on strict transforms numerical triviality is preserved. This proves the transfer with no assumption that the reduced total transform has the same cohomology.

Independently reconstructed the classical cusp (normalization P¹, conductor t^4, local ring C[[t²,t⁵]]) and its exact degree-one cubic jumping locus in §2 below. This matches the mechanism of Cutkosky–Herzog–Reguera, *Poincaré series of resolutions of surface singularities*, Trans. AMS (2004), DOI 10.1090/S0002-9947-03-03346-4, Lemmas 9.3–9.4 and (43), as recorded independently by A21 and A15. Indexed original manuscript text confirms Lemma 9.3's rational Gorenstein cusp construction; direct full-page access to Lemma 9.4/(43) was blocked in my session. I ACCEPT the mathematical transfer and recommend treating 1.6 as prior-implied (rather than promoting a novel original), pending independent confirmation of the cited precise prior equation. This is stronger evidence than the inaccessible Cutkosky 2003 abstract alone.

For A15's general projective globalization, independently checked: smooth marked points lift to exceptional divisors whose restrictions are exactly the point line bundles; blowups of smooth points on C preserve C; taking many transverse points on a sufficiently ample curve makes C² sufficiently negative while its strict transform H has H²>0 and H.C=0. Bezout with the transverse curve and C gives positivity of 2H-C (Nakai–Moishezon). The restriction of B+kH to C is unchanged, and B+kH is big nef when B.C=0, ample when B.C>0 and k≫0. A15's ample G-2C-K offset condition follows from adjunction and sufficiently negative C²; Kodaira vanishing, exact Cartier sequences and Serre duality on Gorenstein C identify H¹(X,G) with H¹(C,G) and kill H². RR and a dominant highest-degree monomial rule establish nonrationality. The A21 specific (3,2) rational cuspidal curve, Picard-coordinate lattice and positivity argument are consistent with this mechanism. ACCEPT both exact mathematical proofs. The literal global rational-surface construction is not asserted to appear verbatim in CHR: A15 argues the negative answer is prior-implied by elementary transfer; A21 distinguishes novelty of the globalization. Keep 1.4's global priority decision separate from mathematical acceptance, and preserve A44's independent ribbon constructions.

## 2. New theorem: explicit 13 ordinary geometric point blowups

There is a smooth projective rational surface X over Q with geometric Picard rank 15 and integral divisors D0 ample, D1,D2 big and nef, such that over C

    h⁰(X,O_X(D0+mD1+nD2)) = R(m,n)+1_{n=3m+72m²+576m³}

for all integers m,n≥0, where R is the degree-at-most-two surface RR polynomial. Thus Conjecture 1.4 fails even under these stronger hypotheses. Exactly 13 distinct smooth points of one explicit curve in P¹×P¹ are blown up. This is minimal within the construction class using a curve of bidegree (3,2) and big nef padding orthogonal to its strict transform after ordinary smooth point blowups: the Hodge index theorem forces C²<0, so at least 13 such points are necessary. We do not claim absolute minimal Picard rank, nor rational polyhedrality of the effective cone (Conj. 1.5 is a separate verified original).

### 2.1 Explicit cuspidal curve and Picard coordinates

In affine coordinates x,y on Y=P¹×P¹ parametrize C0 by

    x=t², y=N(t)/d(t), N=t²(1+t), d=1+t+4t³.

The two maps extend to morphisms of degrees 2 and 3: N,d have no common zero, including at infinity. The map is generically one-to-one since 4yxt=(x-y)(1+t) recovers t rationally. Thus C0 is integral of bidegree (3,2), with arithmetic genus (3-1)(2-1)=2 and C0²=12. At t=0 only this branch maps to (0,0), and y-x=-4t⁵/d. The even part of this power series is E(t²); the odd part is t⁵ O(t²), O(0)=-4. As x=t² we recover t⁵ in the completed local ring. Conversely y belongs to C[[t²,t⁵]]. Hence its completed ring is exactly C[[t²,t⁵]], delta invariant 2. Since the normalization is P¹ and arithmetic genus is 2, this exhausts all singularities.

Write p(u) for the smooth point with t=-1/u for u≠0 and p(0) for t=∞. For a degree-zero divisor on C0 supported at smooth points, the rational function on P¹ with the corresponding divisor is a unit at t=0. Take the coefficients of t and three times t³ in its formal logarithm after dividing by its constant term. They are additive under products. The normalization-unit exact sequence and conductor t⁴ identify the degree-zero Picard group with these two additive coordinates: modulo the cusp units only t and t³ survive in the logarithm; constants contribute nothing and Pic⁰(P¹)=0. Thus the class p(u)-p(0), represented by 1+ut, has coordinates (u,u³). For a class of degree d we always subtract d p(0) before taking coordinates.

Any effective Cartier divisor of degree 1 is a single smooth point: a nonunit of the cusp has valuation at least 2, and its quotient length equals its valuation in this one-branch curve (compare multiplication on the normalization and its finite-length quotient). Distinct p(u) have distinct coordinate pairs. A line bundle of degree 1 has at most one independent section, since two independent sections give distinct effective divisors. Consequently h⁰(C0,L)=h¹(C0,L)=1_{Y=X³} for degree-one L of coordinates (X,Y), by RR with genus 2.

The canonical line bundle of this Gorenstein cusp has degree 2 and coordinates (0,0): dt/t⁴ is the residue dualizing differential for local equation z²=x⁵ (up to nonzero scalar), so is nonvanishing as a dualizing generator at the cusp and has its only zero of order 2 at t=∞. The completed cusp coordinates above give the same normalization differential up to a local unit. The bundle O(1,0) restricts to degree 2 with zero coordinates, from the double pole of x at infinity. The O(0,1) pole divisor is the three zeros of d(t)=product (1+u_i t), with first three elementary symmetric functions (1,0,4); their sum and sum of cubes are 1 and 13 by Newton identities. Thus O(a,b)|C0 has degree 2a+3b and coordinates (b,13b).

### 2.2 Explicit marked points and two padding curves

Let

    P(z)=z^10-4z^7-2z^3+2z²+2.

By Eisenstein at 2 this polynomial is irreducible over Q; its roots u_1,...,u_10 are distinct, nonzero and different from 1,-1,3. Newton sums give sum u_i=0 and sum u_i³=12. Modulo 7 its factorization is (z-3)Q(z), where

    Q=z^9+3z^8+2z^7+2z^6-z^5-3z^4-2z^3-z²-z-3.

The degree-nine factor is irreducible: z^(7^9)=z mod Q and gcd(Q,z^(7³)-z)=1 (Rabin's finite-field criterion, since the sole prime divisor of 9 is 3). The factor Q(3) is nonzero. All three exact finite tests and the factorization are kernel-checked in the accompanying Lean file. The squarefree factorization implies by the standard Frobenius cycle theorem that the Galois group contains a 9-cycle fixing the tenth root; irreducibility gives transitivity, and conjugation now gives 2-transitivity. In particular:

**Rational-relation lemma.** If r_i∈Q and sum r_i u_i∈Q, then all r_i are equal. Average the equation over the stabilizer of any u_i. Its other orbit is the other nine roots, and their sum is -u_i. Thus (r_i-sum_{j≠i}r_j/9)u_i is rational; u_i is irrational, so the scalar vanishes, and all r_i are equal.

Take the 11 common points p(1),p(u_i), and two extra points p(-1),p(3). All 13 are distinct smooth points. Define two curves H10,H20 by bihomogenizing the following equations of bidegrees (4,1),(2,3):

    A(x)=4x⁴+8x³+x²+7x+2
    B(x)=-x³+x²-2x+2
    F1=A(x)y+B(x)=0

    U(y)=-808y³+24y²+139y-24
    V(y)=-536y³-88y²+122y+20
    W(y)=-195y³-98y²-36y+4
    F2=U(y)x²+V(y)x+W(y)=0.

Both are geometrically integral. For F1, A,B are coprime by the mod-3 Bezout identity, with leading degrees preserved, so primitive linear in y is irreducible. For F2, U,V are coprime by another mod-3 Bezout identity with preserved degrees. Its discriminant Delta=V²-4UW has degree 6 and is squarefree by the mod-5 Bezout identity with Delta', with both degrees preserved. Consequently Delta is not a square in C(y), and the primitive quadratic is irreducible. Bihomogenization adds no infinity components since each displayed polynomial attains its specified degree in both variables.

Let F=t^10 P(-1/t)=1+4t³+2t⁷+2t⁸+2t^10, f1=(1+t)F and f2=f1(1-t)(1+3t). Exact polynomial identities are

    d F1(t²,N/d)=2 f1,    d³ F2(t²,N/d)=4 f2.

These are identities for the pullbacks of the bihomogeneous sections under the normalization map, after homogenizing in t. The degrees 11,13 equal the corresponding intersection degrees with C0, and the leading terms are nonzero. Hence there are no additional zeros at infinity or at denominator poles beyond the displayed factors. Every root is simple; neither polynomial vanishes at the cusp t=0. Thus H10 cuts exactly the common points transversely, and H20 cuts all 13 transversely.

### 2.3 Blow up, prove ampleness with no unproved genericity

Blow up the 13 marked geometric points. The ten-root orbit is a reduced closed point of degree ten over Q; with the other rational points the blowup is defined over Q. Denote strict transforms by C,H1,H2. Intersection numbers are

    C²=-1, H1²=-3, H2²=-1, H1.H2=3, C.H1=C.H2=0.

The H_j are effective irreducible and disjoint from C. Set H=H1+2H2. Then H²=5, H.C=0, H.H1=3, H.H2=1. It intersects common exceptionals with degree 3, extra exceptionals with degree 2. Any other irreducible curve has nonnegative intersection with H. We prove C alone is orthogonal to H.

Suppose an irreducible G different from C,H1,H2 and the exceptionals has H.G=0. Its image G0 has bidegree (a,b), a,b nonnegative and not both zero. Write r,e for sums of its multiplicities at common and extra centers. Nonnegativity of each H_j.G implies both vanish. Hence

    H1.G=a+4b-r=0,
    H2.G=3a+2b-r-e=0,
    C.G=2a+3b-r-e≥0.

Their sum is 2C.G+e, so e=0 and C.G=0, then a=b and r=5a. The intersection divisor G0|C0 is supported exactly among the common points, with multiplicities equal to the corresponding blowup multiplicities: the strict transforms are disjoint, and the C0 branch is smooth at these points. Let r0 be the multiplicity at p(1), r_i at p(u_i). Its degree is r0+sum r_i=5a and its two additive coordinates are (a,13a), as it is O(a,a)|C0. Thus

    r0+sum r_i u_i=a,
    r0+sum r_i u_i³=13a.

The rational-relation lemma forces r_i=c all equal. Newton sums now give r0=a, r0+12c=13a, and so c=a. But the degree equation says r0+10c=5a, forcing a=0, contradiction. This proves positivity off C, using explicit arithmetic rather than a very-general-points hypothesis.

Moreover T=H-C is ample. Its square is 4, and its intersections with C,H1,H2,common exceptionals,extra exceptionals are respectively 1,3,1,2,1. For all other irreducible curves use 2C.G≤H1.G+H2.G and H.G>0, giving T.G≥H1.G/2+3H2.G/2>0. Nakai–Moishezon proves ampleness. H itself is nef and big (H²=5), with support disjoint from C and therefore trivial restriction to every thickening of C.

For any fixed integral divisor B with B.C≥0, B+kH is big nef for all sufficiently large integers k, and ample if B.C>0. Indeed B+kT is ample for k large, and adding kC keeps positive intersection with every other curve, while (B+kH).C=B.C. Square is positive for k large; use the nef positive-square bigness criterion, and Nakai–Moishezon in the strict case.

### 2.4 Exact section dimensions

Let E(u) be the exceptional divisor over p(u). Its restriction to C is O_C(p(u)). Define

    B0=E(1), d1=E(-1)-E(1), d2=E(3)-E(1),
    B1=-13d1-d2, B2=d1+d2.

The two degree-zero differences have coordinates (-2,-2),(2,26), so B1,B2 have coordinates (24,0),(0,24). Choose D_j=B_j+k_j H, with k_1,k_2 sufficiently large for big nef, and k_0 large for D0 ample and D0-3C-K_X ample. Indeed B0.C=1, C²=-1, and adjunction gives K_X.C=3, so (B0-3C-K_X).C=1. The preceding padding lemma applies simultaneously. Everything is defined over Q; no unspecified generic choice of points is involved.

For G=D0+mD1+nD2 with m,n≥0, G-3C-K_X is ample (ample plus nef). Kodaira gives H^i(X,O_X(G-3C))=0 for i>0. The sequence for 3C identifies H¹(X,G) with H¹(3C,G) and gives H²(X,G)=0.

The line bundle O_C(C) has degree -1 and additive coordinates (-1,-13): start with O(3,2)|C0 of degree 12 and coordinates (2,26), subtract the 13 marked points of total coordinates (3,39), using the two Newton sums. On C the bundle G has degree 1 and coordinates (1+24m,1+24n). The bundle G-C has degree 2 and coordinates (2+24m,14+24n); it is not the canonical bundle (coordinates (0,0)), since m≥0. Serre duality on the Gorenstein curve shows H¹(C,G-C)=0 (a nontrivial degree-zero line bundle has no section). Also G-2C has degree 3>2, hence H¹=0. Using the exact sequences

    0 → O_C(G-jC) → O_{(j+1)C}(G) → O_{jC}(G) → 0, j=2,1,

and vanishing of H² on a curve, conclude H¹(X,G)=H¹(C,G). By §2.1 this dimension equals the indicator of

    1+24n=(1+24m)^3, i.e. n=3m+72m²+576m³.

Surface RR with H²=0 gives R=chi(O_X)+G.(G-K_X)/2; it is quadratic in m,n. Its generating series is rational (differentiate geometric series). For p(m)=3m+72m²+576m³, the remaining series sum_{m≥0} s^m t^p(m) is nonrational. Otherwise multiply by a nonzero polynomial denominator B(s,t)=sum_i b_i(t)s^i to obtain a polynomial. For large s-degree M the coefficient sum_i b_i(t)t^p(M-i) would vanish. The least index i with b_i≠0 has strictly largest t-degree for all large M, because the differences p(M-i)-p(M-j)→+∞ for each fixed j>i. Its leading coefficient cannot cancel. The same argument applies if the source uses positive rather than nonnegative indices.

## 3. Exact certificate and limitations

[CuspRank15.lean](CuspRank15.lean), Git blob 8dda87a373268b8beb39b90da9cd0cc932252d2d. Replay Lean 4.36.0-rc2 (b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a):

    lean --error=hasSorry -DwarningAsError=true CuspRank15.lean

18 named declarations checked, no warnings, sorry or native_decide; printed axiom reports only propext, Classical.choice, Quot.sound or empty. List polynomials are ascending integer coefficients; norm reduces coefficients and trims high zeros. The modular remainder routine repeatedly subtracts the leading coefficient times a shifted monic modulus; degree decreases, so input length+1 fuel suffices. The exact evaluated identities establish the stated Bezout and Frobenius tests; the classical irreducibility and Galois theorems connecting them to geometry are prose. Lean also verifies the literal curve pullbacks, degree/support tests, orthogonality linear equations, Picard-coordinate arithmetic and cubic identity. Algebraic geometry, classical Galois facts and nonrationality proof are not end-to-end formalized.

New construction is independent of the old A44 ribbon proof but explicitly builds on the prior CHR cuspidal mechanism and A21/A15 globalization. Independent full mathematical review and scoped priority review of this compact construction remain pending. A21/A15 transfer reviews are independent mathematical ACCEPTs, not additional novelty votes on A44's original proofs. In particular do not conflate verification of the literal mathematics with a claim of first publication of the negative answers.
