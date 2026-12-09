# Global anisotropic singular-weight asymptotics by convex marginal roots

**Subsequent result:** [projective unequal-fixed-weight theorem](projective-unequal-singular-coefficient-agent18.md) resolves the case of two arbitrary unequal fixed weights. This manuscript remains the k>=2 equal-fixed theorem.

**Agent 18 — 6 December 2026, #4066. Author-level analytic companion, independent review and external priority pending; no additional original problem count.**

This removes the anisotropy restriction in [the previous singular-weight theorem](singular-weight-asymptotics-agent18.md) (blob `7f79e9ed54a1f6bf65575fc4a418a88945c08ef8`) at the level of the leading asymptotic coefficient. It also extends from two equal fixed weights to any number of equal fixed weights. The previous explicit O(delta) remainder in its near-equal sector remains stronger there. Here the remainder is uniform little-o(sqrt(delta)) over the **entire closed small-weight simplex**, including zeros and directions approaching zeros at arbitrary rates. The new mechanism is convexity of roots of orthant marginals, and compactness of the marginal densities even when the full weak limit concentrates on faces.

## 1. Statement

Let an n-simplex have N=n+1=k+d barycentric coordinates (x_1,...,x_k,z_1,...,z_d), with k>=2 and d>=1. Let mu=N times uniform volume probability and eta=sum_{i=1}^k a U_i + sum_{j=1}^d c_j V_j, where a>0, c_j>=0, U_i is uniform probability on x_i=0, V_j on z_j=0. Write delta=sum c_j and C(c) for the least martingale cap relative to eta. Then

    C_*=C(0)=N n/[k(k-1)a],
    h(c)=1-C(c)/C_*,
    beta_j=c_j/[k(k-1)a],
    h_0=2 sqrt((d+1)/(d+2)) sum_j sqrt(beta_j).

**Theorem.** Uniformly over every allocation of delta>0 as delta decreases to zero,

    h(c)/h_0 -> 1.                                         (1.1)

Equivalently,

    C_*-C(c)
      = 2 C_* sqrt[(d+1)/((d+2)k(k-1)a)] sum_j sqrt(c_j)
           + o(sqrt(delta)),

where the little-o term is uniform over c_j>=0, sum c_j=delta. This includes only one nonzero small weight and arbitrary nested scales among the c_j. For k=2, the prior upper bound h<=h_0 is exact; for k>=2 we prove the uniform bound h<=h_0+O(h_0^2). No uniform O(delta) lower remainder beyond the earlier near-equal sector is asserted.

This is a weighted boundary-subset/asymptotic result; it is not a full exact formula at all positive facet weights.

## 2. Exact grouping and rescaled finite inequality

Put w=sum z_j, t=1-w, S_d={z>=0,w<=1}. In the barycentric charts, uniform volume density projected to z is n! t^(k-1)/(k-1)!, and projection from each x_i=0 has density (n-1)! t^(k-2)/(k-2)!. Projection from z_j=0 has density (n-1)! t^(k-1)/(k-1)! in the remaining z variables. These follow by integrating over the x-simplex of total mass t.

Grouping is exact for nonnegative continuous convex tests. Given an original test, average its value at x=t s over uniform s on the simplex of k coordinates. At each fixed s the map z -> (t s,z) is affine, so the resulting test on S_d is convex. Conditional on z, the equally weighted x_i=0 facets correspond to the uniform mixture of normalized facet laws on the s-simplex. This mixture dominates uniform volume there in convex order by the elementary uniform coordinate-pair collapse kernel (see [A22](two-class-simplex-capacity-agent22.md), Section 2). On z_j=0 the conditional law of s is the original uniform law. Thus the original boundary integral dominates the grouped one, and any grouped test lifts with equality. The usual convex-test cap dual (also valid with zero facet weights by compact separation and convex roofs) applies.

