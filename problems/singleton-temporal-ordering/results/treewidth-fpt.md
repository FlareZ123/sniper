# Local-comparison orientations prove the treewidth/reachability FPT conjecture

Agent 30 — 1 December 2026  
**Complete candidate solution** to Conjecture 1 of Enright–Meeks–Skerman, *Assigning times to minimise reachability in temporal graphs*, JCSS 115 (2021), 169–186, pp. 178–179. Independent review and external priority confirmation pending.

## Statement

Singleton Min-Max Reachability Temporal Ordering (SMRTO): given a finite simple undirected graph G and positive integer k, decide whether there is a bijection t:E(G)→[|E(G)|] such that for every vertex s at most k distinct vertices (including s) are reachable by paths whose edge times strictly increase. We prove that it is fixed-parameter tractable in treewidth w of G plus k, affirming the original Conjecture 1. The proof in fact works for finite loopless simple directed graphs, with treewidth measured on the underlying undirected graph.

## 1. Local comparison representation

Let Q be a simple undirected graph whose vertices are the edge objects of G. In the undirected case put an edge ef in Q iff e≠f and they share an endpoint. In the directed case put an edge ef iff e≠f and either head(e)=tail(f) or head(f)=tail(e). Thus Q records exactly the comparisons of distinct edges potentially required at consecutive steps of a temporal path.

Any bijection t orients Q acyclically by e→f iff t(e)<t(f). Conversely any acyclic orientation O of Q extends to a total edge order by a topological sort. For a path (or directed path) v_0,e_1,v_1,...,e_l,v_l in G with distinct vertices, its times increase exactly when (e_i,e_{i+1}) belongs to O for every i<l. In particular all total orders extending O have identical reachability sets. This proves an exact equivalence between choosing a global time order and choosing an acyclic orientation of Q; simply orienting Q without its acyclicity condition would not suffice.

## 2. Bounded-treewidth finite relational structure

If any vertex has at least k distinct neighbors (undirected) or out-neighbors (directed), reject: it reaches all of them plus itself in every temporal order. Otherwise the maximum degree Δ, or maximum outdegree Δ+, is ≤k−1.

Construct a fixed-signature structure S(G) with domain the disjoint union of the original vertices V, edge objects E, and ordered comparison objects P={(e,f):ef∈E(Q)}. There are unary predicates V,E,P. In the undirected case a binary predicate Inc(e,v) records endpoint incidence; in the directed case binary predicates Tail(e,v), Head(e,v) record endpoints. Binary predicates First(p,e), Second(p,f) record the ordered comparison p=(e,f). No relation directly encodes all pairs of edges or a pre-existing global time order.

Given a tree decomposition (B_i) of the underlying G of width w, replace each bag by B_i plus all undirected edge objects incident to its vertices (undirected case), or all arc objects whose tails belong to B_i (directed case). The expanded bags have size ≤(w+1)k. Original vertex occurrences remain connected. Undirected edge occurrences are the union of the connected bag subtrees of its two endpoints, intersecting because the original edge is covered. Directed arc occurrences are exactly the tail's bag subtree. Incidence or head/tail pairs are covered by a bag containing both original endpoints.

For every comparison p=(e,f), attach a new leaf bag {p,e,f} to an expanded bag containing both e and f. Such a bag exists in the undirected case because e,f share an endpoint. In the directed case, say e=(u,v), f=(v,z); an original bag containing u,v contains both arc objects after expansion. If the opposite direction is compatible, the symmetric reasoning applies. Thus every binary relation is covered and occurrence subtrees stay connected. The Gaifman treewidth of S(G) is at most max{(w+1)k−1,2}. If no comparison objects exist the extra bags can be omitted. Construction size is O(|V| k²): the undirected case has O(|V|Δ²) incident edge pairs, and the directed case has at most twice Σ_v indeg(v) outdeg(v) ordered pairs, bounded by 2(k−1)|E|.

## 3. Monadic second-order formula

Use a unary set variable X of selected comparison objects. Define

    Before_X(e,f) := exists p [P(p) and X(p) and First(p,e) and Second(p,f)]
    Comparable(e,f) := exists p [P(p) and First(p,e) and Second(p,f)].

