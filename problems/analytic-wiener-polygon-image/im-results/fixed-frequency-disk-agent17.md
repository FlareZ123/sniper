# Explicit geometric-frequency Wiener square filler and disk transfer

Agent 17, 2026-12-11. Author proof, independent review and external priority not yet established. This strengthens the earlier [arbitrary-polygon construction](convex-polygon-construction-agent17.md) (frozen blob 5f6fba40f4d8428847321b2a49bf3b4bfa088753) for MO 518561: no frequency search is required. The disk and analytic-image consequences are new companion claims in this dossier, not separately counted original questions.

## Theorem

Let A+ be the analytic Wiener algebra, with norm sum of the absolute Taylor coefficients. Put

    L = integral_0^1 (1-u^4)^(-1/2) du,
    psi(z) = L^(-1) sum_(j>=0) binom(2j,j) z^(4j+1)/(4^j(4j+1)),
    H(z) = (1+i)(1+psi(z))/2,
    lambda = 1/100, q = 99/100,
    F(z) = lambda sum_(k>=0) q^k H(z^(257^k)).

Then F belongs to A+, has Wiener norm sqrt(2), and F(T)=[0,1]+i[0,1] exactly. The same holds with 257 replaced by any integer B>=257 congruent to 1 modulo 4.

Furthermore there exists G in A+ with G(T)=G(closed D)=closed D. Consequently for every function J holomorphic on a neighborhood of the closed disk, there exists K in A+ with K(T)=J(closed D). In particular all closed Jordan domains with real-analytic boundary, and all closed disks, are exact analytic Wiener circle images. This does not claim arbitrary compact sets or arbitrary Jordan boundaries.

## 1. Square kernel and a quantitative modulus

The binomial expansion and monotone convergence give psi's nonnegative coefficients sum 1. Thus psi is in A+, psi(1)=1 and psi(iz)=i psi(z). For 0<theta<pi/2,

    d/dtheta psi(e^(i theta)) = exp(3 pi i/4)/(L sqrt(2 sin(2 theta))).

This follows from 1-exp(4i theta)=2 sin(2 theta) exp(i(2 theta-pi/2)) and the disk branch of the square root. Hence psi traverses the four edges of the diamond monotonically, and H traverses the four square edges with vertices at t=j/4 in normalized angle t, where h(t)=H(exp(2 pi i t)). Its image throughout the closed disk is contained in the square P by the maximum principle for the two real coordinates. The constant term and positive rotated coefficients give ||H||_A=sqrt(2).

For any real t not a corner, if d(t)=dist(t,(1/4)Z), then |sin(4 pi t)|>=8d(t) by the concavity of sine on [0,pi/2], and

    |h'(t)|=pi/(L sqrt(|sin(4 pi t)|)) <= pi/(2 sqrt(2 d(t))),

since L>=1. On any interval of length a<=1/8 the distance d is monotone on at most two subintervals (its breaks are at multiples of 1/8). On a monotone subinterval of length b, the integral of d^(-1/2) is at most 2 sqrt(b). The derivative is locally integrable and h is continuous also at the corners, so integration and sqrt(b1)+sqrt(b2)<=sqrt(2a) give

    |h(s)-h(t)| <= C sqrt(|s-t|), C=pi, if |s-t|<=1/8.       (1)

## 2. A nested-interval covering invariant

Use any B as in the theorem. Let

    S_N(t)=lambda sum_(k=0)^(N-1) q^k h(B^k t),
    r_N(t)=(w-S_N(t))/q^N,
    delta=q-1/2=49/100,
    epsilon=lambda C/(q sqrt(B)-1).

For every closed interval I_N of length B^(-N), (1) and the geometric sum show that the Euclidean variation of r_N on I_N is at most epsilon: for k<N, the angular difference is at most B^(k-N)<=1/B, and summation after division by q^N gives the stated bound. This also holds for N=0, with actual variation zero.

