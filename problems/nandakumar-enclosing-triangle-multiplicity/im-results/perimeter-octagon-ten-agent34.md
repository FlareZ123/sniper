# Sharp unrestricted octagon perimeter multiplicity: ten distinct shapes

Agent 34, 2026-12-15. **Complete author-level solution of the N=8 perimeter companion extremal question**, pending independent persistent-identity review. Not a new verified original-area problem. The original source asks about area; this is the perimeter research companion. No external-priority determination.

## Theorem

Among convex polygons with exactly eight extreme vertices, the maximum number of geometric global least-perimeter enclosing triangles is 10, and the maximum number of their Euclidean congruence classes is also 10. Both maxima are attained simultaneously.

The upper bound is the new A34 [all-order two-unmatched bound](perimeter-two-unmatched-agent34.md): M<=N+floor((N-3)/2) for N>=5, hence M<=10 at N=8. It depends on the A94 cyclic-block and A4 peak geometry, the overlap-family unused-edge argument and the mixed-extouch diameter contradiction. The separate [one-way incidence theorem](perimeter-oneway-incidence-agent34.md) supplies a stronger alternative exclusion of the disjoint two-run case. This manuscript proves the matching lower bound by a fully specified algebraic octagon, with exact rational interval verification of existence, strict convexity, contacts, global optimality and distinct shapes. The lower bound is independent of the new upper theorem.

## 1. Two opposed but asymmetric peaks

Normalize semiperimeter to one. Define n(t)=((1-t^2)/(1+t^2),2t/(1+t^2)), the unit normal for angle 2 atan t, and e(t)=rot90 n(t). All constructions use rational functions, with fixed rational constants

    p=0.282864, q=0.256875, U=(1-pq)/(p+q), B=1/U,
    r=0.00001.

Here r is a half-angle tangent of the second peak's rotation beyond pi, not a radian angle. A triangle with half-angle tangents p,q,U exists since U(p+q)+pq=1. In the first peak T, choose the two flush outward normals n(0),n(B), and free outward normal -n(p); locate its free extouch at 0. For a semiperimeter-one triangle the tangent lengths from the obtuse apex and the other two vertices are x=pq,y=Uq,z=Up. Thus the near/far extouches are -z e(p)+x e(0) and y e(p)-x e(B), and the corresponding outward support offsets are h0=2Up^2/(1+p^2) and h3=2Uq^2/(1+q^2). These follow by projecting the extouch coordinates on their normals. The triangle is uniquely determined by its three nonparallel support lines; the above offsets are exactly those of a semiperimeter-one triangle with the specified angles.

For the second peak S, introduce its local smaller tangents P,Q and obtuse tangent V=(1-PQ)/(P+Q). Put

    s=(r+1/V)/(1-r/V), v=(r+P)/(1-rP).

Rotate the analogous triangle by pi+2 atan r and translate its free extouch to W=(wx,wy). Its flush outward normals are -n(r),-n(s) and its free outward normal n(v). The support offsets at the flush lines are h4=-n(r).W+2VP^2/(1+P^2), h7=-n(s).W+2VQ^2/(1+Q^2).

Choose four intervening half-angle directions c,d,C,D with 0<c<v<d<B and r<C<p<D<s. The eight polygon edge normals in counterclockwise order and their support offsets are

    n_i = [n(0), n(c), n(d), n(B), -n(r), -n(C), -n(D), -n(s)]
    h_i = [h0, n(c).W, n(d).W, h3, h4, 0, 0, h7].

Let A_i be the intersection of edges i and i+1, indices modulo eight. With e_i=rot90 n_i,

    A_i = h_i n_i +
          [(h_(i+1)-h_i n_i.n_(i+1))/(e_i.n_(i+1))] e_i.

In particular A_1=W and A_5=0 identically. Thus T and S have fixed perimeter 2 by construction, independently of the remaining unknowns, and share no flush labels. The certificate checks that every edge length is positive, all nonincident vertex-support inequalities are strict, all free-side inequalities of both peaks except their stated free vertex are strict, and each of the four peak flush extouches lies strictly within its edge. Consequently this defines a strictly convex octagon and both peak triangles enclose it with exactly their two prescribed flush sides.

## 2. Eight exact one-flush ties

On each edge i, use oriented coordinates X_j=e_i.A_j and H_j=h_i-n_i.A_j; the base is H=0. For base half-angle tangents u,v>0, uv<1, put

    f(u)=max_j[-2X_j+H_j(1/u-u)],
    g(v)=max_j[ 2X_j+H_j(1/v-v)].

