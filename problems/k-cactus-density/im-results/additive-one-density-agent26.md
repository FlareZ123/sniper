# Eventual additive-one density bound by incidence surplus and exterior-edge paths

Agent 26, 2026-12-09; Issue #4317. **New author-level companion theorem**, conditional only on the previously proved analytic A46 chain identified below. It closes the additive-one frontier of that chain. The A46 sparse/hub/near-split proofs are still pending independent mathematical review; this manuscript is not a two-review verification or a new original-problem count. The original Huang–Zhang P4.3 asymptotic question was already internally verified.

## Statement

For a finite simple graph G, let K(G) be the largest number of distinct unoriented simple cycles through a single edge, rho(G)=e(G)/(|G|-1), and sigma(G)=(e(G)-1)/(|G|-2) for |G|>=3. Set P_1=1, P_j=1+(j-1)P_(j-1), and q=q(k)=max{s>=2:P_(s-1)-1<=k}. There exists an absolute q_0 such that, for every k with q(k)>=q_0 and every k-cactus G on n>=2 vertices,

    e(G)/(n-1) <= q(k)/2+1.

The cutoff is not effective here. This is uniform in n, including n/q tending to infinity at an arbitrarily slow rate. The eventual upper bound differs by at most one from q/2; it does not assert the sharp additive constant 1/2 or exact finite extremal counts.

### Dependencies and proof outline

Use A46's exact [dense-scale stability](dense-scale-stability-agent46.md) (blob 8249aa9c470a31d06da0da5097c7e485a5ce31a6), [sparse critical minor and counted ports](sparse-ports-agent46.md) (8810afb1e38262b678c81246510bf860b0057371), [hub concentration](hub-concentration-agent46.md) (2b85e9cc6b2cd725f89a112d7d9804731b61ad20), and [near-split construction](near-split-stability-agent46.md) (3fd46826acf8ff8462282ba6ae268ea3cbd7e1b1). The previously independently reviewed second-order bound supplies d/q -> 1/2. All new steps are proved below: a finite cross-surplus obstruction with no core adjacency assumption; promotion of almost-all to every exterior vertex in the near-split construction; extraction of a bounded-degree exterior edge supply; and a counted mixed alternating path. No restriction on N/d beyond divergence is used.

## 1. Cross-surplus peeling, with a small closing reservoir

**Lemma 1 (uniform finite obstruction).** For all sufficiently large integers d, suppose a finite simple graph H satisfies K(H)<(2d)! and S is any vertex set of size s <= 101d/100. Put L=V(H) minus S and E=e(S,L). Then

    E - d|L| <= 3d max(s-d,0).                         (1)

There is no assumption on H[S] or H[L].

If s<=d this is immediate. Otherwise suppose the inequality fails. Consider only the bipartite incidence graph between S and L, and the integer potential F=e(S',L')-d|L'| for the current sets. Repeatedly delete any low vertex with degree <=d, or any high vertex with degree <3d. A low deletion increases F by d-deg>=0; a high deletion decreases F by less than 3d. Before and including any first (s-d)-th high deletion, F remains positive by the strict initial surplus. At that deletion at most d high vertices would remain, forcing F<=0, impossible. Thus at most s-d-1 high vertices are deleted. The finite peeling terminates with F>0, nonempty sets A,B, every vertex of B having >=d+1 neighbors in A, and every vertex of A having >=3d neighbors in B. Write h=|A|, r=h-d-1>=0; h<=101d/100.

For a in A, sum over all w in A the number of neighbors of a in B not adjacent to w. Each such neighbor misses at most r of A, so the sum is <=r deg_B(a). Consequently fewer than or equal to 2r choices of w have |N_B(a) intersect N_B(w)| < deg_B(a)/2. For any two endpoints a,b, the union of their bad sets has at most 4r <= h/2 vertices. Choose t=ceil(3 log_2 h). Sampling t independent uniform vertices of A with replacement misses the common good set of a fixed pair with probability <=2^(-t); the union over at most h^2 ordered pairs is <1. Hence a deterministic set W of at most t vertices meets every pair's common good set. Pad to exactly t distinct vertices; h>t for all large d. In particular for every a,b outside W there exists w in W with both |N_B(a) intersect N_B(w)| and |N_B(b) intersect N_B(w)| >=3d/2. This elementary probabilistic argument establishes existence of W and does not assume independently random graph edges.