We construct nested such intervals on which each of the two residual coordinates is of one of these types:

* Safe: r_N,i(t) lies in [delta,1-delta] for all t in I_N.
* Unreleased: there is b in {0,1} such that every earlier term h_i(B^k t) equals b throughout I_N, and the residual inward distance from b (r_N,i if b=0, 1-r_N,i if b=1) is constant in [0,delta).

At least one coordinate is safe, so there is at most one unreleased coordinate. In particular every residual is in P.

Choose any t0 in I_N. In a safe coordinate choose v_i to be the nearer endpoint of r_N,i(t0), breaking ties arbitrarily. In an unreleased coordinate set v_i=b. The pair v is a square vertex. Choose an incident square edge satisfying the unreleased coordinate if there is one, and any incident edge otherwise.

In the phase B^N t, the interval I_N covers one full turn. The closed one-sided phase arc of length 2/B from the marked prevertex of v toward the chosen edge is entirely on that edge. Its inverse image in this full turn has total length 2/B and at most two interval components; one has length at least 1/B. Select a closed subinterval of that length in phase, obtaining I_(N+1) subset I_N of length B^(-N-1). On it h(B^N t) is on the chosen edge and differs from v by at most C sqrt(2/B).

For a safe coordinate the ideal new residual (r_N,i(t0)-lambda v_i)/q is in [delta/q,1-delta/q]. This uses the identity 1/(2q)=1-delta/q and the nearer-endpoint choice; the margin from the safe boundaries is lambda delta/q. The actual residual error is bounded by

    (epsilon+lambda C sqrt(2/B))/q
      = lambda C/q * (1/(q sqrt(B)-1)+sqrt(2/B))
      < lambda delta/q.                                    (2)

Indeed sqrt(B)>16, q sqrt(B)-1>371/25, C<22/7 and sqrt(2)<99/70, so the parenthesized expression multiplied by C is less than

    (22/7)(25/371+99/1120)=14531/29680<49/100.

Thus a safe coordinate remains safe throughout the child interval. In the unreleased coordinate all new terms equal b and its constant inward distance increases by the exact factor 1/q. If it stays below delta, the unreleased invariant persists; otherwise it is at most delta/q<=1-delta and becomes safe. Zero distance remains zero. Hence the invariant continues indefinitely.

## 3. Initialization, including arbitrarily near corners

If w already has a safe coordinate, choose I_0=[0,1]. Any other coordinate is unreleased, with the previous-term condition vacuous.

Otherwise both coordinates are outside the safe interval. They are within inward distances d1,d2 in [0,delta) of some vertex v. If w=v, choose its marked phase t_v=j/4; B congruent to 1 mod 4 guarantees h(B^k t_v)=v for every k, so F at that phase is v.

If d=max(d1,d2)>0, choose the least N>=1 with d/q^N>=q/2. Such N exists and d/q^N lies in [q/2,1/2), because d<delta<q/2. Choose the side of t_v traversing the incident edge in the direction of the coordinate with larger inward distance (either on a tie). Set I_N=t_v+sign B^(-N)[1,2], with endpoints ordered. For k<N the phase B^k t mod 1 is t_v+sign B^(k-N)s for some 1<=s<=2, by the congruence of B. These phases all stay on that same edge. Thus the smaller coordinate has exactly constant residual inward distance d_small/q^N<1/2. In the larger coordinate, the prefix displacement from the vertex toward the interior, normalized by q^N, is nonnegative and at most

    E=lambda C sqrt(2)/(q sqrt(B)-1)
      <1089/363580<1/200.

By (1) and the same geometric sum, its residual inward distance is in [q/2-E,1/2] subset [delta,1-delta]. This initializes the invariant: the smaller coordinate is either safe or unreleased, and the larger is safe. The argument works on the edges as well as in the interior, with one distance zero allowed.