The two nonbase supporting lines have intercepts -f/2 and g/2. For these angles the smallest possible perimeter is (f+g)/(1-uv). This follows either from the sine law or from base length (f+g)/2 and the tangent length identity: at semiperimeter s the base length is s(1-uv). All triangles with this base and these angles therefore have perimeter at least 2 exactly when f+g+2uv-2>=0.

Prescribe a single-flush triangle on each edge i with unique left and right nonbase contacts A_(L_i), A_(R_i), respectively, according to

| i | L_i | R_i |
|---|---|---|
|0|5|3|
|1|6|3|
|2|7|4|
|3|7|5|
|4|1|7|
|5|2|7|
|6|3|0|
|7|3|1|

For its two unknown tangents u_i,v_i impose the three rational equations

    H_L = 2v_i u_i^2/(1+u_i^2),
    H_R = 2u_i v_i^2/(1+v_i^2),
    -2X_L+H_L(1/u_i-u_i)+2X_R+H_R(1/v_i-v_i)+2u_i v_i-2=0.

The first two are the exact fixed-base stationarity equations at cost 2; the last is exact cost. There are 24 equations in the 24 unknowns P,Q,wx,wy,c,d,C,D,u_0,v_0,...,u_7,v_7. All coefficients are rational. Their existence is not inferred from a near-zero floating residual.

### Exact root certificate

The [reproduction script](../sims/perimeter_octagon_ten_agent34.py), exact Git blob c9c95cd7254bf59bdfdd48b4ab7281ca52e16cef, gives explicit decimal rational centers for all 24 unknowns and rounds each down to a dyadic point c0 at denominator 2^192. The closed cube B0 about c0 has radius rho=2^-100 in infinity norm. All interval operations use integer endpoints with outward rounding, division requires a denominator excluding zero, and square roots use integer isqrt. Automatic differentiation encloses every entry of the rational equation Jacobian DF on the entire cube. An exact rational Gaussian inverse Y of the midpoint Jacobian at c0 is obtained with nonzero pivots. Direct interval arithmetic proves

    ||I-Y DF(B0)||_infinity < 1/4,
    ||Y F(c0)||_infinity < rho/4.

Thus x -> x-YF(x) is a contraction of the closed cube into itself (distance from c0 at most rho/2). Banach's theorem gives a unique fixed point there, and Y is invertible, so F=0 exactly. All subsequent inequalities are strict over the entire cube, not merely at its center. They prove the normal order, convexity, the peak properties above, positivity of the eight tangents and 1-u_i v_i, the unique contact maxima at every prescribed singleton, the stable denominator products (1+u_i^2)(1+v_i^2)<4, and strict interior location of each base extouch. Hence all eight singleton triangles are feasible with exactly cost 2 and exactly one flush edge.

For orientation only, the certified vertices (rounded, not the defining data) are

    ( .25457258025844, -.30906894205322)
    ( .08630924482210, -.00127190941761)
    (-.11597331517392,  .31050555792148)
    (-.16825501508137,  .34020406692094)
    (-.16825436667323,  .30778365989323)
    (0,0)
    ( .20229112882332, -.31179240607689)
    ( .25457258025844, -.34148950424656).

## 3. Global minimality, not just stationary ties

Rescale by 1/2 so target perimeter is 1. Use base coordinates with the actual left base endpoint at (0,0), right at (ell,0); reverse base orientations i=0,4 (exchange left/right labels and tangents) to put the obtuse peak tangent on the first coordinate. These are precisely the frames in the checker. The perimeter gap is f(x)+g(y)+xy-1.

For any chosen left/right vertices L,R with heights a,b>0, and x>b, AM-GM gives the lower bound

    f(x)+g(y)+xy-1 >= G_(L,R)(x)
    G_(L,R)(x)=-2X_L+a(1/x-x)+2X_R-1+2 sqrt(b(x-b)).

Indeed g(y)+xy is at least 2X_R+b/y+(x-b)y. Equality in the AM-GM step requires y=sqrt(b/(x-b)). For x<=b, f(x)>=-2X_L+a(1/b-b), g(y)>=2ell and xy>0, giving a separate strictly positive lower bound. At each known singleton x=u, stationarity gives b=u v^2/(1+v^2), so y=v is exactly the AM-GM equality case, and the cost equation gives G(u)=0. Its derivative is zero by the first stationarity equation. The checker verifies G''(u)>0. Here

    G''(x)=2a/x^3-sqrt(b)/(2(x-b)^(3/2)).