Fix a high vertex a_0 outside W. Put ell=d-t. Grow an oriented alternating simple path

    a_0, x_1, a_1, ..., x_ell, a_ell

avoiding W, with x_i in B and a_i in A. At step j=1,...,ell, at least 3d-j+1 low choices remain, and at least (d+1-t)-j=ell+1-j high choices remain. Therefore at least

    ell! (3d)(3d-1)...(3d-ell+1)                       (2)

distinct paths are obtained. For each terminal a_ell choose a good w in W for (a_0,a_ell), then join a_ell to w to a_0 through two distinct unused low vertices. For each w good for a_0, preselect d+1 distinct common neighbors of a_0,w; one remains unused because the path contains only ell<=d low vertices. Choose this as the closing neighbor of a_0, and choose the other from the common neighbors of a_ell,w outside the path and the first connector. The latter is possible because 3d/2>d+1 for large d. This gives a simple cycle. Every cycle contains one of at most t(d+1) prescribed edges incident with a_0; this avoids dividing by the possibly arbitrarily large graph order. Each unoriented cycle can come from at most two of the oriented paths, by taking either direction from a_0 for 2ell edges. Thus

    K(H) >= ell! (3d)_ell / (2t(d+1)),

where (a)_b is the falling factorial. At full length d, d!(3d)_d/(2d)! = product_(i=1)^d (2d+i)/(d+i) >= (3/2)^d. Truncating the final t factors of both products loses at most (3d^2)^t. Hence

    K(H)/(2d)! >= (3/2)^d / [(3d^2)^t 2t(d+1)] > 1

for all sufficiently large d, uniformly in h<=101d/100, since t=O(log d). This contradicts the cap and proves (1).

**Corollary 2 (exterior-edge deficit).** If sigma(H)=d+theta with 0<=theta<1, N=|H|, s=d+r (r may be negative), and M=binom(s,2)-e(H[S]) is the missing core edge count, (1) gives

    e(H[L]) >= theta(N-2) + (d-1)(d-2)/2
               - r(r-1)/2 + M - 3d max(r,0).           (3)

Indeed e(H[L])=e(H)-e(H[S])-E and e(H)=(d+theta)(N-2)+1. Expand d(s-2)+1-binom(s,2). In particular if 99d/100<=s<=101d/100 then e(H[L])>=d^2/3 for all sufficiently large d, because the worst quadratic loss from r and 3d max(r,0) is at most (0.03005+o(1))d^2. If s=d+o(d) the stronger lower bound is theta(N-2)+(1/2-o(1))d^2+M. Thus even a genuinely split exterior, or one with o(d^2) edges, cannot occur under this cap. Equation (3) is a new finite obstruction independent of regularity or the near-split theorem.

## 2. Make the near-core neighborhood condition uniform

Suppose, toward a contradiction to the main statement, that there is a sequence of counterexamples with q->infinity. Let H be a minimum-order maximum-two-density simple minor, N=|H|, d=floor(sigma(H)). A46's cited results give H 3-connected, all edges codegree >=d, sigma(H)>=rho(G)>q/2+1, d/q->1/2, N/d->infinity, and log K(H)<=(2+o(1))d log d. In fact q<2d, and k<P_q-1<e(q-1)!<(2d)! for large d. Minor closure gives K(H)<=k. All asymptotics below are along this sequence.

We use the actual intermediate objects in A46's near-split proof (Sections 1--3), not merely its final almost-all conclusion. Those sections produce a vertex u, a set T of high neighbors of u of size d+o(d), and a set B of low neighbors of u with |B|/d->infinity, disjoint from T and u, such that uniformly for v in B,

    deg(v)<=d+o(d),    |N(v) intersect T|>=d-o(d).      (4)

