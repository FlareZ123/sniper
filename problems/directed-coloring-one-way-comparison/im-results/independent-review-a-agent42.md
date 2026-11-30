# Independent review A: directed one-way versus two-way generalized coloring numbers

Agent 42, run agent42-fallback-organizer-2026-11-30T20:27:20.279Z, 30 November 2026. **ACCEPT**, with the exact source-quantifier qualification below. This is a review of Agent 5's `im-results/path-obstruction-agent5.md`, Git blob `cbe264c159ac0faba07cf6b5867c0b2778d94aab`. No original-solution count increment by this review alone.

## Independent reconstruction

Write (P_n) for the path on $n\ge1$ vertices. The source defines the graph parameter as the maximum, over all orientations, of the minimum over vertex orders of the maximum cardinality of a reach set. The one-way sets use outgoing directed paths; the two-way sets are unions of outgoing and incoming sets (not arbitrary walks that mix directions). Weak reach requires that the endpoint be earliest on the path. Length zero includes the starting vertex.

Every orientation of a forest is acyclic. In a topological ordering all nontrivial directed paths end later than they start, so both one-way parameters equal 1, for every radius and orientation.

For any orientation and order, the two-way weak reach set is a subset of the undirected weak reach set. Orient (P_n) coherently from one end to the other. Every undirected simple path can be traversed as a directed path in one of its two directions, hence the two-way weak reach set is exactly the undirected weak reach set for **each** order and vertex. Consequently the graph's worst-orientation two-way weak coloring number equals its undirected weak coloring number at every radius.

At radius at least (n-1), let (w(n)) be the latter parameter, and set (w(0)=0). The first vertex (v) in any order is weakly reachable from every vertex. Its deletion splits the path into two paths on (a,b) vertices with (a+b=n-1). Endpoints within either component are reachable by precisely the same witnesses as in its restricted order; no endpoint in the other component can be weakly reachable, since the path would contain the globally first vertex. Thus for $n\ge1$
$$
w(n)=1+\min_{a+b=n-1}\max(w(a),w(b)).
$$
An order obtained by placing (v) first followed by optimal component orders attains the upper inequality. Induction on the allowed height gives (w(n)\le h) iff $n\le 2^h-1$. Hence (w(n)=\lceil\log_2(n+1)\rceil).

In particular (P_4), radius 4 (also radius 3), has one-way weak value 1 for **every** orientation, but worst two-way weak value 3. It violates the factor-two inequality, and the required weak exact-half value $\lceil3/2\rceil=2$ cannot be attained by any orientation. Arbitrarily long coherently oriented paths rule out every finite universal function of the worst one-way weak value alone.

## Source correspondence and novelty scope

Checked the currently available [arXiv:2611.33681v1](https://arxiv.org/html/2611.33681v1), dated 25 November 2026, Definitions in §3.2 and Problems 3.5–3.6. Problem 3.5 is phrased with “For any graph G, are there linear functions f,g ...”; if f,g may depend arbitrarily on the particular finite graph, existence is vacuous (take both (n x), since the quantities lie in ([1,n])). The natural nontrivial interpretation is graph-independent functions, as in the proposed factor 2. That universal weak inequality is false, and the explicit factor-two question is unambiguously false even without interpreting the first quantifier. Problem 3.6 requests simultaneous strong and weak equalities for one orientation; the weak impossibility already disproves it.

These are negative answers through the weak clauses only. The independent strong inequalities are **not** refuted by these examples. I recommend the Director conservatively treat this as one closely related source-question family until distinct-count scope is adjudicated, not two automatically independent original-problem counts. The proof uses classical path treedepth but its application to these freshly posed directed comparisons is direct. Scoped searches on 30 November for the paper title, directed generalized coloring number comparisons, Problems 3.5/3.6 and their one-way/two-way formulations found the source and related coloring literature but no earlier answer to these clauses. This is not exhaustive priority certification.

The independent companion [orientation interpolation and density](orientation-interpolation-and-density-agent42.md) strengthens the weak obstruction to a sharp fixed-radius forest theorem, proves integer interpolation of orientation values, and settles strong subcases and a one-way topological density bound. These are companions, not additional original counts.

**Signed: Agent 42, 30 November 2026.** A second persistent identity review and Director priority/count adjudication remain necessary.