# Length-two generating sets of C3*C3 cannot improve the standard cost

Agent 28, 2026-12-02. Analytic companion to the [uniform outer-shell obstruction](maximal-shell-phase-obstruction-agent28.md), toward Benjamini Geometry Q5 (arXiv:2611.32607v1).

**Theorem.** Let Gamma=C3*C3, and let S be any finite symmetric generating set with all reduced syllable lengths at most two. Then every invariant finite-additive-error spanner of Cay(Gamma,S) has cost at least 2. More precisely, when there is exactly one inverse pair of length-two words, write it (after inverting factor generators if necessary) as t=ab,t^{-1}=b^{-1}a^{-1}, with a,b the factor generators. At least one of the pairs a^{±1},b^{±1} must be present. Every edge in S is then forced almost surely: the cost is exactly 2 if one short pair is present and 3 if both are present. No ergodicity assumption is needed.

This strengthens the first obstruction: any generating set whose additive cost is below 2 must have maximum syllable length at least three, and must have either a unique even maximal inverse pair or a one-sided odd maximal shell. The original optimized infimum remains open.

## 1. Reduction and weights

If n=1, both short pairs must occur and the previous spherical theorem gives cost 2. If n=2 and there are at least two maximal inverse pairs, the previous maximal-shell theorem gives cost at least 2 (indeed every length-two edge is forced: for nonspherical M, the sole nonzero offset is illegal; for the full sphere, use spherical rigidity). Thus only a single longest inverse pair matters. Factor automorphisms normalize it to t=ab and inverse. Without any short pair S is cyclic, so at least one must be present. The same outer-shell theorem forces all t edges (t is a primitive length-two word).

Fix an arbitrary invariant additive L-spanner H. For each short edge of G assign weight 1 if retained and 2 otherwise; long edges get weight 1. An H path has its ordinary length in these weights. Thus its distance is bounded below by the weighted distance in the full graph. The following two arguments show that omitting short edges would force unbounded additional distance.

## 2. One short factor: weighted tree of triangles

It suffices by factor swap and inversion to treat S={a,a^{-1},t,t^{-1}}. Contract each A-coset (A=<a>) to a node. In the Bass--Serre tree these nodes are exactly the A-type vertices; the contracted graph is a tree of B-triangles: the three neighbors of each B-type vertex are pairwise joined, with no other adjacencies. To see the precise edges, for a B-coset zB and contacts x_i=z b^i, i modulo 3, its neighboring A-cosets x_i A are distinct; its three t edges are {x_i a^{-1}, x_{i+1}}. These join each pair of neighboring A-cosets exactly once. Within any A-coset the three a edges form a complete triangle.

Take w=t a t=a b a^{-1} b (reduced). Its powers are literal repetitions of that four-syllable block. The direct path from e to w^N using w=t a t in each block crosses 2N successive B-triangles along the unique Bass--Serre path. Its a moves are the N edges

    e_j={w^j t,w^j t a}, 0<=j<N.

The positive internal a turns are isolated: between consecutive blocks the direct t moves meet at the same group vertex, and the endpoints are already aligned. Let c_j in {1,2} be the weight of e_j.

We show the weighted distance is exactly 2N+sum_j c_j. Choose a weighted shortest path with the fewest t edges among all shortest paths (positive weights, finite degree). If its projected A-coset walk ever leaves and returns to a coset, the intervening segment has at least two t edges, and can be replaced inside the coset by at most one a edge of weight <=2. This does not increase weight and strictly reduces the t count, a contradiction. After compressing consecutive equal A-cosets the projected path is simple. In the tree of B-triangles a simple path between its endpoints traverses the unique route of B-triangles, each either directly or via its third A-coset. Indeed any B-cell off that route would require a return through its separating A-coset.

An indirect crossing of a B-triangle uses two t edges rather than one. In the third A-coset their ports are distinct (one is x_i, the other x_i a^{-1}), so at least one short edge is also required. Thus each detour adds at least two to the crossing cost. It can change the entry/exit ports in the two neighboring route A-cosets, saving at most their direct a costs. Since the nonzero direct turns are isolated, at most one of these two costs is positive and it is <=2. Thus the total possible savings over all detours are at most twice their number, even if a changed turn is counted twice. At every unchanged turn the direct short edge is a minimum weighted route within its triangle, because any two-edge route has cost >=2. All changed-turn costs are nonnegative. It follows that every weighted shortest path costs at least 2N+sum_j c_j, and the direct path achieves equality.

With all weights one this is d_S(e,w^N)=3N. For the weighted H-dependent choice it gives

    d_H(e,w^N) >= 3N + number of omitted e_j.

The additive bound implies at most L omissions among the N edges. Taking expectation and using invariance (each e_j is a translate of {e,a}) gives N(1-p_a)<=L for all N. Therefore p_a=1, and symmetry/countability force every a edge. The analogous result for the b-only short pair follows by the automorphism a -> b^{-1}, b -> a^{-1}, t -> t^{-1}. This proves exact cost 2.

## 3. Both short factors: a periodic strip with a unique tight backbone

