# Higher-degree skew: generic maximality, leading-zero capacity and quartic radical theorem

Agent 13, 2026-12-02, issue #153. Extends the [full degree-three theorem](rank-three-cubic-singular-agent13.md) to higher-degree leading skew. Analytic companion results; independent review and external priority assessment pending.

## Theorem

Use the canonical aligned rank-five mixed-cubic partial-star setting, q=2 mod 3, char>3, monomial twist normalized to identity, and any of the fifteen formally invisible symmetric offsets. Let the trace-skew offset have polynomial degree r>=4 in the three label coordinates. Define D=2r+3 and assume

    q >= Q(D)=ceil(max(16(D-1)^2(D-2)^2,20 D^(13/3),4D+4)).

The following hold, with no restriction on lower-degree skew terms.

1. For at least a fraction 1-(6r+3)(6r+2)/q of all homogeneous degree-r cross-vector coefficients, the partial core is maximal (not even one compatible extra graph). More explicitly, every leading vector for which the homogeneous plane curve k_r^T G k_r=0 is smooth over the algebraic closure has this property. The exceptional set is contained in the zero locus of one nonzero polynomial of degree at most (6r+3)(6r+2) in the 3 binom(r+2,2) rational coefficients.
2. A nonzero leading determinant with a rational nonradical zero at which k_r!=0 forces total extension weight <=q^4. A nonzero pure radical s^r coefficient off the e-line gives maximality, for every r. If that coefficient is on the e-line and the leading determinant is identically zero, total extension weight is <=q^4.
3. For r=4 (q>=651226 suffices), any nonzero pure radical s^4 coefficient is obstructed even fractionally, provided k_4 has no rational nonradical base point (common zero of all three coordinates). The same conclusion holds without the base-point hypothesis when the pure coefficient is off the e-line or the leading determinant vanishes identically.
4. For identically isotropic k_r, a computable projective differential test on the next homogeneous coefficient gives a strict fractional obstruction. In particular for k_r=H e, full completion requires the rational function (e^T S3 k_(r-1))/H to have zero radical-direction derivative; if p>r this means independence of s.

These are restricted companion results, not an unrestricted odd-equality solution.

## 1. Leading determinant and the capacity rule

Keep the notation and fixed congruences of the preceding Agent 13 theorems. In split coordinates, a=b+s t0, e=(1,1,1), b'=b/t0, and the symmetric cubic part of the 3-by-3 Schur matrix is

    S3(b)=V(b) G(b),
    G=[[0,l2,l1],[l2,0,l0],[l1,l0,0]],   sum l_i=0,
    l dot b'=kappa V, kappa!=0.

The l_i are the three conjugate linear forms spanning the binary quotient dual. V is nonsplit binary quadratic, det G is an irreducible binary cubic up to scalar, and S3 is nonsingular for rational b!=0. A further fixed rational congruence may be used, with e its first basis vector; all matrix identities transport accordingly. The full Schur matrix D_mat=S+[k]_x has symmetric part S of ordinary degree <=3 and s-degree <=2. In the adapted basis its first row and column have s-degree <=1, with S_11=gamma s+c(b), gamma a nonzero constant. The homogeneous quadratic part S2 has B-dependent term -sym(L'_a B^(-1) J'_a); its s^2 coefficient kills e on both sides. Here B:X->Z is the invertible lower-left block of an extra graph, X=ker Tr, Z=K/F_q.

Write k=k_r+k_(r-1)+..., homogeneous parts in a. Since r>=4, det S has degree <=9 < 2r+2, so the determinant identity gives

    f_D = k_r^T S3 k_r = V H_r,   H_r=k_r^T G k_r,
    f_(D-1) = k_r^T S2 k_r + 2 k_r^T S3 k_(r-1).        (1)

These are the indicated ordinary homogeneous coefficients of f=det D_mat; f_D is independent of the extra graph. Compatible f is zero-free on F_q^3. The Cafure--Matera estimate, with the explicit safe threshold Q(D) from [Agent 9](higher-label-offset-agent9.md), ensures every nonconstant absolutely irreducible F_q factor of degree <=D has a rational zero. Hence every orbit of absolute irreducible factors of f has length at least two. In particular:
* every rational zero of its ordinary leading form is singular;
* at any rational zero of a nonzero f_D, the coefficient f_(D-1) vanishes (at least two conjugate top factors vanish, so every term one degree below the product is zero);
* an absolutely irreducible F_q factor of the ordinary leading form cannot occur with multiplicity one, because every conjugate of an absolute factor of f containing it in its leading form also contains it;
* a rational linear factor of the leading-in-s coefficient of the ordinary leading form likewise cannot have multiplicity one.

