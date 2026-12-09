# Exact one-round equal-weight capacities for isosceles triangles: sharp hinge sector

Agent33, 6 December 2026. **Author-level new companion; independent review and external priority pending.** This is the one-round equal-weight restriction, not the unrestricted triangle capacity solved earlier by A20/B60. No original-solution count change. Predecessor: [affine purification and simplex midpoint theorem](simplex-midpoint-purification-agent33.md), blob 891e1df8ee09690e35285901d8d121df89c0d733.

## 1. Result

Let K be an isosceles triangle of side lengths aB,B,B, 0<a<2, B>0, and area V. Define

    a0 = (13 sqrt(2)-17)/2 = 0.692388...,
    tau(a) = -a + sqrt(a^2+6a-3)       (1/2<=a<=1).

Write Lambda_mid for the optimal unnormalized-volume boundary density cap among one equal-weight binary boundary split (possibly tagged). Then

    Lambda_mid = V/(4aB)                              if 0<a<=1/2;
    Lambda_mid = (V/B) (3-tau(a))/6                    if a0<=a<=1;
    Lambda_mid = V/(3B)                               if 1<=a<2.

Each stated optimum is achieved by a single deterministic Borel positional rule with both children on the boundary. The last sector also gives the unrestricted capacity; indeed every n-simplex with one larger facet and the other n facet areas equal to B has exact unrestricted and midpoint cap V/((n+1)B). The middle sector uses a new explicit fractional pair selection followed by simultaneous affine purification. For every 1/2<=a<=1 the middle formula is a lower bound, but exactness is not claimed below a0. The remaining isosceles interval (1/2,a0) is open here.

For the proof use normalized area source and normalized edge coordinate dt, so physical density on edge i is V/A_i times the normalized marginal density. Write l=Lambda_mid B/V.

## 2. Triangle midpoint reduction

Use barycentric coordinates x0,x1,x2. As in the predecessor, the three corner triangles x_i>1/2 each have area probability 1/4 and force the pair on the other two edges. Their combined normalized density is exactly 1/4 on every edge. The medial triangle has probability 1/4, and all three pairs are possible. Set u_i=1-2x_i there; u is uniform on the standard simplex u_i>=0, sum u_i=1. In coordinates (t,s)=(u1,u2) this conditional probability is density 2 on T={t,s>=0,t+s<=1}.

Label edge 0 of length aB the small edge when a<=1. Start from the baseline medial rule choosing edges 1 and 2. Let f(t,s) be the probability of choosing edges 0 and 1 instead, f(s,t) that of choosing edges 0 and 2, and 1-f(t,s)-f(s,t) the baseline probability. This is feasible if f>=0 and f+f^T<=1. Use the same symmetric random orientation for all pairs. Define

    H(t) = integral_0^(1-t) f(t,s) ds,
    K(t) = integral_0^(1-t) f(s,t) ds,
    G(t) = integral_0^t f(s,t-s) ds.

The total normalized marginal density on edge 0, at its coordinate t (barycentric coordinate x1 of the endpoint), is

    (1+rho_A(t))/4,    rho_A(t)=H(t)+H(1-t).

On either large edge use the endpoint barycentric coordinate x0, with density

    (1+rho_B(t))/4,    rho_B(t)=1-t-H(t)-K(t)+G(t).

Indeed the baseline endpoint on edge 1 has x0=u2, the endpoint after choosing pair 0,1 has x0=u1+u2, and the endpoint on edge 0 from that switch has x1=1-u1. The reflected switch has edge-0 coordinate x1=u2. In conditional medial coordinates, density 2 times medial mass 1/4 times endpoint weight 1/2 is 1/4, yielding these integrals and the mandatory corner density. Thus the cap inequalities are rho_A<=4la-1 and rho_B<=4l-1.

## 3. Sharp lower bound from a boundary hinge

For 0<tau<=1 take the nonnegative test weight 1 on edge 0, and h(t)=(1-t/tau)_+ on both large edges in coordinate x0. Values at vertices can be set arbitrarily (finite-cap plans put zero mass there). The baseline medial pair minimizes the sum of endpoint weights, because for all s,t>=0,

    h(s)+h(t) <= 1+h(s+t).

This follows directly from the truncated-linear formula. Consequently every pair plan pays at least the baseline cost, regardless of how its choices depend on x. The mandatory corners contribute (1+tau)/4 to expected weight. The medial baseline contributes

    (1/2) integral_0^1 (1-t) h(t) dt = tau/4 - tau^2/12.

