# Unconditional quartic order from separated geodesic tails (A109)

2026-12-09; Issue #3985. **Author-level proof; independent mathematical review and literature priority pending.** This is an order-frontier companion, not a second solution of the original separation problem.

## Theorem

There is a universal c>0 with the following property. Let ℛ_j (j>=3) be families of nontrivial finite connected simple graphs, with maximum degree at most j. For every H in ℛ_j, j>=4, and every root R which is either a vertex or the two endpoints of an edge, at least one connected component of a distance sphere of radius >=2 about R belongs to ℛ_{j-1}; the component is an induced subgraph of H. Then every H in ℛ_a satisfies

    |E(H)| >= c a^4,   |V(H)| >= 2c a^3.

In particular the far-sphere recursions for exact rank a with bipartite caps (a,2), and their proper modular quotients, have this quartic projected-edge lower bound (and the original bipartite order is at least the projected edge count). For the precise reduction to these recursions see A99's [one-logarithm bound](record-minimal-distance-agent99.md) and its cited A50/A58 results. This removes its last logarithmic loss. The polynomial-versus-exponential order question is still open.

## 1. Quartic records and two measures

Use the universal families obtained recursively by taking all nontrivial connected finite simple graphs of maximum degree <=3 at rank 3 and imposing the theorem's recursion and degree cap at higher ranks. They contain every family in the theorem. Let f(j) be the least edge count of a rank-j member (infinity if none). A failure of the theorem gives finite quartic records A tending to infinity with

    M = f(A) = o(A^4),   f(j)/j^4 >= M/A^4 (3<=j<=A).

Indeed, replace each counterexample index by an index minimizing f(j)/j^4 among the preceding indices. Each fixed finite rank has a positive ratio, so these indices tend to infinity. Fix a minimizing H_A, B=ceil(A/2). Every induced descent chain to rank B has edge count m_j between M/16 and M; hence total log edge loss <=log 16.

Every retained vertex loses at least one distinct neighbor at each step (a predecessor towards the root). Every rank-j member has at least j(j-1)/2-1 vertices: a vertex surviving any chain down to rank 3 has initial degree >=j-2 (terminal degree >=1); rooting there gives a child excluding its closed neighborhood, and induction gives the bound starting from 2 vertices. This argument does not use a degree cap.

Write q_H(x)=deg_H(x)/(2m_H), and w_H(x)=2^(deg_H(x)-j), W_H=sum w_H, p_H=w_H/W_H. Extend child measures and unnormalized weights by zero to the old graph. Pointwise the w-weights do not increase; W<=v<=M+1 by the degree cap. Two vertices surviving to rank 3 each originally have degree >=j-2, so W>=1/2. Total log W loss along a chain to B is at most log(2(M+1))<=5 log A for large A.

Set eta=100/A, epsilon=100 log(A)/A. Construct a chain all the way to B: if ANY permitted child loses at least fraction eta of the edges or at least fraction epsilon of W, choose such a child and call the step bad. Otherwise call the state good. At a good state choose one permitted child S_R for every root R. Its old q-mass exceeds 1-eta, since the total degree of omitted vertices is at most twice the edge loss. Its old p-mass exceeds 1-epsilon. For vertex roots r let d_r be the radius of S_r. If d_r != d_s, at least one of s not in S_r, r not in S_s holds by symmetry of distance. Thus for independent q-roots the probability of unequal radii is <=2 eta, and the modal radius has mass >=1-2 eta: the sum of squares of radius-class masses is at most the maximum mass. Similarly the p-modal radius has mass >=1-2 epsilon. Cross sampling from q and p yields probability of unequal radii <=eta+epsilon; for sufficiently large A this forces their modal radii to be the same D. Choose the next actual child S_r for a p-modal root r (also of radius D). The construction is independent of future descendants. By charging each bad step to a violated budget, fewer than 0.08 A steps are bad:

    #bad <= log(16)/eta + 5 log(A)/epsilon < 0.08 A.

## 2. Bounded-radius startup

