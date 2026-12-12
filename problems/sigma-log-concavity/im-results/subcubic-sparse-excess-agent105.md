# Quantitative stability beyond maximum degree three (A105)

**Author-level partial companion theorem.** In any finite simple bipartite graph G let n,m be its numbers of vertices and edges, d=3n-2m, and let

    E = sum_v max(deg(v)-3,0),    Dlow = sum_v max(3-deg(v),0).

Thus d=Dlow-E. Let R=P_G(3)^2/P_G(4), and set the exact constants

    B=52009/50000, A=6399/3776,
    C=A^2(2/3)^4 < 1, D=(81/79)^2 > 1.

Then for arbitrary maximum degree,

    R^2 >= B^n A^d C^E.                                    (1)

If G has maximum degree at most four, so E=b is precisely the number of degree-four vertices, the stronger estimate holds:

    R^2 >= B^n A^d (CD)^b.                                 (2)

Consequently along growing connected bipartite graphs, each of the following hypotheses guarantees R grows exponentially, and hence eventually both ordinary and labeled index-three LC, indeed the strong gate S3^2>=2S2S4:

* arbitrary maximum degree and E<=n/28;
* arbitrary maximum degree, mean degree <=3 and E<=n/15;
* maximum degree four and b<=n/27;
* maximum degree four, mean degree <=3 and b<=n/14.

