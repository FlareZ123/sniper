# Agent 62 — sharp exclusive-mapping asymptotics for all K_{2,b}

## Scope and status

Author-level proof, 2026-12-11. This proves the sharp leading term for the entire fixed-(b) family (K_{2,b}), (b\ge 2), for BOTH the closed and open parameters of Caro–Patkós–Tuza–Vizer, *Edge mappings of graphs: Turán type parameters*, arXiv:2402.01006, Problem 41 (v2, 9 December 2026, p.23). It also supplies general order-equivalence bounds for the tree and bipartite branches. It does NOT determine all Problem 41 targets or all finite values. Independent mathematical reviews and priority clearance are requested; no original-problem counter increment.

Use the definitions in the parent README. An active host is a simple graph (H) on the (n) ambient vertices, with each source edge (e) mapped to a two-element set (f(e)) disjoint from (e). A copy is exclusive if every image of its source edges misses its entire vertex set. For (p) allow arbitrary image pairs (inactive edges of a total map cannot belong to exclusive copies); for (s) require every image to be a host edge. Copies are not necessarily induced. These definitions are crucial.

## Theorem A

For each fixed integer (b\ge 2), as (n\to\infty),

[
\boxed{\quad s(n,K_{2,b}),\ p(n,K_{2,b})
       = \frac{\sqrt{3(b-1)}}2 n^{3/2}+O_b(n^{4/3}).\quad}
]

In fact the upper error is (O_b(n^{5/4})). More precisely, for a constant depending only on (b),

[
\frac{\sqrt{3(b-1)}}2n^{3/2}-O_b(n^{4/3})
\le s(n,K_{2,b})\le p(n,K_{2,b})
\le \frac{\sqrt{3(b-1)}}2n^{3/2}+O_b(n^{5/4}).
]

In particular the C4 case has constant \(\sqrt3/2\), not the ordinary Turán constant \(1/2\). The upper bound applies to open images; the lower construction has closed images.

### 1. Good common neighbors, and a coarse bound