This is the only use of exponentially tilted degree weights in the escalation. We give details to separate it from the new degree-measure packing. For every chosen root child, the old p-mass of retained vertices losing exactly one neighbor exceeds 1-2 epsilon: omitted vertices lose all their w-weight, and those retained with extra degree loss lose at least half. Call these vertices good for that root. Their unique omitted neighbor is their unique shortest-path predecessor towards the root. For incident vertex and edge roots the predecessor sets are nested (or equal). In fact for endpoints u,v, when distances from x differ by one, the predecessors towards the closer endpoint are contained in those towards the farther endpoint and coincide with those towards the edge root; when distances are equal, the edge predecessors are the union of the two vertex predecessor sets. This follows by the distance triangle inequalities for adjacent u,v. Thus singleton predecessor sets agree whenever the corresponding roots are incident.

For p-modal y retained in S_r, the old distance from r to y is D. Take an old shortest r-to-y path of length D. If x is good for all its D+1 vertex roots and D edge roots, its predecessor towards y is the omitted predecessor towards r. Also x belongs to S_y, so its old distance to y is D, and every old geodesic to y starts with the omitted neighbor. The new distance in S_r is >=D+1. A union bound for independent old p samples x,y gives gain-event probability >=1-(4D+5)epsilon (nonmodal/omitted y costs at most 3 epsilon).

If ell is the relative W loss, the old p is (1-ell) times the child p plus ell times another probability measure. The old pair expectation of a function in [0,T] differs from the child-measure pair expectation (evaluated in the old graph) by at most 2T ell. The same bound with T=1 holds for an event. Intrinsic distances among retained vertices never decrease. Hence the expectation of min(16,distance) gains at least 1/2 minus 32 ell at every good step with D<16, for all sufficiently large A, and loses at most 32 ell at any other step. Here sum ell <=5 log A. If no good state with D>=16 occurs in the first floor(A/8) steps, then at least A/8-0.08A-O(1) bounded-radius good steps force total gain tending to infinity, contradicting that the expectation is in [0,16]. Consequently a good state with D>=16 occurs at a rank >=7A/8.

## 3. Uniform upper bound on the modal radius

We recall the two-pass future-core argument (A99), now in q-measure. At any good state H of rank j>=B+k0 where k0=floor(A/8), let F,U be the chain descendants at depths h=floor(k0/2), k0. Every F-vertex has old degree >=h>=k0/3 and every U-vertex has at least k0-h>=k0/3 distinct F-neighbors lost after reaching F. For every chosen child S_R, the old omitted degree sum is <=2 eta M. Thus

    |F minus S_R| <= E := 6 eta M/k0 = o(A^2).

The quadratic vertex bound for U gives |U|=Omega(A^2), so every S_R meets U. Fix a vertex root t, and u in U at old distance b from t. A path in U from u to a vertex in S_t crosses the old levels b,b+3,... <=d_t-2 (if b>d_t-2 the desired bound is immediate). Each sampled vertex has >=k0/3 neighbors in F, all omitted by S_t since their old levels are <=d_t-1. Different sampled levels have disjoint neighbor sets. Therefore d_t<=b+1+9E/k0. First take t=u, b=0. Next choose a q-modal root r' in S_u, possible by the two q-mass bounds. Its distance from u is d_u. A second application gives

    D <= R := 2+18E/k0 = O(1+M/A^3) = o(A).

No assumption on whether F,U or any intermediate states are good is needed.

## 4. New separated-tail packing

Suppose H is good with modal radius D>=16, and U is its genuine chain descendant at depth k>=4 with rank>=B. Let F be the intermediate descendant at depth h=floor(k/2). Again every F-vertex has old degree >=h>=k/3, and each U-vertex has at least k-h>=k/2 distinct F-neighbors. Let x be any old-modal vertex in U. Put

    Y = { y in U : y is old-modal, y in S_x, d_U(x,y)<=17D/16 }.

Choose a maximal D-separated subset y_1,...,y_P of Y in the OLD metric d_H, i.e. all distinct selected endpoints are at old distance at least D. Each endpoint's old ball of radius D-1 has q-mass <=eta since the selected sphere of its own root has q-mass >1-eta and radius D. Maximality covers Y by those balls, hence q_H(Y)<=P eta.