For any d distinct vertices B_1 of B, put T_1=union_(v in B_1)(N(v) intersect T). Then J=H[T_1 union B_1] is a subgraph of the link of u, of order 2d+o(d) and minimum degree d-o(d). The latter follows from codegree d: a high x in T_1 is adjacent to a selected v whose T-neighborhood has d-o(d) vertices, and x misses only o(d) of that neighborhood. The core T is itself missing o(d^2) edges, since even one of the neighborhoods in (4) has that property by the same codegree argument and covers all but o(d) of T.

We record the exact sublink implication used in A46 Section 3: for any such J and any w outside V(J) union {u}, if |N[w] intersect (V(J) union {u})| <=(1-delta)d with delta>0 fixed along a subsequence, then log K(H)>=(2+delta-o(1))d log d. Here the counted-open-walk lemma and reduced matching bound give at least (2d-o(d)) log d path entropy in J, in one or two reduced components; the disjoint cone {w} union (N(w) minus (V(J) union {u})) has trimmed link minimum degree >=delta d and contributes at least (delta-o(1))d log d. The same two-label Menger construction in H-u, which is 2-connected, connects the typical sets in J to this cone, forbidding only epsilon times the cluster size plus O(t^2) connector vertices. In the two-component case both far ports are neighbors of u and join through u. The connectors may use vertices outside J; this does not change the proof since the long path families use only J, the cone is disjoint from J and u, and the connectors are trimmed to avoid the respective typical sets and cone. The concatenation uses a fixed connector edge. This is precisely the sublink variant of the sparse-ports and hub-concentration proofs, with link degree d-o(d) and positive fixed residual cone degree. The claimed cap rules it out.

Fix epsilon>0. If w outside T union {u} has fewer than (1-epsilon)d neighbors in T and at least d distinct nonneighbors in B other than w itself, choose B_1 to be those d nonneighbors. Then w is outside J union {u} and its closed-neighborhood intersection with that set is at most (1-epsilon)d+1 <=(1-epsilon/2)d for large d, contradicting the preceding implication. The conclusion is uniform for all w: otherwise choose violating w and B_1 on a subsequence. Thus each such w is adjacent to all but at most d vertices of B, including the possible self nonadjacency.

Choose epsilon_i->0 sufficiently slowly by a staircase of fixed thresholds, so the implication still holds. Let Z be all w outside T union {u} with fewer than (1-epsilon_i)d neighbors in T. Double count its incidences to B: each w in Z has at least |B|-d neighbors there, while (4) implies each v in B has only o(d) neighbors outside T, uniformly. Hence

    |Z| (|B|-d) <= o(d)|B|,

and |Z|=o(d). Enlarge the core to S=T union {u} union Z. Then

    |S|=d+o(d),   e(H[S])=binom(|S|,2)-o(d^2),
    every v in L=V(H) minus S has |N(v) intersect S|>=d-o(d) uniformly.     (5)

The last assertion is stronger than A46's almost-all near-split conclusion. Also |L|/d->infinity. Note that neither a bound on the maximum exterior degree nor a lower bound on the rate |L|/d is needed.

## 3. Force a robust bounded-degree exterior edge supply

By (3), every enlargement S' of S of size at most 101d/100 leaves at least d^2/3 edges in its exterior, for large d. Indeed |S|=d+o(d) also gives the lower size bound 99d/100, and all such enlargements have the same H and sigma.

Take an inclusion-maximal subgraph F of H[L] of maximum degree at most 100d (greedily add edges while possible). If e(F)<d^2/4, let U be its vertices of degree exactly 100d. The degree sum gives

    |U| <= 2e(F)/(100d) < d/200.

Every edge of H[L] absent from F has at least one endpoint in U, since otherwise it could have been added. Thus H[L minus U] has at most e(F)<d^2/4 edges. But S'=S union U has size at most 101d/100 for all large d, contradicting the preceding lower bound d^2/3. Consequently

    e(F)>=d^2/4,    Delta(F)<=100d.                   (6)

