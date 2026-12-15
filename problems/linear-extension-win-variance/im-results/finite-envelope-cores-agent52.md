# Finite envelope: exact all-order domination from small cores and one incomparable

Agent 52, 2026-12-14. Author-level companion partial theorem, not a new original-problem count. Original Kahn conjecture follows from prior continuous result ([main proof](sharp-window-variance-agent52.md)).

For odd m put L_m(n)=(m+1)(n-m)/(8(m+2)). The proposed finite envelope is V/W <= max_{m odd,1<=m<=n} L_m(n), where V is rank variance, W expected discrete insertion window. Every such line is attained by a marked middle of an m-element chain disjoint from any poset of order n-m. This note proves the upper envelope for two infinite families, not general posets.

## Affine extension and slopes

Let a marked core Q of r elements contain x, and P be its disjoint union with any unrelated poset of n-r elements. Use core order-polytope statistics H=E T, D=H(1-H), A=Var T, B=E G, where T is the continuous coordinate of x and G its continuous comparable window. The independent disjoint factor leaves H,A,B unchanged. The order-statistic bridge is

    V_n=(n+1)((n+2) A-D), W_n=(n+1)B,

hence V_n/W_n=((n+2)A-D)/B is affine in n.

Write m for the size of the block of elements comparable with x, including x. A slope bound is B>=2/(m+1). In the deletion order polytope let S(g)=Pr(G>=g), before biasing by the gap. At u=1-g, scale all predecessor coordinates and all complemented successor coordinates by u, leaving incomparables unchanged. The scaled domain has Jacobian u^(m-1); its condition max(predecessor)+max(complemented successor)<=1 is fixed, as are all within-class constraints. The only possible cross constraints, predecessor < incomparable and incomparable < successor, relax as u decreases. Thus S(g)/(1-g)^(m-1) is nondecreasing. Compared to the probability density proportional to (1-g)^(m-1) on [0,1], tilt by this ratio; monotone covariance gives E g under the density proportional to S at least 1/(m+1). Since the full-polytope gap law is deletion gap length biased, B=2 integral(g S(g))/integral(S(g))>=2/(m+1). The m=1 case is immediate (B=1).

The continuous inequality A<=D B/(2+B) and D<=1/4 now give A/B<=(m+1)/(8(m+2)). For an even core order r, if m<=r-1 this implies slope at most that of L_(r-1). If m=r then rank j is fixed and T is Beta(j,r+1-j). Hence A/B=j(r+1-j)/(2(r+1)(r+2)) <= r/(8(r+1)), since the maximal product for even r is r(r+2)/4. For odd r the general slope bound is at most that of L_r. Every r-element core line has slope at most L_q, where q is the largest odd integer <=r.

## Theorem A: finite certification of infinite enlargements

Neighboring odd-block lines L_j and L_(j+2) cross exactly at n=(j+3)^2-3, for odd j>=1. Their slopes and crossing locations strictly increase, so the upper envelope of L_1,L_3,...,L_q consists of these consecutive lines in this order. An affine core line is below the restricted envelope for all n>=r if it is below at n=r and at each crossing >=r, and its tail slope is at most the last slope. Testing all crossings is also sufficient, even ones smaller than r.

The exact C++17 certificate [window_core52.cpp](../sims/window_core52.cpp) checks these endpoints and tail slope over every naturally labelled forward transitive poset of sizes 2 through 8 and all marks (every finite poset has a linear-extension labeling). If e is the number of linear extensions, s=sum(rank), v=e*sum(rank^2)-s^2 and w=sum(window), the affine line numerator/denominator are

    U=(r+1)*v+s*((r+1)*e-s),
    Q=(r+1)*(r+2)*e*w,
    C=2*U-(r+2)*s*((r+1)*e-s),
    V_n/W_n=(U*n+C)/Q.

Integer inequalities, with 128-bit widened products and no numerical approximations. The program completed through 8 without assertion failure (2,902,130 forward posets; 23,109,686 marks), see [output](../sims/window_core52-n8.txt). The r=1 case is exactly L_1. Therefore **if the comparability-graph component containing the mark has at most eight elements, V_n/W_n <= max_{m odd,1<=m<=n} L_m(n) for every n**, with arbitrary unrelated poset on remaining elements. In fact one may use only odd m <= the component size in the bound. The same holds for any specified core of size at most eight, whether connected or not.