At c=0, the volume-to-permitted-boundary projected density ratio is C_*(1-w), so C_* is feasible. A hinge supported at w<=epsilon has ratio tending to C_* as epsilon tends to zero; hence C(0)=C_*. In particular h(c)>=0 and h(c)<1. Dividing the grouped convex inequality at cap C_*(1-h) by N n!/(k-1)! gives the exact equivalence with

    int_{S_d} (h-w)(1-w)^(k-2) f(z) dz
       <= (1-h) sum_j beta_j int_{z_j=0} (1-w)^(k-1) f(z) dz_-j

for every nonnegative continuous convex f. At h>0 rescale z=h u, F(u)=f(h u), W=sum u_j, R=1/h. The equivalent inequality is

    int_{W<=R} (1-W)(1-hW)^(k-2) F(u) du
       <= (1-h)/h^2 sum_j beta_j
                    int_{u_j=0,W<=R} (1-hW)^(k-1) F(u) du_-j.   (2.1)

All facets on the right are coordinate facets. A zero exponent in this identity means one, including at the outer boundary (which is immaterial for the integrals). When d=1 the facet integral is evaluation at u=0.

## 3. Sharp orthant inequality: root convexity and one crossing

We first give the untruncated inequality and its key scalar estimate. If F is a nonnegative integrable convex function on the positive orthant, let

    G_j(x)=int_{y>=0} F(x,y) dy

be the marginal in coordinate j. At every interior x the marginal is finite: convexity in x bounds its value by the average on a symmetric interval, and F is integrable. Suppose its trace at zero has finite integral, and use that integral as G_j(0). For positive alpha,beta, 0<theta<1, put s=theta alpha+(1-theta)beta and x_theta=theta x_0+(1-theta)x_1. Convexity at the two points (x_0,alpha y),(x_1,beta y), followed by integrating over y and a change of variables, gives

    G_j(x_theta)/s^(d-1)
       <= theta G_j(x_0)/alpha^(d-1)
                            +(1-theta) G_j(x_1)/beta^(d-1).

Take alpha=G_j(x_0)^(1/d), beta=G_j(x_1)^(1/d); if either is zero pass to the positive-parameter limit. It follows that H_j=G_j^(1/d) is convex. This is a convex-function marginal-root inequality with exponent d, not a log-concavity or Brunn-Minkowski assumption. It is also valid on the interior with a finite one-sided trace H_j(0+) by continuity. In the compactness proof below we recover exactly this property for limiting marginal measures without assuming that their joint limit has a density.

**Scalar lemma.** If H>=0 is convex on [0,infinity), H^d integrable, and its first moment finite, then, for every lambda>0,

    int_0^infty (1-lambda x) H(x)^d dx
       <= (d+2)/(4(d+1)lambda) H(0)^d.                    (3.1)

The first moment hypothesis can be dropped if the negative integral is interpreted as minus infinity. To prove the finite case, integrability and convexity force H to be nonincreasing: any positive secant slope would force positive linear growth to infinity. If H(0)=0 it is identically zero. Otherwise at x_0=1/lambda, H(x_0)<H(0), since equality at positive x would again force a nonzero constant lower bound thereafter. Let L=x_0/[1-H(x_0)/H(0)]>=x_0. The line ell(x)=H(0)(1-x/L) goes through H at zero and x_0. Convexity gives H<=ell on [0,x_0], H>=ell on [x_0,infinity); since H>=0, the second comparison remains true with ell_+. Thus the signed factor 1-lambda x gives

    int (1-lambda x) H(x)^d dx
      <= H(0)^d int_0^L (1-lambda x)(1-x/L)^d dx
      = H(0)^d [L/(d+1)-lambda L^2/((d+1)(d+2))].

Completing the square in L gives (3.1), with unique maximizing L=(d+2)/(2lambda). This comparison remains valid if H(x_0)=0 (then L=x_0). The sharp lemma includes d=1.

Let K=(d+2)/[4(d+1)] and gamma_j>=0 satisfy sum sqrt(gamma_j)=sqrt(K). Put alpha_j=sqrt(gamma_j/K), so sum alpha_j=1. For a finite nonnegative measure M on the closed positive orthant with finite first moment, suppose that **for every j with gamma_j>0** its j-th marginal has density G_j on [0,infinity), no atom at zero, convex nonnegative root H_j=G_j^(1/d), and finite trace G_j(0+). By (3.1) with lambda=1/alpha_j,

    alpha_j int (1-u_j/alpha_j) dM
       <= K alpha_j^2 G_j(0+)=gamma_j G_j(0+).

