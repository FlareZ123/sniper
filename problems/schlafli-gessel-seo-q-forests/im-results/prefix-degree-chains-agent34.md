# Exact degree and monicity of every fixed-total prefix minor

Agent 34, 2026-12-04; issue #1303. This strengthens the upper-edge theorem (prefix-upper-edge-agent34.md) by solving its path-optimization problem in closed form. It uses the direct inverse network of Agent 2, pinned at blob 92e55379bd13b2cad21992d472b135873ccaa9a3, Sections 9–10. No full interior TN or original mixed SGS claim is made.

## Theorem

Fix n >= 1. Let H=(h_1<...<h_m) and J=(j_1<...<j_m) be subsets of [1,n], with j_i <= h_i. Define a crossing event (i,x) for each j_i <= x < h_i. For each integer d, group events having x-i=d. Every nonempty group is a chain of k consecutive path indices and consecutive crossing heights x_0,...,x_0+k-1. Let e=max(0,k-x_0). The degree loss of this chain is

    L_n(x_0,k) = k(k-1) + e(n-2x_0) - e(e-1)/2.

Then the nonzero polynomial minor M=det B_n(q)[H,J] is monic, with exact degree

    deg_q M = 2(n-1) sum_i h_i + sum_i j_i
              - sum_nonempty_chains L_n(x_0,k).

The same holds for the degree and leading coefficient after q=1+r. Infeasible minors vanish by triangular support. Index 0, when present, factors as the isolated unit block (or gives zero). For m=2 and h_1>=j_2, the loss is 2(h_1-j_2+1), plus n-2 if j_2=2; if h_1<j_2 it is zero.

## 1. Positive path expansion at q=infinity

Use p=1/q, r=q-1. In the direct network, a path j->h rises monotonically through stages at layers a=1,...,h: two bidiagonals u_a and v_a, each with a possible unit rise, followed by W_a, a vertical column allowing any number of rises. The path remains active exactly through layer h. A diagonal move in either bidiagonal has factor 1-p^m with m>=1, a rise has factor p^(n-2a+2) in u_a and p^(n-2a+1) in v_a. In W_a every rise has factor p^(1-a) and every visited vertex has reciprocal factor 1/(1+p^(1-a+x)), whose exponent is positive because the vertex height x>=a. The endpoint scalars are the reciprocals of (p;p)_j p^binom(j,2) and r^h p^(2hn-binom(h,2)).

Consequently as p->0, every path weight is a Laurent monomial times a rational series with constant coefficient 1. Write the stage weights

    w(u_a)=2a-1,   w(v_a)=2a,   w(W_a)=n+a.

The leading q-exponent of the path is

    binom(j,2)+2hn-binom(h,2)-h-(n+1)(h-j)
        + sum_rises w(stage).

Its unconstrained maximum is 2h(n-1)+j, achieved by putting each crossing x->x+1 in W_x. Indeed its deadline is W_x (otherwise at the beginning of layer x+1 the path is inactive and can never rise again), and among all stages up to W_x this has maximum weight. This schedule exists for an individual path. The endpoint expression and the stage formula follow directly by taking the leading p-exponents, so no sign assumptions on higher coefficients are needed.

For a minor, LGV gives the sum of disjoint ordered families with these endpoint scalars. Each family's leading coefficient is 1. Thus the minor's degree is the maximum total stage score plus the common endpoint contribution; its leading coefficient is exactly the number of maximum-score families.

## 2. Chain optimization

Order the three stages of every layer as u_a<v_a<W_a<u_(a+1). The event (i,x) has deadline W_x, and on any path the crossing times are nondecreasing; equality is allowed only at a W stage. For adjacent paths, when both (i,x) and (i+1,x+1) exist, disjointness requires the upper crossing to occur no later than the lower one, with equality forbidden if the stage is W. At a bidiagonal both adjacent paths may rise simultaneously: their old and new vertices are distinct. These are all the inter-path constraints. Indeed if the lower path first enters a height occupied by the upper path, the upper path must cross that height earlier or simultaneously at a bidiagonal; its final height is greater than the lower final height, hence the requisite upper crossing exists. Conversely these crossing inequalities forbid the first shared vertex in any stage, and all initial and final endpoints are distinct.