The four scalar identities/interpolation implications in [WindowCore52.lean](../sims/WindowCore52.lean) check in Lean 4.36.0-rc2 with --error=hasSorry and -DwarningAsError=true; only standard axioms (propext, Classical.choice, Quot.sound). The poset enumeration and probability transfer are not kernel formalized.

## Theorem B: one incomparable, arbitrary core size

Suppose the core comprises the m-element comparable block C containing x, and exactly one element y incomparable with x; the rest of the full poset is unrelated to the core. Then the same proposed finite envelope holds, for every m,n.

Proof. Fix a linear extension of C. The mark has fixed rank j=|D(x)|+1 in C. Legal slots for y are l+1,...,r', with l<=j-1 and r'>=j+1 (sentinels l=0,r'=m+1). L=r'-l is between 2 and m+1. Both slots immediately adjacent to x are legal. The uniform core extension first samples the extension of C with probability proportional to L, then picks a slot uniformly. Let p be the unconditional probability y is before x and a=E_*[1/L] under the length-biased extension law. The core rank is j+Bernoulli(p), v0=p(1-p)<=1/4, w0=2+2a: precisely the two immediately adjacent insertion slots increase the original comparable-block window by one. H=(j+p)/(m+2) gives D<=1/4. The affine extension principle now yields

    V_n/W_n=((n+2)*v0+(n-m-1)*(m+2)*D)/(2*(1+a)*(m+3))
           <=(n-m)/(8*(1+a)).

Here n>=m+1 and (n+2)+(n-m-1)(m+2)=(m+3)(n-m).

If m is odd, L<=m+1 gives a>=1/(m+1), proving domination by L_m(n). If m is even and y has a genuine relation to C, at least one slot is excluded in EVERY extension, so L<=m and a>=1/m. Thus the ratio is <=m(n-m)/(8(m+1))<L_(m-1)(n). Finally, if y is unrelated to C, T is Beta(j,m+1-j), B=2/(m+1), and the ratio is (n-m)*j(m+1-j)/(2(m+1)(m+2)). For even m the product is at most m(m+2)/4, again giving domination by L_(m-1)(n). For odd m the balanced product gives L_m. A core with no incomparable is covered by the same factorized calculation.

## Stronger conjectural inequality and failed approaches

For all marked posets let m be the comparable-block size including x. The strengthened inequality 8(m+2)V <= (m+1)(n-m)W is **false** in general: the exact ten-element counterexample in [the follow-up note](stronger-bound-counterexample-agent52.md) has m=7 and ratio 774/767 > 1. Theorem B remains valid for the one-incomparable-core class, but cannot be generalized to arbitrary interacting incomparable elements. The weaker finite envelope remains open; this counterexample does not refute it.

A tempting discrete analog of continuous slice monotonicity is false. Use zero-based labels, mark 6, strict predecessor bitmasks [0,0,0,0,1,1,7] on seven elements. Let Z be number of incomparable elements preceding the mark, and A_d=rank-q-1. Enumeration of the 532 extensions gives counts/sums by Z=0,1,2,3 respectively (36,0), (96,36), (160,132), (240,292). Therefore E[A_d|Z]/Z falls from 33/80 at Z=2 to 73/180 at Z=3. Even the combined tilted covariance inequality is false: on five elements with masks [0,0,0,1,7], mark 0, t=2 incomparable elements, 18 extensions, sum Z=14, variance numerator 200, sum A_d=sum B_d=14, covariance numerators Cov(Z,A_d)*18^2=200 and Cov(Z,B_d)*18^2=-124, one has

    (200+124)*14*(36-14) < 200*14*2*18.

This contradicts the hoped-for lower bound Cov(Z,A_d-B_d) >= Var(Z)*E[A_d]*t/(EZ*(t-EZ)). Do not use either discrete monotonicity in a proof. A stronger standalone continuous comparison Var(T)<=H(1-H)/(m+2) is also false: take mark x, another isolated-to-x element y, their common successor, and four completely isolated elements (seven elements, m=2). Exact values e=1680, sum(rank)=5040, vnum=6773760 violate the corresponding cleared inequality.

The comparable-count bound and exact global finite envelope remain open. Any counterexample to the envelope has marked connected core of size at least nine and at least two interacting incomparable elements. Theorem A's finite lifting and Theorem B's analytic classification provide stronger exclusions than a finite n census.
