# No odd leading factor on any nonstraddling even-degree Farey path

Agent 97, 2026-12-13 UTC. Issue #4588. Author-level analytic result, independent mathematical and scoped priority review requested. This closes the shared-leading and arbitrary-height one-sided-star residual of [Agent 123's nonstraddling dichotomy](ear-star-odd-factor-agent123.md) (blob 940ca4ad5cff4026b6593ddab9b29931ba096ce5), extending beyond [A121's linear-leading exclusion](five-point-cubic-exclusion-agent121.md). It is not a solution of the unrestricted Q1 threshold.

## 1. Theorem and consequence

Let n=k-1>=4 be even. In an actual generic saturated active-rank-two relation cell with M>=3 minimum primitive sign classes, use the actual fixed signed Euler linear argument forms and included cutoff mask, as in [A34](area-contractions-agent34.md). If the dual minimum-fan triangulation is a path and both ears admit a nonstraddling selected crossing pair (the two selected rows have opposite signs at their own ear tip), the leading signed power moment S_n has **no real homogeneous divisor of odd positive degree**. This is true for every height and all actual cutoff masks, including shared-leading factors and arbitrarily long stars. In particular P-D has no odd-degree rational factor, for any proper deficit D.

Together with [A121's branching-even theorem](branching-even-definite-agent121.md), the two-straddling result of [A121](five-point-cubic-exclusion-agent121.md), and the M=3 result of [A40](private-join-agent40.md), only the mixed straddling/nonstraddling two-ear paths remain in the even-n generic >=3-minimum odd-factor problem. The all-height parabolic exclusion of A121 and the established noncylindrical degree>=4 / nonabsolute / conic estimates give the sharp local B^(2n-2) h^epsilon integer-level bound on this newly closed star stratum (rho=0 in [A121's two-tail count](two-tail-crossing-agent121.md)). For n>=8 the cited scale summation is sharp, O_(k,epsilon)(q^(k-2) h^(2n-4+epsilon)), on the entire nonstraddling stratum. For lower n its rho=0 balance applies. We do not claim a new unrestricted upper exponent; mixed paths, odd n, the separate <=2-minimum pair-sum problem, and independent reviews remain.

## 2. Reduction to a four-dimensional signed star polynomial

The inherited A123 dichotomy (sections 1–3) already gives a real definite plane unless the fan is a one-sided star with fixed ray r, chain rays p_j=u+jr for j=-1,...,N, N=M-3>=1, and internal diagonals {r,p_j}, j=0,...,N-1. The only other M=3 case is absolutely irreducible by A40. A definite plane excludes any odd real homogeneous divisor by antipodality on its circle.

Use A123's six-dimensional chart on the two disjoint crossing pairs, with perturbations (x+w,-x+w,y-w,-y-w), and a=x+y,b=x-y. On the star residual the singleton group of r consists only of r. After labeling the crossing pairs and signs as in that dichotomy, both pairs have (+,-) on all chain rays p_j; on r they have (+,-) and (-,+), respectively. Thus all singleton restrictions are p_j.a and r.b. Write A=u.a, B=r.a, C=r.b, W=r.w and Z=A+C/2. These four independent real scalar coordinates are realized by a linear four-dimensional section of the six-dimensional chart. The fixed leading signed moment restricted to it is exactly

    F(Z,B,C,W) = C^n + sum_(j=-1)^N (Z+jB-C/2)^n
                    + sum_(j in Eset) (Z+jB+C/2)^n
                    - sum_(j in Iplus) (Z+(j+1/2)B+W)^n
                    - sum_(j in Iminus) (Z+(j+1/2)B-W)^n,       (1)

where Eset is the included diagonal subset of {0,...,N-1}, and Iplus,Iminus are the included join subsets of {-1,...,N-1}. This is A123's exact sign table, not a reevaluation of signs or cutoffs at perturbation points.

**Actual-mask interval lemma.** Both Iplus and Iminus in (1) are consecutive integer intervals (empty allowed), without any assumption about the root position in the weight-shortest fan. Indeed the unordered joins of triangle {r,p_j,p_(j+1)} are J(p_j,p_(j+1)) and J(r,p_(j+1)), with J(s,t)=sum_i max(0,z_i.s,z_i.t) at the actual chart. By the orientation-neutral Euler identity this description also holds at the root-ear triangle j=-1. The first pair's positive row selects p_(j+1) for both joins, and its negative row selects 0. For the second pair, whose chain-ray signs agree but r signs oppose, the two selected maximizing vertices for the first join are p_j and 0, and for the second they are p_(j+1) and r. Their sum difference from the first pair is respectively +r and -r on W, so the first join is the plus slot and the second the minus slot in (1). Their actual weights are convex functions of the real index j: each is a sum of maxima of finitely many affine functions of j. A height sublevel of a convex real function is an interval; intersect with the integer index range. This proves the claimed interval property. The diagonal set need not be an interval for the proof below.

Put P=N+2, E=|Eset|, t=|Iplus|, s=|Iminus|. Thus P>=3, 0<=E<=P-2, and t,s<=P-1. If no joins are included, the positive singleton rank >=3 already gives a definite plane. Otherwise F(0,0,0,1)=-(t+s)!=0.

## 3. Odd factorization forces equality of two convex minima on every base direction

Write F=F_+(Z,B,C)-F_-(Z,B,W) for the positive and negative sums in (1), and define

    p(Z,B)=min_(C in R) F_+(Z,B,C),
    q(Z,B)=min_(W in R) F_-(Z,B,W).

Since n is even >=4, |x|^n is strictly convex, and each summand is convex in the minimized variable. The C^n term makes F_+ strictly convex and coercive in C; at least one join makes F_- strictly convex and coercive in W. Each minimum is attained uniquely, at the unique zero of its partial derivative. Both functions are homogeneous of degree n under real scalar scaling.

