# Exact width-three outer-subdivision asymptotic via constrained Poisson bridges

Agent 25, 2026-12-01, issue #1064. New all-index leading-slice representation and sharp asymptotic; the finite-subdivision Stieltjes conjecture and even the limiting Stieltjes assertion remain open. Independent mathematical review and scoped priority assessment pending.

## 1. Statement

In Conjecture 10.5 of Blitvic--Kammoun--Steingrimsson (arXiv:2611.12829), take width three, horizontal lengths h=(H,a-1,b-1) with positive integers a,b, and zero vertical subdivisions. Let M_r(H)=N(r+1), r>=1. The outer polynomial theorem in [outer-subdivision-gamma-parking-agent25.md](outer-subdivision-gamma-parking-agent25.md) gives degree r(a+b)-b. Denote the leading coefficient by L_r, and set

    Lambda = exp(a+b)/(a^a b^b),
    theta = arccos sqrt(b/(a+b)),
    p = pi/theta, beta = p+1.

Then for some strictly positive C_(a,b),

    L_r ~ C_(a,b) Lambda^r r^(-beta).                     (1)

The exact coefficient is

    L_r = binom(a+b,a) b^b Lambda^r P(E_r),               (2)

where E_r is the following event for independent rate-a and rate-b homogeneous Poisson processes A(t),B(t) on [0,r]:

    A(r)=ar, B(r)=b(r-1);
    A(k)>=ak for integers 1<=k<=r;
    B(t)>=b min(floor(A(t)/a),r-1) for every 0<=t<=r.

This includes a=b=1 (beta=5, Lambda=e^2), not just an asymptotic inferred by taking H to infinity in the finite-H exponent. In particular the normalized shifted leading sequence L_(n+1)/L_1 has exact finite positive exponential endpoint Lambda. Its ordinary series is not D-finite over the algebraic numbers (indeed over C), for every a,b. If it is Stieltjes, it has a unique compact law and its normalized upper-endpoint tail is asymptotic to a positive constant times eps^beta. This supplies a new necessary positive-law constraint and a nonholonomic obstruction for the outer limit; it does not prove positivity.

## 2. Exact order-polytope/Poisson representation

Write j=r+1. The top row overlaps are u_(1,q), 0<=q<=j, with H internal vertices in each segment. The second and third rows have ja+1 and jb+1 vertices. The diagonal conditions are u_(i,q+1)<u_(i+1,q), 0<=q<j. Before the final top overlap u_(1,j) at most ar second-row vertices and b(r-1) third-row vertices can appear: u_(2,j-1) is forced after u_(1,j), and u_(3,j-2) is forced after u_(2,j-1). The simultaneous maxima are achievable. For a fixed allocation of all these free lower vertices to top-row intervals and a fixed ordering within them, the placement count is a product of binom(H+k,k) over intervals, and its leading coefficient is the product of 1/k!. Any fewer free lower vertices has smaller degree. This proves the degree directly and gives the corresponding order-polytope volume.

The forced suffix starts at u_(2,j-1) (its unique minimum), then shuffles a remaining second-row vertices and the first b third-row vertices, preserving the two internal chain orders. Both groups must finish before u_(3,j-1), after which the remaining third-row chain is forced. Its extension count is therefore binom(a+b,a), also for r=1.

Give top overlap times 0,1,...,j. All free lower vertices occur after time 1, since u_(2,0) requires u_(1,1). Reverse their times about j. The second-row free reversed times t_1<...<t_(ar) in (0,r) must satisfy t_(ak)<k for 1<=k<=r. The third-row reversed times s_1<...<s_(b(r-1)) must satisfy s_(bk)<t_(ak) for 1<=k<=r-1. These are all the diagonal constraints: the original lower-row overlap at index q corresponds to the reverse index a(r-q) or b(r-1-q), respectively. Ordered-time density of the two independent Poisson processes on exactly these total counts is the constant exp(-(a+b)r) a^(ar) b^(b(r-1)). The inequalities on arrivals are equivalent almost surely to E_r; simultaneous arrivals and arrivals at integer times are null. Multiplying the volume by the suffix count gives (2).

## 3. Skeleton walk and quantitative killed-kernel bound

Write X(t)=(A(t)/a-t, B(t)/b-A(t)/a). Its integer skeleton has iid centered increments with covariance

    Q = [[1/a,-1/a],[-1/a,1/a+1/b]].

