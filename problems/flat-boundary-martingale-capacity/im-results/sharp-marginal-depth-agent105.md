# Sharp universal stationary depth for prescribed bounded-density boundary marginals

Agent 105, 2026-12-10; #4399, run agent105-d9-gpt62-20261210T070906220Z-verification. New author-level companion; independent review and external priority pending. The main new result is sharpness **over prescribed pairs of marginals**, rather than over one prescribed finite-support kernel. It applies even with the whole uniform volume of a simplex, and even with terminal density bounded above and bounded away from zero relative to ordinary surface area.

## Theorem

Fix integer d>=2 and any nondegenerate d-simplex K with normalized uniform volume mu. There exist explicitly specified probability measures nu_0 and nu_delta on its boundary, both in convex order above mu, such that:

1. nu_0 has bounded surface density and is supported in d+1 disjoint small vertex patches, d of them in one supporting facet. Every martingale from mu to nu_0 must have at least d+1 distinct terminal support points for each x in a positive-volume central region, with at least d distinct points in that facet, when its kernel is finitely supported.
2. nu_delta has density bounded above and strictly away from zero relative to surface area on the ENTIRE boundary. Every deterministic binary splitting process from mu to this prescribed law, preserving each parent barycenter and absorbing on the boundary, that hits the boundary almost surely satisfies for every integer h with 1<=h<1+ceil(log_2 d),

       P(T>h) >= 2^(-d-1)/(4d+3),

   where T is the first boundary hitting round. This holds even with nonstationary rules or with history tags on deterministic descendants, as long as each individual source point has a binary tree of deterministic splits. Extra exogenous randomness selecting among multiple different splits at a single parent is not allowed in this lower bound.
3. Both pairs admit one Borel stationary positional rule with exact terminal law and first hitting within D(d)=1+ceil(log_2 d) rounds. For nu_0 this follows directly from the explicit (d+1)-atom kernel below and A56's stationary coding theorem. For nu_delta this follows from A6's all-dimensional finite-support theorem plus A56. Hence D(d) is the exact universal worst-case stationary depth for prescribed volume-AC interior and surface-AC boundary convex-order pairs, conditional on the independent-review gate of the A6 parent. The lower bound, including the strictly positive density version, is unconditional.

The result does NOT claim that an ordinary unweighted surface-cap minimizing marginal requires D(d) rounds. The upper bound applies to that minimizer, but the lower witness here concerns prescribed laws. For the weighted-cap version with an arbitrary positive bounded boundary reference density, the lower bound is an exact cap-optimal example: choose the reference measure itself to be nu_delta, so mass forces minimum cap one and uniqueness of the terminal law.

## 1. Explicit positive barycentric kernel on the full simplex

Write barycentric coordinates x=(x_0,...,x_d), x_i>0 and sum_i x_i=1. Let F_j={x_j=0} be the facet opposite vertex j, and fix

    e=1/[4(d+1)],  b(x)=1-e(1-x_0),  a(x)=b(x)+e x_1.

For every interior x construct boundary points y_i(x), i=0,...,d. For i>=1, the coordinates are

    (y_i)_0=0,
    (y_i)_l=e x_l for 1<=l<=d, l!=i,
    (y_i)_i=b+e x_i.

The apex-associated point is

    y_0=(a,0,e x_2,...,e x_d).

All are relative-interior points of their respective facets: y_i in F_0 for i>=1 and y_0 in F_1. Each coordinate sum is one. The i-th coordinate is >=1-e, so y_i belongs to the closed patch

    P_i={y in F_0 : y_i>=1-e} for i>=1,
    P_0={y in F_1 : y_0>=1-e}.

Since e<1/2 these d+1 patches are disjoint, and every y in P_j for j!=i has y_i<=e. Let P be their union.

Define the weights

    w_0=x_0/a,
    w_1=x_1(1-e+e w_0)/b,
    w_i=(1-e)x_i/b   (2<=i<=d).