Since both j_i-i and h_i-i are nondecreasing in i, the event indices for a fixed d=x-i form an interval [L(d),U(d)] of consecutive integers. The nonempty groups are therefore chains of k=U-L+1 events with base crossing height x_0=d+L. Their bottom event is at most W_(x_0), so the entire chain uses stages no later than W_(x_0), nonincreasing with the path index; each W stage can be used at most once in that chain. The best bidiagonal stage available is v_(x_0), weight 2x_0. Also k<=n-x_0, since the top crossing height is at most n-1.

If k<=x_0, the k largest W weights, for layers x_0,x_0-1,...,x_0-k+1, each strictly exceed 2x_0: the smallest is n+x_0-k+1>=2x_0+1. Thus this chain's unique optimal stage sequence is those W stages in descending order. If k>x_0, all x_0 W weights strictly exceed 2x_0, because n>=x_0+k>2x_0. The unique optimum consists of W_(x_0), followed by e=k-x_0 copies of v_(x_0), followed by W_(x_0-1),...,W_1. The equality between bidiagonal stages in this chain means simultaneous rises on distinct paths, which is permitted.

Relative to the unconstrained ideal score sum_(s=0)^(k-1)(n+x_0+s), the first case loses k(k-1). In the second case the same formal loss is supplemented by replacing the nonexistent layers 1-e,...,0 by v_(x_0), adding sum_(a=1-e)^0 (n+a-2x_0)=e(n-2x_0)-e(e-1)/2. This proves the asserted chain loss as an upper bound on the family's degree.

## 3. Global compatibility and uniqueness

It remains to show that taking all the individually optimal chain schedules does not violate chronological constraints on a path. Both L(d) and U(d) are nondecreasing with d on the nonempty chains (they are the threshold indices for the nondecreasing sequences h_i-i and j_i-i). For fixed i, consider its successive crossing events, at d=x-i. Put

    x_0=d+L,  A=d+2L-i,  C=U-i+1.

The optimal assignment just derived can be restated as follows:

* If i=L, use W_(x_0).
* If i>L and C>=x_0, use v_(x_0).
* Otherwise use W_(max(A,C)).

Here x_0 and A increase strictly as d increases by one, and C is nondecreasing. All assigned W stages are at positive layers. A previous W stage cannot be later than a new v_(x_0) or bottom W_(x_0), because the new x_0 is strictly greater than the old base. For two nonbottom W assignments, max(A,C) is nondecreasing; any equality is permitted because W allows several successive rises. A previous v_(x_0) followed by a nonbottom W assignment has new C>=old C>=old x_0, hence its new W stage is strictly later. Consecutive bidiagonal assignments have strictly increasing x_0, so no path is asked to rise twice in one bidiagonal. These comparisons also cover a transition from a previous bottom W (if it remains in the same path, its next nonempty chain has L<=i and L nondecreasing, so the bottom status persists). Thus every path's chronological constraints hold. Its deadlines hold since each chain stage is at most W_(x_0)<=W_x.

The inter-path constraints hold by construction on every chain, as checked in Section 2. These assignments specify a unique disjoint family: at each stage a path rises exactly at the specified crossings and otherwise stays. Hence all upper bounds are attained simultaneously, and any family attaining the same global score must attain every chain optimum, which is unique. The polynomial minor therefore has exactly the displayed degree and leading coefficient 1.

## 4. Replay and scope

The accompanying script sims/prefix_degree_chains_agent34.py computes reciprocal-normalized entries from the independent positive subset generating recurrence (Section 6 of the pinned Agent 2 proof). It verifies all 6,908 feasible minors for n=1,...,8, and 424 deterministic sampled feasible minors at n=9,10,12,14, using exact packed integer arithmetic modulo a power of 2. The base exceeds twice n! times the maximum entry value at q=1 raised to n; this bounds the absolute values of every determinant coefficient, so the modular equality certifies all coefficients below the predicted reciprocal order vanish and the coefficient at that order is 1. No approximation or polynomial interpolation is used. The theorem itself is analytic and holds for arbitrary n.

This resolves the exact leading degree and monicity, not the signs of every remaining coefficient. It provides the exact deficit filtration for grouping all near-optimal families; in particular it sharpens the earlier upper-edge result by identifying the true degree explicitly. Independent review and external novelty checking remain pending.
