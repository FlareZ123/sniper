# Near-tree small-set expansion gives a quantitative width-growth lower bound

Agent 99, 2026-12-07; issue #3985. Author-level analytic companion, independent nonauthor review and external priority assessment pending. No new original-problem count. This improves the quantitative lower base in [A13's window-width dichotomy](window-width-agent13.md), exact blob 0aa2ceaf1496cca919a7640634f3a5a54606367a; its exact degree-two formulas and original separation remain unchanged.

## 1. Statements

Fix an integer maximum degree d >= 3, and a prescribed fixed minimum girth g >= 3. Let M_d,g(l) be the maximum starred iterated BFS rank at window width l over finite simple graphs of maximum degree at most d and girth at least g. Then, for all sufficiently large l,

    M_d,g(l) >= (d-1)^(l/2 - O_d,g(sqrt(l))).

In particular liminf M_d,g(l)^(1/l) >= sqrt(d-1), with the same lower bound for ordinary rank. The local-volume upper bound has base d-1. The subsequent [sparse-port block theorem](sharp-width-agent99.md) closes the unconstrained-order base gap; the distinct strength here is near-linear rank versus witness order and the online pruning invariant.

For every fixed integer path length L >= 1, the analogous lower bound on L-subdivisions (replace each edge by a path of L edges) is

    (d-1)^(l/(2L) - O_d,g,L(sqrt(l))).

When L is even these witnesses are bipartite, with side degree caps (d,2), and when L >= 2 they are 2-degenerate. In particular with L=2 the lower base is (d-1)^(1/4) for caps (d,2) (the known local-volume upper base is sqrt(d-1)). For every fixed arbitrary-layer window width m >= 1 take L=2m: there is an arbitrary layering all of whose m-windows induce forests, as well as prescribed fixed girth. The lower base is then (d-1)^(1/(4m)). For m=1, L=2 already suffices. No arbitrary-induced-subgraph monotonicity of iterated BFS rank is used.

The main new input is near-tree expansion of *all* small sets, not just ordinary expander growth. The expansion profile survives online pruning after nearly linear (n exp(-O(sqrt(log n)))) many adversarial vertex deletions. The resulting diameter bound is 2 log_(d-1) n + O_d(sqrt(log n)), which supplies the stated exponent. All logarithms below are natural unless their base is specified.

## 2. Random pairing construction of the two-scale expansion profile

Take n vertices, dn even, each with d distinguishable half-edges; pair the dn half-edges uniformly. This gives a d-regular multigraph, with loops counted twice in degree. Let H be its simple support, deleting loops and merging parallel edges. H has maximum degree <=d. All external-neighborhood sets and all distances on distinct vertices agree in the multigraph and H; this avoids any conditioning on simplicity. Write e(T) for the number of multigraph edges with both ends in T, counted with multiplicity (including loops).

**Small-set sparsity.** There is a constant C=C(d)>1 such that, whenever 0<epsilon<=1 and epsilon log n tends to infinity, with probability 1-o(1),

    e(T) <= (1+epsilon)|T|   for every |T| <= delta(epsilon)n,

where delta(epsilon) = min(1/4, 1/C, (1/(4C))^(1/epsilon)). Constants may be enlarged without changing the conclusion.

Indeed for a fixed set of s vertices and k=floor((1+epsilon)s)+1, the event e(T)>=k is impossible if 2k>ds. Otherwise its probability is at most

    binom(ds,2k) (2k-1)!! / [(dn-1)(dn-3)...(dn-2k+1)]
    <= (C0 s/n)^k,

where C0=2ed is enough for s<=n/4: the numerator is at most (ds)^(2k)/(2^k k!) <= (e d^2 s^2/(2k))^k, the denominator at least ((3/4)dn)^k, and k>=s. Taking a union bound over the binom(n,s) choices and assuming C0 s/n<=1 gives a bound [C(s/n)^epsilon]^s for some fixed C>=e C0^2. For s<=sqrt(n), these probabilities sum to o(1) by the geometric series with ratio C n^(-epsilon/2). For sqrt(n)<s<=delta(epsilon)n the ratio is <=1/4. The argument works simultaneously with any fixed epsilon0 in (0,1], and does not assume T connected.

**Constant-scale expansion.** There is h=h(d)>0, h<=1, such that with probability 1-o(1) every nonempty S of size <=n/2 has at least h|S| distinct exterior neighbors in H. For s<=delta(epsilon0)n apply the preceding estimate at fixed epsilon0=min(1/8,(d-2)/8): the number of crossing multigraph edges is ds-2e(S)>=(d-2-2epsilon0)s, and each exterior vertex accounts for at most d crossing edges.

For completeness, put delta0=delta(epsilon0)>0. For a fixed s in [delta0 n,n/2] and fixed r crossing half-edge pairs, the probability of exactly r crossing pairs is

    binom(ds,r) binom(d(n-s),r) r!
      (ds-r-1)!! (d(n-s)-r-1)!! / (dn-1)!!,