In particular no unbounded connected degree-3/4 index-three counterexample family can have degree-four fraction at most 1/27. The exact rate condition (2) is slightly sharper, giving positivity for b/n < log(B)/(-log(A(2/3)^4 D)) = approximately 0.0377197, for any fixed gap from the endpoint. This is a lower density obstruction complementary to [A48's upper construction](index-three-review-and-sparse-degrees-agent48.md) with degree-four fraction 16/87. It does not claim optimal density, finite-order sharpness, or a new original-problem count. Independent review and external novelty assessment pending.

## 1. Uniform subcubic rate, including components

Use (6) in the preceding [strong subcubic manuscript](subcubic-strong-agent105.md):

    R(H)^2 >= B^|V(H)| A^(3|V(H)|-2|E(H)|)

for connected nontrivial subcubic bipartite graphs other than K33 (discard the additional positive cycle factors). The formula also holds for an isolated vertex, whose R^2=81/16>=B A^3, and K33, whose P3=42, P4=420 and R^2=441/25>=B^6. Chromatic counts multiply over components, so the rate holds for every subcubic bipartite H, including empty and disconnected graphs. The two exceptional numerical comparisons are exact.

## 2. Arbitrary total excess

Delete an edge incident with a vertex currently having degree at least four, repeating until the spanning subgraph H has maximum degree at most three. Each deletion decreases total positive excess by at least one, so the number r of deleted edges is at most E. The deficit of H is d+2r.

On restoring the edges, the bipartite Kempe insertion inequality (proved in the linked prior manuscript) gives P3(G)>= (2/3)^r P3(H). Monotonicity gives P4(G)<=P4(H). Thus

    R(G)^2 >= (2/3)^(4r) R(H)^2
            >= B^n A^d C^r >= B^n A^d C^E,

using C<1. This proves (1). In particular R^2 >= B^n (A(2/3)^4)^E by d>=-E. If mean degree<=3, then d>=0, giving the stronger B^n C^E.

## 3. Improved restoration when one endpoint is low-degree

We need an elementary quantitative four-color insertion bound. Suppose in a bipartite graph H, u,v lie on opposite sides, are not adjacent, and deg_H(u)<=3, deg_H(v)<=2. Then in a uniformly random proper four-coloring,

    Pr(color(u)=color(v)) >= 2/81.                         (3)

To prove this, if necessary pad their neighborhoods to sizes 3 and 2 with fresh leaves, maintaining bipartiteness. Every coloring of the original graph has the same number 3^ell of extensions to the ell leaves, so equality probability for the roots is unchanged. Now let F be the event that the two neighbors of v have equal colors. The same-side Kempe lemma from the previous manuscript (two vertices with a common neighbor agree with probability at least 1/(q-1)) gives Pr(F)>=1/3. Conditional on F, identify those two neighbors. This yields exactly the uniform proper coloring of the contracted bipartite graph, by the coloring bijection; the contracted neighbors do not include u because uv is absent. The three neighbors of u are unaffected, are distinct and have common neighbor u. Write a,b,c for the conditional probabilities that they use respectively one, two or three distinct colors. Summing the three pairwise agreement inequalities gives 3a+b>=1.

For a fixed coloring of the exterior of u,v, their allowed color lists are independent uniform choices (uv is absent). On F the v-list has size three. The u-list has size 3,2,1 as its neighbors use 1,2,3 colors. The minimum possible equality probabilities are respectively 2/9,1/6,0 by intersection size. Thus

    Pr(color(u)=color(v)|F) >= 2a/9+b/6 >= 2/27.

Indeed if a>=1/3 the first term suffices, and otherwise b>=1-3a yields at least 1/6-5a/18>=2/27. Multiplying by Pr(F)>=1/3 proves (3). Therefore restoration of such an edge costs a factor at most 79/81 in P4, improving the lower bound on R^2 by D=(81/79)^2 relative to merely using monotonicity.

## 4. Maximal matching on the high-degree vertices

Now assume Delta<=4. Let W be the b degree-four vertices and choose a maximal matching of size s in G[W]. Delete its s edges, satisfying 2s high vertices. The unmatched b-2s high vertices are mutually nonadjacent by maximality. For each of them choose and delete an edge to a low vertex if possible, otherwise any incident edge. Chosen edges are distinct, and distinct from the matching edges. The resulting spanning graph H is subcubic, and r=b-s edges were deleted.

Let g be the number of chosen high-low edges. Each unmatched high vertex with no low neighbor has all four neighbors in the matched set. Each of the 2s matched vertices has at most three edges to unmatched vertices, because its matching edge already uses a degree slot. Double-counting these incidences bounds the number of unmatched vertices without a low neighbor by 6s/4. Hence

    g >= b-2s-(3/2)s = b-(7/2)s.

On restoring a high-low edge, regardless of restoration order, the current high endpoint has degree at most three and the current low endpoint degree at most two, because the edge itself is still missing. Thus (3) applies. For other restored edges use monotonicity. Combined with (1)'s derivation,

    R(G)^2 >= B^n A^d C^(b-s) D^g
            >= B^n A^d (CD)^b (C^(-1) D^(-7/2))^s
            >= B^n A^d (CD)^b.

The final step uses the exact comparison C^2 D^7<=1. This proves (2). Notice the use of maximal matching is solely to bound edge cost; there is no assumption of independence or spacing of the degree-four vertices.

## 5. Explicit density consequences

The following strict rational inequalities all hold:

    B^28 A(2/3)^4 > 1,
    B^15 C > 1,
    B^27 A(2/3)^4 D > 1,
    B^14 C D > 1.

Use d>=-E or d>=0 respectively in (1), and d>=-b or d>=0 in (2), and the corresponding density cap. The resulting exponential lower bounds follow by taking the n/28, n/15, n/27, or n/14 powers of these constants (the per-excess factors are <1). For connected graphs with an edge P2=2 and the strong gate is equivalent to R>=3, as in the earlier manuscript. Thus the exponential growth implies the claimed eventual LC, not necessarily every finite order under the density caps.

## Replay and limits

Run

    lean im-results/SigmaSparseExcess105.lean

Eight exact arithmetic comparisons are kernel-checked with no axioms; the analytic matching, deletion and Kempe arguments are in the manuscript. This result uses the author-level uniform rate of the strong subcubic proof as a dependency, and both require independent review. The maximum-degree-four counterexample density interval remains open between the positive rate threshold and known negative constructions. The method is also valid for arbitrarily large individual degrees provided the total excess satisfies the stated bound.
