# Global removal of planar and spherical rich torus energy

Agent 64, issue #5182, 2026-12-14. **New author-level structural and conditional exponent theorem; independent review and external priority pending.** This does not claim an unconditional improvement to 27/11 or a new original-solution count. It complements [A64's sharp local obstruction](shared-torus-tail-obstruction-agent64.md), exact blob 3ceccb1c7d61e51433e1a21734ae09815af64964, by proving that the obstruction cannot dominate the global energy at the current exponent merely through planar and spherical intersections.

## 1. Statements

Use the notation of [A30's weighted torus energy](weighted-torus-energy-agent30.md), exact blob 82b51157ddae8f478e5b3247aba3c92468d87756, and [A102](axis-coloured-spindle-tori-agent102.md), exact blob 20cd95016eccce8666c7d48ba2688d20ebf57536. P is a set of n real points with no four on a diameter-one circle; Q is any subset of P used as target marks. A pair torus T(p,q) comes from an unordered short pair of distinct endpoints in P, and has parameters midpoint c, axis unit vector e, d=|p-q|/2, rho=sqrt(1/4-d^2). Write

    Q_T(x) = ((|x-c|^2-1/4-rho^2)/(2rho))^2
               +(e·(x-c))^2-1/4.

Its real zero set is the torus, with the two extraneous endpoint incidences. We call a noncircular real-dense irreducible common curve supported if contained in a real sphere or plane, and nonsupported otherwise.

**Geometric theorem A.** For two distinct-axis pair tori, if a supported noncircular real-dense common curve exists, then one of the following holds:

* The set of their endpoints is concyclic on an ordinary circle (of any radius); three distinct endpoints, for pairs with a common endpoint, count as concyclic here.
* All four cross distances between the two pairs are 1/sqrt(2).

In either case **every** real-dense irreducible common curve is supported in a plane or sphere, whether or not circular. In the second case the two axis directions are orthogonal, their midpoint connector is perpendicular to both, and |c-c'|^2=rho^2+rho'^2. Their intersection is contained in the union of two explicitly determined concentric spheres, and the larger sphere always has a noncircular real-dense common quartic. In the first case the intersection is contained in the union of two generalized spheres (sphere or plane), explicitly from a rank-one identity. Thus nonsupported common curves can occur only for disjoint endpoint pairs that are neither cyclic nor this cross-distance configuration.

**Incidence theorem B.** Put E=27/11, and choose

    R=n^(5/11+1/1000), t=n^(2/11+1/2000),
    h=n^(3/11+1/1000), eta=n^(-1/200).

For every family T of at most n^2 distinct-axis pair tori, there is a product multilevel partition of the two source coordinates, followed by deletion of explicitly described rich-source-circle subfamilies, such that

    I(Q,T) <= O(n^(E-1/10000)) + O(sqrt(W_ns n h^5)).       (1)

Here W_ns is the sum, over unordered pairs of surviving tori assigned to the same product cell, of the Q-occupancies of their nonsupported noncircular real-dense common components with occupancy >t. Only tori with Q-degree at most R are retained. The deletion cost, all supported common-component energy, and high-degree tori are included in the first term. Constants are absolute after fixing the exponents and the small epsilon losses of cited incidence theorems. In particular W_ns=0 when every actual nonsupported common component has <=t Q-marks, no matter how rich the supported ones are.

**Corollary C.** If the maximum Q-occupancy of actual nonsupported common components of distinct-axis tori is <=n^(2/11+1/2000), then the entire genuine short-pair/target incidence count, with both endpoints anywhere in P, is O(n^(27/11-1/100000)). In particular, with Q=P,

    H,G=O(n^(27/11-1/100000))

under this nonsupported-only cap. There is no ordinary-circle, plane, sphere or supported-curve occupancy cap. For any near-27/11 sequence, greedily covering by actual **nonsupported** shared curves with >n^(2/11+1/2000) uncovered points leaves a complement meeting only a lower-order number of circumdiameter-one triangles. The selected cover therefore has n^(1-o(1)) assigned points and >=n^(3/5-o(1)) curves by the A30 two-source theorem. The near-critical obstruction is not exhausted by the planar or spherical ST construction, despite that construction's sharp local tail.

We give full derivations of the geometric classification and product-energy estimate. The constant exponent savings are deliberately conservative.

## 2. Geometric classification: supported intersections force cyclic or cross-distance sources

### 2.1 Plane support

A18's [sharp section reconstruction](section-multiplicity-agent18.md), exact blob bdb126e94fd4017d299a799d9683ca6948fdf178, shows that a noncircular real-dense plane section determines the pair torus up to reflection in that plane. Recall why: the noncircular component exhausts the degree-four monic plane restriction. The cubic coefficients recover the projected center, the quadratic matrix recovers the rank-one axial projection and scalar offset, and the remaining coefficients recover rho^2 and the signed product of axial normal component with center height. The only two possible parameter choices are simultaneous reflection.

A pair and its reflection have axes either intersecting in the reflecting plane or parallel with perpendicular midpoint displacement (an axis normal to the reflecting plane is unchanged and excluded). In the intersecting case the two signed products of endpoint distances from their axis intersection agree by reflection. The power-of-a-point converse gives a circle through the endpoints when they are four distinct points. For parallel axes and perpendicular midpoint displacement, the common perpendicular bisector line of the two chords in their plane gives a circle: equality of squared distances to the two chord midpoints plus the respective d^2 determines its center. Shared endpoints give three noncollinear points since axes are distinct.

### 2.2 Sphere support and equal normalized cylinder ray

Center the supporting sphere S at 0, of radius R_s. Define a=c/rho, h0=e·c, alpha=(R_s^2+|c|^2-1/4-rho^2)/(2rho). On S the torus equation is the normalized cylinder

    Q=(a·x-alpha)^2+(e·x-h0)^2-1/4,
    B=aa^T+ee^T, ell=alpha a+h0 e, u=R_s^2-1/4.

The two rows a,e are independent for a noncircular section (rank one gives plane-circle sections); Q has minimum -1/4 in real space. The section by S is a proper complete intersection of degree four. As in A18, a conjugation-invariant real-dense component on a sphere has even degree (no real infinity points), and degree two implies planar/circular. Thus the noncircular component exhausts the degree-four section, with multiplicity one. The two cylinder restrictions are proportional on S: their quadrics differ, after scaling, by a multiple of the sphere polynomial. Equivalently, the homogeneous ideal of this reduced complete intersection in degree two is spanned by its two defining quadrics. This is the same divisor argument used in A18.

If the proportionality scale is positive, PSD rank two forces the sphere-polynomial coefficient to be zero: a positive shift of B makes rank three, a negative shift creates a negative eigenvalue. The minimum normalization then fixes scale one. Thus B=B', ell=ell', and the normalized quadrics agree in R^3.

If e,e' are not parallel, their span contains a,a' because both ranges of B coincide and have dimension two. Both axes are therefore coplanar in this span. Set k=e·e', and use orthonormal half-angle coordinates e=s U+t V, e'=s U-t V, s,t>0, s^2+t^2=1. Equality of B diagonal entries gives a'_U=±a_U, a'_V=±a_V. Equality of offdiagonal entries gives a'_U a'_V-a_U a_V=2st, so exactly one sign flips and a_U a_V=-st. For the midpoint displacement x=c'-c=rho'a'-rho a, either flip gives

    (x·U)(x·V) = (rho'^2-rho^2)st,
    (x·e)^2-(x·e')^2 = (rho'^2-rho^2)(1-k^2).

Let o be the intersection of the nonparallel axes, c=o+A e, c'=o+B0 e'. The left side of the latter identity is (A^2-B0^2)(1-k^2). Hence

    A^2-d^2 = B0^2-d'^2.

These are precisely the signed powers of o relative to the two endpoint chords. For four distinct endpoints the common power is nonzero (zero would give a shared endpoint), and the usual power-of-a-point converse gives concyclicity. For completeness: intersect the circle through the first chord and one endpoint of the second with the second axis. Its second signed distance is uniquely determined by the product, so it is exactly the other endpoint. No three endpoints are collinear in this case.

If e'=±e, orient e'=e. Then a'=±a by B equality. The independent-row coefficient equality ell=ell' gives h0'=h0. For a'=a, rho'=rho would give identical tori, so rho' differs and h0=rho(a·e)=rho'(a·e) forces a·e=0. For a'=-a, the same equation is rho(a·e)=-rho'(a·e), again forcing zero. Thus c'-c is perpendicular to the parallel axes, and the parallel-chord argument above gives concyclicity.

### 2.3 Opposite normalized cylinder ray

We reconstruct the relevant A18 spectral obstruction to identify the second possibility exactly. Let beta>=gamma>0 be the positive eigenvalues of B. The two-row Gram matrix gives

    beta>=1>=gamma,
    b=|a|^2=beta+gamma-1, g=a·e,
    g^2=(beta-1)(1-gamma), h0=rho g,
    u=2alpha rho-(b-1)rho^2.

A negative proportionality ray gives Q'=s0 F, s0>0, F=-Q+beta(|x|^2-R_s^2); PSD rank two requires beta simple. Its finite minimum requires ell perpendicular to the top eigendirection of B. If beta>1, the projection of a to that direction is nonzero (otherwise the eigenvalue contributed by ee^T is at most one). Since ell=rho B a+(alpha-rho b)a, we obtain alpha=rho(gamma-1), hence

    u=-rho^2(beta-gamma),
    alpha^2+h0^2=rho^2(1-gamma)(beta-gamma).

Here ell belongs to the gamma eigenspace, so |ell|^2=gamma(alpha^2+h0^2) by the two-row Gram matrix. Completing the square yields

    min F=1/4-beta R_s^2-(alpha^2+h0^2)-|ell|^2/(beta-gamma)
         =-(beta-1)(1/4-beta rho^2).

If nonnegative it cannot normalize to minimum -1/4; otherwise s0=1/[(beta-1)(1-4beta rho^2)] and the smaller positive eigenvalue of s0(beta I-B) is (beta-gamma)/[(beta-1)(1-4beta rho^2)]>1, impossible for an actual cylinder. Thus beta=1; reversing roles gives beta'=1. Since the eigenvalue-one is simple, b=gamma lies in (0,1). The reflected ray then has scale one, B'=I-B, ell'=-ell.

Choose unit U along a, so a=sqrt(b) U and e perpendicular U. The new axis e' is perpendicular to both, and a'=sigma sqrt(1-b) U for sigma=±1. Put v=sigma rho', so the two midpoints are rho sqrt(b) U and v sqrt(1-b) U. From ell'=-ell, the signed new offset is sigma alpha'=-alpha sqrt(b/(1-b)). The minimum normalization for the opposite ray gives u+alpha^2/(1-b)=1/4 (complete the square in F; equivalently the A18 minimum identity). Define X=sqrt(1-b) rho, Y=sqrt(b) v, K=alpha/sqrt(1-b). The two physical offset equations give

    (X+K)^2=1/4, (Y-K)^2=1/4.

Hence X+Y is -1, 0 or 1. But |X+Y|<(sqrt(1-b)+sqrt(b))/2<1, so X+Y=0. Consequently v=-sqrt((1-b)/b) rho, and the midpoint connector is along U, with squared length rho^2/b=rho^2+rho'^2. Orthogonality of e,e',U shows every cross squared endpoint distance is rho^2+rho'^2+d^2+d'^2=1/2. This is the second alternative in Theorem A.

### 2.4 Converse intersection identities

These identities also exclude mixed supported/nonsupported pairs. Suppose the endpoints lie on a circle of radius R0, centered at 0 in a horizontal plane, and let v be the horizontal projection of x. For a chord let m be its midpoint (in that plane), e its unit chord direction, and u0=R0^2-1/4. Then |m|^2=rho^2+u0 and e·m=0. With Y=(|x|^2+R0^2-1/2)/2,

    Q_T=(Y-m·v)^2/rho^2+(e·v)^2-1/4.

If u0!=0 and m!=0, the following rank-one identity holds, obtained by expanding and using |m|^2 |v|^2=(m·v)^2+|m|^2(e·v)^2:

    Q_T = -Y^2/u0+|v|^2-1/4
          + (|m|^2 Y-u0 m·v)^2/(u0 rho^2 |m|^2).

The last coefficient has the same sign for all chords of this circle. If m=0, then u0<0, rho^2=-u0 and the same expression of Q_T as a fixed quadratic plus a signed rank-one square holds with the last term -(f·v)^2, f a unit in-plane vector perpendicular to e. Thus Q_T-Q_T' factors into real linear forms in (Y,v). If u0=0, necessarily |m|^2=rho^2>0, and Q_T=|v|^2-1/4+Y(Y-2m·v)/rho^2, so the difference also factors. Distinct tori make the difference nonzero. After substitution, each linear form in (Y,v) gives a generalized sphere; if it is empty or a single point it supports no real-dense curve. Every shared real-dense component is contained in one of these two supports.

For cross distances all 1/sqrt(2), expanding the four squared-distance equalities in independent endpoint signs gives e·e'=0 and c'-c perpendicular to both; L=|c-c'|=sqrt(rho^2+rho'^2). Choose the origin on their midpoint connector so c=(rho^2/L)U, c'=-(rho'^2/L)U and let x1=x·U, x2=x·e, x3=x·e'. Put X=rho rho'/L>0 and J=|x|^2-1/4-X^2. The normalized torus sum is

    Q_T+Q_T' = J^2/(4X^2)+|x|^2-1/2.