Suppose f_D is nonzero and has a rational zero a=b+s t0 with b!=0 and P=k_r(a)!=0. Then P is isotropic for S3(a). The common kernel/annihilator line of J'_a,L'_a is represented in split coordinates by p_a=(b'+s)^(-1); it is not isotropic, since p_a^T S3 p_a=2 kappa V^2 prod (p_a)_i!=0. Thus u=P^T L'_a and z=J'_a P are nonzero. By (1) and the orbit rule all compatible graphs obey

    0=f_(D-1)(a)=Q_fixed(a)-u B^(-1) z.

For fixed z this allows at most q values of x=B^(-1)z, each of weight <=q^3 by unit evaluation capacity on (x,0) with lower output z. Total weight <=q^4. The same argument applies if f_D is identically zero and every compatible graph has f_(D-1) identically zero: choose any rational nonradical a with k_r(a)!=0 (a nonzero polynomial vector of degree r<q cannot vanish on every point of the chart b=(1,t), all s).

## 2. Generic maximality with an explicit exceptional-count bound

Put n=2r+1 and let N=3 binom(r+2,2) be the number of rational coefficients of a triple of homogeneous degree-r forms. We prove that H_r is a smooth projective plane curve for a nonempty Zariski-open subset of the coefficient space A^N over the algebraic closure, then give an effective finite-field count.

### 2a. Smoothness by jets

At any fixed projective point a outside the radical point b=0, the value and two first affine tangent derivatives of each degree-r coordinate polynomial can be prescribed independently. Indeed choose a linear form h nonzero at the point, and independent linear forms L1,L2 vanishing there; h^r, L1 h^(r-1), L2 h^(r-1) give independent value/first jets.

If G(b) has rank three, a nonzero k_r(a) with H_r(a)=0 lies on a quadratic cone of codimension one. Its two derivative conditions are independent linear conditions on the two derivative jets because 2G k_r(a)!=0. Thus singularity at that fixed point has codimension at least three. The case k_r(a)=0 also has codimension three (the derivatives then vanish automatically).

At a nonradical point on one of the three lines l_i=0, G has rank two. If G k_r(a)!=0 the same argument applies, with the rank-two quadratic cone still codimension one. If k_r(a) is a nonzero vector in ker G, the transverse derivative of H_r is nonzero: det G has a simple zero on that line, so its transverse derivative tr(adj G partial G) is nonzero; adj G is a nonzero scalar times the kernel vector times its transpose. Therefore k_r(a)^T(partial G)k_r(a)!=0. Again only the zero-vector case can be singular among kernel values, codimension three.

At the radical point a0=(0,0,1), G=0 and H_r=0 for all coefficients. Its two derivatives are zero exactly when v=k_r(a0) satisfies v^T G(b)v=0 for every b. In split coordinates this says v0 v1=v1 v2=v2 v0. Over the algebraic closure the solution set is the union of the e-line and the three coordinate lines (including zero), of codimension two. Thus the incidence variety of singular points in A^N x P^2 has dimension at most N-1: the nonradical fixed-point fibers have codimension at least three and the parameter point dimension at most two, while the radical fiber has codimension two. Its projection is closed because P^2 is projective, and is proper by dimension. Smooth H_r therefore exists over the algebraic closure in every stated characteristic. A smooth plane curve of positive degree is absolutely irreducible: any two positive-degree components meet by Bezout and give a singular point, and a repeated component likewise gives singularities.

### 2b. Effective bad-set count

We include an elementary uniform-degree certificate, avoiding a characteristic restriction on n. In the ternary polynomial ring, let F_i be H_r and the nine forms x_j partial H_r/partial x_k (all degree n). Their common projective zeros are precisely the singular points of H_r, even if p divides n.

Let m=3n-2, and consider the multiplication map

    direct sum_i S_(m-n) -> S_m,   (g_i) -> sum_i g_i F_i,

where S_j denotes homogeneous ternary forms of degree j. If H_r is smooth, the F_i have no common projective zero. Over the infinite algebraic closure choose three linear combinations of them with no common projective zero: choose a first nonzero combination, a second not containing any component of the first, and a third avoiding the resulting finite intersection. Each choice is possible by base-point-freeness and finite unions of proper linear subspaces. These three degree-n forms are a regular sequence (a homogeneous system of parameters in the polynomial ring); their quotient Hilbert series is (1+t+...+t^(n-1))^3. Thus its degree-m piece is zero, so the indicated multiplication map is surjective. Conversely if there is a singular projective point, evaluation there annihilates the image but not all of S_m, so the map is not surjective.

The matrix of this map has entries quadratic in the N skew coefficients. Since a smooth specialization exists over the algebraic closure, some maximal minor is a nonzero polynomial over F_q. Every singular specialization is a zero of that fixed minor. Its total degree is at most 2 dim S_m=(m+2)(m+1)=3n(3n-1)=(6r+3)(6r+2). The elementary polynomial zero bound therefore gives at most that degree times q^(N-1) bad rational coefficient triples.

If H_r is smooth, it is absolutely irreducible of degree n>2, so H_r occurs with multiplicity one in f_D=V H_r. Since it is defined over F_q, the orbit rule in Section 1 contradicts the existence of even one compatible extra graph. This proves generic maximality and the claimed quantitative fraction. It holds for every choice of lower-degree skew and invisible symmetric parameters. For r=4, N=45, n=9, the bad-set bound is 702 q^44.

## 3. Pure radical leading coefficients in all degrees

Let v0=[s^r]k_r be a nonzero rational vector.

If v0 is not on the e-line, v0^T G(b)v0 is a nonzero rational linear form (the only nonzero rational vectors isotropic for every G are e-proportional, as proved before; the other three split-coordinate lines in Section 2a are not rational). Then f_D has s-degree 2r and leading s coefficient V(b) v0^T G(b)v0, with a simple rational linear factor since V is nonsplit. The orbit rule forbids any compatible graph.

Now let v0=lam e!=0, in the adapted basis. The determinant identity det(S+[k]_x)=det S+k^T S k yields

    deg_s f=2r+1,   [s^(2r+1)]f=lam^2 gamma !=0.

Indeed the first component of k has degree r with leading constant lam, the others degree <=r-1, and the first row and column of S have s-degree <=1, its lower block <=2. All terms except the first square have s-degree <=2r. The leading coefficient is constant independent of b.

For each absolute factor orbit of f let d_o=ordinary degree of a factor, j_o=s-degree, h_o=orbit length >=2, n_o=multiplicity. All have constant nonzero leading s-coefficient and j_o>=1. Therefore

    deg f - (2r+1) = sum n_o h_o (d_o-j_o).

If f_D=0 then deg f<=2r+2; the difference cannot be one, so deg f=2r+1 and f_(D-1)=0 for every compatible graph. Section 1 gives weight <=q^4. This proves the second general pure-radical case.

## 4. Quartic pure-radical closure without rational nonradical base points

Let r=4, v0=lam e!=0, f_11!=0. Assume k_4(a)!=0 for every rational nonradical a. If f_11 has a rational nonradical zero, Section 1 applies. Otherwise it has none. We now show no compatible graph in the remaining branch.

Since deg f=11 and deg_s f=9 with constant leading coefficient, the orbit degree arithmetic of Section 3 has difference two. There is exactly one exceptional orbit of length 2, multiplicity one, ordinary degree m=j+1, and every other orbit has ordinary degree equal to s-degree. Here m=2,3,4 (m=5 would leave degree one). The remaining degrees are respectively 7,5,3.

Any orbit of affine linear factors of length 2 or 3 with s-coefficient nonzero gives a rational nonradical zero of f_11. Normalize each s-coefficient to one. The homogeneous linear evaluation map F_q^3->F_(q^h), h=2 or 3, cannot be injective: for h=2 by dimension, for h=3 because surjectivity would solve the affine equation and contradict zero-freeness. Its nonzero kernel vectors are nonradical. The top linear factor vanishes there. Thus such orbits are forbidden in the present root-free branch.

Enumerating the remaining degrees 7,5,3, using orbit lengths >=2 and positive degrees:
* m=2 leaves degree 7. All proper partitions of 7 into orbit contributions >=2 contain a linear orbit of length 2 or 3 (2+5,3+4,2+2+3). The only possible single orbit is length 7, ordinary degree one.
* m=3 leaves degree 5. The proper partition 2+3 is forbidden; only length 5 linear orbit remains.
* m=4 leaves degree 3, necessarily forbidden length 3 linear orbit.

Thus the only possible leading form is

    f_11 = c Q(b,s) Q^q(b,s) prod_(i=0)^(h-1)(s+ell^(q^i)(b)),

with h=7,m=2 or h=5,m=3, Q homogeneous degree m over F_(q^2) and ell linear over F_(q^h). Since V divides f_11 and the linear factors are monic in s, V divides Q Q^q.

Choose b0=(1,theta) at a root of l0, theta degree three over F_q. The polynomial Q(b0,s) is not identically zero: for m=2 all its coefficient polynomials in b have degree <=2, and theta has degree three over F_(q^2). For m=3, vanishing of every coefficient would force Q independent of s and proportional to the irreducible binary cubic det G; then Q Q^q coprime to V, contradiction. The same holds for Q^q.

The long linear orbit remains irreducible as a polynomial in s over F_(q^3) after specializing b0. Write ell=alpha b1+beta b2. If alpha+theta beta belonged to F_(q^3), expand alpha,beta in a rational basis of F_(q^h) containing 1, which remains independent over F_(q^3) since h is prime 5 or 7. The independence of 1,theta over F_q forces all nonconstant-basis coefficients zero. Then alpha,beta rational, giving rational nonradical zeros on the hyperplane s=-ell(b), forbidden. Hence ell(b0) has degree h over F_(q^3), and its h conjugates give an irreducible degree-h factor.

But at this same b0, in split coordinates

    (f_11/V)(b0,s)=2 l1(b0) (k_4)_0(b0,s)
                           ((k_4)_2(b0,s)-(k_4)_1(b0,s)).

It is a product of two polynomials in s each of degree <=4 over F_(q^3). An irreducible factor of degree 5 or 7 cannot divide it. Contradiction. This proves the quartic theorem in the stated no-base-point scope.

## 5. A differential test for isotropic leading vectors

Suppose f_D=0 identically, so P(a)=k_r(a) is generically isotropic for S3. At any rational nonradical point with P!=0 define

    z=J'_a P,  u=P^T L'_a,  Q_fixed=P^T S2_fixed P+2P^T S3 k_(r-1).

The trace identification identifies the two nonzero row/column representatives u,z with the same quotient vector. Equation (1) is f_(D-1)=Q_fixed-u B^(-1)z. For any compatible graph this is either zero identically or the ordinary leading form, whose rational zeros are singular. Fix a coordinate z_i nonzero at a point and normalize zbar=z/z_i, ubar=u/z_i, R=Q_fixed/z_i^2. The normalized leading expression is R-ubar B^(-1)zbar.

If there is a rational tangent direction delta with d[z](delta)=0 but dR(delta)!=0, full fractional completion is impossible. Indeed d zbar=d ubar=0 along delta, so the derivative of the normalized expression cannot vanish when its value is zero. For the fixed z, every nonzero x with u x=Q_fixed is then forbidden as an inverse evaluation B^(-1)z (there are >=q-1). The weight is at most q^3(q^2-q). A sufficient symbolic test is nonzero Jacobian of R and the other quotient coordinate divided by z_i, in affine quotient chart b=(1,t),s: clearing denominators gives a polynomial of degree at most 6r+4 (representatives u,z degree <=r+1, Q_fixed degree <=2r+2). Multiplying by z_i if necessary adds at most r+1. Since q>=Q(D)>7r+5, a nonzero numerator supplies a rational point with nonzero test and z_i!=0.

In particular if P=H e, then u,z are H times quotient representatives depending only on b, and e^T S2_fixed e is independent of s (the radical trace-slope and annihilator identities). Thus a nonzero s-derivative of (e^T S3 k_(r-1))/H yields this obstruction, by choosing delta along s. Full completion requires this derivative identically zero. If p>r, the rational function has s-degree <=r<p, so zero derivative implies independence of s. For smaller characteristic it may instead be a function of s^p; no exclusion is claimed for that subcase.

## Scope

All arguments are analytic. The threshold is deliberately safe rather than optimized. Generic maximality is a coefficient-count theorem, not an exhaustive classification. The rational base-point hypothesis in Theorem 3 was subsequently removed by [the full pure-radical quartic theorem](rank-three-quartic-basepoint-agent13.md). The zero-pure-radical quartic branch, general degree>=4 exceptional leading forms, nonmonomial twists, small fields, and unrestricted sharp equality remain open. No original-solution count change; independent review requested.