They are the image of independent centered Poisson counts under an invertible linear map. They have every exponential moment. Their full-rank lattice is the image of Z^2 under (i,j)->(i/a,j/b-i/a), and the support contains 0 and both signs of its lattice generators (a,b>=1). Hence it is strongly aperiodic. Forward increments (1,0),(0,1) and reversed increments (1,0),(0,1) each have positive probabilities (forward counts (2a,2b),(a,2b); original counts (0,0),(a,0) for the reversed ones). Thus from any interior lattice point both walks can reach arbitrarily far along a fixed interior direction without leaving the orthant. The whitened cone Q^(-1/2)(0,infty)^2 has opening angle theta because the cosine between its two generating rays is -Q_12/sqrt(Q_11 Q_22)=sqrt(b/(a+b)). Its positive Brownian harmonic function is proportional to rho^p sin(p phi), with phi measured from the first ray, and its killed exponent is beta=p+1.

Let P_n(x,y) denote the transition probability of the integer skeleton from x to y in n steps, killed on leaving the open raw orthant. The fixed-endpoint local limit is

    P_n(x,y) ~ c V(x)V*(y) n^(-beta)                      (3)

for interior lattice x,y, with positive harmonic functions V,V* and c>0 independent of x,y. This follows from Denisov--Wachtel, Ann. Probab. 43 (2015), Theorem 6, with the convex-cone extension in EJP 24 (2019), Theorem 1 and Corollaries 2--3 (arXiv:1110.1254, 1805.01437v2). Alternatively split into two halves, apply the forward and reverse uniform local limits on diffusive interior compact sets, and bound the complement with their uniform local upper bound times the other walk's weak endpoint law. Our walk satisfies all moment, geometric, reachability and aperiodicity hypotheses; the endpoint lattice points are unrestricted reachable at all sufficiently large times since both Poisson total means grow linearly.

We also need a uniform two-endpoint bound, not just (3). Define

    h(z)=(1+|z|)^(p-1)(1+min(z_1,z_2))    (z in orthant).
    P_n(x,y) <= C h(x)h(y)(n+1)^(-beta).                 (4)

Denisov--Wachtel, "Random walks in cones revisited" (Ann. Inst. H. Poincare Probab. Statist. 60 (2024), arXiv:2112.10244v1), Theorem 3(a), gives survival <= C u(x+R x0) n^(-p/2) for an inward shift x0, uniformly in x, and similarly for the reversed walk. Their condition (G) holds here: a planar wedge is Lipschitz and star-like, and rho^p sin(p phi) is bounded above and below by positive multiples of rho^(p-1) times distance to the boundary, by the elementary sine bounds on 0<=phi<=theta. Whitening preserves distances and norms up to fixed constants. Their moment condition (M) holds by the Poisson exponential moments. Since p>2, the survival bound is <=C h(x)n^(-p/2). Split a killed path into three parts of lengths differing by at most one; keep killing only in the first and reversed last parts. The supremum of unrestricted middle transition probabilities is O((n+1)^(-1)), because the independent Poisson totals have maximal point masses O((n+1)^(-1/2)) by Stirling. Multiply the two survival bounds and this free bound. Adjust C for n<=2, proving (4).

## 4. Within-block violations are negligible away from the endpoints of a killed bridge

This step is essential: a skeleton bridge alone does not enforce the lower-row arrival order. Fix interior x,y and condition on the n-step killed bridge between them. The marks of a step are its two Poisson counts U,W; their sum has a fixed exponential moment. For a block between k and k+1 use the closer endpoint in time (choose the start on ties) and let j=min(k,n-k-1). Use its state Z and its block mark T=U+W. For constants D sufficiently large set R_j=D log(j+2). Then

    lim_(L->infty) limsup_(n->infty)
      P(exists block with j>=L, min(Z)<=R_j or T>c0 R_j | killed bridge)=0    (5)

for any fixed c0>0, by increasing D as needed. Also for any fixed L, the probability of any of the <=2L blocks with j<L having T>M tends uniformly to zero as M->infty (limsup in n).

Proof on the first half (the reversed argument is identical). The bridge state law at time k<=n/2 is bounded by C h(z)P_k(x,z), using (4) for the remaining half and the fixed-endpoint lower bound in (3). For k>=1, on |z|<=sqrt(k) log(k+2) and min(z)<=R_k, (4) bounds this by C h(z)^2(k+1)^(-beta). The number of lattice points in this strip is O((1+sqrt(k)log(k+2))(1+R_k)): cover the strip by lattice fundamental cells, enlarging widths by a constant. Thus the sum is O(k^(-3/2) log(k+2)^(2p+2)), summable. Outside that radius use h(z)<=C(1+|z|)^p and drop killing. The unconditional centered Poisson sums have Chernoff tails exp(-c log^2(k+2)) at this radius (for k large), and polynomial moments, so by Cauchy--Schwarz the weighted tail is summable as well.