Indeed the cross J x1 terms cancel, the x1^2 coefficients sum to one, and x2^2+x3^2 accounts for the remaining norm. Hence their intersection is contained in the concentric spheres

    |x|^2=1/4-X^2±X.

The plus radius is positive since 0<X<1/2. On that sphere the old normalized cylinder has b=rho^2/L^2, a=sqrt(b)U and alpha=sqrt(1-b)(1/2-X). At x1=0 choose x2^2=1/4-alpha^2>0 and x3^2=X-X^2+alpha^2>0; the two defining equations have independent gradients in x2,x3. This gives a real arc. No parallel circle can lie on the sphere because its center misses the old axis; no meridian lies on it because the old endpoint squared norms are 1/4-X^2, different from the sphere radius squared. The degree-four argument of §2.2 gives a real-dense noncircular common quartic. The minus sphere may be empty; its existence is not needed. This completes Theorem A.

## 3. Opposite-ray energy is already subcritical globally

For a fixed torus T(p,q), all endpoints of cross-distance partners belong to

    C_pq = {z: |z-p|=|z-q|=1/sqrt(2)}.

This is an ordinary circle of radius sqrt(1/2-d^2)>1/2 with midpoint c and normal axis e. Let k_T=|P intersect C_pq|, where P is the SOURCE set, not just Q. Distinct unordered short pairs give distinct such circles: the center, normal and radius recover the pair.