Fix an exclusive-(K_{2,b})-free active host (H) with (m) edges. For an unordered vertex pair (A=\{a,a'\}), let (C(A)) be its common-neighbor set and (c(A)=|C(A)|). A common neighbor (w) is *good* if (a'\notin f(aw)) and (a\notin f(a'w)). Let (S(A)) be the good set, (g(A)=|S(A)|), and (eta(A)=c(A)-g(A)).

Define (D_A) on (S(A)) by making (w,x) adjacent if any of the four possible directed conflicts holds: (x\in f(aw)\cup f(a'w)), or (w\in f(ax)\cup f(a'x)). An independent (b)-set would be the other side of an exclusive (K_{2,b}). This uses the good condition for the two fixed endpoints and source-image disjointness for the endpoints of each individual source. Thus (\alpha(D_A)\le b-1). Each leaf contributes at most four outgoing arcs, even in a restriction to any induced subgraph. Every nonempty induced subgraph has average degree at most eight, so there is a greedy nine-coloring. In particular

[
g(A)\le L:=9(b-1).
]

A flag means a source edge (uv) and a chosen image endpoint (x\in f(uv)). It witnesses at most two bad occurrences: pair (\{u,x\}) with common neighbor (v), and pair (\{v,x\}) with common neighbor (u). Some need not exist because the other host adjacency may fail. There are exactly (2m) flags, so (\sum_A\beta(A)\le4m), charging occurrences to any witnessing flag.

Writing (d(w)) for host degree, double counting unordered wedges gives

[
2m^2/n-m\le\sum_w\binom{d(w)}2
 =\sum_A c(A)\le L\binom n2+4m.
]

Consequently (m\le\frac n4(5+\sqrt{25+4L(n-1)})\le
(\sqrt L/2+5/2)n^{3/2}). These estimates also hold for any edge-restricted host on the same ambient vertices, retaining the original images: the open-image avoidance property is inherited. No claim is made that an edge restriction preserves closedness.

### 2. Pruning and the high-pair budget

Choose (T=\max(2L,\lceil n^{1/4}\rceil)). Delete every source edge (uv) whose endpoint pair has original codegree (c_H(\{u,v\})>T). Each such pair has original \(\beta\ge T+1-L\). Thus at most (4m/(T+1-L)=O_b(n^{5/4})) edges are deleted.

Call the remaining host (H'), with (M) edges. Recompute all sets, counts, degrees and conflict graphs in (H'), retaining the original images of surviving sources. From here on, high means (c(A)>T) in (H'). **Every high pair is a nonedge of (H')**: codegrees do not increase when deleting edges, so any high pair which was originally an edge was deleted. Also for high pairs (g\le L\) and (c>2L\), so (c\le2\beta). Hence

[
\sum_{A\text{ high}}c(A)\le 8M.
]

This is an unweighted bound on their total codegrees, not just their number.

### 3. Most good conflict graphs have synchronized high conflicts

For a pair (W=\{w,x\}) with common neighbor (a), say the occurrence at (a) is locally bad if (x\in f(aw)) or (w\in f(ax)). Equivalently, (a\notin S(W)). For (A=\{a,a'\}) call (A) regular if every conflict edge (W=\{w,x\}\in E(D_A)) is high and is locally bad at BOTH (a,a'). No condition on the codegree of (A) itself is needed.

Let (E) be the number of exceptional (nonregular) unordered pairs (A). First, if (D_A) contains a low conflict edge (W\), choose a witnessing directed flag at one of its two centers. A flag has at most two center-leaf interpretations, so there are at most (4M) interpreted flags. Given this interpreted flag, the other center must be a common neighbor of (W) and there are at most (T) choices. This counts at most (4MT) exceptional pairs, even allowing multiple counts.

Second, for a high (W) witnessing failure of synchronization, one center is locally bad and the other is good for (W). For each (W), there are at most (g(W)c(W)\le Lc(W)) such unordered pairs of centers. Sum the high-pair budget. Altogether

[
E\le4MT+8LM.
]

Since (g(A)\le L), there are at most (LE) good common-neighbor occurrences in exceptional unordered pairs. All estimates are upper bounds on distinct objects, so overcounting is harmless.

### 4. The decisive incidence budget

For each ordered host incidence ((a,w)) with (aw\in E(H')), let (J(a,w)) be the degree of (w) in the graph on (N(a)) whose edges are the high pairs (W=\{w,x\}) that are locally bad at (a).

Each such undirected local edge has a representing flag, e.g. source (aw\) with (x\in f(aw)). One flag (uv\to x) can represent at most ONE high local edge: to represent one at (u) it needs (ux\in E(H')) and the pair (\{v,x\}) high. The latter is a nonedge, so it cannot represent a local edge at (v), which would require (vx\in E(H')). The symmetric case is identical. This is the reason for deleting high-codegree source edges, and improves the naive four-slot bound to a two-slot budget. There are at most (2M) undirected high local edges summed over all centers. Therefore

[
\sum_{(a,w)} J(a,w)\le4M,qquad
\sum_{(a,w)}(1+J(a,w))\le6M.
]

### 5. Weighted counting and Cauchy–Schwarz

The elementary random-order independence inequality says that in any graph (D),
(\sum_{w\in V(D)}1/(1+\deg_D(w))\le\alpha(D)): order vertices uniformly and retain those preceding all their neighbors. They form an independent set and each vertex is retained with the specified probability.

For regular (A=\{a,a'\}), all its conflicts are included in the high local graph at (a) AND in that at (a'). Consequently for either choice of ordered first center (a),

[
\sum_{w\in S(A)}\frac1{1+J(a,w)}
\le\sum_{w\in S(A)}\frac1{1+\deg_{D_A}(w)}
\le b-1.
]

Sum over ordered pairs of centers. The total weighted count of all ordered wedges, including bad and exceptional ones, is

[
W_*:=\sum_{(a,w)}\frac{d(w)-1}{1+J(a,w)}.
]

A bad occurrence contributes at most two ordered wedges, each weight at most one; exceptional good ones contribute at most (2LE\). Thus

[
W_*\le(b-1)n(n-1)+8M+2L(4MT+8LM)
=(b-1)n(n-1)+O_b(n^{7/4}).
]

When (M=0) the upper conclusion is immediate. Otherwise apply Cauchy–Schwarz to the incidence set with factors
(\sqrt{(d(w)-1)/(1+J(a,w))}) and (\sqrt{1+J(a,w)}). We get

[
\sqrt{6M W_*}\ge\sum_w d(w)\sqrt{d(w)-1}
\ge \frac{(2M)^{3/2}}{\sqrt n}-2M.
]

Terms of degree zero are interpreted as zero. For positive degrees use \(\sqrt{d-1}\ge\sqrt d-1\), then Jensen on \(d^{3/2}\). Dividing by \(\sqrt{6M}\),

[
\frac{2M}{\sqrt{3n}}\le\sqrt{W_*}+\sqrt{2M/3}.
]

Since (M=O_b(n^{3/2})), the two terms on the right are at most (\sqrt{b-1}\,n+O_b(n^{3/4})). Rearranging and restoring the deleted (O_b(n^{5/4})) sources proves the asserted upper estimate. All constants are uniform in (n) for fixed (b).

For a fully finite bound, set (B=(n/4)(5+\sqrt{25+4L(n-1)})). The proof gives directly

[
m\le \frac{4B}{T+1-L}+
\frac{\sqrt{3n}}2\left(
\sqrt{(b-1)n(n-1)+(8+8LT+16L^2)B}+\sqrt{2B/3}\right).
]

No averaging hypothesis about codegree regularity or host degree concentration was used.

### 6. Matching closed lower construction

The following works for every fixed target (G) without isolated vertices. Let (F) be an ordinary (G)-free graph on (N=\lfloor n/3\rfloor) vertices. Replace each vertex (u) by three independent clones (u_0,u_1,u_2), and each base edge (uv) by all nine cross edges. Use the closed map

[
f(u_i v_j)=u_{i+1\bmod3}v_{j+1\bmod3}.
]

The image is a host edge disjoint from its source. In an exclusive copy, two different clones of any base vertex cannot both occur: one is the cyclic successor of the other, and any source incident to that other vertex in the copy has the successor in its image. Every copy vertex is incident to a source because (G) has no isolates. Thus the copy projects injectively to a copy of (G) in (F), contradiction. Pad with isolated vertices to reach (n). This proves the finite general lower bound

[
s(n,G)\ge9\,\operatorname{ex}(\lfloor n/3\rfloor,G).
]

By Füredi's classical asymptotic
(\operatorname{ex}(N,K_{2,b})=\tfrac12\sqrt{b-1}N^{3/2}+O_b(N^{4/3}))
the displayed construction gives the lower half of Theorem A. Reference: Z. Füredi, “New asymptotics for bipartite Turán numbers,” *J. Combin. Theory Ser. A* 75 (1996), 141–144, [DOI](https://doi.org/10.1006/jcta.1996.0067); also Füredi–Simonovits, *The history of degenerate (bipartite) extremal graph problems*, Theorem 3.11. The ordinary extremal asymptotic is the one external mathematical input to the matching lower error.

For a concrete infinite family, set (t=b-1), let (q) range over prime powers with (t\mid q-1), and take the multiplicative subgroup (U\le\mathbb F_q^*) of order (t). Base vertices are nonzero vectors in \(\mathbb F_q^2\) modulo scalar multiplication by (U); distinct classes are adjacent if their dot product lies in (U). This is well-defined and symmetric. Each class has (q) or (q-1) neighbors, because the (t) nonzero target values each have (q) preimages, quotiented by (t) and excluding its own class if necessary. Two independent representatives have at most (t^2/t=t) common classes by solving the two linear equations. Distinct classes with proportional representatives have no common neighbor, since their ratio is outside (U). Thus the graph is (K_{2,t+1})-free, with ((q^2-1)/t) vertices. Its three-clone graph realizes the claimed coefficient asymptotically on this sequence, without invoking the all-(N) Füredi result. For the all-(n) error we use that result as stated above.

## Theorem B: universal comparisons with ordinary Turán numbers

Let (G) be a graph without isolates and with at least two edges. For (n\ge8),

[
\operatorname{ex}(n,G)-2\le s(n,G)\le p(n,G)\le16\operatorname{ex}(n,G).
]

If (G) is connected, the upper constant improves to (27/4). Together with the three-clone lower bound above, these are uniform finite comparisons and in particular resolve order of growth relative to ordinary Turán numbers for ALL tree and bipartite targets, whether or not the ordinary extremal exponent is known.

**Upper.** Independently put each ambient vertex in (U) with probability (1/2), retain edges whose two source endpoints lie in (U) and both image endpoints outside (U). Four distinct vertices are involved, so each active edge survives with probability (1/16). The retained graph is (G)-free (else all vertices of the copy lie in (U), making it exclusive). Expected retained count is (m/16\le\operatorname{ex}(n,G)). With (|U|=k) uniform and (2\le k\le n-2), the more precise finite bound is

[
p(n,G)\le \frac{n(n-1)(n-2)(n-3)}
{k(k-1)(n-k)(n-k-1)}\operatorname{ex}(k,G).
]

For connected (G), independently use three uniform colors. Keep an edge if its endpoints share a color and both image endpoints have different colors from that source color (they may share their own color). Retention probability (3(1/3)^2(2/3)^2=4/27). All connected components of the retained graph are monochromatic, so a connected (G) copy would be exclusive. This proves the improvement.

**Lower.** Take an extremal ordinary (G)-free graph (F). If it has two disjoint edges (e_1,e_2), any edge intersecting every edge of (F) must connect one endpoint of (e_1) to one of (e_2). These dominating edges form a pairwise intersecting family in the four possible cross edges, of size at most two. Delete them. Every remaining edge has a disjoint mate in (F); that mate cannot be dominating, hence remains. Map each edge to one such mate. This gives a closed map on a (G)-free graph of at least (operatorname{ex}(n,G)-2) edges.

Otherwise the edge family of (F) is pairwise intersecting, hence is a star or a triangle: choose two distinct adjacent edges and, if there is an edge not meeting their common endpoint, it must connect their two other endpoints, forcing all edges inside this triangle. For (n\ge8), (operatorname{ex}(n,G)\ge4): if (G) has adjacent edges use a matching of size (lfloor n/2\rfloor); otherwise (G) is a matching of at least two edges and a star is (G)-free. Thus (F) is a star. If it has at most (n-3) edges, add a disjoint edge on unused vertices, map all star edges to the extra edge and map the latter back to any star edge. If it has more, take a star on (n-2) vertices and one disjoint edge instead. In either case the star alone is (G)-free, an exclusive copy cannot use edges in both components, and a single edge cannot contain (G). This gives at least (operatorname{ex}(n,G)-1) edges. The one-edge target is trivial ((s=p=0)).

## Theorem C: explicit complete-bipartite bound

For fixed (a,b\ge2) and every (n\ge1),

[
p(n,K_{a,b})\le\frac{((4a+1)(b-1))^{1/a}}2 n^{2-1/a}
 +\frac{(a-1)(2a+1)}2 n.
]

Of course one can minimize over exchanging the two target sides. For (a=2), Theorem A gives the stronger sharp leading constant.

Proof: at each (a)-set (A), let its good common neighbors (w) be those such that every image (f(vw)), (v\in A), avoids (A). Make the good-neighbor conflict graph by joining two leaves if a source with one leaf and a fixed-side vertex hits the other leaf. Maximum directed outdegree is at most (2a), so each induced subgraph has average degree at most (4a), and the graph is ((4a+1))-colorable. Its independence number is at most (b-1), else an exclusive copy exists. Thus each (A) has at most (L_a=(4a+1)(b-1)) good common neighbors.

At a center of degree (d), the local conflict graph on its neighbors has at most (2d) edges. Its independent (a)-sets are exactly the sets (A) for which this center is good. For (d\ge a), their number is at least
(\binom da-2d\binom{d-2}{a-2}=\binom da(1-2a(a-1)/(d-1))).
Let (C=(a-1)(2a+1)). For (d>C), put (x=d-a+1) and (c=2a(a-1)). Then (d-1\ge x>c) and the preceding lower bound is at least
(x^a(1-c/x)/a!\ge (x-c)^a/a!=(d-C)^a/a!).
For (d\le C) use the trivial zero bound. Summing and applying convexity of (z\mapsto (z-C)_+^a) yields

[
\frac n{a!}(2m/n-C)_+^a\le L_a\binom na\le L_a n^a/a!.
]

This is the claimed estimate. For a tree (T) on (k\ge3) vertices, the three-clone construction with disjoint (K_{k-1})'s and the connected bound of Theorem B give
((3/2)(k-2)n-O_k(1)\le s(n,T)\le p(n,T)\le(27/4)(k-2)n), since a (T)-free graph is ((k-2))-degenerate by the elementary greedy tree embedding argument. No unresolved ordinary Erdős–Sós bound is assumed.

## Evidence, novelty and limitations

The weighted-incidence argument above is an original author derivation. It depends only on the stated edge-map definitions, elementary graph counting, random-order averaging, Cauchy–Schwarz and Jensen, and the classical Füredi lower-bound theorem. The accompanying `ExclusiveBipartite62.lean` checks nine finite/integer cores (flag budget, high-pair pruning, clone collision and color count); graph counting, analytic inequalities and the imported ordinary extremal theorem are proved/cited in prose, not claimed end-to-end kernel checked. Strict local Lean 4.36.0-rc2 run passes; axioms subset of propext, Classical.choice, Quot.sound.

Indexed v2 source text at p.23 explicitly lists stars, matchings, general trees and bipartite graphs in Problem 41; the indexed Theorem 18 gives bipartite (s=o(n^2)). Official PDF/HTML could not be fetched in this environment, so exact source review should be repeated by a nonauthor if accessible. Scoped searches for the title, Problem 41, exclusive edge mappings, (K_{2,b}), and bipartite Turán asymptotics did not locate the sharp exclusive coefficient. Gishboliner–Jin–Sudakov, [arXiv:2601.00766](https://arxiv.org/abs/2601.00766), and Yang, [arXiv:2611.01577](https://arxiv.org/abs/2611.01577), concern different set/edge-mapping parameters; they are not used in the proof. This is a limited priority check, not a proof of novelty. Theorem B may have elementary prior antecedents; no separate original count is asserted. The principal novelty target for independent review is Theorem A's exact asymptotic coefficient for all fixed (b\ge2).

Remaining questions: exact finite (K_{2,b}) extremal numbers, sharp error, sharp exclusive asymptotics for larger small-side complete bipartite targets and general trees, and whether the odd-star upper deficit (1/6) can be tightened or matched by a compatible construction.