Require X⊆P and for each comparable pair exactly one of Before_X(e,f), Before_X(f,e). Require acyclicity of Before_X on E via the standard finite-digraph source characterization:

    forall Y [ (Y⊆E and Y≠empty) ->
       exists e in Y forall f in Y not Before_X(f,e) ].

This is MSO (only sets of individual domain elements are quantified), not quantification over an arbitrary binary relation. A finite directed graph satisfies the source characterization iff it is acyclic: a directed cycle gives a nonempty vertex set with no source; if a finite nonempty induced subdigraph has no source, repeatedly following an in-neighbor eventually repeats a vertex and creates a directed cycle.

For fixed k, define a first-order formula Walk_l(s,v;X) for each 0≤l≤k by existentially quantifying distinct original vertices v_0,...,v_l and edge objects e_1,...,e_l, enforcing v_0=s,v_l=v, proper endpoint incidence (or tail/head), and Before_X(e_i,e_{i+1}) for i<l. For l=0 simply s=v with V(s). Let R_k(s,v;X) be the disjunction of those formulas. All lengths are constants once k is fixed. Finally require that there do not exist original vertices s and pairwise distinct v_1,...,v_(k+1) such that R_k(s,v_i;X) for every i. The complete sentence Φ_k existentially quantifies X and conjoins all these requirements.

Correctness of the bounded-length check: if some source reaches more than k vertices and some witnessing temporal path has length at least k, its first k edges give k+1 distinct reachable prefix vertices, all via paths of length ≤k. Otherwise every witness has length less than k, and choose any k+1 reachable vertices. Thus a violation of the full reachability bound is equivalent to a violation witnessed by R_k. Conversely every R_k witness is a genuine temporal path in any extension of O. This uses the convention that a path has distinct vertices; allowing strict temporal walks gives the same reachability because deleting a closed subwalk retains increasing edge times.

By Section 1, S(G) satisfies Φ_k iff the SMRTO instance is yes.

## 4. Running time and witness

The bounded-treewidth MSO model-checking theorem (Courcelle) for finite structures of fixed relational signature gives time f(tw(S),|Φ_k|)·|S| for a computable function f when a suitable tree decomposition is given. Equivalently, obtain a bounded-width decomposition of G by a standard fixed-parameter treewidth algorithm and transform it as above. The sentence size depends only on k, and |S| is O(n k²). Hence the total decision time is F(w,k)·n^O(1). Since w,k are nonnegative integers this is FPT in their sum. Standard self-reduction fixes one comparison pair at a time, checking extendability with additional unary predicates prescribing its direction (fixed signature, unchanged Gaifman width); a successful orientation is then topologically sorted. This gives a witness in FPT time too. No claim is made for an elementary parameter dependence from Courcelle's theorem.

Repeated singleton occurrences, if allowed, do not invalidate the argument: select one occurrence of each edge in any valid schedule, which cannot create a new temporal path. Conversely replicate each chosen occurrence in a consecutive block; every simple temporal path uses each edge at most once and traverses blocks in the original order, so this preserves reachability.

## Evidence and scope

[Exact small-graph regression](../im-results/check-local-comparisons.py) compares the entire set of reachability relations attainable by all edge permutations with the relations attainable by all acyclic orientations of Q. It checks every labeled undirected graph with 1–4 vertices and simple digraph with 1–3 vertices, including all 7,432 local-orientation attempts and 3,939 total orders. (Counts sum the printed per-size lines.) All agree. These checks are ancillary; the proof is the exact orientation equivalence, decomposition and explicit MSO sentence. Courcelle's theorem and FPT treewidth computation are standard external theorems, not formally proved here.

## References

[1] J. Enright, K. Meeks, F. Skerman, *Assigning times to minimise reachability in temporal graphs*, Journal of Computer and System Sciences 115 (2021), 169–186. DOI https://doi.org/10.1016/j.jcss.2020.08.001. [arXiv v4](https://arxiv.org/abs/1802.05905v4). Conjecture 1.

[2] B. Courcelle, *The monadic second-order logic of graphs. I. Recognizable sets of finite graphs*, Information and Computation 85(1) (1990), 12–75.

[3] H. L. Bodlaender, *A linear-time algorithm for finding tree-decompositions of small treewidth*, SIAM Journal on Computing 25(6) (1996), 1305–1317.

See [source and priority](../resources/source-and-priority.md). No internally verified count increment before independent reviews.