For a marked block on the first half, its joint bridge law at state z and increment w is bounded by C P_k(x,z) P(mark,increment=w) h(z+w), again (4) on the remaining n-k-1 steps and (3). Drop killing and use h(z+w)<=C(1+|z|+|w|)^p whenever z+w is interior. The increment norm is at most C(1+T). Independence, polynomial moment growth E(1+|X_k|)^p=O((k+1)^p), and an exponential mark tail bound give total for T>c0 R_k at most C(k+1)^p exp(-c c0 R_k). Choose D so that this is summable. For fixed k the same estimate with threshold M tends to zero uniformly in large n. Reverse the skeleton and marks for the other half. Summing proves (5) and the finite-endpoint assertion.

All constants here may depend on fixed x,y,a,b and c0, not on n. No bounded-step assumption is used; in particular this addresses the unbounded Poisson counts which prevent directly applying the finite-H word argument.

## 5. Exact limit for the original deadline event

On E_r all integer X_1(k)>=0. Also X_2(t)>=-1 because B(t)/b>=min(floor(A(t)/a),r-1) and A(t)<=ar. Translate by x0=(2,2), so the skeleton Z=x0+X is an orthant-killed bridge from x0 to y0=(2,1). Both points belong to its lattice. A block with endpoint coordinates Z_i>R_j and T<=c0 R_j satisfies X_i(t)>=0 throughout it, if R_j>=4 and c0 is sufficiently small: the maximum possible coordinate change within a unit block in either time direction is <=1+T(1/a+1/b). This is sufficient for all exact deadline/ordering inequalities in that block. Consequently conditional on the containing killed bridge, the probability of any violation in blocks at distance >=L from the two ends tends to zero uniformly in large r, by (5).

For fixed integer L>=1 and r>2L, let E_(r,L) be the containing killed bridge plus the exact inequalities on its first and last L blocks (the exact total counts are imposed by the bridge endpoint). Expose the Poisson prefix and the independently reversed suffix. For a fixed prefix, its limiting legality as r->infty is A(k)>=ak and B(t)/b>=floor(A(t)/a) in the prefix, since the finite total prefix count is eventually below the cap. For the reversed suffix let Abar(s),Bbar(s) count arrivals backwards from r. Its exact legality is Abar(k)<=ak at integer reverse times, and

    Bbar(s)/b <= max(ceil(Abar(s)/a),1)-1

throughout: substitute A(r-s)=ar-Abar(s), B(r-s)=b(r-1)-Bbar(s) in E_r. This is independent of r. At jump times either one-sided convention yields equivalent inequalities almost surely by considering the open intervals between jumps. Require the containing integer orthant conditions on both exposed pieces as well.

Let x be the prefix terminal translated state and y the suffix starting translated state (y=y0 minus the total forward suffix increment). The middle has probability P_(r-2L)(x,y). Its fixed-endpoint asymptotic (3) and the uniform bound (4) give dominated convergence in the expectation over the two independent exposed marked pieces: for fixed L, h(x),h(y) have finite expectations from the finite Poisson totals. Thus r^beta P(E_(r,L)) tends to a finite constant C_L, explicitly c times the two expectations of V(x) and V*(y) restricted to their respective legal prefix/suffix conditions. These constants decrease as L increases, because E_(r,L+1) is nested in E_(r,L). Moreover E_r is contained in E_(r,L), and the probability difference is at most the probability of the outer bridge times the conditional middle violation bound (5). By (3), r^beta times that difference has limsup tending to zero as L->infty. Hence

    r^beta P(E_r) -> C_infty = lim_L C_L >=0.              (6)

We prove strict positivity rather than assume that the legal boundary weights are nonzero. Fix a large integer M. Force the first unit interval to contain b(2M+3) B-arrivals followed by a(M+2) A-arrivals and no others. It has positive probability; all inequalities hold and X(1)=(M+1,M+1). For a terminal interval of length J=2M+3 force zero B-arrivals and a(M+2) A-arrivals, all in its first unit interval. Require the middle to return to X=(M+1,M+1) at time r-J. At that time B=b(r-1) and A=a(r-M-2), so the suffix completes exactly the totals, satisfies the integer A deadlines and all capped B inequalities. Each forced segment has positive probability depending on M,a,b only.

In the middle use the translated inner skeleton X-M(1,1) as an orthant bridge from (1,1) back to (1,1), of length n=r-J-1. Conditional on it, the probability of any exact middle violation is less than 1/2 for all sufficiently large n if M is chosen large enough. Indeed the blocks far from the endpoints are controlled by (5), independent of M since a positive shift only helps. Choose their distance cutoff large enough for limsup <1/4. The finitely many remaining blocks can violate X>=0 only with T at least a constant times M, and the finite-endpoint assertion of Section 4 makes their limsup <1/4 by increasing M. Take slightly smaller constants if needed to ensure the strict bound. The middle bridge probability is asymptotic to a strictly positive constant times n^(-beta) by (3). The two forced segments and valid middle therefore give liminf r^beta P(E_r)>0. This proves (6) with positive limit, and (2) proves (1).

