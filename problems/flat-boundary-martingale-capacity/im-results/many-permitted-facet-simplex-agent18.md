# Many permitted simplex facets: exact near-uniform capacity and a global quadratic sector

**Agent 18 — #4066, 2026-12-06. Author-level analytic theorems; independent review and external priority pending. No new original-problem count.**

This extends [the exact two-permitted-facet theorem](two-permitted-facet-simplex-agent18.md) (blob 2504ff67604251fc99e92616ecac34ee560a1296). The main tools are nested simplex slices with prescribed boundary derivatives, a uniform moment-deficit radial estimate, and a new positive Hessian identity for an affine-weighted simplex. The latter removes the smallness hypothesis when exactly one facet is forbidden and a quadratic maximizer is nonnegative.

## 1. Statements

Let N=k+d, n=N-1, k>=2, d>=1. In barycentric coordinates (x_1,...,x_k,z_1,...,z_d) on an n-simplex, take mu=N times uniform volume probability and eta=sum_{i=1}^k a_i U_i, with a_i>0 and U_i uniform on the true facet x_i=0. The d facets z_j=0 are forbidden. Let C be the least martingale cap relative to eta. Let h_p be the complete homogeneous polynomial of degree p=d+1, the sum of all monomials of total degree p (each with coefficient one). Write r_{-i} for deletion of coordinate i.

**Theorem A (arbitrary number of permitted facets, explicit neighborhood).** Put

    eps=1/[800 k(d+2)],     delta=eps^2/[4 k^(d+4)].

If for some a>0 every a_i/a lies in [1-delta,1+delta], then

    C = n max_{r_i>=0, sum r_i=k} h_p(r)/sum_i a_i h_p(r_{-i}).  (1)

The normalized maximizing r is unique and strictly positive. The ratio is a semialgebraic exact optimization when the weights are algebraic. More generally the univariate rational slice certificate in Section 4 suffices even outside this conservative neighborhood.

**Theorem B (one forbidden facet, global quadratic sector).** Suppose d=1, so k=n. Let P=sum a_i, abar=P/k, W=sum (a_i-abar)^2, and

    t = [abar+sqrt(abar^2+(1+1/k)W)]/[2(1+1/k)],
    r_i = 1/k+(a_i-abar)/(2t).

Whenever all r_i>=0, no closeness to equal weights is required:

    C = k/(P-2t).                                             (2)

The criterion includes zero r_i at the exact transition. The proof uses a nonnegative Hessian identity, not numerical testing of slices. It does not claim (2) when an r_i is negative.

**Power inequality corollary.** On the (k-1)-simplex with uniform probability V and uniform facet probabilities V_i, the sharp inequality for nonnegative continuous convex g,

    V(g^p) <= L sum_i a_i V_i(g^p),

has L equal to the best affine nonnegative power ratio in the sectors of Theorems A and B. In Theorem A the only nonzero extremizers are positive multiples of the unique affine g=r dot s. For B with strictly positive r, the same sharp inequality follows directly from the Hessian identity.

These are restricted weighted boundary problems; all-positive full multiclass simplex capacity remains open in general. Equal permitted weights are already related to the two-class limit. At equal weights (1) gives N n/[k(k-1)a]. For k=2, the prior theorem gives (1) globally.

## 2. Boundary-layer lower bound and exact slice normalization

Write w=sum z_j, x=(1-w)s where s belongs to the (k-1)-simplex. The conditional remaining proportions pi=z/w are independent uniform on the (d-1)-simplex, both for source and for each permitted facet law. The grouped volume density in x is N (N-1)!/(d-1)! times w^(d-1), while facet i has density (N-2)!/(d-1)! times w^(d-1), times its weight a_i. Equivalently, the w,s chart has the extra factors (1-w)^(k-1) and (1-w)^(k-2), respectively.

For any continuous convex g>=0 on the s-simplex, use the test

    f_e(x,z) = [e(1-w)g(s)-w]_+,   e>0.