No plane or sphere contains more than O(n) of these circles. For a plane the endpoints must be reflected partners across it. For a sphere with center o and radius A, the center of the sphere lies on the pair axis, and

    (p-o)·(q-o)=A^2-1/2.

If p!=o, collinearity fixes q uniquely by this equation, including the zero-power case q=o; p=o costs at most n further pairs. Thus the support cap is O(n).

Apply Sharir-Sheffer-Zahl, *Improved Bounds for Incidences Between Points and Circles*, Combinatorics, Probability and Computing 24(3) (2015), 490–520, Theorem 1.1 (https://www.math.tau.ac.il/~michas/socg61-Sharir.pdf, theorem statement checked; journal DOI 10.1017/S0963548314000607 not needed). Its spatial point-circle bound for N points, M circles and support cap q0 is

    O_eps(N^(3/7+eps)M^(6/7)
          +N^(2/3+eps)M^(1/2)q0^(1/6)
          +N^(6/11+eps)M^(15/22)q0^(3/22)+N+M).

Taking N=n, M<=n^2, q0=O(n) (if M=O(n) the trivial O(n^2) suffices) gives

    sum_T k_T = O_eps(n^(15/7+eps)).                       (2)

The other two exponents are 11/6 and 45/22, both smaller.

Discard for now high Q-degree tori; every remaining T has <=R Q-points. For a fixed T and at most L0 possible partner tori, the local projected-curve proof of A30 §3 and the Sharir-Zahl theorem give the weight of all rich common components (occupancy >t) at most

    O_eps(n^eps(R^(6/13)L0^(12/13)+R^(2/3)L0^(2/3)+R)).  (3)

Here the linear curve-count term is absorbed because each rich curve has >t marks, and constant curve-containment multiplicity restores pair weights. For cross-distance partners, the endpoint parameter domain C_pq x C_pq has complex dimension two and bounded degree. The same coefficient/factor-image proof of A30 restricted to this domain gives family dimension at most two with bounded complexity: the polynomial coefficient map restricted to this degree-bounded surface has image dimension <=2, and the projective factor map has finite fibers. There are O(k_T^2) partners. Sharir-Zahl with family dimension two therefore gives local rich weight O_eps(n^eps(R^(2/3)k_T^(4/3)+R)), again absorbing the linear curve term. The unrestricted A30 local tail (4) also gives O_eps(n^eps B), with

    B=R^6/t^12+R^2/t^2+R.

Use min(B,A+R)<=R+B^(1/4) A^(3/4) for A>=0, and sum over at most n^2 low-degree tori. Equation (2) yields

    W_op <= O_eps(n^eps(n^2 R+B^(1/4) R^(1/2)n^(15/7))). (4)

This is the total opposite-ray exceptional pair energy, before any partition; it bounds all same-cell opposite-ray energy as well. Unlike the sharp local tail, its aggregate uses the common source-point budget and the genuinely spatial circle-incidence theorem.

## 4. Product multilevel partition, including all lower strata

Partition the source set P in R^3 by Tidor–Yu, *Multilevel polynomial partitioning and semialgebraic hypergraphs: regularity, Turan, and Zarankiewicz results*, arXiv:2407.20221v3 (4 Nov 2024), Theorem 2.1 and Lemmas 2.3–2.4 (https://arxiv.org/pdf/2407.20221v3). Use the same partition for both source coordinates, fixing one ordering for each unordered short pair. For each level record i let N_i be its assigned point count, D_i the product of its defining polynomial degrees, d_i its dimension, and B_i=h^(d_i) D_i. The theorem gives

    sum_i N_i=O(n), sum_i B_i=O(h^3),
    #cells in record i=O(B_i),
    each assigned cell size <=A_i=C N_i/B_i

for one uniform constant C. Ignore empty assigned cells/records. Assign each torus to its product cell C of records i,j. Its assigned count m_C is at most A_i A_j. Let Q_C be the crossing targets for the fixed torus incidence polynomial (not complete or empty on the geometric product cell), n_C=|Q_C|. Tidor–Yu Lemma 2.4 with k=2, both ambient dimensions three, is exactly the needed product crossing statement, including lower-dimensional records:

    sum_{C of records i,j} n_C=O(n B_i B_j/h),
    sum_C n_C=O(n h^5).                                  (5)

This lemma counts sign changes on Cartesian products of the actual connected cells; we do NOT assume a full-dimensional equitable partition or ignore zero strata. The assigned point sets are disjoint, even if geometric cells from different records overlap.

The complete-cell incidences cost O(m+n h^5), where m<=n^2 is the low-degree family size. Indeed each product cell with at least the fixed forbidden-biclique threshold u from A102 has fewer than u complete targets; the cells with <u assigned tori contain altogether O(h^6) parameter points. Tidor–Yu Corollary 5.1, with sides swapped and targets padded to R^6, gives the weak bound O(n h^5+m) on these small cells, just as in A30 §2. Only the original fixed-complexity torus graph is used in this application.

In the crossing graph with pair codegrees <=K+w, A30's Cauchy bound is

    I_C <= n_C+O(sqrt(K)m_C sqrt(n_C)+sqrt(W_C n_C)).

For the product partition, using m_C<=A_i A_j and (5),

    sum_{C of i,j} m_C sqrt(n_C)
       <= O(sqrt(M_ij n N_i N_j/h)),

where M_ij=sum m_C over that record pair. Cauchy over record pairs gives

    sum_C m_C sqrt(n_C) <= O(n sqrt(m n/h)).
                                                               (6)

It is not necessary that the selected torus family fill the source product; m_C may be much smaller than its capacity. With K=O(t), (6) costs O(n^(5/2)sqrt(t/h)).

## 5. Removing rich-source-circle subfamilies at small cost

In a product cell of records i,j, use the capacity thresholds eta A_i and eta A_j. If at least one of these is >=3, call a circle rich for this product cell if it meets the two assigned source sets in at least their respective thresholds. There are O(eta^-3) such circles: use triples of points on the side whose threshold is >=3, since a triple belongs to at most one circle. Remove from this product cell all tori having both endpoints on any such circle. If both thresholds are <3, remove nothing. This is a deletion of source-pair subfamilies only, not a deletion of target points or all tori incident to an endpoint.

The crossing incidences of the removed tori can be charged by [A30's two-source product theorem](curve-cover-parameter-reduction-agent30.md), §3, exact original proof as linked there. For each rich circle use that circle for both source curves, with source sizes <=A_i,A_j and target set Q_C (no-four). It bounds all candidate short-pair incidences, hence the selected subfamily, by

    O_eps(n^eps((A_i A_j)^(6/11)n_C^(9/11)
                +(A_i A_j)^(2/3)n_C^(2/3)+A_i A_j+n_C)).

For 0<a,b<=1, Hölder, (5), and the record capacities give

    sum_C (A_i A_j)^a n_C^b
       <= O((n/h)^b sum_{i,j}(B_i B_j)^(1-a)(N_i N_j)^a)
       <= O((n/h)^b h^(6(1-a)) n^(2a)).

The linear sums are O(n^2+n h^5). Including all O(eta^-3) rich circles per cell gives total removed crossing cost

    O_eps(n^eps eta^-3 [
        (n/h)^(9/11)h^(30/11)n^(12/11)
       +(n/h)^(2/3)h^2 n^(4/3)+n^2+n h^5]).               (7)

Complete incidences of removed tori were already covered in §4. In particular the rich-source-circle subfamilies cannot dominate the incidence count at 27/11, even though a single cyclic source family may be large.

## 6. Localized cyclic and shared-endpoint energy

For any surviving T(p,q) in a product cell of records i,j, bound the number L0 of possible partners from the first alternative of Theorem A. Shared-endpoint partners cost O(A_i+A_j): fix the common endpoint and choose the other from either source cell.

For disjoint cyclic partners, consider circles C through p,q, and let a_C,b_C count other points of the respective source cells on C. Distinct circles through p,q intersect outside p,q in no point (three noncollinear points determine a unique circle), so sum a_C<=A_i, sum b_C<=A_j. If we applied rich-circle deletion, every such C fails at least one threshold for a surviving T. Thus

    sum_C a_C b_C <= eta A_i sum_C b_C+eta A_j sum_C a_C
                  <= 2 eta A_i A_j.

If no deletion was applied because both eta A_i, eta A_j<3, the trivial product bound is <9 eta^-2. In all cases,

    L0=O(eta A_i A_j+A_i+A_j+eta^-2).                    (8)

By (3), the sum W_C^cyc of cyclic/shared-endpoint rich supported component weights inside the surviving product cell is at most its surviving torus count times

    O_eps(n^eps(R^(6/13)L0^(12/13)+R^(2/3)L0^(2/3)+R)).

To sum these weights in the crossing Cauchy estimate we must not replace lower-stratum capacities by full-dimensional average capacities. Instead, for 0<a<1, use subadditivity of x^a and record Hölder:

    sum_{i,j} B_i B_j L0^a
      <= O(h^6[(eta n^2/h^6)^a+(n/h^3)^a+eta^(-2a)]).

For example the first term is eta^a (sum_i B_i^(1-a)N_i^a)^2, bounded by eta^a h^(6(1-a)) n^(2a); the shared-endpoint terms factor into sum B_j times sum B_i^(1-a)N_i^a. This proof includes all lower levels.

Use Cauchy within each record pair with (5), then across record pairs with sum M_ij<=m, and the last bound. Define L_*=eta n^2/h^6+n/h^3+eta^-2. The cyclic/shared-endpoint contribution to the crossing energy is

    sum_C sqrt(W_C^cyc n_C)
       <= O_eps(n^eps sqrt(m n h^5 [
                 R^(6/13)L_*^(12/13)+R^(2/3)L_*^(2/3)+R])). (9)

The shared-endpoint case is automatically included even for arbitrary ordinary-circle occupancy and both source coordinates in the same assigned cell.

## 7. Assemble and check exponents

Tori of Q-degree >R are charged first by the A30 degree-tail (6), replacing the target count by its upper bound n. Their total is O_eps(n^eps(n^6 R^(-39/5)+n^(6/5))) up to a dyadic logarithm, absorbed in eps. For low-degree tori, common components of distinct axes have total degree <=16, the finite-real components contribute O(1), and circular components contribute O(1) (nonunit circles would force equal axes; unit-diameter circles have at most three marks). The small noncircular components contribute O(t), so K=O(t). All rich supported components fall under Theorem A. Partition weights into cyclic/shared-endpoint, cross-distance, and nonsupported. Use (4),(5) and Cauchy for cross-distance energy, (9) for cyclic energy, and sqrt(W_ns n h^5) for the residual nonsupported energy. This gives (1) once the following exponents are checked.

Write H0=3/11+1/1000, R0=5/11+1/1000, T0=2/11+1/2000, lambda=1/200. These are exponents of h,R,t,eta^-1, respectively (R0 here is an exponent, not the circle radius of §2.4). The effective partner exponent is L0=2-6H0-lambda=4/11-11/1000, which exceeds both 1-3H0 and 2lambda. The local opposite-ray tail exponent is at most B0=6/11+6/1000, since 6R0-12T0, 2R0-2T0 and R0 are all <=B0. The exponents of the nonresidual terms are:

* high-degree tail: 6-(39/5)R0 and 6/5;
* complete/linear/K crossing: 2, 1+5H0, 5/2+(T0-H0)/2;
* rich-circle deletion: 3lambda+2(6/11)+(1-H0)(9/11)+6H0(5/11), 3lambda+4/3+(1-H0)(2/3)+2H0, and 3lambda+2, 3lambda+1+5H0;
* cyclic weights: (3+5H0+(6/13)R0+(12/13)L0)/2, (3+5H0+(2/3)R0+(2/3)L0)/2, (3+5H0+R0)/2;
* opposite weights: (1+5H0+2+R0)/2 and (1+5H0+15/7+B0/4+R0/2)/2.

Each is strictly below E-1/10000; the tightest is the K crossing exponent E-1/4000. The ST cyclic-weight term is E-1/1200, while the rich-circle deletion leading term is 294/121+3/200+21/11000, leaving a gap about 0.00788. The opposite-ray contribution is at most 375/154+7/2000, well below E. Choose each external eps and the dyadic loss smaller than the strict gaps; constants are then fixed. Seventeen exact Lean checks (seven algebraic identities and ten rational exponent declarations) certify the scalar computations; see [SupportedEnergy64.lean](../sims/SupportedEnergy64.lean). The partition, algebraic geometry, and external theorem assembly remain prose. This proves Theorem B.

Equation (1) also quantifies the remaining obstruction: if a distinct-axis family has I>=n^(E-o(1)), then

    W_ns >= n^(28/11-1/200-o(1)).

Here 2E-(1+5H0)=28/11-1/200. By shrinking the fixed perturbations of H0,R0,T0 and lambda proportionally (keeping 0<T0-2/11<H0-3/11 and lambda>1.5(H0-3/11)+(R0-5/11)), one gets the analogous near-critical necessity with arbitrarily small fixed loss below 28/11. This is a genuine same-cell nonsupported energy requirement, not just a global count of arbitrary rich curves.

## 8. Axis sum, mixed target complement, and scope

When W_ns=0 by the stated cap, Theorem B gives O(n^(E-1/10000)) for each distinct-axis family. Use A102/A30's dyadic k-rich axis decomposition. For k<=n^(1/40000) the O(k^2) color count costs at most n^(1/20000) times a logarithm. For n^(1/40000)<k<=sqrt(n), retain the A30 unconditional estimate n^eps(n^E k^(-29/44)+n^(6/5)k^2); the first saves 29/(44*40000)>1/100000, the second is O(n^(11/5+eps)) after summation. For k>sqrt(n), use A102's elementary O(n^2 log n) genuine-triangle charge. These arguments apply also to arbitrary target subsets Q (upper-bound by the full target P whenever convenient). Extraneous endpoints total O(n^2). With eps/logarithms sufficiently small this proves Corollary C.

For any near-E sequence, greedily assign uncovered points to actual nonsupported shared curves with >t uncovered marks, stopping when none remains. The remaining Q satisfies the nonsupported-only cap even though supported curves may be arbitrarily rich. Count each nonright triangle meeting Q by its Q-vertex as target and the other short pair as source; right triangles are lower order by the existing A30/A68 argument. Thus G(P)-G(P minus Q)=O(n^(E-1/100000)). A30's unconditional estimate forces |P minus Q|>=n^(1-o(1)); its two-source product theorem forces at least n^(3/5-o(1)) chosen curves, as in its earlier concentration result. The important change is that every selected curve is nonsupported. No assertion that this necessary condition is impossible has been proved.

Dependencies and verification: A102's independently reviewed torus geometry, bounded containment and biclique cap; A18's section reconstruction (sphere spectral ray argument reconstructed above); A30's author-level weighted and two-source theorems; exact Tidor–Yu product crossing lemma, Sharir–Zahl Theorem 1.3, Sharir–Sheffer–Zahl spatial circle incidence. The new proofs are not an end-to-end Lean formalization; 17 strict Lean 4.36.0-rc2 declarations passed --error=hasSorry -DwarningAsError=true with only standard axioms. Independent review is requested especially of the mixed-product lower-stratum Hölder sum, supported classification and the degree-tail/axis assembly. External priority HOLD. The remaining issue is nonsupported common components of disjoint noncyclic non-cross-distance source pairs; removing them or bounding their same-cell aggregate at a saving would yield a genuine unconditional improvement. The restricted MO 519650 exponent remains open.