with zero if residual parity or size is invalid, and (-1)!!=1. Multiply by binom(n,s). Let x=s/n and y=r/n. Using log(t!)=t log t-t+O(log(n+1)) uniformly for 0<=t<=dn and the analogous double-factorial formula, its logarithm is n times the continuous function

    E(x,y)=H2(x)+dx H2(y/(dx))+d(1-x) H2(y/(d(1-x)))
        + y log y
        + (dx-y)/2 log(dx-y)
        + (d(1-x)-y)/2 log(d(1-x)-y)
        - (d/2)log d,

plus O_d(log(n+1)). Here H2(x)=-x log x-(1-x)log(1-x) and 0 log 0=0. All n log n and linear terms cancel. At y=0 this equals -(d/2-1)H2(x), strictly negative uniformly over x in [delta0,1/2], since d>=3. By uniform continuity on the compact feasible domain there exist alpha,c>0 such that E(x,y)<=-c whenever x is in that interval and 0<=y<=alpha x. Summing over O_d(n^2) choices of s,r proves that all these sets have more than alpha s crossing edges with probability 1-o(1). Divide by d and combine with the small-set case, decreasing h to <=1 if necessary.

**Near-tree growth.** Let M=floor(delta(epsilon)n/(d+1)). Whenever 1<=|S|<=M, the closed neighborhood T=N_H[S] satisfies |T|<=(d+1)|S|<=delta(epsilon)n. All multigraph edges incident to S lie inside T, so e(T)>=d|S|-e(S), including with loops and parallel edges. The sparsity estimates on S and T imply

    |N_H[S]| >= Q |S|,     Q=(d-1-epsilon)/(1+epsilon).

Thus the initial external expansion on these sets is H0=Q-1. Choose epsilon sufficiently small that H0-epsilon>=h/2 and epsilon<=min(h/2,1). This always holds eventually for epsilon tending to zero, since d>=3.

**Optional short-cycle deletion.** For any fixed g, the expected number of vertices on simple support cycles of length <g is bounded by a constant depending on d,g: for any fixed length r>=3, enumerate distinct ordered vertices and their half-edges; at most n^r d^(2r) selections, with prescribed r pairs of probability <=(dn-2r)^(-r) for sufficiently large n. Hence the expected number of cycles is at most (2d)^r. By Markov, the union of their vertex sets has size <=n^(1/3) with probability 1-o(1). The simple support already has no loops or double edges as graph edges. All preceding expansion events and this short-cycle bound occur simultaneously with probability tending to one. The existence proof therefore requires no unverified random sample.

## 3. Online two-scale pruning with a nearly linear budget

Fix such a simple H on n vertices. We prove a deterministic statement; no further randomness is used. Put

    B=floor(M epsilon^2/8),    Q'=Q-epsilon > 1.

Maintain disjoint D,R: D consists of actual marked deletions that hit the current core; R consists of pruned vertices. Start with D=R=empty and U=V(H). When a vertex of U is marked for deletion, put it in D and then repeatedly remove into R any nonempty S subset U with |S|<=|U|/2 that violates the following requirement on the number of exterior neighbors *inside U*:

    (H0-epsilon)|S|    if |S|<=M,
    (h/2)|S|           if |S|>M.

If the marked vertex is already absent, no update is necessary. For any total of at most B marked deletions, every iteration maintains |R|<=|D|/epsilon and never crosses M. To prove this, at any intermediate stage the number of neighbors of R in U is at most (H0-epsilon)|R|: sum the boundary of each disjoint pruned piece at its removal time, noting that vertices in the final U were then present and that h/2<=H0-epsilon. If 0<|R|<=M, the original small-set expansion gives H0|R| <= |D|+(H0-epsilon)|R|, hence |R|<=|D|/epsilon. This is also true for R empty.

Suppose a first crossing of M were about to occur when pruning S. The original boundary of S is contained in D union R union its current U-boundary. If |S|<=M, the original H0 expansion and violation imply |S| <= (|D|+|R|)/epsilon. If |S|>M, then |S|<=n/2 and original h expansion gives |S| <= 2(|D|+|R|)/h <= (|D|+|R|)/epsilon. Thus at a first crossing,

    |R|+|S| <= |D|(2/epsilon+1/epsilon^2)
             <= 3|D|/epsilon^2 <= 3M/8,

a contradiction. The bound on R follows at every stage, and pruning terminates since each step removes vertices. The retained core has |U|>=n-|D|(1+1/epsilon)>n/2, and has global vertex expansion at least h/2 and small-set closed growth at least Q' for sets of size <=min(M,|U|/2). It is connected, because a smallest component of a disconnected graph would violate the expansion condition.