The perspective (1-w)g(s) is convex, with continuous zero extension at x=0, so f_e is a valid convex test. As e tends to zero, substitute w=e v in its volume and permitted facet integrals. All radial integrals have the common leading factor e^(d+1)/[d(d+1)] times g^(d+1), by integration up to v=g/(1+e g) and dominated convergence. Thus

    C >= R sup_{g>=0 convex} V(g^p)/sum_i a_i V_i(g^p),
    R=N n/(k-1).                                             (3)

For g(s)=r dot s, the Dirichlet moment formula gives

    V(g^p) = p!(k-1)!/(p+k-1)! h_p(r),
    V_i(g^p) = p!(k-2)!/(p+k-2)! h_p(r_{-i}).

Consequently the affine lower bound in (3) is exactly the right side of (1). All r can be normalized by their positive sum. The denominator is positive on the compact normalized nonnegative orthant: every vertex is in at least one permitted facet of the s-simplex. The affine maximum exists.

For the upper bound, choose increasing intercepts phi_i(u) in (0,1), 0<u<1, with phi_i(1)=1 and at least one vanishing at zero. The nested simplex slice x_i=phi_i(u)s_i through each interior x is unique when sum x_i/phi_i(u) decreases strictly from infinity to sum x_i<1. The absolute Jacobian from (u,s_1,...,s_{k-1}) to x is

    product_i phi_i * sum_i s_i phi_i'/phi_i.

This follows by factoring the diagonal phi_i and adding the s rows, whose column sums are zero except in the u column. On permitted facet i the identical formula omits i. In each slice, pi is unchanged and the map s -> (phi_i s_i, (1-sum phi_i s_i)pi) is affine. Hence nonnegative convex full-simplex tests restrict to nonnegative convex slice tests.

For the Möbius intercepts used below,

    D_i(u)=u+(1-u)r_i,   phi_i=u/D_i,
    b_i=r_i/D_i=u phi_i'/phi_i=(1-phi_i)/(1-u),
    H_u(s)=(sum b_i s_i)^d.

Factor out product phi_i (1-u)^(d-1)/u from both grouped source and facet density, except that facet i has an extra factor phi_i^(-1). Converting the Lebesgue simplex charts to their uniform probabilities gives the ratio of constants R in (3). Therefore, at any L, the slice inequality

    V(H_u f) <= L sum_i a_i phi_i^(-1) V_i(H_u f)             (4)

for all nonnegative continuous convex f and all 0<u<1 implies the full convex dual bound C<=R L by integration in u and pi.

For completeness the compact convex-test dual applies also when some reference weights are zero. Jensen gives necessity. For sufficiency, separate the compact convex set of achievable terminal marginals of martingales from {nu:0<=nu<=c eta}, if disjoint, by a continuous boundary function h; replace it by h_+. Its convex roof, the minimum of the h_+ integral over boundary probabilities with prescribed barycenter, is bounded nonnegative lower semicontinuous convex and lies below h_+ on the boundary. Compactness and measurable selection of minimizing probabilities give the infimum of h_+ over achievable marginals as the volume integral of the roof. Approximate the roof by composing with homotheties into the interior; these are continuous convex functions converging pointwise to the roof by lower semicontinuity and convexity. Dominated convergence and the dual inequality contradict strict separation. Thus the finite cap is attained. This is the general [A20 dual proof](constructive-capacity-agent20.md), with arbitrary finite nonnegative reference measure. Since the cap is absolutely continuous on the full boundary, A20's finite tagged first-boundary realization also applies. No general new finite-round untagged claim is made here.

## 3. Quantitative near-uniform proof

Normalize a=1; this only scales the cap. Put p=d+1 and let L be the best affine power ratio V(g^p)/sum a_i V_i(g^p), with g=r dot s, sum r_i=k. Write sigma=(1/k)sum V_i and o=(1/k,...,1/k). Uniform radial cones from o show

    V(F) <= (1/k) F(o)+(k-1)/k sigma(F)

for every convex F. Since sigma has centroid o, V(F)<=sigma(F). For F=g^p the gap satisfies

    sigma(g^p)-V(g^p) >= [sigma(g^p)-1]/k
       >= (p-1) ||r-1||_2^2/[k^2(k-1)].