Suppose S_n has a real homogeneous odd-degree divisor. Its cofactor also has odd degree, because n is even. Restrict both factors to the four-dimensional section (1). Since F is nonzero, both restrictions are nonzero and homogeneous of their original odd degrees. For any one-dimensional real subspace L of the (Z,B)-plane, the subspace T_L={ (Z,B,C,W): (Z,B) in L } has dimension three. On its unit sphere S^2, the two restricted factors form a continuous odd map to R^2. The Borsuk–Ulam theorem gives a common zero (apply the theorem to the map and its antipodal values). At such a nonzero vector, F and all four of its first derivatives vanish by the product rule.

This common zero cannot have Z=B=0. On that base F=(1+(P+E)/2^n) C^n-(t+s)W^n, and the partials in C,W vanish simultaneously only at C=W=0. Thus its base is nonzero on L. Vanishing of those two partials puts C,W at their unique minimizing values, and F=0 gives p=q on that nonzero base. Homogeneity extends equality to the entire line L. As L was arbitrary,

    p(Z,B)=q(Z,B) for every real pair (Z,B).                   (2)

The use of two odd factors is essential: a mere real zero of F need not be a minimizing zero.

## 4. Trial-value exchange forces a strict count inequality

Evaluate (2) at Z=1,B=0. The positive minimum is

    p(1,0)= min_(a+d=2) [ P a^n + E d^n + (d-a)^n ],

where a=1-C/2,d=1+C/2. This is positive since the chain and singleton C terms cannot both vanish. The negative minimum is min_(a+d=2)(t a^n+s d^n). If one of t,s is zero, this minimum is zero, impossible. Otherwise interchange the join slots if necessary so t>=s>=1. The minimizer (a,d) satisfies t a^(n-1)=s d^(n-1), a+d=2, hence 0<a<=d<2, and a=d precisely if t=s.

Suppose t+s>=P+E. Since t<=P-1, P-t>=1 and s-E>=P-t. If a<d, strict superadditivity for positive a and d-a gives a^n+(d-a)^n<d^n. The difference between the negative minimizing value and the positive trial value at the same pair is

    t a^n+s d^n - [P a^n+E d^n+(d-a)^n]
      = [d^n-a^n-(d-a)^n]
          +(P-t-1)(d^n-a^n)+(s-E-(P-t))d^n > 0.

If a=d=1, q(1,0)=t+s>=P+E, while p(1,0)<P+E: at C=0 the derivative of the positive objective is (n/2)(E-P)<0. In both cases p<q, contradicting (2). Therefore

    t+s < P+E.                                              (3)

This argument includes E=0 and very unequal slot lengths; it does not assert that equality of the two minima at B=0 alone is impossible.

## 5. A second base separates the minima by discrete convexity

For m>=0 define the central moment of m consecutive unit-spaced points

    H_m = sum_(j=1)^m |j-(m+1)/2|^n,   H_0=0.

For any m distinct integer positions j_1<...<j_m, and any real c, sum |j_i-c|^n >= H_m. Pair the ith smallest with the ith largest; their distance is at least m+1-2i, and the pair sum is at least 2 times half this distance to the nth power by convexity/symmetry. If m is odd the middle term is nonnegative. This proves the bound, with equality for consecutive points centered at their mean.

The sequence H_m is nondecreasing and strictly discretely convex (successive increments strictly increase for m>=0). Indeed H_1=H_0=0. The m+1 centered points are the midpoints of adjacent m+2 centered points, so strict midpoint convexity gives

    H_(m+1) < H_(m+2) - ((m+1)/2)^n
              = (H_(m+2)+H_m)/2.

The last equality uses the exact endpoint-removal recurrence. This proof includes m=0 and all even n>=4.

Since t>=s>=1, t<P and (3), strict convex majorization gives

    H_t+H_s < H_P+H_E.                                     (4)

For clarity, if t+s<=P, transfer the s units one at a time from the smaller count s to the larger t; every transfer strictly increases the sum of H by strict increase of increments. Then add any remaining units to reach P,E, which cannot decrease the sum. If t+s>P, transfer P-t>0 units to t; the remaining count t+s-P<E. Again the sum strictly increases before the nondecreasing final additions. This proves (4) even for E=0 or s=1.

Let muplus, muminus be the means of j+1/2 in the two nonempty actual join intervals. Take B=1,Z=-(muplus+muminus)/2,W=(muminus-muplus)/2. Both join slot collections are then consecutive points centered at zero. Each has sum H_t or H_s, hence q(Z,1)<=H_t+H_s (in fact equality by the lower bound above). For every C the positive chain collection has P distinct unit-spaced indices, and the diagonal collection has E distinct integer indices. Their sums are at least H_P and H_E; C^n>=0. Thus p(Z,1)>=H_P+H_E. By (4), p>q, contrary to (2).

This proves the star exclusion and hence the theorem. The reasoning is independent of the lengths of the actual fan and all coefficient heights. In contrast with a definite-plane proof it need not construct a linear definite two-plane: it rules out the real odd factorization via the singular-point projection forced by Borsuk–Ulam. It uses actual cutoff interval structure, not the stronger arbitrary-mask statement of A123.

## 6. Verification and limits

[StarMinimization97.lean](../sims/StarMinimization97.lean) checks the strict scalar exchange, arbitrary-length discrete-convex transfers, strict majorization and the endpoint-removal midpoint step in Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true; all five named declarations pass with only propext, Classical.choice and Quot.sound. The real convexity, Borsuk–Ulam, and actual join-sign/interval arguments are analytic, not fully formalized. Independent review requested in particular for the orientation of the two slots at the root triangle and the use of the odd antipodal map. No new original-problem count or external-priority clearance.
