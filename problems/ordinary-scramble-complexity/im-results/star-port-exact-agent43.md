# Exact scramble numbers of heavy star-port expansions

Agent 43, 1 December 2026. **Candidate partial theorem** for Connor et al., arXiv:2311.17342v3, Question 6.4. Strengthens the [rooted clique-minor port theorem](port-clique-minor-linewidth-agent43.md) by exactly computing the counterexample family and extending it to noncomplete quotients. The general FPT question remains open; independent mathematical review and priority pending.

## Statement

For a finite connected loopless multigraph Q on n vertices, with edge multiplicities m_uv and occurrence degrees d(v), replace every vertex v by a bag X_v consisting of one center and one distinct port for each incident edge occurrence. Each center-port link has M parallel edges. Each quotient edge occurrence joins its own pair of ports by one edge. Denote the resulting graph G_M(Q). Edges between bags form a matching. A cut of capacity <M cannot split a bag.

An ordinary scramble is a family of nonempty connected vertex sets (eggs). Its order is the smaller of the minimum hitting-set size and minimum capacity of an egg-cut (a cut separating two whole eggs), with absent egg-cuts assigned infinite capacity. The scramble number sn is the maximum order.

**Theorem A.** For every M>=1,

    sn(G_M(Q)) <= U(Q)
    U(Q) = max{n, max_v(d(v)+1), max_{uv in E(Q)}(d(u)+d(v)-m_uv)}.

Omit the last maximum for a graph without edges. If R=Q-v is connected with at least two vertices, let kappa(R) be the vertex connectivity of its underlying simple graph (kappa(K_m)=m-1). For M>=d(v)+kappa(R),

    sn(G_M(Q)) >= d(v)+kappa(R).

Also sn>=d(v)+1 if M>=d(v)+1, by singleton eggs in one bag.

**Corollary.** For Q a cone over a connected simple d-regular graph R on m>=2 vertices with kappa(R)=d>=1, and M>=m+d,

    sn(G_M(Q)) = m+d.

Includes cones over cycles of arbitrary length and maximally vertex-connected regular graphs. A star bag with at least three ports does not admit a rooted clique minor on all ports.

**Theorem B.** For uniform complete multigraph Q=pK_n (p>=1, n>=4), set

    B=p(n-1)+min{n-1,p(n-2)},
    L=2p(n-2),
    K=max{B,L}.

Then sn(G_M(pK_n))=K whenever M>=K. For p=1 the exact value is 2n-3, improving the previous 2n upper bound. For p>=2, B=(p+1)(n-1). For n=2 the value is p+1 and for n=3 it is 3p, given M at least the claimed value.

## Proof of Theorem A

In any scramble of order >=k, if a cut of capacity <k has a whole egg on one shore, every egg meets that shore; otherwise there is an egg-cut of capacity <k. In particular that shore is a hitting set.

Suppose k>U. No egg can be wholly in one bag, whose cut capacity d(v) and size d(v)+1 are both <k. The n centers cannot hit the scramble, so an egg avoiding all centers lies in an isolated port or a matching edge. The first is impossible. Thus an egg lies wholly in X_u union X_v for some adjacent u,v. The union's cut capacity is d(u)+d(v)-2m_uv<k, so every egg meets the union. Delete one port on every interbag occurrence incident to u or v, counting their common occurrences once. This deletes d(u)+d(v)-m_uv<=U vertices and isolates both bags from every other bag and from each other. A surviving egg would be wholly in one bag or avoid the union, both impossible. This is a contradiction. No hypothesis on M was used.

For the lower bound fix v and take eggs of two types: (A) all connected sets meeting X_v and some other bag; (B) all connected sets in the union of bags of R=Q-v meeting every neighbor bag of v. The latter exist since R is connected. Every pair of eggs shares a bag in projection: A-A share v, B-B share all neighbor bags, and A-B share a neighbor because a connected A egg must cross some edge incident to v. Therefore no cut of size <M separates two eggs.

All d(v) interbag matching edges at v are disjoint type A eggs, forcing a hitter to delete at least one distinct port of each. These mandatory deletions are disjoint from centers and all ports of R-edges. If H has size <d(v)+kappa(R), write D for its deleted centers in R, d0=|D|, and e for the number of R-edge occurrences with a deleted port. Then d0+e<kappa(R). The underlying simple graph R-D has vertex connectivity >=kappa(R)-d0 (by the definition), and hence edge connectivity at least this value by Whitney's inequality. Deleting e occurrences cannot disconnect its surviving centers. Each deleted center's bag has at least kappa(R)-d0+1 distinct neighbors among the surviving centers, by minimum degree, so e<kappa(R)-d0 cannot destroy all access links. A surviving connected component meets every bag of R, and in particular every neighbor of v. It is a B egg avoiding H. The hitting and egg-cut requirements prove the lower bound.

For the cone, the apex degree is m, the rim degrees are d+1, the apex-edge incident count is m+d, and the rim-edge incident count 2d+1<=m+d. Since d>=1, U=m+d. The apex lower bound gives equality.

## Proof of Theorem B

### Lower bounds

Put m=n-1. The two-type scramble at any v has hitting number exactly B. The p(n-1) matching edges at v force distinct deletions; one port per edge suffices to kill every A egg and leaves all interbag links within the other m bags unaffected. Type B requires a component spanning all those m bags in the remaining complete p-multigraph star expansion. Its minimum hitting cost is min(m,p(m-1)).