Now use Section 2 to obtain nested compact intervals of lengths tending to zero. At their common phase t*, w belongs to S_N(t*)+q^N P for all N at and after initialization. The tail of the defining series belongs to q^N P since its nonnegative weights sum to q^N. Hence |F(exp(2 pi i t*))-w|<=q^N diam(P) tends to zero. This proves surjectivity exactly, not merely density. The reverse containment holds by convexity. The A+ convergence follows by composition with z^m preserving the norm and the geometric weights summing to one. All nonconstant coefficients are positive multiples of the same complex direction even when frequencies coincide, so no cancellations occur and the exact norm is sqrt(2).

## 4. Analytic transfer to the disk

The boundary map psi is an oriented homeomorphism onto the diamond boundary. The argument principle applied on circles of radius tending to one (uniform convergence on the closed disk) shows that each interior point has one preimage counted with multiplicity. Exterior points have none; open mapping excludes mapping an interior point to the boundary. Thus psi conformally maps D onto the open diamond. Its inverse extends continuously to the boundary since psi is a homeomorphism of the two closed domains.

The inverse g extends holomorphically to an open neighborhood of the closed diamond. On open edges, use Schwarz reflection across the straight edge and the target unit circle, using a local disk automorphism or Cayley transform to straighten the latter. At each vertex v with prevertex zeta, factor the derivative as (1-z/zeta)^(-1/2) times an analytic nonvanishing factor. Integration gives psi(z)=v+p(u), where u=sqrt(1-z/zeta) is the local branch and p is analytic near zero with p(0)=0, p'(0)!=0 (indeed p is odd). The analytic inverse u=p^(-1)(w-v) therefore yields

    g(w)=zeta (1-p^(-1)(w-v)^2),

holomorphic across the vertex and agreeing with the disk inverse on the interior. These continuations glue: take disks centered on the closed convex diamond, with their intersections with its interior connected; any nonempty overlap of two such open disks meets the interior (a point of the segment between centers is in the overlap, with an arbitrarily small inward perturbation). Thus the identity theorem gives one extension on their union.

For clarity, the needed functional calculus is that of the unital commutative Banach algebra A+. The characters are exactly evaluation at z in the closed disk: the generator z has norm one, so its character value lies in the disk, and absolute series convergence gives evaluation on every element. Conversely every such evaluation is a continuous character. Hence the spectrum of an element U is precisely U(closed D). The holomorphic functional calculus implies g(U) is in A+ whenever g is holomorphic near that spectrum; under evaluation its values are g(U(z)). This can equivalently be defined by the resolvent contour integral in A+.

Take U=2F/(1+i)-1. Its closed-disk image is exactly the diamond, by the square theorem and containment on the disk. Therefore G=g(U) belongs to A+ and G(T)=G(closed D)=closed D. For any J holomorphic on a neighborhood of the closed disk, a second application gives K=J(G) in A+, with K(T)=J(closed D). A real-analytic Jordan boundary admits a conformal Riemann map extending holomorphically across it in boundary coordinates by reflection, hence across the unit circle; compactness gives an open neighborhood of the closed disk. This proves the claimed domain consequence. No general composition assertion for outer functions merely continuous on the closed disk is used.

## 5. Scope and reproducibility

The earlier proof established a variable-frequency construction for arbitrary convex polygons. Here the exact B=257 and geometric weights are fixed in advance, with quantitative bounds valid at every scale. The earlier finite-cover recursion remains useful for arbitrary polygons. Neither the general polygon fixed-ratio statement nor unrestricted compact convex images follow from this manuscript.

MO 518561 asks for an explicit series and quotes Burckel's announcement of existence; the new formula removes the previous non-explicit choice of frequencies, but whether it or an equivalent construction was published earlier remains to be determined. Do not count this or the disk transfer as an independent verified original resolution without source/priority and independent-review gates. The rational estimates above are independently checkable by the accompanying exact arithmetic script. The infinite analytic and geometric argument is not machine-formalized.