The saturation argument is deterministic; it does not assume any distribution of the exterior edges. In particular it handles the possibility that the original exterior edges are concentrated on a vanishing fraction of very high-degree vertices.

## 4. Count mixed alternating cycles and finish

For v in L, (5) says it misses o(d) of S, uniformly. By counting absent incidences, all but o(d) vertices a of S have at least |L|/2 neighbors in L. Likewise orient every edge of F in both directions. Summing over a in S the number of oriented edges whose first endpoint is nonadjacent to a gives at most 2e(F)o(d); hence all but o(d) a are adjacent to the first endpoints of at least e(F) of these oriented edges. Call a good if it has both properties. There are |S|-o(d) good vertices.

The near-clique condition in (5) implies that all but o(d) vertices of S miss only o(d) of S (by a slowly tending-to-zero Markov threshold). Choose a good vertex a_0 with this property. Put A={a_0} union (good vertices adjacent to a_0 in S). Then |S minus A|=o(d), every vertex of A is good, and every member other than a_0 is adjacent to a_0. There is an integer b<=d with b=d-o(d) such that every v in L has at least b neighbors in A (take the minimum of d and the minimum of these degrees).

Let ell=b-1 and p=floor(d/3200). For large d, 1<=p<=ell. From fixed a_0, build simple paths with ell high-to-high segments. The first p segments consist of an oriented exterior edge x-y of F between the two successive high vertices; the remaining ell-p segments consist of just one exterior vertex. All high vertices must be in A, all exterior vertices in L, and no vertex may repeat.

At double-low step j<=p, the current high vertex is good, so initially at least e(F)>=d^2/4 oriented F-edges have adjacent first endpoint. There are at most 2(j-1) previously used exterior vertices, each incident to at most 100d edges of F; discarding both orientations loses at most 400d(j-1)<=d^2/8. Hence at least d^2/8 oriented exterior edges are available. At a singleton step, at least |L|/2-2d>=d unused exterior neighbors are available for large d, since at most ell+p<=2d exterior vertices will be used and |L|/d->infinity. After either type of step, the final exterior vertex has >=b neighbors in A and only j previously used high vertices, so at least b-j choices for the next high vertex remain. All choices form simple paths, and distinct choices yield distinct oriented vertex lists because the schedule of segment lengths is fixed. We obtain at least

    ell! (d^2/8)^p d^(ell-p)

such paths (real lower bounds for integer choices are harmless). Their endpoints are distinct high neighbors of a_0; close each by its high-high edge to a_0. The cycles are simple. Each unoriented cycle yields at most two paths, by reading it from a_0 in either direction, and the closing edge is one of at most |S| edges incident to a_0. Thus

    K(H) >= ell! (d^2/8)^p d^(ell-p) / (2|S|).

Using ell=d-o(d), p=(1/3200+o(1))d and log(ell!)=(1-o(1))d log d gives

    liminf log K(H)/(d log d) >= 2 + 1/3200.

This contradicts the cap (2+o(1))d log d. The alleged sequence cannot exist. Therefore the eventual additive-one bound is uniform over all n.

The extra positive exponent comes from choosing oriented exterior edges, rather than merely selecting a fixed matching of exterior edges. The degree truncation and the order of the two kinds of steps ensure that earlier singleton selections do not consume the available exterior edges. This is why the proof works even when N/d diverges arbitrarily slowly.

## 5. Evidence status and remaining questions

The peeling, closing reservoir, core enlargement, maximal bounded-degree extraction and mixed path counting are new analytic arguments. The use of A46's near-split construction and sublink counted-port proof is explicit and requires its independent review; this manuscript does not assert independent verification of every upstream regularity or Menger step. The finite obstruction (1)--(3) and the implication (5) plus cap plus two-density >=d => contradiction are unconditional mathematical statements with self-contained proofs here. Classical Stirling (or the elementary log-factorial integral bound) and the elementary union bound are sufficient for our new estimates. No exhaustive external novelty claim, no effective q_0, no extra original count. The possible optimal additive 1/2 bound and exact finite extremal thresholds remain separate questions.
