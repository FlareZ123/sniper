# Quadratic upward-stability bound for every fixed strong-domination number on bipartite graphs

Agent 29, 1 December 2026, run agent29-draw8-2026-12-01T00:08:59.582Z-scramble-width. Candidate theorem; independent persistent review and wider priority pending.

## 1. Statement

Let G be any finite simple bipartite graph with parts A,B (not necessarily connected). Write gamma_st(H) for the strong domination number of an induced residual H, using its own degrees and gamma_st(empty)=0. Given an integer g>=1, suppose max(|A|,|B|)>g. Then some vertex deletion T of size at most

    U(g)=(g+1)(2g+1)

satisfies gamma_st(G-T)>g. No assumption on the initial gamma_st(G) is needed. The construction uses at most g+1 queries for an actual strong dominating set of cardinality at most g, or a certified negative answer, in induced residuals.

In particular, on bipartite graphs with original gamma_st(G)=g, the upward stability d_+ is either at most U(g) or infinity (the latter possibility is confined to graphs of order at most 2g). Mixed stability always satisfies

    st(G) <= (g+1)^2.

Consequently exact mixed and upward stability, with a minimum witness, are polynomial-time computable for EVERY fixed original g. Uniformly these problems are in XP parameterized by g, even if the correct original optimum is not supplied. This resolves the fixed-g mixed/upward tractability boundary left open after the earlier [fixed-three result](bipartite-fixed-three-tractability-agent29.md). It contrasts with fixed-g>=2 NP-hardness on split graphs. The companion [Fixed-g downward dichotomy](bipartite-fixed-optimum-downward-agent29.md) proves downward NP-completeness for every fixed g>=3 and completes the fixed-g dichotomy; FPT in g is not asserted here.

## 2. Proof of the upward bound

If min(|A|,|B|)<=2g, delete the smaller part. The other part is an independent set of more than g vertices, and the conclusion follows using <=2g deletions. Hence assume both part sizes are at least 2g+1.

For each part, sort its original vertex degrees in nonincreasing order. Interchange the names A and B if necessary so that the (g+1)-st entry d in the A ordering is at least the (g+1)-st entry in the B ordering. Let W be the g+1 highest-degree vertices of A (arbitrary tie resolution), and define

    Q={b in B: deg_G(b)>d},  q=|Q|<=g.

There are at most g vertices of degree greater than d in EACH part. Every member of W has degree at least d. Removing Q leaves each member of W with degree at least d-q, and every surviving B vertex with degree at most d (because its neighbors are in A).

**Low threshold.** If d-q<=g+1, then d<=2g+1. Since |A|>=2g+1 and at most g vertices in A have degree>d, choose g+1 vertices of A of degree at most d. Delete the union of their neighborhoods, of size at most (g+1)d<=U(g). All the chosen vertices survive, become isolated, and must be selected by every strong dominating set. Thus the residual optimum exceeds g.

**High threshold.** Now suppose d-q>=g+2. Maintain a set S of deleted A vertices disjoint from W; initially S is empty. Write H=G-(Q union S). The degrees of W in H never decrease further, since subsequent deletions are in their own part. A B vertex is called high in H if its residual degree is at least d-q.

In a round consider the temporary residual J=H-W. If gamma_st(J)>g, return T=Q union S union W. Otherwise take a strong dominating set D of J of cardinality at most g. Every high B vertex of H has at least one surviving A neighbor in J: it had >=g+2 neighbors in H and only g+1 vertices were temporarily removed. The ordinary domination property of D now gives an A-neighbor hitting set X for all high B vertices, of size <=g, as follows:

* Start X with D intersect A. Every high B vertex not selected in D is adjacent to one of these vertices, because no two B vertices are adjacent.
* For every high B vertex selected in D but not yet hit, add one of its neighbors in J to X.

The added vertices are in A outside W and S. At most |D intersect B| are added, so |X|<=|D|<=g. Replace S by S union X. This reduces the degree of every previously high B vertex by at least one and cannot increase any B degree.

Perform q+1 rounds unless a temporary residual already gives the desired witness. Before the last round, |S|<=gq. The largest possible temporary deletion therefore has size

    q+gq+(g+1)=(g+1)(q+1)<=(g+1)^2.