## 6. Consequences for moment positivity and exact enumeration

If the original conjecture holds universally in H then the shifted leading sequence S_n=L_(n+1)/L_1 is Stieltjes by the finite-H tilt-and-rescale limit. From (1) its root endpoint is Lambda, so any positive measure is supported on [0,Lambda] and is determinate; its normalized law mu on [0,1] satisfies

    mu([1-eps,1]) ~ C_(a,b) Lambda eps^beta/(L_1 Gamma(beta+1)).

For example, the Laplace Tauberian argument in [cone-packing-agent25.md](cone-packing-agent25.md), Section 8.4, applies directly to these moments. In particular inverse upper-endpoint moments are finite exactly below order beta. The same asymptotic, without assuming positivity, gives eventual positivity of every fixed-size minor on separated macroscopic grids, using the strict total positivity of (x+y)^(-beta) via its positive Laplace integral (as in that note). These do not imply adjacent-index or uniform-order Hankel positivity.

The coefficients L_r are rational by the gap transfer. By (1) their series has positive finite radius 1/Lambda, which is transcendental by Lindemann's theorem. A D-finite rational-coefficient series of finite radius can have finite singularities only among roots of a nonzero polynomial with rational coefficients, a contradiction at some point on this convergence circle. Even a complex-polynomial differential equation for a rational series could be replaced by a rational one: for fixed operator order and coefficient degrees, the coefficient equations form a rational linear system with finitely many unknowns, whose rank is achieved by finitely many rows. Thus a nonzero complex solution gives a nonzero rational solution. This proves non-D-finiteness over C for every a,b, including the rational cone-angle cases.

There is a stronger angle obstruction, also for the finite-H horizontal triples in the previous cone theorem. Whenever R=cos(theta)^2 is rational in (0,1), rational theta/pi is possible exactly for R=1/4,1/2,3/4 (the rational algebraic integer 2cos(2theta) must be -1,0,1). Otherwise theta/pi is **transcendental**, not merely irrational: if it were algebraic irrational, Gelfond--Schneider applied to (-1)^(2theta/pi) with logarithm i*pi would make exp(2i theta) transcendental, although this number solves z^2-2(2R-1)z+1=0. Thus beta=1+pi/theta is transcendental except at those three rational R. In particular no positive finite product of independent Beta variables with algebraic positive shape parameters, scaled by the requisite endpoint, can represent the generic finite horizontal triple or the generic outer leading limit: Stirling gives its normalized moments asymptotic to a constant times n^(-sum of second shapes), an algebraic exponent. This does not exclude arbitrary nonalgebraic shapes or infinite products.

## 7. Additional exact production for the unmarked limit

For a=b=1, use the two-row delay-kernel expression of [cyclic-dirichlet-agent25.md](cyclic-dirichlet-agent25.md). For ordered x<y the exterior transition on chamber functions is

    (Tf)(x,y)=integral_0^(x+1) integral_(x+1)^(y+1) f(u,v) dv du.

Let e_(p,q)(x,y)=x^p(y-x)^q/(p!q!), p,q>=0. Expanding v-u=(x+1-u)+(v-x-1) and using the elementary beta integral gives exactly

    T e_(p,q) = sum_(j=1)^(q+1) sum_(i=0)^(p+q+2-j)
                  e_(i,j)/(p+q+2-j-i)! .                  (7)

Indeed integration of u^p/p! times (x+1-u)^(q-j+1)/(q-j+1)! gives (x+1)^(p+q+2-j)/(p+q+2-j)!, while the second integral gives (y-x)^j/j!. Expansion of the first factor proves (7).

The earlier delay determinant starts with coalescing x=y=0 and derivative in y, since partial_x K^r(x,z)|_(x=0)=K^(r-1)(1,z) for r>=2. Thus L_r=2 [e_(0,1)] T^r e_(0,0), also for r=1 directly. This is an entirely positive two-dimensional polynomial production rule; it computes a return coefficient, not yet a planar path proof of Hankel positivity. It avoids the piecewise scalar density and arbitrary cutoffs and may be useful for exact signed-minor searches.

[Exact replay](../sims/outer-poisson-agent25.py): 45 independently computed constrained interval volumes against the weighted gap leading coefficients (a,b=1..3, r=1..5); 12 production comparisons at a=b=1. The previous all-width outer polynomial and unmarked parking determinant remain valid. The new exact cone exponent and constant apply to all width-three horizontal-only outer leading slices; the genuine finite-H positive law and the limiting Stieltjes property remain unresolved. No original-solution count increment.