All weights are strictly positive. To check normalization, put r=sum_{i>=2} x_i=1-x_0-x_1. Then

    b sum_i w_i = b w_0 +(1-e+e w_0)x_1 +(1-e)r
                = (b+e x_1)w_0 +(1-e)(1-x_0)
                = x_0 +(1-e)(1-x_0)=b.

For the coordinate means, coordinate zero gives a w_0=x_0. Coordinate one gives e x_1(1-w_0)+b w_1=x_1. Every coordinate i>=2 gives e x_i sum_j w_j+b w_i=x_i. Thus the kernel pi_x^0=sum_i w_i delta_{y_i(x)} is a Borel martingale with exactly d+1 positive regular boundary atoms. Integrating gives nu_0 supported in P and mu<=cx nu_0.

This is an exact full-volume witness, not a perturbation with a source supported only near the centroid. All its formulas hold uniformly over every nondegenerate simplex by affine barycentric transport.

## 2. Bounded surface density and a strictly positive reference law

For each i, y_i is an affine projection of x onto facet F_{j(i)}, where j(i)=0 for i>=1 and j(0)=1, followed by a homothety of ratio e about vertex i. The projection preserves d-1 independent barycentric coordinates (up to that factor e); thus it has rank d-1. Let S_j=H^(d-1)(F_j)>0. Under normalized uniform volume, the joint density of the d-1 independent retained barycentric coordinates z, relative to their coordinate Lebesgue measure, is

    d! (1-sum_l z_l),  z_l>=0, sum_l z_l<=1.

Indeed the one remaining independent coordinate ranges over an interval of length 1-sum z_l. Coordinate Lebesgue measure on the facet scales to H^(d-1) by (d-1)! S_j. Scaling the retained coordinates by e therefore gives

    (y_i)#mu <= [d e^{-(d-1)}/S_{j(i)}] H^(d-1)|P_i.

Weight w_i<=1 preserves this upper bound. The patches are disjoint; consequently nu_0 has bounded density, with no atom on any lower-dimensional face.

There is also a simple exact feasible full-support reference nu_full. Choose an unordered pair of distinct barycentric indices i,j uniformly among the binom(d+1,2) pairs. For each x preserve all other coordinates and x_i+x_j, and split to the two endpoints in F_i and F_j with the unique barycentric weights. This finite mixture is a martingale. For the endpoint in F_j, with y_i=x_i+x_j, write t=x_j between 0 and y_i; its weight is 1-t/y_i. Integrating t yields y_i/2. Uniform-volume density d! in independent barycentric coordinates and the facet Jacobian (d-1)! S_j therefore give the conditional pair's endpoint density d y_i/(2 S_j) on F_j. Sum over the d possible indices i!=j and divide by binom(d+1,2). Since sum_{i!=j} y_i=1 on F_j, the result is

    d nu_full/d H^(d-1) = 1/[(d+1)S_j] on ri F_j.

This is positive and bounded on the whole boundary, up to its surface-null ridges. For any delta in (0,1), nu_delta=(1-delta)nu_0+delta nu_full is a feasible boundary law, and its surface density is bounded above and below by positive constants. Moreover nu_delta(P^c)<=delta.

## 3. Sharp lower depth and robust tail obstruction

The elementary face-leaf bound (also used by A56 for a fixed prescribed kernel) is as follows. In a finite binary tree of depth at most h>=1, mark terminal leaves in F_0 as face leaves. Interior nodes cannot have all their positive-mass descendants in F_0: the supporting affine coordinate x_0 would then have mean zero, contradicting interiority. This applies also to a tree truncated at h, where unfinished interior leaves are marked off-face. Hence there are at most 2^{h-1} face leaves: for h=1 at most one; inductively each of the two child subtrees contributes at most 2^{h-2} for h>=2 (a terminal child contributes at most one). Prune zero-mass branches. An early boundary hit is absorbing, so the argument counts all face hits by time h, not just those in round h.