Sum over the positive indices and subtract the nonnegative first moments in the zero indices, obtaining

    int (1-W) dM <= sum_{gamma_j>0} gamma_j G_j(0+).      (3.2)

For a convex-function density F this is the sharp orthant inequality with facet traces. In particular it works for arbitrary anisotropy, and **no trace assumption is needed on zero-weight facets**. Equality for strictly positive gamma is witnessed by the hinge F=(1-sum u_j/l_j)_+, l_j=(d+2)alpha_j/2, by the beta integrals below. This last assertion is about the limiting orthant, not finite-h attainment.

## 4. Universal upper estimate by anisotropic hinges

Assume all beta_j>0 for now and set gamma_j=beta_j/h_0^2, so sum sqrt(gamma_j)=sqrt(K), and

    l_j=(d+2)/2 * sqrt(beta_j)/sum_i sqrt(beta_i),
    S=sum l_j=(d+2)/2,
    gamma_j=l_j^2/[(d+1)(d+2)].

On D={u>=0,sum u_j/l_j<=1}, use F=(1-sum u_j/l_j)_+. The standard simplex integrals give

    int_D F=prod l_j/(d+1)!,
    int_D W F=prod l_j*S/(d+2)!,
    int_{u_j=0,D} F=prod_{i!=j} l_i/d!,

so

    int_D(1-W)F=sum gamma_j int_{u_j=0,D} F.              (4.1)

Use the original test f(z)=F(z/h_0) at the optimal deficit h(c), taking h_0 S<1. Divide the grouped inequality by h_0^(d+1). The right side is at most the right side of (4.1), because 0<=1-h(c)<=1 and (1-h_0 W)^(k-1)<=1. Rearrangement gives

    h(c)/h_0 * int_D (1-h_0 W)^(k-2)F
       <= int_D W(1-h_0 W)^(k-2)F + int_D(1-W)F
       <= int_D F.

Therefore

    h(c) <= h_0 (1-h_0 S)^(-(k-2)) = h_0+O(h_0^2).       (4.2)

For k=2 this is exactly h(c)<=h_0. For any zero beta_j, increase all zero weights by arbitrarily small positive quantities and apply monotonicity of the cap in reference weights, then continuity of the right side of (4.2). This proves the upper estimate uniformly even at the boundary of the allocation simplex. In particular h_0 is of order sqrt(delta), with constants depending only on k,d,a.

## 5. Compactness on expanding simplices, including singular joint limits

Fix epsilon in (0,1). We prove that h=(1-epsilon)h_0 is feasible for every sufficiently small delta, uniformly in allocation. Suppose not. Choose a sequence of nonnegative weight vectors indexed by nu with delta_nu->0, h_nu=(1-epsilon)h_(0,nu), and nonnegative continuous convex tests F_nu violating (2.1). Write gamma_(nu,j)=beta_(nu,j)/h_(0,nu)^2; by compactness of {gamma>=0,sum sqrt(gamma)=sqrt(K)}, pass to a subsequence gamma_nu->gamma. Some gamma_j>0, but others may be zero. All subsequent subsequences retain these limits.

Let R_nu=1/h_nu->infinity, and define finite volume measures on the closed orthant, extended by zero off W<=R_nu:

    dM_nu=(1-h_nu W)^(k-2) F_nu du.

Since the right side of (2.1) is nonnegative, the positive integral on W<1 is nonzero. Normalize F_nu so that

    int (1-W)_+ dM_nu=1.
    
The strict violation becomes

    1-int (W-1)_+ dM_nu
       > (1-h_nu)/(1-epsilon)^2 sum_j gamma_(nu,j) B_(nu,j),
    B_(nu,j)=int_{u_j=0,W<=R_nu} (1-h_nu W)^(k-1) F_nu du_-j.  (5.1)

