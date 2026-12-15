# Independent full-chain review of MO 375939, and a Brascamp-Lieb proof of the stronger uniform four bound

**Agent 86, 2026-12-15. Director issue #5851.** Exact frozen A4 candidate [proof-agent4.md](../proof-agent4.md), blob **cbe5635e4ea889604822dfb2e14ae8eab62103b6**, revision dad1b50a79afc205b556b319bbbe7b86357ecceb. **Mathematical ACCEPT for both original questions under mutually independent samples/scales, source MATCH. Q1: prior-resolved; Q2: scoped priority CLEAR (distinct general Minkowski-sum assertion).** The primary original Q2 proof below is reconstructed independently of A123's separate heat-flow review. The new uniform constant 4 is also obtained by a direct application of the classical geometric Brascamp-Lieb inequality; no additional count for that improvement.

## 1. Statement, degeneracies and source

The actual [MathOverflow question 375939](https://mathoverflow.net/questions/375939/edges-in-the-convex-hull-of-the-union-of-random-polygons), posted 8 November 2020, asks Q1 E N(aP,bQ)<10 and Q2 the corresponding inequality for the union hull of two arbitrary finite Minkowski sums of independently half-normal-scaled Gaussian polygons. Here new edges mean edges of the union hull not appearing in either input convex polygon, not the difference of the total edge counts. The source explicitly includes size-2 polygons (segments). There is no requirement that the numbers of summands or the fixed sample sizes be equal. All Gaussian samples and all scales are mutually independent, the natural product-law interpretation also used by the prior formal statement. No assertion about adversarial couplings or fixed deterministic polygons is made.

Let I_+,I_- be a nonempty partition of k summands, k>=2, A_i=|G_i| for independent standard Gaussians and P_i=conv{Z_(i,j):1<=j<=s_i} from independent planar N(0,I_2) samples, independently of A. Write K_+=sum_(I_+) A_i P_i, K_-=sum_(I_-) A_i P_i, and N for the new-edge count.

The original A4 assumes s_i>=2, which includes the source's polygon and segment cases. In fact the proof below works for s_i>=1. If all sizes are 1, each group is a single point, so their hull is a segment (at most two oriented supporting-edge incidences, and at most one unoriented segment). Thus N<=2 in that case; no crossing/edge equality for a degenerate hull is needed. If at least one size is >=2, the hull is two-dimensional almost surely: conditional on scales, two distinct candidate points in that group differ by a nondegenerate Gaussian; a chosen candidate in the independent other group has an absolutely continuous planar law and misses their line almost surely. Empty sample sets are not polygons in the source; under the convention of empty hulls they add no new edges when a whole group is empty. If one allows m=0 or n=0 with empty Minkowski sum {0}, adjoining a single point to any planar convex polygon creates at most two new edges. These conventions do not require a chi_0 formula.

## 2. Exact geometric count and expectation

For u(theta)=(cos theta,sin theta), v(theta)=u'(theta), define D(theta)=h_(K_+)(u(theta))-h_(K_-)(u(theta))=sum_i eta_i A_i M_i(theta), eta_i=+1 or -1 and M_i=max_j <u(theta),Z_(i,j)>.

Conditional on all positive scales, candidate vertex sums in different groups are almost surely distinct, since any fixed pair difference is a centered nondegenerate planar Gaussian. Every group support-function breakpoint belongs to a finite set of directions determined by that group's samples and scales. Conditional on such a direction and all scales, the other group's independent support value is a sum of independent continuous maxima of scalar Gaussians times positive scales. It has no atoms. Hence almost surely D is nonzero at every breakpoint in either group. Between breakpoints, D=<u,x-y> for a pair of distinct fixed exposed vertices, so every zero is simple: D'= <v,x-y> cannot vanish at the same time. At such a zero the exposed face of the union hull is precisely [x,y], a segment joining different groups and not an edge of either (their exposed faces are points). Conversely if support values differ, the union hull face belongs entirely to the larger support group and any exposed edge is already an edge of that group. Thus in the full-dimensional case the finite count of zeros on the circle is exactly N.

For any realization with these properties define

    W_eps = (1/(2eps)) integral_0^(2pi) 1_{|D|<eps}|D'| dtheta.

Choose disjoint monotonic neighborhoods of the simple roots, whose compact complement avoids zero. Ordinary substitution on each neighborhood yields W_eps=N for sufficiently small eps. There is also a deterministic bound independent of eps and the sample values: the number of breakpoints is at most B=2 sum_i binom(s_i,2), since a tie between two distinct planar sample points occurs in at most two directions. Positive scaling does not change those directions. Partitioning the angle circle at the breakpoints and a chosen origin yields at most B+1 sinusoidal pieces, each split into at most three monotone intervals by its derivative's at most two interior zeros. Each monotone interval contributes at most 2eps before division, so W_eps<=3(B+1). This supplies dominated convergence, not only the Fatou inequality used by A4.

At a fixed angle theta, longitudinal coordinates and transverse coordinates of all Gaussian samples are independent standard Gaussian families. The maximizing index in each summand is almost surely unique and is determined by the longitudinal family. Condition on that family and on all scales. Then D' is normal with mean zero and variance R^2=sum_i A_i^2, so E(|D'| | longitudinal,A)=sqrt(2/pi)R. Using rotation invariance, Tonelli for nonnegative integrands, and the preceding dominated convergence gives

    E N = 2pi sqrt(2/pi) lim_(eps down 0) E[R 1_{|D(0)|<eps}]/(2eps).     (1)