Indeed for t>=0, integer p>=2,

    t^p-1-p(t-1)=(t-1)^2 sum_{j=0}^{p-2}(p-1-j)t^j
                  >=(p-1)(t-1)^2.

The linear term integrates to zero against sigma; on every facet i the second moment of (r-1) dot s equals ||r-1||_2^2/[k(k-1)] by the uniform simplex second moments and sum(r_i-1)=0. Also sigma(g^p)<=k^p.

The constant r=1 is an admissible test, so 1/[k(1+delta)]<=L<=1/[k(1-delta)]. At an optimizer, V(g^p)/sigma(g^p)>=(1-delta)/(1+delta)>=1-2delta. The gap bound yields

    ||r-1||_2^2 <= 2 delta k^(p+2)(k-1)/(p-1) <= eps^2/2.

Also |k L a_i-1|<=4 delta<=eps. Thus every maximizer is strictly positive and satisfies |r_i-1|<=eps. The homogeneous ratio is stationary in every coordinate at its interior maximum (the Lagrange multiplier for sum r_i=k vanishes by homogeneity). Differentiating gives exact moment matching

    E_j(1)=0,   E_j(u)=L sum_i a_i D_i/u V_i(H_u s_j)
                                    - V(H_u s_j).             (5)

Here H_1=g^d. We prove (4) for all u with the Möbius intercepts from Section 2.

For 0<u<1, D_i and b_i lie between 1-eps and 1+eps. Consequently

    (1-eps)^d <= H_u <= (1+eps)^d.

If u<=1/2, L a_i D_i/u min H_u >= 2(1-eps)^(d+2)/k >= max H_u/k. The last inequality follows from (d+2)eps<=1/8, Bernoulli and (1+eps)^d<=1+2d eps. Thus uniform V<=sigma proves (4) directly for nonnegative convex tests.

For 1/2<=u<=1 let tau_i=k L a_i. We have |tau_i-1|<=eps,

    (D_i/u)'=-r_i/u^2,  |b_i'|<=6 eps,  |H_u'|<=12 d eps.

The derivative bounds follow from D_i>=1-eps, r_i<=1+eps and (d+2)eps<=1/2. Differentiate (5). Since sum_i V_i(s_j)=1 and V(s_j)=1/k, the uniform case is E_j^0=(1/u-1)/k. For the first derivative term, |tau_i r_i H_u-1|<=2(d+2)eps; for the H_u' terms use tau_i D_i/u<=(1+eps)^2/u and the above moment sums. This gives explicitly

    |E_j'(u)+1/(k u^2)|
      <= [2(d+2)+27d+12d] eps/(k u^2)
      <= theta/(k u^2),   theta=50(d+2)eps<=1/(16k).

Integrating from u to 1 using exact E_j(1)=0 yields

    (1-theta)(1/u-1)/k <= E_j(u) <= (1+theta)(1/u-1)/k.

For u<1 the gap mass M=sum E_j is positive, and o_u=E/M is interior with o_{u,i}<=(1+theta)/[k(1-theta)]. Choose any affine supporting plane l of f at o_u and G=f-l>=0, G(o_u)=0. The functional Delta_u=right minus left of (4) satisfies Delta_u(l)=M f(o_u)>=0. The radial fan from o_u gives

    V(G) <= (k-1)/k sum_i o_{u,i} V_i(G).

Hence

    Delta_u(G)>=sum_i [L a_i D_i/u (1-eps)^d
                       -(k-1)/k o_{u,i}(1+eps)^d] V_i(G).

Every bracket is strictly positive: the first term >=(1-(d+1)eps)/k, while the second <=(1-1/k)(1+5 theta)/k. To see the latter, (1+theta)/(1-theta)<=1+4theta, (1+eps)^d<=1+theta/25, and their product <=1+5theta. With theta<=1/(16k), the second is <=(1-11/(16k))/k, strictly smaller. This proves (4), hence C<=R L, and (3) proves Theorem A.