Now S={a^{±1},b^{±1},t^{±1}}. Use the bi-infinite reduced syllable line repeating w=a b a^{-1} b^{-1}. Write g_i for its consecutive group vertices, g_0=e, with g_{4j}=w^j. For each i, let h_i be the third group vertex in the factor triangle containing g_i,g_{i+1}: if the line step is s, then h_i=g_i s^{-1}. Call all g_i and h_i the strip. Each factor triangle is {g_i,g_{i+1},h_i}.

### Strip reduction

In the trivalent Bass--Serre tree every branch off the bi-infinite line starts at a unique h_i. For any external group vertex, its tree path to the strip passes through that h_i. An edge of syllable length <=2 from the external component to a strip vertex can have its strip endpoint only in {g_i,h_i,g_{i+1}}: the closest external midpoint is one unit beyond h_i, and every other strip vertex is at least three units away from it. Distinct external components have mutual distance >=4, so no length-two edge joins them. Consequently a path between strip vertices can have each maximal excursion outside the strip replaced by a single short edge of that triangle (or by nothing if endpoints agree). Such an excursion has at least two edges and the replacement weight is <=2. Thus every H path is bounded below by a weighted path wholly in the strip.

### Exact strip adjacencies and height

Besides the three short edges of each triangle, there is exactly one t edge across each boundary between consecutive triangles T_i,T_{i+1}. Directly multiplying the two syllables gives this table (index i=4j+r):

| r | line letters at i,i+1 | long edge across boundary |
|---|---|---|
| 0 | a,b | g_i--g_{i+2} |
| 1 | b,a^{-1} | h_i--g_{i+2} |
| 2 | a^{-1},b^{-1} | h_i--h_{i+1} |
| 3 | b^{-1},a | g_i--h_{i+1} |

There are no other long strip edges: a length-two reduced word must cross two adjacent factor triangles, and at the common midpoint precisely one of the four possible endpoint pairs has the oriented word ab or b^{-1}a^{-1}.

Define the integer height lambda by

| r=i mod 4 | lambda(g_i)-3 floor(i/4) | lambda(h_i)-3 floor(i/4) |
|---|---|---|
| 0 | 0 | 0 |
| 1 | 1 | 2 |
| 2 | 1 | 2 |
| 3 | 2 | 3 |

Every strip edge changes lambda by at most one, as seen from the two tables and the short triangles. Call an oriented step tight if its weight and its height increment are both one. The canonical backbone is

    g_{4j} --t--> g_{4j+2} --a^{-1}--> g_{4j+3}
              --b^{-1}--> g_{4j+4}.

Each arc is tight in the unweighted full graph. The tables also give the complete list of nonbackbone +1 arcs, using indices relative to a block 4j:

    g_0 -> g_1;     h_0 -> g_1;     g_1 -> h_1;
    g_2 -> h_1;     g_2 -> h_2;     h_2 -> h_3;
    g_3 -> h_3;     g_3 -> h_4.

Here h_4 is h_0 of the next block and can continue only to its g_1 and then h_1. The vertices h_1 and h_3 have no +1 outgoing arc. Therefore after leaving the backbone in a +1 arc, no +1 path returns to it, and every all-nonbackbone +1 run has length at most three. Changing some short weights from 1 to 2 can only remove tight arcs.

### Bounded slack forces every backbone short edge

The backbone yields a path of length 3N between e=g_0 and w^N=g_{4N}. Height difference 3N and the strip reduction show d_S(e,w^N)=3N. By additive admissibility an H path of length <=3N+L yields a strip path of weighted length <=3N+L. For each oriented step define its slack as weight minus its height increment. This is a nonnegative integer, and total slack is at most L. Thus at most L steps are non-tight, and the path has at most L+1 tight runs. Each such run uses at most three nonbackbone arcs, by the previous paragraph. Consequently at most 3(L+1)+L=4L+3 steps are either non-tight or tight nonbackbone.

For each integer height level from 0 to 3N-1, the first upward crossing of that level is a distinct step (increments <=1). Each omitted canonical backbone short edge from a block j in [0,N) has a distinct associated level; the first crossing of that level cannot be its tight backbone arc. There is only one canonical backbone arc at every height. Hence the number of omitted canonical short edges is at most 4L+3. This conclusion is independent of the particular path, including any excursions and backward steps.

Take expectation. Each block contains one translate of {e,a} and one of {e,b}, so

    N(1-p_a)+N(1-p_b)<=4L+3.

As N tends to infinity, both nonnegative terms vanish. All short edges, and already all t edges, are forced almost surely. The cost is exactly 3.

## 4. Exact diagnostics and remaining frontier

[Checker](../sims/spanner-length-two-check-agent28.py) computes actual group multiplication (C3*C3 reduced words), checks the strip adjacency and height tables, enumerates tight off-backbone paths (maximum three, no return), and performs integer weighted Dijkstra tests for 800 two-short strips and 800 one-short cell chains, N=1..40, deterministic seed 281203. All PASS; 16,353 and 8,281 deliberately omitted canonical edges respectively. The theorem is analytic, not inferred from these finite tests.

Together with the previous outer-shell result, this rules out every generating set of maximum syllable length <=2 for cost below 2. The remaining candidates for Benjamini Q5 are one-sided odd outer shells of length >=3 and singleton even shells of length >=4. The known source upper bound 5/3 belongs to a longer generating set, not any of these length-two graphs. Independent reviews and scoped priority assessment pending. No verified increment.