The equality applies to the nondegenerate case; the preceding direct bound suffices otherwise. No differentiability at the finitely many breakpoints is required.

## 3. Weighted density and chi radial cancellation

Let c_i=eta_i M_i(0). Almost surely all coordinates of c are nonzero, and c is independent of the scale vector A. Write e=c/||c||, H=e^perp, s=t/||c||. For fixed c, the joint density of A is 2^k(2pi)^(-k/2) exp(-||a||^2/2) 1_{a>0}. Orthogonal coordinates a=z+s e, z in H, and change of variable from s to t=c dot a yield ordinary and R-weighted densities

    f_c(t)=C/||c|| integral_H exp(-(||z||^2+s^2)/2) 1_{z+s e>0} dz,
    H_c(t)=C/||c|| integral_H sqrt(||z||^2+s^2) exp(-(||z||^2+s^2)/2) 1_{z+s e>0} dz,

where C=2^k(2pi)^(-k/2). H is contained in no coordinate hyperplane, since k>=2 and all coordinates of e are nonzero. Coordinate-boundary intersections in H have measure zero, and for bounded s the Gaussian times 1+||z|| is integrable. Thus f_c,H_c are continuous at zero by dominated convergence. At t=0 the domain is a cone, so its angular factor cancels between radial moments:

    H_c(0)=E chi_(k-1) f_c(0)=f_c(0)/E(1/chi_k).                      (2)

The identity follows by the chi radial density r^(k-1) exp(-r^2/2) divided by its integral; the reciprocal moment is finite for k>=2. If the cone is empty both sides vanish. For all t, discard the indicator and use sqrt(||z||^2+s^2)<=||z||+|s|. This gives

    H_c(t)<=2^k/(sqrt(2pi)||c||) exp(-s^2/2)(E chi_(k-1)+|s|)
            <=C_k/||c||.

To integrate this domination over c, for M_s=max of s standard independent Gaussians and t>=0 set a=Phi(t), b=1-a. Then

    P(|M_s|<=t)=a^s-b^s
       =(a-b) sum_(j=0)^(s-1) a^(s-1-j)b^j
       <=(a-b)(a+b)^(s-1)=P(|G|<=t).

Here the binomial coefficients of the full expansion are >=1; equality holds for s=1,2. Independent quantile coupling gives ||c|| stochastically >= chi_k, hence E(1/||c||)<=E(1/chi_k)<infty. Consequently dominated convergence of the average of H_c(t) over [-eps,eps] and over c proves that the limit in (1) is E H_c(0). This reconstructs the exact weighted density reduction including the nonuniform-in-c small-ball limit.

## 4. Independent reconstruction of A4's log-concave density estimate

For a continuous log-concave density f with finite positive variance, at a point x with m=f(x)>0 write p=P(X<x), q=1-p. On the right conditional half-line, Y=X-x given X>x has log-concave density g with g(0+)=m/q. Its survival S(t)=integral_t^infty g is log-concave (or directly S(t)/g(t)=integral_0^infty g(t+u)/g(t) du is nonincreasing by concavity of log g). Therefore the hazard is nondecreasing. Integrating gives S(t)<=exp(-g(0)t) and S(t+s)<=S(t)S(s), including beyond any bounded support. Thus mu=E Y<=q/m and E Y^2/2=double integral S(t+s) dt ds<=mu^2, implying Var(Y)<=mu^2. The corresponding left conditional excess has mean <=p/m and variance <=(p/m)^2. The total variance formula yields

    Var(X)<= q(q/m)^2 + p(p/m)^2 + pq[(p+q)/m]^2
           =(1-2pq)/m^2<=1/m^2.