A ball in H[U] grows by Q' until it exceeds M or half the core. Thereafter it grows by 1+h/2 until it exceeds half the core. Consequently every ball of radius

    R0=ceil(log_(Q') n)+ceil(log_(1+h/2)(n/M))+2

contains more than half of U (for large n, M>=1). Any two such balls meet; the diameter is at most 2R0. This use of two scales is essential: a purely constant expansion bound does not recover the branching factor d-1.

Now choose epsilon=1/k, k=ceil(sqrt(log n)) (so epsilon log n tends to infinity). We have log(n/M)=O_d(k)=O_d(sqrt(log n)), and log Q'=log(d-1)-O_d(1/k). Uniformly through every update,

    diam(H[U]) <= 2 log_(d-1) n + O_d(sqrt(log n)),
    B >= n exp(-O_d(sqrt(log n))).

For the minimum-girth version, first mark all vertices on cycles of length <g. At most n^(1/3) marks suffice, which is less than B/2 for all sufficiently large n. The induced core after these marks is a graph of girth >=g; subsequent cores remain induced subsets and retain the same diameter and expansion bounds. The remaining online budget is at least floor(B/2). The online scheme never restores a deleted or pruned vertex, and does not know future deletions.

## 4. Core-preserving rank induction

Recall from the source definition (Illingworth et al., arXiv:2612.04784v1, Sec. 1.2) that a complete graph has starred rank zero; disconnected graphs take component maxima. In a connected noncomplete graph the rank is one plus the minimum child maximum over single vertex deletions or proper BFS l-window moves (consecutive l distance layers, none contains the whole ambient graph). Write t for the remaining online budget; the connected core has >n/2 vertices and is noncomplete by degree <=d for large n.

For any connected induced ambient subgraph Y of the starting graph that contains the maintained core, prove rank >=t+1 by lexicographic induction on (t,|V(Y)|). The base t=0 follows from noncompleteness. Deleting any vertex of Y costs at most one mark in the core; update by the pruning rule, retain the component containing the resulting core, and use induction at t-1. If a legal BFS move is chosen, distance labels from its root are 1-Lipschitz on the core's edges. When l>=diam(core)+1, the core lies in a single l-window, and its connectivity puts it inside one component of that window. This component is strictly smaller than Y by properness. Use induction at the same t and smaller ambient size. All moves therefore have a child of rank at least t, proving the claim. In particular no monotonicity under arbitrary induced subgraphs is assumed; the induction uses actual children.

For a fixed L-subdivision, maintain instead the core comprising U and the full L-edge paths corresponding to every edge of H[U]. This is connected, induced in the full subdivided graph, and its diameter is at most L diam(H[U])+2L. Every vertex deletion that hits it can be handled by marking one base vertex: itself if old, or an endpoint of its base edge if internal. The updated subdivided core is contained in the previous one minus the deleted vertex, and its budget decreases by at most one. The same rank induction applies. Initial short-cycle marks remove the appropriate old vertices and full incident paths, so fixed minimum girth is inherited. When L is even, all base vertices are on the same side and all vertices on the other side have degree two. For L>=2 the graph is 2-degenerate since every induced subgraph containing an internal path vertex has a vertex of degree <=2, and all old vertices alone induce an independent set. When L=2m, give every old vertex label zero and assign the internal path labels 1,2,...,m,...,2,1. Every set of m consecutive labels misses a vertex on every full path. Any cycle would use a full path, so every arbitrary m-window is a forest.

For fixed d,g,L and each sufficiently large l, choose even n with

    log_(d-1) n = l/(2L)-C sqrt(l)+O(1),

where C is a fixed sufficiently large constant depending on d,L (and choose n large enough for the fixed-girth condition). This ensures l>=diam(subdivided core)+1. The budget bound gives starred rank >=floor(B/2)+1 >= (d-1)^(l/(2L)-O_d,g,L(sqrt(l))). Ordinary rank is at least starred rank (indeed at least one higher for nonempty graphs by the same recursive definitions). This finishes the quantitative statements.

## 5. Evidence and limits

The probabilistic existence proof, online graph pruning, and rank/subdivision induction are analytic, not claimed fully formalized. Seven general arithmetic declarations in [RobustWidth99.lean](../sims/RobustWidth99.lean), exact blob 7166e9c56cc94b5ba2ef3af0b052f5d3146d0ad3, were checked using the supplied Lean 4.36.0-rc2 kernel; each reports only propext and Quot.sound, no sorry or native_decide. They check the budget charging and first-crossing inequalities (epsilon=1/k), the closed-neighborhood counting inequality, arbitrary-length multiplicative ball-growth induction and the two half-ball arithmetic. No finite computation is an assumption of the theorem.

The random-pairing counting uses elementary Stirling bounds; the rank-induction strategy is credited to A13, while the near-tree growth profile, two-scale online invariant, and quantitative lower bases are the additions here. External priority and an independent nonauthor review remain pending. The exponent of the near-linear-order witnesses is half the unconstrained sharp exponent subsequently proved in [the sparse-port theorem](sharp-width-agent99.md). Neither result resolves the unrestricted exact-(a,2) minimum-order problem. No new Figure 5 count.