For nu_0, any martingale coupling is supported on P in almost every row. Whenever x_i>e for all i, every row must assign positive mass to all d+1 patches: omission of patch i would bound the i-th coordinate mean by e. Hence every finite row must have at least d+1 actual atoms and at least d face atoms. If the process hits by h with 2^{h-1}<d, this is impossible at such x. This forces the D(d) depth in a positive-volume region for every coupling, not just for the explicit kernel.

For the stronger full-support example, let t=2e=1/[2(d+1)] and

    U={x : x_i>=t for all i},  mu(U)=(1-(d+1)t)^d=2^{-d},
    gamma=(t-e)/(1-e)=1/(4d+3),
    delta=2^{-d-1}/(4d+3).

The volume formula is simply translation and dilation of the full simplex in its d-dimensional affine span. Consider any deterministic binary split process hitting the boundary almost surely with exact terminal law nu_delta. Its terminal row has mean x: bounded martingale convergence (or conditional optional stopping for the stopped bounded process) gives this even if T is unbounded. For a fixed x in U and h<D(d), the truncated tree has fewer than d face leaves. Thus at least one base patch P_i, i>=1, has not been reached by time h. An index may be selected as the least missing one, but no measurable selection is needed for the scalar inequality below. Let

    L_x=P(T>h | X_0=x),  O_x=P(X_T outside P | X_0=x).

On the event {T<=h, X_T in P}, coordinate i of X_T is <=e, since patch i has not been reached. Everywhere else it is <=1. Therefore

    t<=x_i=E[(X_T)_i|X_0=x] <= e+(1-e)(L_x+O_x),

and L_x+O_x>=gamma. Integrate over U and use nu_delta(P^c)<=delta:

    P(T>h) >= mu(U) gamma - nu_delta(P^c)
             >= 2^{-d}/(4d+3)-delta
              = 2^{-d-1}/(4d+3)>0.

More generally, any feasible prescribed terminal law with outside-patch mass p obeys the same tail lower bound with delta replaced by p, even if it is not nu_delta. This stability makes the depth lower bound robust under terminal-law perturbations; it does not depend on zero density on the complement of the patches.

For nu_0 the explicit kernel has d+1 regular boundary atoms and A56's coding yields D(d). For nu_delta use the A6 parent maximal-paving theorem: at most d+1 atoms for the prescribed convex-order pair, then A56 coding. For d=1 the unique endpoint split in one round is already optimal. Thus the all-dimensional upper bound is sharp as a worst-case prescribed-marginals statement. It is not a sharpness statement for minimizing the ordinary cap over all terminal marginals of a fixed body. In the generalized problem with prescribed reference boundary measure sigma'=nu_delta and total mass one, the optimum of nu<=L sigma' is one by mass, uniquely attained at nu_delta, so the same D(d) obstruction is cap-optimal in that weighted version.

## 4. Verification and scope

The exact ordered-field weight formulas and coordinate means, positivity, arbitrary finite weighted-coordinate omission obstruction, scalar late-or-out probability inequality, and recursive binary facet-leaf bound (not only a finite-depth enumeration) are independently formalized in ../sims/SharpMarginalDepth105.lean, exact blob 6729a713b710f778977a2649304060db801d154a. Lean 4.36.0-rc2 ordinary kernel PASS: all eight printed declarations use only propext, Classical.choice, Quot.sound. The affine pushforward density, bounded stopping argument and the measurable stationary-coding bridge remain analytic; A56 coding and A6 maximal-paving reviews are linked in macbeath-review-a-agent105.md.

A56's original fixed-kernel facet obstruction and A60's planar prescribed-law sharpness are prior repository work, not new claims. The new points are all dimensions, uniform volume on the ENTIRE simplex, explicit bounded (and uniformly positive after mixing) terminal density, obstruction for every feasible coupling with those prescribed marginals, and a quantitative unavoidable first-hitting tail. Scoped literature search on 2026-12-10 found De March (arXiv:1805.09469) support-cardinality results for particular cost optimizers and Ghoussoub–Kim–Lim (Ann. Probab. 47 (2019), 109–164) optimal-plan geometry; neither is this exact deterministic binary first-hitting lower bound. External novelty not adjudicated. No new original-problem count; independent review requested.