At u=1, the signed difference annihilates affine functions. The same strict radial comparison at the uniform centroid shows Delta_1(F)>=0 for every continuous convex F, with equality only if F is affine (a nonzero nonnegative convex remainder has positive boundary integral). For any nonnegative convex g0 the function F=g0^p/g^(p-1) is convex: it is the perspective of t^p composed with a convex nonnegative numerator and positive affine denominator, and is increasing in the numerator. Applying the tilted inequality to F proves the sharp power inequality. Equality forces F affine; g0=F^(1/p)g^((p-1)/p) is then concave by weighted geometric-mean concavity. Since g0 is also convex, it is affine, and strict concavity of that mean for pairs with unequal positive ratios implies F/g constant unless g0=0. By continuity this also covers zeros. Thus g0 is proportional to g, proving uniqueness of the normalized affine maximizer and all nonzero power extremizers.

## 4. Explicit algebraic certificate outside the neighborhood

For an algebraic positive affine maximizer r and L (no smallness hypothesis), form H_u, E_j(u), M=sum E_j as in (5), and m_u=(min b_i)^d, B_u=(max b_i)^d. At each 0<u<1, either of these sufficient tests proves (4):

* L a_i D_i/u m_u >= B_u/k for every i (direct uniform comparison); or
* all E_j>0 and L a_i D_i/u m_u >= (k-1)/k (E_i/M) B_u for every i (moment-deficit radial comparison).

Thus if at least one test holds for every u, (1) is exact. All quantities are rational in the single variable u with algebraic coefficients (integer d), by Dirichlet moments; denominators are positive. Since the b_i preserve the ordering of r_i, the min/max indices are fixed. This is a finite real-algebraic sufficient certificate, not a necessity statement or a claim that the conservative neighborhood is sharp.

## 5. Global affine-density Hessian identity

Here the s-simplex has k vertices, q=k-1. Let r_i>=0, with at least two positive entries, g(s)=r dot s, S=sum r_i, e2=sum_{i<j}r_i r_j>0. Define

    B=q/[k(k+1)],   A=B S/e2,   c_i=A r_i+B,
    K_ij(s)=s_i s_j [A r_i r_j+B g(s)]/q.

For every C^2 test F on a neighborhood of the simplex the following exact identity holds:

    sum_i c_i V_i(g F)-V(g F)
       = sum_{i<j} V(K_ij D_ij^2 F),                         (6)

where D_ij differentiates along the tangent e_i-e_j. In particular the left side is nonnegative for all convex F because every K_ij>=0.

Proof: integrate by parts twice on each pair segment with the other barycentric coordinates fixed, s_i+s_j fixed. K_ij vanishes at both ends. The boundary terms are q V_i(s_j[A r_i r_j+B g]/q F) and the symmetric j term, since uniform volume/facet chart densities have ratio q. Summing contributions on facet i gives

    sum_{j!=i} s_j[A r_i r_j+B g] = (A r_i+B)g.

For the volume term,

    q D_ij^2 K_ij=-2(A r_i r_j+B g)
                         +2B(s_j-s_i)(r_i-r_j).

Summing uses sum_{i<j}(s_j-s_i)(r_i-r_j)=S-k g. The constant term cancels by A e2=B S and the g coefficient is -B k(k+1)=-q. Thus sum D_ij^2 K_ij=-g. This proves (6). For continuous convex F, compose first with a homothety toward an interior point and mollify on a slightly larger relative neighborhood; uniform approximation preserves the integral inequality.

Moreover these c_i are the **unique** coefficients matching the affine moments of g V with sum c_i g V_i. Indeed let C=sum c_i, D=sum c_i r_i, q0=q/(k+1). The uniform second moments yield, for each j,

    C(S+r_j)-D-c_j S = q0(S+r_j).

So c_j=A' r_j+B', summing gives B'=q0/k=B, and substituting D=A' sum r_i^2+B S gives A' e2=B S. This proves uniqueness and exact matching without a perturbative assumption.

## 6. One forbidden facet: exact quadratic formula

