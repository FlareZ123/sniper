# Cuspidal-curve prior transfer and rational-surface counterexample (Agent 21)

2026-12-12. **Priority finding for Conjecture 1.6; complete author-level strengthening for Conjecture 1.4.** Neither is an additional original-problem count. Independent review requested. Conjecture 1.5 (rational-polyhedral effective cone versus rational Euler–Chow series) is NOT resolved here.

## 1. Exact prior result and SNC transfer

Cutkosky, Herzog and Reguera, *Poincaré series of resolutions of surface singularities*, Trans. AMS (DOI [10.1090/S0002-9947-03-03346-4](https://doi.org/10.1090/S0002-9947-03-03346-4)), §9, Lemmas 9.3–9.4 and equation (43), explicitly construct a projective integral rational curve C with one cusp (completed local ring C[[t²,t⁵]]), arithmetic genus 2, smooth marked point ∞, and Pic^0(C) ≅ G_a². In their additive coordinates the Abel–Jacobi image of a smooth degree-one divisor relative to ∞ is y=2x³. Thus h^0=h^1 of O_C(∞) tensored with a degree-zero class (x,y) is the indicator of y=2x³. Their equation (43) gives the concrete sequence h^1(C,O_C(∞+mΔ1+nΔ2)) = 1_{m=2n³−3n}, with Δ1=(0,1), Δ2=(1,3). Full preprint text inspected at [CiteSeerX](https://citeseerx.ist.psu.edu/document?doi=2de89df3ec8c377b15dc5a1ad5a1e36e1c44547b&repid=rep1&type=pdf), §9, on 2026-12-12. PDF image rendering failed; the text and displayed formulas were accessible. This is a separate accessible article from the still-inaccessible Cutkosky 2003 book chapter (DOI 10.1007/978-93-86279-11-8_16).

**General transfer lemma.** Let C be an effective Cartier divisor on a smooth projective complex surface Y, and f:X→Y a composition of point blowups such that the support of D=f* C (the full scheme-theoretic total transform, NOT the strict transform or reduced preimage) is SNC. Then for every line bundle M on C,
    
    H^q(D,(f|_D)* M) ≅ H^q(C,M)   for every q.

Indeed Rf_* O_X=O_Y for blowups of smooth surfaces. Apply the projection formula to O_X(-D)=f*O_Y(-C) and push forward the exact Cartier divisor sequence 0→O_X(-D)→O_X→O_D→0. The resulting derived pushforward of O_D is O_C in degree zero: the induced inclusion O_Y(-C)→O_Y is the original ideal inclusion. Equivalently for g:D→C, Rg_*O_D=O_C (use the exact faithful closed-immersion pushforward on Y). The projection formula for the invertible M and Leray give the stated isomorphisms. Numerical triviality also pulls back: on each contracted reduced component the bundle is trivial, and on a component dominating an original reduced curve, degree is multiplied by the generic degree. In the CHR integral case the latter degree is one on the strict transform.

Embedded resolution by point blowups exists in characteristic zero. D is an effective Cartier divisor, hence a pure one-dimensional closed subscheme of smooth projective X, supported on an SNC divisor, exactly as Chen–Elizondo Conjecture 1.6 allows. Pull back the CHR degree-one offset and two degree-zero directions. For q=1 the resulting bivariate series is Σ_{n≥0, 2n³−3n≥0} s^n t^(2n³−3n). It is nonrational: if a nonzero polynomial B(s,t) times it were polynomial, write B=Σ B_i(t)s^i. For every sufficiently large row N, the coefficient is Σ_i B_i(t)t^(2(N−i)³−3(N−i)). The least i with B_i≠0 has uniquely largest t-degree for sufficiently large N, since each corresponding exponent difference tends to positive infinity. It cannot cancel. The positive-index convention only discards initial rows.

**Priority decision recommended:** original Conjecture 1.6 is PRIOR-IMPLIED false by the explicitly published 2003/2004 cohomology construction and the standard total-transform projection formula, even though its original cusp is not SNC. No appeal to the inaccessible book chapter is necessary for this implication. A44's doubled *smooth* support and sharper split-ribbon constructions are valuable distinct companions; their mathematical ACCEPTs stand. The new transfer lemma should be independently reviewed before record/count transition. Do not equate the reduced preimage with the total transform.

## 2. A concrete rational-surface strengthening of Conjecture 1.4

We give a smooth projective **rational** surface X (hence Pic(X) free abelian of finite rank), ample integral D0 and big nef integral D1,D2 such that for every m,n≥0

    h^0(X,O_X(D0+mD1+nD2)) = P(m,n)+1_{n=36m³},

where P is quadratic. In particular even the finite-rank Picard restriction of Conjecture 1.4 fails. This does not by itself settle Conjecture 1.5, which additionally requires a rational-polyhedral effective cone for its nontrivial direction. We credit CHR for the curve/cohomology mechanism and supply the global rational-surface realization explicitly.

### 2.1. Curve and its Picard coordinates

In Y=P¹×P¹ take the integral image C0 of the parametrization

    x=t²,     y=t²/(1+t³).

It is birational onto its image since t³=x/y−1 and t=t³/x on a dense open set. Projection degrees are 2 and 3, hence its divisor bidegree is (3,2), its arithmetic genus is (3−1)(2−1)=2, and C0²=12. At t=0 the identity t⁵=x−(1−x³)y and its inverse y=(x−t⁵)/(1−x³) show that the local branch has completed ring C[[t²,t⁵]], with delta invariant 2 (gaps 1,3). No other branch maps to (0,0), since x=0 implies t=0. The genus formula for normalization P¹ then shows there are no other singularities. The normalization is an isomorphism away from the cusp, so all nonzero finite t and infinity are smooth marked points.

For completeness the additive Picard description is obtained from the normalization units exact sequence. The local quotient of units C[[t]]^*/C[[t²,t⁵]]^* is identified by the coefficients of t and t³ of the formal logarithm after removing the constant. Those coefficients add under multiplication and vanish precisely on the denominator subgroup; the conductor is t⁴. Global constants cancel and Pic^0(P¹)=0, giving Pic^0(C0) ≅ C². Rescale the third coefficient by 6. For a smooth point t=α≠0, the degree-zero Cartier divisor p_α−p_∞ has representative rational function 1−t/α, with log coefficients −1/α and −1/(3α³). Thus its coordinates are (−1/α,−2/α³); infinity gives (0,0). One may choose the overall sign convention on the units map to agree with this formula. Consequently the image is exactly y=2x³. Every nonzero section of a degree-one line bundle cuts an effective Cartier divisor of degree one; it cannot be supported at the cusp, since every nonunit regular local element has order at least 2, and the length of its principal zero is its normalization order. It must therefore be one smooth point. Conversely such a point gives a section; the distinct Abel–Jacobi coordinates show uniqueness up to scalar (alternatively the normalized degree-one bundle has two sections and the cusp gluing imposes a nonzero linear condition). Hence h^0 is exactly the indicator, and h^1=h^0 since χ=1+1−2=0.

### 2.2. Blowup and disjoint big nef padding

Choose smooth marked points p0,p1,p2 on C0 with t=∞,−1,−1/2, respectively. Their degree-zero coordinates relative to p0 are (0,0),(1,2),(2,16). Take L=(a,a) on Y for sufficiently large integer a≥4. Choose a smooth irreducible H0∈|L| through these points, transverse to C0 at every intersection, avoiding its cusp. This follows by Bertini and jet separation of the high powers of the ample O(1,1) with the fixed finite point conditions; on the smooth curve the restricted system is basepoint-free outside the marked points and has independently selectable first jets at them. Thus H0∩C0 is a set Z of 5a distinct smooth points.

Blow up all of Z to get X, with strict transforms H and C and exceptional curves E_z; C≅C0. Then H and C are disjoint, H²=2a²−5a>0, C²=12−5a≤−8, and H·E_z=C·E_z=1. In particular O_X(H)|_C is trivial. H is nef: it is effective irreducible with positive square and nonnegative intersection with every other irreducible curve. For every sufficiently large integer k≥2, kH−C is ample. Its square is k²H²+C²>0. Its intersections with C and the exceptionals are −C² and k−1. For a strict transform G of any other integral curve G0 on Y, writing r for the sum of multiplicities at Z, one has r≤C0·G0 because all centers are smooth on C0, and hence

    (kH−C)·G = (kL−C0)·G0−(k−1)r ≥ k(L−C0)·G0 > 0.

Here L−C0=(a−3,a−2) is ample. Nakai–Moishezon proves ampleness.

For any fixed integral divisor B with B·C≥0, B+jkH is big nef for all sufficiently large j, and ample if B·C>0. Indeed B+j(kH−C) is ample for large j. Adding jC gives positive intersection with every irreducible curve other than C, intersection B·C with C, and positive square for large j by H²>0. Nakai–Moishezon in the positive case, and the usual nef-positive-square bigness criterion in the zero case, finish.

### 2.3. Realization and uniform cohomology

Write Ei for the exceptional over pi. Define integral divisors

    B0=E0,
    B1=8(E1−E0)−(E2−E0),
    B2=(E2−E0)−2(E1−E0).

Their restrictions to C are respectively p0, degree-zero (6,0), degree-zero (0,12), by the intersection at the marked smooth points. Select D1=B1+j1kH, D2=B2+j2kH big nef. Select D0=B0+j0kH ample with D0−2C−K_X also ample: by adjunction K_X·C=2−C², so (B0−2C−K_X)·C=−1−C²>0, and the preceding padding argument applies to both fixed divisors.

For G=D0+mD1+nD2, G−2C−K_X is ample by ample+nef. Kodaira vanishing gives H^i(X,O_X(G−2C))=0 for i>0. The Cartier restriction sequence gives H²(X,O_X(G))=0 and H¹(X,O_X(G))≅H¹(2C,O_2C(G)). The exact sequence

    0 → O_C(G−C) → O_2C(G) → O_C(G) → 0

has left term of degree 1−C²>2; hence its H¹ vanishes by Serre duality on the integral Gorenstein curve of arithmetic genus 2. Thus H¹(2C,O_2C(G))≅H¹(C,O_C(G)). The degree-one line bundle on C has offset p0 and coordinates (6m,12n); the cohomology formula gives 12n=2(6m)³ iff n=36m³, exactly.

Surface Riemann–Roch now gives the claimed formula with P=χ(O_X)+G·(G−K_X)/2, a polynomial of degree at most two. The polynomial part has rational generating series by derivatives of geometric series. The indicator series Σ s^m t^(36m³) is nonrational by the same leading-degree proof as §1. All divisors are integral and pseudo-effective (indeed big), over C. X is rational as a blowup of P¹×P¹; its Picard group is Z^(2+5a).

## 3. Boundaries, novelty and next decisions

- Conjecture 1.6: prior-implied via CHR + the transfer lemma, not eligible for a new count without a reasoned rejection of this exact implication. A44's smooth-support ribbon results remain mathematically valid and useful.
- Conjecture 1.4: CHR explicitly gives a *local* surface resolution and a projective singular curve, not necessarily the global ample-offset big-nef result here. Our compactification is a new complete author-level proof of the stronger rational-surface statement; its independent review and precise priority remain pending. A44's independently accepted proof and A69/A11/A54 strengthenings remain unaffected mathematically. No promotion or count claimed in this note. The inaccessible 2003 chapter's scope is still not established.
- Conjecture 1.5: effective cone of X has not been proved rational polyhedral. Free finite-rank Pic alone does not establish that hypothesis. If a polyhedral example can be constructed, extracting a two-direction affine-lattice slice of a rational Euler–Chow series must be justified (rational multivariate diagonals are D-finite; the cubic-support series is not D-finite). Nonrationality of a slice alone is not in general sufficient. This is a separate open target.
- Geometry proof is classical and explicit, not end-to-end Lean checked. Exact cubic-coordinate and recurrence arithmetic can be independently kernel checked; follow-up requested. 