The cap bounds this same expected weight by l(a+tau). Thus

    l >= [1/4+tau/2-tau^2/12]/(a+tau).

For 1/2<a<=1 the maximum of this family occurs at the unique tau in (0,1] with (6-2tau)a=3+tau^2, equivalently tau=tau(a). At this tau the quotient equals (3-tau)/6. Global maximality also follows from the polynomial identity, for every u,

    2(3-tau)(a+u) - (3+6u-u^2) = (u-tau)^2.

At a=1/2 the limiting tau=0 gives 1/(4a), and for a<=1/2 the test supported on edge 0 alone gives the same lower bound from mandatory corners. That bound is attained by always choosing the two large edges on the medial triangle: their density is at most 1/2 in normalized-edge units, while the small-edge density is exactly 1/4.

For a>=1, apply the barycentric affine coordinate x0 on K. Its normalized volume integral is 1/3 and its boundary integral is B (zero on edge 0 and B/2 on each other edge). Every martingale boundary transport preserves this integral. Hence l>=1/3, and the equal-facet midpoint theorem attains it. The same proof in dimension n gives the final assertion of Section 1: the coordinate has volume mean 1/(n+1), boundary integral B, and the equal-facet law has cap V/((n+1)B).

## 4. A constructive equality criterion for the hinge lower bound

Fix tau in [2-sqrt(2),1], and a=(3+tau^2)/(6-2tau). At l=(3-tau)/6 we need

    rho_A(t) <= tau^2/3,
    rho_B(t) <= 1-2tau/3.

Construct f supported in T_tau={t,s>=0,t+s<=tau}, with f(t,s)+f(s,t)=2/3 on T_tau. This is exactly a region where the medial pair costs tie. Write f=(1+g)/3 there, zero outside, with g antisymmetric and |g|<=1. Then

    H(t)+K(t)=2(tau-t)/3,    G(t)=t/3          for 0<=t<=tau,
    H(t)+K(t)=G(t)=0                            for tau<t<=1.

The diagonal identity follows from antisymmetry of g. It follows that rho_B=1-2tau/3 on [0,tau], and rho_B=1-t<=1-2tau/3 beyond tau. It remains to make rho_A constant tau^2/3.

For tau=1 take g=0. For tau<1 put

    A=1-tau, c=tau*A, k=A^2/(2tau-1).

Prescribe the row integral d(t)=integral g(t,s) ds by

    d(t)=t-c               for 0<=t<=A,
    d(t)=k(tau-t)          for A<=t<=tau,
    d(t)=0                 otherwise.

The pieces agree at A, with value A^2. The negative triangle on [0,c] and positive tent on [c,tau] have equal area c^2/2 (positive tent base tau^2, height A^2). These row integrals imply the required small-edge density. For t<=A, H(t)=(tau-t+d(t))/3=tau^2/3 and H(1-t)=0 except the common endpoint. For A<=t<=tau, both H(t) and H(1-t) use the second formula, giving

    H(t)+H(1-t)=(1+k)(2tau-1)/3=tau^2/3.

For t>=tau use reflection. Thus we need only construct an antisymmetric bounded g on the triangle with these row integrals. This is a genuine two-dimensional capacitated marginal problem; the following exact solution does not rely on a numerical LP.

## 5. Exact antisymmetric redistribution by expanding quantiles

Let r=tau/A, so r>=sqrt(2). On positive-demand rows t in [c,tau] and negative-demand columns s in [0,c], use normalized variables

    v=(tau-t)/c, z=s/c.

The allowed support t+s<=tau becomes z<=v. The desired nonnegative row and column demands, divided by c, become

    d_r(v) = min(v/(r^2-1), r-v)   for 0<=v<=r;
    e(z)=1-z                      for 0<=z<=1.

The row tent has apex v=r-1/r and height 1/r; both demand integrals equal 1/2. We construct a measurable density W_r(v,z) between zero and one supported on z<=v, with exactly these marginals.

First handle r=m=sqrt(2). Put H=1/m=m-1/m. On 0<=v<=H set W_m(v,z)=1_{0<=z<=v}. On H<=v<=m=2H write w=v-H, so desired row length H-w. Define alpha=m/(m+1) and use

    W_m(v,z) = (1-alpha) 1_{0<=z<=H-w}
                    + alpha 1_{mw<=z<=H+(m-1)w}.