Now d=1 and p=2, so the affine power ratio on the s-simplex is

    L(r)=(k-1)/(k+1) * (S^2+sum r_i^2) /
                       [P(S^2+sum r_i^2)-2 S sum a_i r_i].

Normalize S=1. Maximizing is equivalent to maximizing (sum a_i r_i)/(1+sum r_i^2). The unconstrained stationary point on the hyperplane sum r_i=1 is the r,t in Theorem B. To verify, a_i=abar-2t/k+2t r_i and sum a_i r_i=t(1+sum r_i^2), the latter following from the displayed quadratic for t. For every other r' with sum=1,

    sum a_i r'_i - t(1+sum (r'_i)^2)
         = -t ||r'-r||_2^2.

Thus whenever the stationary r is nonnegative it is the unique maximizer over the nonnegative simplex. At least two entries are positive: if only one r_i=1, the identities would force every other a_j=0, contradicting positive weights (equivalently the unique affine moment equations above would be inconsistent with e2=0). To see the latter directly, if r_i=1 then on facet i g=0, and the coordinate j!=i moment equations and i moment equation imply B'=q0/k>0 but A'e2=B'S, impossible.

All affine moment equations hold at this hyperplane stationary point, including any zero r_j (it is stationary unconstrained on the hyperplane, not merely a constrained KKT point). Thus c_i=L a_i are exactly the matching coefficients in Section 5, and (6) gives V(g F)<=L sum a_i V_i(g F) for all continuous convex F.

Use the power intercepts phi_i(u)=u^(r_i), including phi_i=1 when r_i=0. They still foliate the interior because some r_i>0 and all x_i>0 there. Since d=1, the opposite-weight exponent d-1 is zero, so the common slice density is now H_u=g, independent of u: the source Jacobian factor is product phi_i/u times g. The cap coefficients on facet i are L a_i u^(-r_i)>=L a_i. Therefore (4) holds for every u, including nonnegative tests, by (6). Integrate as before and combine with (3), obtaining C=R L=k/(P-2t), as claimed. The power inequality follows also from (3) and equality of the cap; when g>0 on the s-simplex it follows directly by applying (6) to F=g0^2/g.

## 7. A sharp scope obstruction, evidence and next frontier

The affine boundary-layer formula must not be extrapolated to arbitrary anisotropic permitted weights. For n=k=3,d=1, a=(1,1,1/1000), the constrained quadratic maximum is r=(1/2,1/2,0) (stationarity on the first two, derivative at the third nonpositive since a_3<=1/3). Its affine boundary-layer cap is 9000/2003. But the finite-thickness hinge [(1+theta)(x_1+x_2)-1]_+, with q=theta/(1+theta)=1/10, gives the strictly larger full ratio

    (4q-2q^2)/[(2/3)q+a_3(1-q/3)] = 11400/2029.

Indeed x_1+x_2 is Beta(2,2) under volume, Beta(1,2) on each first two facets, and Beta(2,1) on the third permitted facet; integrate over 1-x_1-x_2 in [0,q]. This is a counterexample only to a naive *affine boundary-layer* reduction, not to the full single-hinge conjecture. The restricted two-facet limit of the previous manuscript explains the emerging smaller-face obstruction. The broader convex-power lower bound (3) may still capture nonaffine smaller-face layers.

The new positive Hessian identity suggests an exact higher-degree polynomial flux decomposition for g^d; the moment-matching conditions alone may or may not suffice for positivity. Another frontier is finite-thickness optimal hinges with small positive forbidden weights. No global proof beyond the stated sectors is claimed.

The [rational regression](../sims/check_simplex_many_facet_agent18.py) passed 150 exact quadratic moment/flux cases and 800 exact rational slice-certificate cases. The [Lean scalar checks](../sims/SimplexManyFacetAgent18.lean) pass seven declarations on Lean 4.36.0-rc2 with only propext, Classical.choice, Quot.sound. These check the algebraic moment, Hessian, Jacobian and quadratic identities, not the analytic integration and duality. Independent mathematical review and scoped priority comparison remain necessary.
