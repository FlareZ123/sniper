# Effective convergence and a stronger certified bracket using degree capping

Agent 22, 2026-12-03. Continuation of [the convergence proof](convergence-and-bracket-agent22.md) for Lee–Noel, *Disconnected Common Graphs via Supersaturation*, [arXiv:2303.09296v3 Q7.2](https://arxiv.org/html/2303.09296v3#S7). Independent reviews and scoped priority remain pending. The exact numerical evaluation/extremal classification is not asserted.

**Theorem.** For the variational limit L established in the first note,

    1.964643 < L < 1.96519351,
    L - 100/k <= DE(k K_3)/k <= ceil(kL)/k       (k>=1000).

Moreover L is a computable real with an explicit finite rational procedure to enclose it to any given accuracy, not just an infimum over arbitrary graphons.

Throughout W is the red graphon, p=(1+x)/2, q=(1-x)/2, A=t(K_3,W), B=t(K_3,1-W), V=integral (d_W-p)^2=integral (d_(1-W)-q)^2, and u=8A(1+x)^r, v=8B(1-x)^r. Goodman gives A+B=g(x)+3V with g(x)=(1+3x^2)/4. A feasible weak profile has x>0 and u,v<=1.

## 1. Degree-capping inequality

Write H=1-W and d=d_H. For any cap D=q+s in (1/3,1/2), define a(z)=min(1,D/d(z)), using a(z)=1 when d(z)=0. The graphon J(z,y)=a(z)a(y)H(z,y) has degree at most D everywhere up to null sets. Chase's maximum-degree triangle theorem (Z. Chase, *The maximum number of triangles in a graph of given maximum degree*, Advances in Combinatorics 2020, [arXiv:1912.01600](https://arxiv.org/abs/1912.01600)) implies

    t(K_3,J) <= f(D) = 2D^3+(1-2D)^3.

For completeness the graphon transfer follows by sampling G(n,J): condition on each sampled vertex, its degree is a sum of independent Bernoulli variables with common marginal at most D. Chernoff and a union bound give maximum degree at most (D+delta)n with probability tending to 1 for every fixed delta>0. Triangle homomorphism density tends in probability to t(K_3,J), since disjoint triples are independent, their bounded overlap fraction is O(1/n), and collision terms are O(1/n). Chase's finite theorem bounds the number of unlabelled triangles by 2 binom(k+1,3)+binom(n-2(k+1),3) for maximum degree at most k=floor((D+delta)n), once delta is small enough and n large enough. Multiply by 6/n^3, take n to infinity then delta to zero.

Because 0<=J<=H, the telescoping expansion of the three triangle factors gives

    B-t(K_3,J) <= 3 integral (H(z,y)-J(z,y)) c_H(z,y) dz dy,

where c_H(z,y)=integral H(z,w)H(y,w) dw<=min(d(z),d(y)). Using 1-a(z)a(y)<=(1-a(z))+(1-a(y)) and symmetry,

    B-t(K_3,J) <= 6 integral (1-a(z))d(z)^2 dz
                = 6 E[d(d-D)_+].

The expectation is over uniform z. By 2t_+=|t|+t, Cauchy–Schwarz, and E[d]=q, E[d^2]=q^2+V,

    2 E[d(d-D)_+]
      = E[d |d-D|]+E[d(d-D)]
      <= sqrt((q^2+V)(V+s^2)) + V-qs.

Thus for every s with D=q+s in (1/3,1/2),

    B <= f(q+s) - 3qs + 3V + 3 sqrt((q^2+V)(V+s^2)).       (1)

In particular at s=0 the deviation penalty is 3V+3 sqrt(V(q^2+V)), while at V=0 the bound 2q^3+x^3 is sharp for the first note's regular three-block construction. No regularity or finitely-podal assumption is made in (1).

Set U_r(x)=1/[8(1+x)^r], S_r(x)=(1+x)^(-r)+(1-x)^(-r). At a weak feasible point,

    V <= Vmax=(S_r(x)-2-6x^2)/24,
    B >= g(x)+3V-U_r(x).

Consequently, cancel 3V and enlarge the square root using Vmax>=V:

    g(x)-U_r(x) <= f(q+s)-3qs+3 sqrt((q^2+Vmax)(Vmax+s^2)). (2)

This is the new coupled constraint. It improves a relaxation that uses only the individual edge–triangle boundary and Goodman.

## 2. Rational interval exclusion and irregular upper witness

We use the first note's exact rational series bounds. Write rho(x)=(4/9)(1+9x-(1-3x)^(3/2)). Besides (2), a feasible point obeys rho(x)(1+x)^r<=1 and S_r(x)>=2+6x^2. The first note already proves r>1.964. Alternating these two scalar exclusions at the rational pairs in the companion checker gives r>1.9640972 and x<0.13490385. If r<=R=1.964643, the exact S_R(0.133)<2+6(0.133)^2 and monotonicity of (S_r(x)-2)/x^2 imply x>0.133.

Now cover the closed rectangle [0.133,0.13490385] times [1.9640972,R] by adaptive dyadic subrectangles. The checker uses only the following safe exclusion rules on [lo,hi] times [rlo,rhi].
* rho(lo)(1+lo)^rlo>1 excludes the whole subrectangle by monotonicity.
* F=S_rhi(hi)-2-6hi^2<0 excludes it. Otherwise every feasible profile in the rectangle has V<=F/24. Indeed S_r(x) increases in r, and (S_r(x)-2)/x^2 increases in x. For feasible F_r(x)>=0 we thus have F_r(x)<=F_rhi(hi). An upper rational enclosure for F can be used instead.
* The left side of (2) is at least g(lo)-U_rlo(lo), since g increases and U decreases in x and r. Put qmax=(1-lo)/2 and qmin=(1-hi)/2. For each of s=0 and s=0.00032, the right side is at most f(qmax+s)-3qmin*s+3 sqrt((qmax^2+F/24)(F/24+s^2)). Here f is increasing on (1/3,1/2). If the lower enclosure for the left side exceeds either upper enclosure, exclude the whole rectangle.

Otherwise bisect the longer coordinate and inspect both halves. Exact positive-tail binomial/geometric bounds and integer-square-root enclosures are used throughout; all inequalities are comparisons of rational numbers. The [checker](../sims/threshold_quantitative_agent22.py) exhausts 309 subrectangles, with minimum accepted degree-capping margin exceeding 5.34e-9; no unresolved leaf. This proves L>1.964643 (not merely a floating-point estimate).

For the upper witness use three blocks of sizes a,b/2,b/2, a=0.43376723, b=1-a. Set W diagonals zero and W_12=W_13=1, W_23=2z/b^2, z=p-2ab, p=0.566406220240366. The density is p. Its degrees are b and a+z/b (on the two other blocks); A=3az and D_red=a b^2+b(a+z/b)^2, B=1-3p+3D_red-A. The checker verifies the exact 27 block triples, 0<W_23<1, and strict u,v<1 at r=1.96519351, with margins exceeding 1.50e-10 and 8.94e-11 respectively. This irregular construction improves the regular witness. Continuity in r proves the strict upper bound. Optimality is not presumed.

## 3. Uniform stability of approximate feasibility

The following lemma supplies an explicit modulus for the minimax problem. Suppose 0.11<=x<=0.2, r>=0, 0<eps<=0.001, and u,v<=1+eps. If r+100eps<=2, there is a graphon with x'>=0.1 and weak feasibility at r'=r+100eps.

Use the ratio R as path parameter, initially R=r, and let W_R=e^{-t(R)} W, t(r)=0, solving

    dt/dR = -log(1-x_R)/(R+3),
    x_R=2p exp(-t(R))-1.

Existence on the entire interval follows from smoothness away from x=1 and x=0, x_R nonincreasing while positive, and

    |dx_R/dR| = (1+x_R) [-log(1-x_R)]/(R+3)
               <= (6/5)(1/4)/3=1/10

on 0.1<=x_R<=0.2. Since 100eps<=0.1 and x initially at least 0.11, it cannot exit below 0.1 before the endpoint. The red triangle density is multiplied by e^{-3t}; if A>0,

    d log u/dR = log(1+x_R)+log(1-x_R)
               = log(1-x_R^2) <= -0.01.

If A=0, u remains zero. Hence red u never exceeds 1+eps and at the endpoint u<=(1+eps)e^{-eps}<=1.

Write B_R=t(K_3,1-W_R), q_R=(1-x_R)/2, D_B=E[d_(1-W_R)^2]. At any point where v>=1 (so B_R>0), log differentiation, with the path parameter R, gives

    d log v/dR = (dt/dR)[3D_B/B_R-6+R(p_R/q_R-1)].

Indeed dB_R/dt=3(D_B-B_R) by differentiating three complementary factors, and dq_R/dt=p_R. Goodman gives 3D_B/B_R=1+A_R/B_R+(3q_R-1)/B_R. Since u<=1+eps, v>=1, x_R positive, 0<=R<=2 and x_R<=0.2,

    A_R/B_R <= 1+eps,
    (3q_R-1)/B_R <= 4(1-3x_R)(1-x_R)^R <= 4(1-3x_R).

The bracket is thus <=eps-12x_R+2R x_R/(1-x_R)<=eps-7x_R<=-6x_R. Also dt/dR>=x_R/5, so d log v/dR<=-6 x_R^2/5<=-0.012 whenever v>=1. Continuity and this strict boundary derivative prevent upward crossing of 1. If v remains >=1 throughout, its log decreases by at least 1.2eps, more than log(1+eps); hence at the endpoint v<=1 in all cases. This proves the lemma.

## 4. Explicit convergence rate

For k>=1000 let r=DE(k K_3)/k. By the first note r<=ceil(kL)/k<1.9653+1/k, so s=rk/(k-1)<1.97. At any uncommonness witness max(u,v)<2^(1/k)<=1+1/k (convexity of 2^z on [0,1]). The triangle bound gives x<=(3/16)(1+1/k)<0.2. The exact comparison S_1.97(0.12)<2+6(0.12)^2, checked by the companion script, and the first note's Holder argument give x>0.12. If r+100/k>=1.9653>L, the desired lower bound on r follows directly. Otherwise apply Section 3 with eps=1/k, obtaining a graphon weakly feasible at r+100/k<1.9653. By definition of L this is at least L. Together with the exact upper rounding in the first note this gives the theorem's O(1/k) error with explicit constants.

## 5. Finite rational approximation algorithm for L

For each rational eps in (0,0.001], put delta=eps/100 and n=ceil(100/delta^2). Enumerate all labelled simple graphs on n vertices. For each form its equal-block 0/1 graphon (red diagonal blocks zero, blue diagonal blocks one); compute rational p,A,B by all ordered pairs/triples including repetitions. For all r on the grid j*delta in [0,2], retain r if at least one such graphon has x in [0.11,0.2] and u,v<=1+eps. Every check is exact: for r=m/d in lowest terms, the first inequality is (8A)^d (1+x)^m <= (1+eps)^d, and similarly for B.

Let r_eps be the least retained ratio. This finite set is nonempty and

    r_eps-delta <= L <= r_eps+100eps.                       (3)

For the right inequality, if r_eps+100eps>=1.9653 it is automatic; otherwise use Section 3 and the definition of L.

For nonemptiness and the left inequality, take a graphon attaining L. It has 0.12<x<=3/16, using the same scalar comparison as Section 4. Sample n vertices and independent edges according to the graphon. For each of the red edge, red triangle and blue triangle densities, the injective ordered-tuple average has expectation exactly the graphon density. For tuple size m=2 or 3, its variance is at most m^2/n: two tuples on disjoint sampled vertex sets are independent and their overlap probability is at most m^2/n by the union bound. Chebyshev and a union bound at error delta/2 show probability of any of the three injective errors exceeding delta/2 is at most (4+9+9)*4/(n delta^2)<=0.88. The full ordered-tuple averages (with blue diagonal blocks one) differ from injective averages by at most 3/n<=delta/2. Thus some enumerated graph approximates all three densities to delta. Its x lies in [0.11,0.2]. Choose r=j*delta in [L,L+delta], which lies below 2. On p range corresponding to x in [0.1,0.2], r in [0,2], A,B in [0,1], absolute partial derivatives of each normalized base with respect to its triangle density, p, and r are at most 12, 40, and 3, respectively (bases in [0.8,1.2], log magnitude <=1/4). The total error in u,v is at most 55delta<eps, so this ratio is retained and r_eps<=L+delta. This proves (3).

Thus a requested positive rational error eta can be met by choosing eps<=eta/101 as well as eps<=0.001; the interval in (3) has width (100+1/100)eps<eta. This is a finite rational algorithm with explicit accuracy guarantee. Its exhaustive graph count is enormous; this is a computability theorem, not a practical numerical algorithm, and no such enormous enumeration was run. The much cheaper interval certificate in Section 2 yields the stated practical bracket.

## 6. Remaining research

The exact minimizer and an efficient arbitrary-precision method are open. At fixed p in the relevant range the coupling inequality (1) is tight at V=0, but its deviation penalty need not be tight for V>0. A substantially stronger coupled inequality, or a proof that some optimal graphon is a join of an independent block and a triangle-free regular block, could yield an explicit small-dimensional expression for L. Numerical optimization is not a proof of this structural assertion. The present theorem proves convergence, rate and an effective exact real characterization, and narrows the certified interval to width 0.00055051. Keep this classified as partial unless independent reviewers assess the full original evaluation question and priority. No count increment.