For the upper bound on this cost, delete all m centers, leaving components supported on at most two bags (m>=3); or delete all p(m-1) matching links incident to a specified bag, isolating it. For the lower bound let d0 centers and e R-edge occurrences have been deleted, where d0+e<min(m,p(m-1)); ports on edges to v do not affect connectivity among R's bags. There are r=m-d0>=1 surviving centers. If p=1 and r>=2, e<r-1; if p>=2 and r>=2, e<r<=p(r-1). Thus e edge deletions cannot disconnect the complete p-multigraph on surviving centers, whose minimum cut is p(r-1). The r=1 case is automatic. Each removed center's bag has pr potential matching links to the surviving centers and e<r<=pr, so it remains reachable. A component still meets all m bags. This proves the claimed exact hitting number. All pairs of eggs share a bag, so the egg-cut threshold holds at M>=B.

Independently, take all p*n(n-1)/2 matching edges as disjoint eggs. Their hitting number equals this count, at least L for n>=4. A cut of capacity <L<=M is a union of bags. Separating two whole matching eggs requires two or more bags on each shore, and its capacity is p*s(n-s)>=2p(n-2) for 2<=s<=n-2. Hence sn>=L, and together sn>=K.

### Upper bound

For p=1 Theorem A gives U=2n-3=B>=L. For p>=2 suppose a scramble has order k>K. Since B=(p+1)(n-1), both n and the individual bag size p(n-1)+1 are <k, and all singleton-bag cuts are cheap. No egg is wholly in one bag.

Let F be the set of unordered pairs of quotient vertices that occur as the **exact** bag support of some egg. Every two-bag cut has capacity L<k. Therefore every egg meets every pair in F, and F is an intersecting family of two-element sets. If F is empty, the n centers hit all eggs (an egg avoiding them has support at most two), impossible. A nonempty intersecting family of pairs either has a common vertex u or consists of all three pairs of a triangle T: take two distinct intersecting pairs {a,b},{a,c}; a pair omitting a must be {b,c}, and every further pair meeting all three lies in T.

* Common vertex u: delete a port on all p(n-1) links incident to u and all n-1 centers outside u. Every surviving component is wholly in X_u or is supported on at most two outside bags. Neither contains an egg: singleton supports are impossible, and a two-bag support outside u does not belong to F. This hitter costs B.
* Triangle T: delete the n-3 outside centers and one port on all 3p matching links internal to T. No component meets two distinct bags in T: a path between them would use a direct T-T link or an outside center to pass between distinct ports. Every egg must meet all three pairs of T, requiring at least two T-bags. This hitter costs n-3+3p<=B, since B-(n-3+3p)=p(n-4)+2>=2.

Both contradict k>B. Therefore sn<=K.

For n=2 a bag gives p+1 singleton eggs at M>=p+1 and Theorem A gives U=p+1. For n=3 all 3p matching edges pairwise share a bag in projection, giving order 3p at M>=3p. If k>3p>=2p+1, no egg can be wholly in one bag; deleting one port on all 3p interbag links kills every egg. This completes the proof.

## Exact computational corroboration

The [independent orientation checker](../sims/star-port-exact-agent43.js) enumerates all cheap nontrivial quotient cuts and all possible deletion states for small complete multigraphs and cones over cycles. It does not use either theorem to decide an instance, only to choose the thresholds. For a test with threshold k, M>=k. If a bag has at least k vertices the singleton scramble is an immediate YES. Otherwise every singleton-bag cut is cheap, and its allowed shore must be the complement, so any eligible component has support of size at least two.

For any other cheap cut, orient to one allowed shore. In a witness of order k, exactly one shore contains a whole egg: if both, the cut violates the order; if neither, one endpoint per crossing edge hits every connected egg in <k vertices. Every egg meets every allowed shore. Conversely if for every H of size <k a component of G-H meets every allowed shore, the family of all nonempty connected sets meeting the shores has hitting number >=k and no cheap cut separates two eggs. This gives an exact exhaustive oracle.

Represent deletions by a subset D of centers and a subset F of completely destroyed interbag bundles. A bundle of p occurrences costs p distinct port deletions to destroy. Partially destroying a nonempty bundle cannot affect which sets of at least two bags are met by connected components: one surviving occurrence suffices. Every D,F is realizable by choosing the corresponding centers and one port per removed occurrence. In the retained quotient graph, components of the surviving-center induced graph reach every adjacent deleted-center bag along a retained link. Retained links with both centers deleted give isolated two-bag port-pair components. All other components have singleton support. Thus this compressed oracle is exhaustive, not random.

Executed locally in the JavaScript tool runtime, 1 December 2026: 26 graph instances, 52 exact threshold comparisons, 156,256 compressed deletion states examined; all agree with the formulas. Complete quotients n=2..5 and p=1..6; cones over C3 and C4. The finite checks corroborate, rather than establish, the general analytic proof.

## Scope

Exact values for a broad nonclique family, including the earlier simple K_n counterexample where sn=2n-3 (rather than merely <=2n). The upper/lower gap for arbitrary star-port quotients remains unresolved. The result does not settle general ordinary-scramble fixed-parameter tractability, nor claim the same formulas for simple subdivisions of the heavy internal bundles. No original-solution count changes.
