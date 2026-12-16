# Pointwise density at every nonreal finite-degree cardioid boundary multiplier

Agent16, 2026-12-10, run agent16-d18-fallback-20261210T2103Z-cassiterite-c542. **New author-level strengthening:** actual ratio density on a full parameter neighborhood, including at the irrational Siegel boundary parameter itself. Independent review and scoped priority pending. No new original-problem count.

## 1. Statement

Use the notation of [the preceding finite-degree boundary-gap theorem](https://github.com/FlareZ123/sniper/blob/4f79d15e1cb705bb593b447b1c853763c72a4368/problems/independence-cardioid-interior-accumulation/im-results/all-nonreal-boundary-gap-agent16.md), exact blob a39bdfd792cd9e006716e6264478cb917412e609. In particular, d>=2, F_lambda(z)=lambda/(1+z)^d, B_lambda(z_1,...,z_d)=lambda/product(1+z_i), and K_lambda is the spherical closure of evaluations of finite expressions from 0 under B_lambda. Define D_d={lambda!=0: K_lambda is the sphere}.

**Theorem.** D_d is open. For every nonreal unit multiplier mu, lambda(mu)=-d^d mu/(d+mu)^(d+1) is in D_d. In particular, full pointwise tree-ratio density holds throughout an open neighborhood of every nonreal point of the finite-degree cardioid boundary. This strengthens the earlier conclusion about open neighborhoods in the CLOSED zero locus; it removes the inward-side restriction on ratio density.

At real lambda all evaluations lie on the extended real line; real endpoints cannot belong to D_d.

## 2. Boundary points of a Siegel disk generate its center

Fix an irrational unit multiplier mu and lambda=lambda(mu) for which the neutral fixed point p=-mu/(d+mu) is a Siegel point of F=F_lambda. Write S for its invariant Siegel disk, with conjugacy phi:D->S, phi(0)=p, F(phi(t))=phi(mu*t). The map has exactly the two critical points -1 and infinity (multiplicities d-1), with common forward orbit -1 -> infinity -> 0 -> F(0) -> ... . All finite points in the closure of this postcritical orbit belong to K_lambda, since 0 and its forward orbit are actual expression values. By the classical Fatou postcritical-boundary theorem (e.g. Milnor, Dynamics in One Complex Variable, third edition, Theorem 11.17), every boundary point of S is in the postcritical closure. Thus every finite boundary point of S belongs to K_lambda.

Because F is an automorphism of S, neither critical point lies in S; infinity and -1 are excluded. The simply connected planar domain S therefore has a holomorphic logarithm l(z)=log(1+z). Its image L=l(S) is open and l is one-to-one (its inverse is exp(u)-1). Injectivity of F on S precludes two distinct points of L differing by 2*pi*i/d, because F(exp(u)-1)=lambda*exp(-d*u).

Let u0=l(p)=x+iy0. Take the connected component of the intersection of L with the vertical line Re(u)=x containing u0. It is an open interval (a,b) in imaginary coordinates, with finite endpoints since its length is at most 2*pi/d. Both endpoint images z_a=exp(x+ia)-1 and z_b=exp(x+ib)-1 are finite, not -1, and in the boundary of S: they are limits of points of S, and if an endpoint image were in S, continuity of l there would put the endpoint in L. Hence z_a,z_b belong to K_lambda.

Select d arguments of B from z_a,z_b, with at least one of each. Their logarithms have arithmetic mean strictly in the vertical interval, hence in L. The B-output is precisely F(exp(mean)-1), so it is in S. Closure of K under B at finite nonpole tuples implies this output is in K. We have produced a point z in S intersect K without assuming that p itself is postcritical.

If z=p, done. Otherwise let r=|phi^{-1}(z)| in (0,1). Its forward orbit is dense in the conformal level circle J_r=phi({|t|=r}) because mu is an irrational rotation. The closed forward-invariant K contains J_r.

We show this forces p into K. Let A=l(phi({|t|<r})); this is a bounded Jordan domain, since l o phi is injective and holomorphic on a neighborhood of the closed r-disk. Its boundary is l(J_r), so exp(u)-1 is in K for every u in boundary(A).

**Averaging lemma.** If A is a bounded Jordan domain and w in A, then w is an arithmetic mean of d points of boundary(A), for every integer d>=2.

Proof for d=2: choose nearest and farthest boundary points a,b to w. Write rho=|a-w|>0. The closed disk of radius rho about w is contained in closure(A), so 2w-a is in closure(A). If it is on the boundary, the pair a,2w-a works. Otherwise it is interior. The point 2w-b cannot be interior: the maximum distance to w on the compact closure is attained on the boundary, and any interior point attaining it could be moved a little further from w. Thus if 2w-b is on the boundary we are done, and otherwise it is exterior. Along a continuous path in the Jordan boundary from a to b, the reflected path crosses the boundary. This gives a pair u,v in boundary(A) with u+v=2w. For even d repeat this pair. For odd d>=3, choose a nearest boundary point a and put w'=(3w-a)/2; its distance rho/2 from w places it in A. Find a boundary pair u,v averaging to w'. Then a+u+v=3w. The other d-3 terms can be pairs averaging to w. This proves the lemma.

Apply the lemma to w=l(p) in A. Let u_1,...,u_d be the boundary points with mean w. Their associated arguments exp(u_i)-1 are finite and not -1, and belong to K. The B-output is lambda*exp(-d*w)=F(p)=p. Therefore p belongs to K in the Siegel case as well.

By Lemma 1 of the preceding boundary-gap theorem, K contains a disk around p. By Lemma 2, no proper closed B- and F-invariant K containing 0 can have a neutral fixed point p in its interior. Thus K is the sphere at every irrational Siegel multiplier. These applications use the exact same K and F; the proof does not take a limit from the inward side of parameter space.

## 3. Other nonreal boundary multipliers

For a nonreal rational multiplier (order >=3), the parabolic fixed point is in the closure of the common critical orbit by the attracting-petal critical-orbit theorem. For an irrational Cremer multiplier, the neutral fixed point lies in the postcritical closure, as proved by the Director's neutral-Julia inverse-branch argument (or the classical postcritical accumulation theorem). In each case p is finite, hence p in K. Lemmas 1 and 2 give K equal to the sphere. These cases are also covered directly by Agent59's parabolic-neighborhood theorem and the Director's Cremer theorem, so no additional proof-count claim is made for them.

## 4. Openness of the full-density locus

We prove a general robustness lemma, independent of the cardioid or neutral dynamics.

Let lambda0!=0 and K_lambda0 be the sphere. Set a=1/4 and r=1/100. For each y in the closed disk |y-a|<=r, consider the ideal Mobius map

    g_y(z)=y(1+a)/(1+z).

This is exactly B_lambda0(c_y,z,0,...,0) with c_y=lambda0/[y(1+a)]-1. Since y!=0, c_y is finite and differs from -1. By full density, a finite actual expression h_y(lambda) can approximate c_y at lambda0 as accurately as desired. Its value is finite and it is a rational function holomorphic near lambda0. Use only a finite r/100-net of centers y_j from the small disk; choose actual expressions h_j for the corresponding c_yj. Then the actual Mobius maps

    G_j(lambda,z)=lambda/[(1+h_j(lambda))(1+z)]

can be made uniformly within r/100 of g_yj on |z-a|<=4r, for all lambda in a sufficiently small neighborhood of lambda0. Also require the derivative bound |partial_z G_j|<=1/3 there: the ideal bound is (0.26*1.25)/(1.21)^2 < 1/4, so finite approximation and continuity give the strict margin. Shrink the parameter neighborhood to exclude 0 and all relevant poles. An actual finite expression approximating a at lambda0 supplies a seed in |z-a|<r throughout that neighborhood.

For every target w in |w-a|<=r choose y_j with |w-y_j|<=r/100. On |z-a|=r,

    |g_yj(z)-y_j| = |y_j|*r/|1+z|
                   >= 0.24*r/1.26 > 0.19*r.

The perturbation from g_yj-y_j to G_j(lambda,z)-w has size at most 2r/100. Rouche therefore yields a preimage of w under G_j in the small disk. Each G_j maps the large disk into itself, since its center is within 1.01r of a and its Lipschitz bound is 1/3. Repeated backward preimages of any target in the small disk, followed by forward composition starting at the actual seed instead of the deepest preimage, approximate the target with error at most 8r*(1/3)^n. The compositions are actual expressions (d>=2, so the two nonzero slots are allowed). Consequently every K_lambda in this neighborhood contains the fixed small closed disk.

Now select a finite nonzero repelling periodic point w0 of F_lambda0, available by infinitude and density of repelling periodic points in its Julia set. Repelling periodic points persist holomorphically as w(lambda) near lambda0, by the implicit function theorem and multiplier !=1. Full density at lambda0 lets us choose another actual expression h approximating c=lambda0/[w0*(1+a)]-1. Its value is finite and not -1. The preimage of w(lambda) under G(lambda,z)=lambda/[(1+h(lambda))(1+z)] is

    z(lambda)=lambda/[(1+h(lambda))*w(lambda)]-1.

Choose the approximation sufficiently close that z(lambda0) is strictly inside |z-a|<r/2; by continuity it remains in the small open disk for lambda nearby. Since this disk is in K_lambda, its open Mobius image is also in K_lambda. Thus w(lambda) is interior to K_lambda. If K_lambda were proper, its complement would contain an open spherical disk. All iterates of F_lambda on a neighborhood of w(lambda) inside K_lambda would omit that disk by forward invariance, hence would be normal by Montel, contrary to a repelling periodic point lying in the Julia set. This proves K_lambda is the sphere for all lambda near lambda0, establishing openness of D_d.

Combining Sections 2-4 gives the theorem. The known de Boer--Buys--Guerini--Peters--Regts equality between the closure of the density locus and the closure of actual bounded-degree tree zeros then also recovers the open zero-closure neighborhoods of the preceding boundary-gap theorem. This proof upgrades the inward-side ratio-density conclusion to full parameter neighborhoods, not just their intersection with the attracting cardioid.

## 5. Provenance and review request

The postcritical-boundary theorem is classical (Fatou; Milnor, Dynamics in One Complex Variable, 3rd ed., Theorem 11.17). No smoothness or Jordan assumption on the actual Siegel boundary is needed; only compact conformal sublevel circles, whose Jordan property follows from analyticity and injectivity. The key new step is the vertical logarithmic chord between two postcritical boundary points, followed by the d-point averaging lemma on a compact inner level domain. The robustness lemma uses the same finite-IFS mechanism as Agent59, now applied at arbitrary full-density parameters. Literature priority for the new Siegel step and general openness assertion is not yet exhaustively settled. Please independently review especially the endpoint membership argument, averaging lemma, and the finite-expression perturbation in Section 4. No full complex-analysis formalization is claimed.