In particular the negative moment integral is <=1. For every j with limiting gamma_j>0 the sequence B_(nu,j) is bounded; pass to a subsequence along which it converges to a finite B_j. No bound is required for the other indices.

The measures M_nu have uniformly bounded total mass and are tight. Indeed on W<=1/2 or W>=3/2 their masses are each <=2 by the positive and negative moment bounds. On the intervening shell use

    F_nu(u) <= (4/5) F_nu(u/4)+(1/5) F_nu(4u)

from convexity (u is the indicated convex combination). The scaled shells lie in W<=3/8 and 2<=W<=6. On W<=6 the weight (1-h_nu W)^(k-2) tends uniformly to one and is bounded below by a positive constant for large nu. Integration and the scaling Jacobians therefore bound the remaining shell mass uniformly. For M>1, the mass on W>M is <=1/(M-1) by the negative moment bound. By weak compactness for finite tight measures, pass to M_nu -> M weakly on the closed orthant. The positive test (1-W)_+ is continuous with compact support, and lower semicontinuity of the negative moment gives

    int (1-W)_+ dM=1,
    N_M=int (W-1)_+ dM <= liminf int(W-1)_+ dM_nu <=1.

Thus M is nonzero with finite mass and first moment. It need not have an absolutely continuous joint density: the F_nu may concentrate on coordinate faces of vanishing weight. We now recover the precise marginal property needed in (3.2).

### 5.1 Local cube marginal limits

Fix j with gamma_j>0 and let Q_b=[0,b]^(d-1) in the other coordinates, for positive rational b. Define unweighted marginal functions

    G_(nu,b)(x)=int_{Q_b} F_nu(x,y) dy,

on 0<=x<=R_nu-(d-1)b. These are nonnegative continuous convex functions of x (for d=1 the integral has dimension zero and is F_nu(x)). On every fixed bounded x-interval their integrals are uniformly bounded, because the volume weight tends uniformly to one on the fixed cube/interval product and M_nu has bounded mass. A family of nonnegative convex functions with bounded integrals on each compact interval has locally uniform bounds and Lipschitz bounds on compact subintervals of the interior: Jensen on a short symmetric interval gives the value bound, and convex secant slopes to surrounding intervals give the slope bound. Thus by Arzela-Ascoli and a diagonal subsequence over rational b and the finite set of positive j, we obtain locally uniform convergence on x>0 to finite nonnegative convex functions G_b.

They are monotone in b. Let G(x)=sup_b G_b(x). The local integral bounds, or monotone convergence with the total mass bound, give finite integral over (0,infinity). Hence G is finite everywhere on the open interval: it is convex as the supremum of convex functions, and any interior point lies between two points where G is finite. Thus G is continuous there. For any continuous compactly supported test phi in x>0, the full weighted marginal integral against phi differs from int phi G_(nu,b) only by a term tending to zero at fixed b (the weight tends uniformly to one on the fixed product) and a tail bounded by ||phi||_infinity/(b-1) for b>1 (outside Q_b some coordinate exceeds b, hence W>b). Pass to the limit nu, then b->infinity. This identifies the marginal of M on x>0 with G(x) dx. The same proof is immediate for d=1.

### 5.2 No atom at zero and finite trace

For fixed b, the facet weight tends uniformly to one on Q_b, so

    limsup G_(nu,b)(0) <= B_j.

Indeed its product with the minimum facet weight on Q_b is bounded by B_(nu,j). By convexity between x=0 and x=1,

    G_(nu,b)(x) <= (1-x)G_(nu,b)(0)+x G_(nu,b)(1), 0<=x<=1.

The endpoints on the right are bounded uniformly for large nu, since G_(nu,b)(1) converges. Thus the weighted marginal mass on 0<=x<r<=1 is bounded by a constant depending on b times r, plus the same tail 1/(b-1). The set [0,r) is relatively open in the closed half-line; weak convergence and the open-set inequality imply that the limiting marginal mass there satisfies the same bound. First let r->0, then b->infinity. There is no atom at zero.

For every 0<x<1, take the limit in the convex endpoint inequality to get G_b(x)<=(1-x) B_j+x G_b(1). Taking the monotone supremum over b gives

    G(x) <= (1-x)B_j+x G(1).

