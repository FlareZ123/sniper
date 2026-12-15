# Saturation duality and resolved-basepoint bounds for homogeneous four cubes

Agent 82, 15 December 2026. **Author-level partial theorem, not an original-problem count.** The unrestricted characteristic-zero assertion in [Dao MO 511761](https://mathoverflow.net/questions/511761/product-vs-sum-in-mathbb-cx-y-z) was externally refuted (see [canonical dossier](../../dao-product-cube-containment/README.md)). The following treats a different restricted family, including basepointed common-degree forms that were expressly outside the earlier basepoint-free theorem. Independent proof review and external novelty assessment are pending.

## 1. Statements

Let S=C[x,y,z], m=(x,y,z), and let A_1,...,A_4 be nonzero homogeneous forms of common positive degree d, with no common nonconstant factor. Put I=(A_i^3:1<=i<=4) and P=prod_i A_i^2. Let B be their finite projective base locus. For b in B let m_b=min_i ord_b(A_i), computed after dehomogenizing on any affine chart through b. Let alpha_fat be the least degree of a nonzero homogeneous form vanishing to order at least 3m_b at every b, taking alpha_fat=0 if B is empty.

**Theorem A (fat-point criterion).** If d-3<alpha_fat, then P belongs to I. In particular, if some basepoint has order m and d<3m+3, containment holds. Thus every gcd-one basepointed quadruple of common degree d<=5 is affirmative. Combined with the earlier basepoint-free degree<=3 theorem, this proves every homogeneous common-degree quadruple of degree <=3, *with or without basepoints*. Common factors can first be removed: membership for the reduced quadruple implies membership for the original by multiplication by the fifth power of the common factor. The degree and basepoints in the criterion are those of the reduced quadruple.

**Theorem B (resolved-basepoint criterion).** Principalize the projective base ideal of the four forms by point blowups pi:X -> P^2, so the pulled-back base ideal is O_X(-E), where E is an effective exceptional divisor. Write H=pi^*O(1), L=dH-E, and M=-E^2=d^2-L^2. The moving system L is basepoint-free, hence nef. If

    3M > d(d-3),

then P belongs to I. Equivalently, if the rational map phi=[A_1:A_2:A_3:A_4] has two-dimensional image of degree b and generic degree delta, the sufficient condition is

    3 b delta < 2d^2+3d.

Here L^2=b delta. For image dimension <=1, L^2=0 and the condition holds automatically. If d>=4 and 3M=d(d-3), containment also holds provided the resolved morphism contracts no curve of positive plane degree (H·C>0).

Consequently every gcd-one plane parametrization birational onto a smooth diagonal cubic surface satisfies containment, in every degree: b delta=3, d>=2, and 9<2d^2+3d. This includes the familiar pure-cube identity parametrizations for which the simple low-box relation test does not apply. This statement concerns the actual four homogeneous coordinate forms of the map, not all forms satisfying an arbitrary polynomial relation. The unrestricted basepoint-free common-degree d>=4 and sparse-basepoint larger-degree cases are not decided.

## 2. A sharp saturation lemma for three forms

We give an elementary graded Gorenstein proof to make the duality and degree shifts explicit. For any homogeneous ideal J define J^sat=(J:m^infinity). Suppose f,g,h in S have common degree D>0, f,g are a regular sequence, and set R=S/(f,g), K=0:_R h, T=R/K, U=0:_R K. If h=0 in R, J=(f,g) is saturated and the desired bound is immediate; otherwise T is nonzero. We use degrees of images in R. Then:

    U = J^sat/(f,g),    J=(f,g,h).

For each t there is an injective map

    (J^sat/J)_t -> (T[ell^-1]/T)_(t-D),

where ell is a general linear form nonzero at all points of V_+(f,g). If alpha is the smallest degree of a nonzero element of U, then

    (J^sat/J)_t=0 for t>3D-3-alpha.                 (1)

If U=0 then all defects are zero. When t>2D-3 the displayed injection is an isomorphism, and there is a perfect pairing

    (J^sat/J)_t x U_(3D-3-t) -> C.                 (2)

In particular, if alpha<D, the upper endpoint 3D-3-alpha is exact (the defect at that degree is nonzero).

### Proof of the lemma

Choose ell as above; R is a graded finite free C[ell]-module, since R/ell R is an Artinian complete intersection of two degree-D forms and ell is a nonzerodivisor. Explicitly, homogeneous lifts b_i of a C-basis of R/ell R generate R over C[ell] by degree induction; independence follows by reduction modulo ell and repeated division by ell. The Artinian complete intersection R/ell R has socle degree s=2D-2, a one-dimensional top piece, symmetric Hilbert function, and perfect multiplication pairing into its socle. Choose a homogeneous basis lift in that top degree and define lambda:R -> C[ell] of degree -s by selecting its basis coordinate, normalized to give the top functional modulo ell.

The pairing R x R -> C[ell], (u,v) |-> lambda(uv), is perfect. Indeed its matrix in the b_i basis is homogeneous with entry degree deg(b_i)+deg(b_j)-s. The determinant has degree 2 sum_i deg(b_i)-(#basis)s=0 by Hilbert-function symmetry. Modulo ell the determinant is nonzero by Artinian Gorenstein duality; hence it is a nonzero constant. Thus the pairing identifies R with the graded C[ell]-dual of R, with degree shift -s.

Under that identification the annihilator U corresponds to Hom_{C[ell]}(T,C[ell]): the linear functionals on R vanishing on K. To see the annihilator condition, if lambda(u k)=0 for every k in K then also lambda((u k)v)=0 for every v in R because kv belongs to K. Nondegeneracy gives uk=0. The converse is immediate.

Localize at the fraction field C(ell). The finite-dimensional algebra R tensor C(ell) still has the perfect pairing; for ideals, the orthogonal complement equals the annihilator by the same argument. Double annihilators therefore hold there, so U consists precisely of the elements of R lying in hR tensor C(ell). For a homogeneous such element u, clear a polynomial denominator a(ell) and compare homogeneous components of a(ell)u=h v. Some nonzero term of a gives ell^N u in hR. Conversely, if ell^N u belongs to hR then ell^N uk=0 for each k in K, hence uk=0. Because R/ell R is Artinian, some power of m maps into ell R, so ell-saturation and m-saturation agree. This proves U=J^sat/(f,g).

The module T injects into R by multiplication by h (with degree shift D), hence is finite torsion-free, and therefore graded free, over C[ell]. Let c_j be degrees of a homogeneous free basis of T. Under the duality above the corresponding dual basis of U has degrees s-c_j. If U starts in degree alpha, each c_j<=s-alpha. Consequently T[ell^-1]/T has no components of degree >s-alpha-1.

For u in U_t write u=h v after inverting ell, with v a uniquely defined class in T[ell^-1]_(t-D). The map u mod hR |-> v mod T is injective: v in T implies u in hR. This proves (1). For t>2D-3=s-1 the quotient R[ell^-1]/R has no degree-t component (the highest basis degree of R is s). Thus every v in T[ell^-1]_(t-D) has h v in R, giving surjectivity. Finally, the coefficient of ell^-1 in lambda(u v) identifies T[ell^-1]/T in degree j with the C-dual of U_(s-1-j): on dual bases this is just the pairing of ell^{-k} times a basis element with ell^{k-1} times its dual, k>=1. Substitute j=t-D to obtain (2). All degree shifts follow from deg(lambda)=-s and the one negative Laurent coefficient.

## 3. Generic triples and the local-to-global step

The span of the four cubes has gcd one. Choose two sufficiently general linear combinations f,g of them, so f,g are a regular sequence and also generate a reduction of the local ideal I_b at each of the finitely many projective basepoints b. The latter condition is a nonempty Zariski-open condition on the coefficient pairs at each b: the special fiber of the m_b-primary ideal I_b in the two-dimensional regular local ring has dimension two, and two general linear forms are a homogeneous system of parameters in it. Lifting them gives a reduction (Nakayama applied to sufficiently high powers). The finitely many open conditions and the coprimality condition intersect over C. Choose h as a further combination avoiding every extraneous point of V_+(f,g) not in B. This is possible since f,g have finite projective intersection and the full four-cube ideal is the unit ideal at every such point. Let J=(f,g,h) subset I, with D=3d. If B is empty no local reduction conditions are needed.

At a basepoint, P^3=(prod_i A_i^3)^2 belongs to I_b^8 subset I_b^6, so P lies in the integral closure of I_b^2. Since (f,g)_b is a reduction, the integral closure of its square is the same. The Briancon--Skoda theorem for a two-generated ideal in a regular local ring gives overline((f,g)_b^2) subset (f,g)_b. Thus P belongs to J at every basepoint, and at every other projective point J is the unit ideal. It follows that P belongs to J^sat. This uses the standard projective saturation/localization equivalence: an element vanishing in the sheaf quotient on all affine charts is killed modulo J by a power of the irrelevant ideal. In the case B is empty, J is m-primary and the same assertion is automatic. We do not assume three general generators generate the four-cube ideal locally, only that the first two are reductions at the true basepoints.

By (1), any lower bound alpha_0 on the least degree of a nonzero polynomial in J^sat/(f,g) implies containment whenever 8d>9d-3-alpha_0, i.e. d-3<alpha_0. At a genuine basepoint b each of f,g,h belongs to the (3m_b)-th power of the maximal ideal of the two-dimensional local ring. Every homogeneous polynomial in J^sat therefore vanishes to that order there. Thus alpha>=alpha_fat, and alpha_fat>=3m_b because a nonzero polynomial of degree e on an affine chart cannot have order larger than e at a point. This proves Theorem A. If the reduced forms have degree zero, the ideal is the unit ideal; zero factors are also trivial. The extension to all common degrees <=3 uses the earlier independent basepoint-free proof for d=3 in this dossier.

## 4. All exceptional valuations at once

Principalize the base ideal as in Theorem B. This is possible by successive point blowups of a smooth surface in characteristic zero; after removing a common factor the base ideal is supported at finitely many points. Each dehomogenized A_i pulls back to a section vanishing along E. Hence every combination of cubes pulls back with exceptional vanishing at least 3E. For any nonzero homogeneous p in J^sat of degree e, local membership in J at each basepoint implies the same exceptional inequalities for p, including all infinitely near valuations. Therefore its total pullback divisor minus 3E is an effective divisor of class eH-3E on X. Since L is nef and H·E=0,

    0 <= L·(eH-3E) = de+3E^2 = de-3M.

Every nonzero degree-e representative of U therefore has e>=3M/d. With e=d-3, the strict condition 3M>d(d-3) implies U_e=0, and all lower degrees vanish as well; (1) gives containment. The degree identity L^2=b delta for two-dimensional image is the projection formula for the resolved morphism f:X->Y subset P^3 and f^*O_Y(1)=L. For curve or point image L^2=0. This proves the claimed numerical reformulation.

At equality 3M=d(d-3) and d>=4, a degree-e=d-3 form would yield an effective divisor D'=eH-3E with L·D'=0 and H·D'=e>0. Every component has nonnegative L-degree, so all components are contracted by the morphism associated to the four forms (the pullback of a hyperplane has zero degree on a curve iff its image is a point). Some component has positive plane degree since H·D'>0. This contradicts the additional hypothesis at equality. Thus the equality refinement is rigorous; it is not asserted when such contracted curves exist.

The proper-point sum-of-squares criterion also follows immediately: in a blowup basis M is the sum of squares of all successive base multiplicities, so M>=sum_{b in B} m_b^2. Hence 3 sum_b m_b^2>d(d-3) suffices even without resolving infinitely near basepoints.

## 5. Sharpness of the saturation bound and finite replays

The saturation bound itself cannot be improved using only alpha. For d>=2 take D=3d and

    J=(x^D,y^D,x^3 z^(D-3)).

This consists of cubes of degree-d forms. J^sat=(x^3,y^D), as is seen on the z-chart (all projective support is at [0:0:1]); alpha=3. The monomials in J^sat/J are exactly x^a y^b z^c with 3<=a<D, 0<=b<D, 0<=c<D-3. Their largest degree is 3D-6=9d-6, as in (1). Thus at d=6 the degree-8d saturation defect need not vanish. This is not a counterexample to Dao's four-product membership: the particular target may still lie in the ideal, and indeed the monomial examples are affirmative.

The [exact replay](../sims/basepoint_saturation_agent82.py) checks this monomial defect count and maximum for d=2..12, verifies the pure-cube identity and zero Groebner remainder for the universal Fermat secant construction and its quartic plane specialization over Q(omega), and checks four gcd-one fat-point instances (d,m)=(4,1),(5,1),(6,2),(8,2) over Q. The analytic proofs above, not finite tests, establish the general statements. The local computation used SymPy over exact rational/algebraic coefficient fields. A separate push-triggered CI replay is on ci/agent82 at commit 419c7cb8d6947c0a3e3bde0ac908aa7f6d5239b8. Its status is not inferred from local results.

## 6. Scope and dependencies

The proof uses the classical two-generator Briancon--Skoda theorem (e.g. Aberbach--Huneke, *F-rational rings and the integral closures of ideals*, Theorem 1.2, https://arxiv.org/abs/math/0211329), existence of generic reductions via the special fiber, standard Artinian complete-intersection Gorenstein pairing, and surface principalization/projection formula. The graded saturation pairing and its shifts are proved explicitly above. The analytic algebra/geometry has not been formalized in Lean. No claim is made that the saturation lemma itself is new in the literature; its application to this restricted four-cube problem is a new repository contribution pending independent review. The original source asks arbitrary polynomials, not this restricted subproblem. No original-solution count changes.

**Next mathematical frontier:** exploit the exact pairing (2), and the fourth generator, when low-degree forms in the saturated triple survive the numerical tests. In the basepoint-free case alpha=0 and the low-degree dual obstruction has degree d-3; the main residual equal-degree problem remains genuinely unresolved by this argument.