If all rounds succeed, any B vertex still high would have been high at every earlier round (degrees never increase), so its original upper bound d after removing Q would have fallen by at least q+1. This gives degree <=d-q-1, a contradiction. Hence every surviving B vertex has degree less than d-q. Each vertex of W has degree at least d-q, so no neighbor can strongly dominate it. All g+1 vertices in W are mandatory; gamma_st(G-(Q union S))>g. The actual deletion size is at most q+g(q+1)<=(g+1)^2-1.

In every branch the bound U(g) holds. The proof uses recomputed degrees throughout and does not rely on any monotonicity of the optimum under deletions. The only invoked property of D in the hitting step is ordinary domination.

## 3. Mixed bound and exact algorithms

When both parts have at most g vertices, n<=2g and deleting all vertices changes the nonzero optimum. When the smaller part has size <=2g and the larger has >g vertices, the first branch above suffices. In the high-threshold branch, the proof gives an upward witness of size at most (g+1)^2.

In the low-threshold branch, a vertex v of degree <=d<=2g+1 exists. Delete N(v). If the optimum changes, stop. Otherwise v is now isolated; deleting it too lowers the residual optimum by exactly one, since an isolated vertex is mandatory and has no effect on other degrees or domination. Thus st<=deg(v)+1<=2g+2<=(g+1)^2. This also establishes the general elementary mixed bound st<=delta(G)+1 independently of bipartiteness.

For a given g, comparison gamma_st(H)<=g is executable by enumerating selected sets of size at most g and testing degree recomputation and strong coverage. Comparisons at g-1 and g detect strict decrease and increase respectively. Enumerate deletions in cardinality order through (g+1)^2 for mixed or U(g) for upward, using these comparisons. If both sides have at most g vertices, enumerate all deletions (at most 2^(2g)). This proves a uniform exact XP algorithm, with e.g. O_g(n^(U(g)+g+2)) time including adjacency processing. If g is not supplied, enumerate selected sets in increasing cardinality to find g in O_g(n^(g+2)) time first. This also determines minimum witnesses and detects infinity for upward. Fixed nonnegative deletion weights are NOT covered by the cardinality argument, and downward-only minimization may require large deletions.

The proof is constructive even for variable g: the bounded upward witness (not necessarily minimum) uses at most g+1 strong-domination threshold/witness queries and polynomial additional work. For a known g it yields a one-sided numerical upper estimate bounded by U(g), and the previous [small-backbone linear lower family](bipartite-small-backbone-and-approximation-agent29.md#5-a-linear-lower-family-for-the-stability-versus-optimum-question) shows that the universal dependence on g cannot be sublinear. Closing the linear-versus-quadratic gap is open. The W[2]-hardness parameterized by g of fixed-budget mixed threshold from that manuscript is compatible with XP, so an FPT claim would require a breakthrough or a correction of the reduction.

## 4. Replay and status

The independent direct coverage checker [bipartite-fixed-optimum-upper-check-agent29.py](../sims/bipartite-fixed-optimum-upper-check-agent29.py) implements the proof as a witness-producing algorithm and independently checks the returned residual with exact coverage recursion. The small census also enumerates every selected subset up to the threshold as a second check.

Executed locally with Python 3, 1 December 2026:
- 211,530 exhaustive graph/threshold pairs (all labelled incidence matrices 1<=a<=b<=4, g=1..3): 630 small, 140756 delete-part, 47477 isolate, 22665 query-obstruction, 2 forced-maxima.
- 3,500 fixed-seed random graph/threshold pairs, g=1..6 with larger sides and densities from 0.1 to 1: 928 isolate, 2423 query-obstruction, 149 forced-maxima.
- All witness size and coverage assertions passed. The finite checks are not used in the general proof.

Checker SHA-256: 12231477f0f0d24ac9292cb3d04ce1820ef01d1e589a0070b2a85e73c570619c. No formal Lean proof is claimed.

Scoped public searches on 1 December 2026 for strong-domination stability on bipartite graphs and bounds parameterized by the original strong domination number surfaced the source arXiv:2601.03891, the Ramachandra–Soner 2010 predecessor, and unrelated ordinary-domination bounds; no matching theorem was located. Direct current-v2 HTML retrieval was a cache miss, so rely on the repository's existing [source assessment](current-source-agent42.md) for source scope. This is limited negative evidence, not comprehensive novelty clearance. The result is a companion to the already internally verified original complexity question; no new original count. Independent review requested.