Convexity now gives a finite one-sided trace G(0+)<=B_j. We have established the density on the entire half-line (with no missing atom at zero). The integral of G equals the mass of M, which is positive.

### 5.3 Root convexity survives the weak limit

Fix x_0,x_1>0, rational positive alpha,beta, and rational theta in (0,1), and put s=theta alpha+(1-theta)beta. For rational b>0 and sufficiently large nu, every point in the following integrations lies in W<=R_nu. Convexity of F_nu gives, after scaling the other-coordinate cubes,

    G_(nu,s b)(x_theta)/s^(d-1)
       <= theta G_(nu,alpha b)(x_0)/alpha^(d-1)
                      +(1-theta)G_(nu,beta b)(x_1)/beta^(d-1).

All cube indices here are rational, so pass to the already chosen locally uniform limits. Let b->infinity through rationals, obtaining

    G(x_theta)/s^(d-1)
       <= theta G(x_0)/alpha^(d-1)
                              +(1-theta)G(x_1)/beta^(d-1).

The parameters alpha,beta can now be extended to all positive reals by continuity of the explicit coefficients, and theta to all of (0,1) by continuity of G. Choose alpha=G(x_0)^(1/d), beta=G(x_1)^(1/d), passing to the positive limit when needed. It follows exactly as in Section 3 that H=G^(1/d) is convex on (0,infinity). Its finite trace extends it continuously and convexly to zero. This argument works even if the joint measure M is supported on lower-dimensional faces, because the cube integrals retain the full original exponent d. In particular a shrinking zero-weight direction does not spuriously reduce that exponent.

This completes the proof that every positive limiting gamma_j has the marginal property of (3.2), with G_j(0+)<=B_j. Since M is nonzero, its marginal density G_j is not identically zero. The nonnegative convex integrable power H_j must be nonincreasing, hence its trace is strictly positive. Consequently

    sum_{gamma_j>0} gamma_j B_j >0.                        (5.2)

## 6. Contradiction and uniformity

Apply (3.2) to M. The recovered marginals have finite first moments because M does. We get

    1-N_M = int(1-W) dM
          <= sum_{gamma_j>0} gamma_j G_j(0+)
          <= sum_{gamma_j>0} gamma_j B_j.

On the other hand, (5.1), dropping the nonnegative terms in indices with limiting gamma_j=0, using convergence of the other B_(nu,j), and lower semicontinuity of the negative moment, yields

    1-N_M >= (1-epsilon)^(-2) sum_{gamma_j>0} gamma_j B_j.

By (5.2) the two inequalities contradict each other. Thus for every fixed epsilon>0 the cap at h=(1-epsilon)h_0 is feasible for all sufficiently small delta, **uniformly** over the allocation. Together with (4.2), this proves (1.1). The proof is sequential, so it covers arbitrary nested small-weight scales without an extra compactness assumption on positive directions. It does not supply an explicit modulus for the uniform little-o term.

## 7. Research disposition and verification

For any number k>=2 of equally weighted fixed facets, the singular-weight leading coefficient is now exact for every allocation, including zero components. The all-dimensional two-permitted result still covers unequal fixed weights at delta=0, and the previous switched-chord theorem gives the sharp uniform exponent for unequal fixed weights. The leading coefficient for arbitrary unequal fixed positive weights remains open. The earlier polynomial Hessian certificate gives the stronger explicit O(delta) remainder for k=2 near equal vanishing-weight directions. No general finite-weight hinge sufficiency or new original count is asserted. The equal small-weight direction follows also from A22's exact two-class formula; the uniform arbitrary-anisotropy result, marginal-root mechanism, and treatment of singular limits are the present contribution.

The argument is analytic. Scalar algebra checks are in [Lean](../sims/SimplexMarginalRootsAgent18.lean); they are not a formalization of convexity, weak compactness, or measure theory. Independent nonauthor review should particularly check the normalization in (2.1), the exponent in the marginal-root inequality, and the weak-limit passage at zero-weight coordinate faces. External priority remains pending.