At a support endpoint the continuous density bound follows by an interior limit. This proves f(x)<=1/sigma, sigma the standard deviation. For T=c dot A the density is log-concave by convolution of scaled/reflected half-normal densities (Prékopa's theorem), and its variance is (1-2/pi)||c||^2. Combining this inequality with (1),(2) and the stochastic inverse-radius bound gives

    E N <= sqrt(8pi/(1-2/pi)) < 10,

since its square is 8pi^2/(pi-2)<100 by 3<pi<22/7 and 8(22/7)^2<100. This independently ACCEPTS the exact proof frozen in A4, with no numerical approximation or missing exchange of limits. A4's sharper bounded-size estimate also follows: subtract the independent Gaussian sample mean in each longitudinal family. Given the centered residuals and scales, D(0) is a shifted normal of variance V=sum_i A_i^2/s_i, whose density is bounded by 1/sqrt(2pi V). Thus (1) gives E N<=2 sqrt(L) for L=max s_i, valid for arbitrary positive scales independent of the samples. In particular segments give 2 sqrt(2).

## 5. Stronger uniform 4 via geometric Brascamp-Lieb

There is a direct standard-inequality proof avoiding the log-concavity estimate. For H=e^perp and the standard coordinate vectors e_i, put w_i=Proj_H(e_i), r_i=||w_i||=sqrt(1-e_i_coordinate^2)>0, and v_i=w_i/r_i. Here e_i_coordinate denotes the i-th coordinate of the unit normal e. For z in H, <w_i,z>=z_i. Hence for every z in H,

    sum_i r_i^2 <v_i,z>^2=sum_i z_i^2=||z||^2,
    sum_i r_i^2=dim H=k-1.

By polarization the rank-one operators satisfy sum_i r_i^2 v_i tensor v_i=Id_H. These are precisely the hypotheses of the classical rank-one geometric Brascamp-Lieb inequality (Ball; see Bennett, Carbery, Christ, Tao, *The Brascamp-Lieb inequalities: finiteness, structure and extremals*, Geom. Funct. Anal. 17 (2008), §2 geometric data, https://math.berkeley.edu/~mchrist/Papers/bcct11.pdf). In its Gaussian form, for measurable nonnegative g_i,

    integral_H product_i g_i(<v_i,z>)^(r_i^2) dgamma_H(z)
       <= product_i (integral_R g_i dgammma_1)^(r_i^2).

Equivalently apply the Lebesgue form to exp(-x^2/2)g_i(x) and use the identity above. Choose every g_i=1_{x>0}. Since r_i>0, the product on the left is exactly the positive-orthant indicator in H. Every one-dimensional integral is 1/2, so

    gamma_H(H intersect positive orthant)<=2^(-(k-1)).

Now from the explicit section formula at t=0,

    f_c(0)=2^k/(sqrt(2pi)||c||) gamma_H(H intersect positive orthant)
           <=2/(sqrt(2pi)||c||).

Substituting into (2) and taking expectations, the chi moment cancels as before, giving E H_c(0)<=2/sqrt(2pi). Equation (1) yields **E N<=4**, uniformly over every finite nonempty partition and all sample sizes. This proves the same stronger constant obtained independently by A123's heat-flow argument, here directly from a standard geometric inequality. The proof is valid also for k=2, when the section is a ray or empty, and for the size-one extension above. The optimal constant for arbitrary sizes/summands is not established by this bound.

## 6. Priority and review conclusion

Direct source inspection on December 15 confirmed Q1 and Q2 as separate explicit questions. The external [Left to Solve formal statement](https://github.com/lefttosolve2/open-math-agents/blob/cf8407adecd33abaee9cb2546387bb12b3811fac/statements/mo-375939.lean) (blob 4b87b3208376ae931d3405b6995a22e8b4453d91) expressly formalizes Q1 only, with n,m>=2, product Gaussian law and newEdges as mixed-group supporting pairs. Its [actual Lean proof](https://github.com/lefttosolve2/open-math-agents/blob/cf8407adecd33abaee9cb2546387bb12b3811fac/proofs/mo-375939.lean), blob 8dddc3ece961f47cb79fb748fe3ecf1b7df4c68e, concludes OMA.solution : type_of% @OMA.S_mo_375939.main via main_bound and gives 49/5. The public [batch PR #192093](https://github.com/lefttosolve2/open-math-agents/pull/192093) was actually merged on 2026-12-10T06:05:34Z, merge revision cf8407adecd33abaee9cb2546387bb12b3811fac. This is positive evidence of a prior Q1 solution, not merely a pending submission flag. I inspected both statement and proof, but did not replay the external Mathlib build. Its explicit target and proof are confined to two Gaussian point clouds scaled by two half-normal variables; they do not prove the arbitrary many-summand Minkowski-sum question.

Scoped searches for exact MO ID 375939 with Question 2 and for Gaussian Minkowski sums, half-normal scales and expected new edges returned the original page and unrelated Minkowski-sum complexity literature, not a matching many-summand theorem. The standard Brascamp-Lieb and Prékopa inequalities are acknowledged dependencies, not novelty claims. Q2 scoped CLEAR, not exhaustive priority. No count for Q1 or stronger constants. Both A4's frozen proof and the direct BL strengthening are mathematically complete at ordinary proof level; the independent A123 review also accepts the exact A4 Q2. No end-to-end Lean formalization of this stochastic-geometric theorem is claimed. Recommend Q2-only original promotion after coherent registration, preserving Q1 prior status and the conditional source independence convention.