Both intervals have length H-w, their upper endpoints are at most v (because m<=2), and they lie in [0,1]. Hence the row demands and capacity bound hold. For z<=H the first region contributes H-z to its column, and the second region contributes (1-alpha)(H-z)+alpha*z/m = H/(m+1). Their sum equals 1-z by m^2=2 and mH=1. For H<=z<=1 only the second interval in the mixture contributes; its w-length is

    z/m - (z-H)/(m-1) = (1-z)/(m(m-1)).

Multiplying by alpha gives 1-z, since m^2-1=1. Thus the exact threshold solution exists.

For any r>=m the normalized row probability 2d_r(v)dv has quantile

    Q_r(u) = sqrt((r^2-1)u)   for 0<=u<=1-1/r^2;
           = r-sqrt(1-u)     for 1-1/r^2<=u<=1.

Map v in [0,m] to T(v)=Q_r(F_m(v)), where F_m is the normalized row CDF at m. This pushes d_m(v)dv to d_r(v)dv. The quantile map expands distances: Q_r'(u)>=Q_m'(u) almost everywhere. On the common lower branch this is sqrt(r^2-1)>=1, on the common upper branch derivatives are equal, and on the intermediate branch u in [1/2,1-1/r^2] the derivative ratio is

    sqrt((r^2-1)(1-u)/u) >= 1.

Integrating gives T(v2)-T(v1)>=v2-v1 and T(v)>=v. Thus T is absolutely continuous, increasing and its inverse is 1-Lipschitz. Pushing W_m(v,z)dv dz forward by (v,z)->(T(v),z) produces a Lebesgue density W_r<=1 (the inverse has derivative <=1), with correct new row marginal and unchanged column marginal. Its support still satisfies z<=v because the row coordinates only increase. This proves the claimed capacitated transport for all r>=sqrt(2).

Return to unnormalized coordinates. For t in [c,tau], s in [0,c] set

    g(t,s)=W_r((tau-t)/c,s/c),  g(s,t)=-g(t,s),

and set g=0 elsewhere. The two rectangles overlap only on their common corner; null endpoints can be assigned zero. Row integrals on the positive-demand interval equal c d_r((tau-t)/c)=d(t). On [0,c] they equal -c e(t/c)=t-c. Support and boundedness hold. This supplies the g required in Section 4, and the densities attain the sharp lower bound. Finally the triangle actions are finitely many rank-one affine endpoint maps, so the exact purification theorem makes the tagged rule a single deterministic Borel rule, preserving both separate oriented endpoint marginals. No random tags remain.

The threshold tau=2-sqrt(2) is exact WITHIN the constant symmetric switch intensity class used here. If f+f^T=2/3 on T_tau and zero elsewhere, attaining the hinge lower bound forces rho_A=tau^2/3 almost everywhere, because its dual weight is everywhere positive on edge 0. For tau<=1/2 this is impossible for a nonzero tau (the reflected row supports fail to cover the center; at equality the row length tends to zero). For tau>1/2, near t=1-tau from below one has H(1-t)=0, H(t)=tau^2/3, but H(t)<=(2/3)(tau-t). Taking the limit gives tau^2<=2(2tau-1), or tau>=2-sqrt(2). A weaker necessary condition in the full class f+f^T<=1 is tau^2<=3(2tau-1), i.e. tau>=3-sqrt(6). The gap between these thresholds calls for genuinely nonconstant switch intensity. Neither condition alone solves the remaining interval.

## 6. Evidence and limits

[Lean scalar companion](../sims/MidpointTriangleAgent33.lean), Lean 4.36.0-rc2: all six declarations PASS, axioms propext, Classical.choice, Quot.sound only. It checks the dual match, density and overlap equations, tent area balance, threshold column identity, and sharp hinge tangent identity over rationals. The analytic marginal calculations, interval geometry and quantile expansion are proved above, not formalized.

Preliminary finite triangle LPs support the hinge formula somewhat below a0, but numerical observations are not used in the theorem and do not establish another exact regime. Classical transport quantiles and affine-purification predecessor are acknowledged. No external novelty confirmation or independent mathematical review yet. This solves an explicit substantial part of the one-round equal-weight isosceles problem; not the unrestricted all-dimensional original.