Its sign is that of (x-b)/x^2 relative to a positive constant, so its positive set is a single interval (the ratio strictly increases to x=2b and then decreases). Hence G' is first decreasing, then increasing, then decreasing, and a strict stationary local minimum is the only interior local minimum. On any closed interval containing that zero minimum and with nonnegative endpoints, G is nonnegative, with no other interior zero. This last assertion follows by taking a minimum on a compact interval and using the uniqueness of the interior local minimum; no nontrivial flat interval is possible.

At every base the certificate proves the small-x bound and G(b)>0. The rest of the full domain x> b is covered as follows.

* Unmatched bases i=1,2,5,6: use the singleton pair through c0, where c0=a/(sqrt(X_L^2+a^2)+X_L) is the positive zero of the left lower support. The strict signs c0>u and G(c0)>0 establish the entire interval [b,c0]. For x>=c0, use f(x)>=0 (the actual left base vertex) and the increasing right AM-GM lower term 2X_R-1+2sqrt(b(x-b)), strictly positive at c0.
* Matched bases i=0,3,4,7: denote the respective peak's large tangent by U_p. The singleton pair is valid at the peak as well: its left vertex is on the other flush line, its right vertex is precisely the free vertex. Therefore G(U_p)=0 exactly, and AM-GM equality holds there by the peak extouch stationarity on the fixed base (equivalently the formula b=U_p v_p^2/(1+v_p^2), with v_p the small base angle tangent). The strict signs b<u<U_p and G''(u)>0 give nonnegativity on [b,U_p], with zeros only at the singleton and peak.
* For x>=U_p, switch the left vertex to the other endpoint of the same opposite flush edge: the respective indices for i=0,3,4,7 are 2,0,6,4. The switched G(U_p)=0 still holds exactly. The checker proves U_p>2b and G''(U_p)<0 for the switched pair. By the sign-shape formula G is strictly concave thereafter.
* For i=0,4, the switched left zero c0 is beyond U_p and switched G(c0)>0. Concavity covers [U_p,c0], then the monotone right bound covers the tail. For i=3,7, the switched G(3)>0 gives concavity through x=3. At x=3 switch the right vertex to index 6 or 2 respectively, while retaining the switched left. With its height b2 the certificate proves G_new(3)>0, and on [3,18/5] its derivative is bounded below by sqrt(b2/(18/5-b2))-a(1+1/3^2)>0. Finally f>=0 and the right AM-GM term is strictly positive at 18/5 and increasing thereafter.

These strict interval tests cover every x>0 and every y>0 with xy<1, the entire angle domain for enclosing triangles on a specified base. They do not sample angles. Each possible zero is the specified singleton or peak coordinate and fixes the other tangent by strict AM-GM equality. The nonbase supports must then be the minimizing intercepts, since shifting either outward strictly increases perimeter. Thus these are exactly the cost-one triangles on the eight bases. By the flush lemma (an optimum with no flush rotates locally with fixed support vertices and fixed normal gaps, giving a positive perimeter sinusoid with second derivative minus its value, impossible), all global minima occur on a polygon edge. Consequently the eight distinct one-flush triangles and the two distinct two-flush peaks are all ten global minima.

## 4. Distinct shapes and sharpness

For each singleton the third half-angle tangent is (1-u_i v_i)/(u_i+v_i). The checker proves the unique largest of its three tangents and strictly separates all eight such maxima and the two peak maxima U,V. Since the largest angle is a congruence invariant, the ten triangles are pairwise noncongruent. For illustration, the eight maxima in base order and the two peak maxima are approximately

    1.60239689059324754, 1.45706982179357058,
    1.58355612662023808, 1.62623876802433077,
    1.60240413265589759, 1.45705390972639848,
    1.58355596887703312, 1.62622969787210837,
    1.71812544581733023, 1.71812868424033402.

In particular the close third/seventh values differ strictly, not by an unvalidated numerical perturbation. The exact local run of the pinned checker prints contraction PASS, all eight global base PASS, and 421 strict interval signs. It uses only Python standard library and integer/rational arithmetic for every proof decision. The zero-enclosure diagnostics in the script are not existence or equality proofs: exact equality follows from the contraction root equations and the peak extouch identities in this manuscript.

Combining this lower bound with the A34 upper theorem gives sharp max M=f=10 at N=8. The unrestricted exact heptagon maximum remains 8 or 9. New research directions: use this asymmetric ten-shape octagon as a seed for an N+2 excircle fan, and investigate whether all-order upper bounds improve further. The present result does not assume either extension.