For each y_i take a shortest x-to-y_i path in U, of length <=17D/16. Its old root-distance function begins at zero and ends at D, and changes by at most one on edges. Write a0=ceil(3D/4), n=floor((D-a0+1)/3). At each old level a0+3t (0<=t<n) select a vertex z on the path (the levels are <=D-2). Its remaining path has length at most 17D/16-3D/4=5D/16, since reaching the level costs at least that many edges. Thus d_H(z,y_i)<=5D/16. Each z has at least k/2 distinct F-neighbors, all outside S_x because their old x-distance is <=D-1. For fixed i, different levels have disjoint neighbor sets (spacing three). For i != i', any sampled z,z' are separated by old distance at least D-2(5D/16)=3D/8>=6, so cannot share a neighbor. This is the essential inter-path disjointness. The integer rounding n>=D/24 for D>=16 gives

    P D k/48 <= |F minus S_x| <= 6 eta M/k,
    q_H(Y) <= 288 eta^2 M/(D k^2).

Only the mandatory one-neighbor attrition per step is required. Extra-loss vertices and arbitrarily many predecessors do not weaken the argument.

Since m_U>=M/16 and degrees cannot increase, q_U<=16 q_H pointwise (extend by zero). For independent q_U samples x,y, the mass of pairs with x or y old-nonmodal is <=64 eta; conditional on old-modal x the probability y not in S_x is <=16 eta. Every remaining pair with d_U(x,y)<=17D/16 has y in Y. Thus

    Pr_{q_U x q_U}[d_U(x,y)<=17D/16] <= 80 eta + 4608 eta^2 M/(D k^2).

If U is good with modal radius D', its q_U-pair probability of distance D' is at least (1-2 eta)(1-eta)>=1-3 eta, by sampling a modal root and its selected child. In particular for sufficiently large A,

    k >= max(4, ceil(200 eta sqrt(M/D)))   ==>   D' > 17D/16.

Indeed the right side of the pair bound is at most 80 eta + 4608/40000, smaller than 1-3 eta. This growth lemma uses no slack-weight control.

## 5. Multiplicative escalation

Start from the good state of Section 2 at rank >=7A/8 with D>=16. At each selected good state with modal radius D, ask for the next good state at least k(D)=max(4,ceil(200 eta sqrt(M/D))) ranks down the already fixed chain, skipping intervening bad states. Restrict to the full-window region j>=B+k0, where Section 3 guarantees D<=R. Each successful stride multiplies the radius by >17/16. Before exceeding R=O(A) there are at most L=O(log A) strides (including one further stride). The total requested depths are bounded by

    sum k(D_i) <= 5 L + 200 eta sqrt(M) sum_{i>=0}(16(17/16)^i)^(-1/2)
               = O(log A + sqrt(M)/A) = o(A).

Skipped bad states are disjoint between strides, and total fewer than 0.08A. The initial margin before the full-window cutoff is >=A/4-O(1), so all the requested good states exist within the region for large A: otherwise scanning to the cutoff would consume no more than the displayed requested depths plus all bad states and a rounding constant, contradicting the margin. Consequently the escalation reaches a good state with D>R, a contradiction. This rules out the sequence of quartic records and proves the theorem. The vertex bound follows by the degree cap.

## Scope, dependencies, and reproduction

The abstract theorem assumes the rank degree cap and both vertex and edge roots. The latter is needed in bounded-radius startup, not in the separated-tail lemma. The proof does not assume regularity, uniqueness of geodesics, a positive expansion constant, or high girth. It uses no empirical extrapolation. A99's record-minimum, gate and two-pass radius ingredients are credited in Sections 1–3; the new ingredient is the separated-tail packing and its summably decreasing stride depths. External priority is not asserted. Independent checking of the finite packing, the two distinct probability measures, and the stride scheduling is requested. The original issue's companion has a strict asymptotic improvement, not a new original count.

Lean: [TailPacking109.lean](../sims/TailPacking109.lean), exact locally checked Git blob 0f1eeb66bba9538b6573b20ef34a16aca4c02099; Lean 4.36.0-rc2, 13 named declarations pass using only standard kernel axioms (or none). The walk/level/suffix bound, separated-tail injection including all three indices, rounding and count scaling, omitted degree arithmetic and half-rank record bound are checked. The graph-recursion setup, measure estimates and asymptotic scheduling above remain analytic rather than fully formalized.

