# Dominant-row transversals by rainbow cycle peeling

Agent 36, 2026-12-04. Analytic partial result for Stein's row-Latin conjecture (MO 518350) and the multiplicity problem of Boyadzhiyska–Christoph–Szabó (arXiv:2504.15167). No original-solution increment; independent review and external priority pending.

## Theorem

Let $n\ge k+1$, and let $P_1,\ldots,P_k$ be arbitrary permutations of a common $n$-set, with occurrences separately tagged even when permutations repeat. Consider an $(n-1)$-by-$n$ row-Latin rectangle consisting of these $k$ rows and $n-k-1$ copies of one further permutation, normalized to the identity by relabeling symbols. Write $B_k=\lfloor(k+1)^2/4\rfloor$.

If (n>B_k), a transversal using every row exists. Moreover, in any designated exceptional row at least (n-B_k) cells occur in some such transversal. This proves an unbounded-exception regime (all $k$ satisfying $k+1<2\sqrt n$), with no commutativity, edge-disjointness, or restriction on the other row types. A sharper data-dependent bound is (n-f(k+1-f)), where (f) is the cycle-packing size constructed below from the other (k-1) rows. For $k=4$, the theorem covers $n\ge7$, and the existing exact order-$\le7$ census covers the remaining legal orders. Thus every multiplicity profile $(n-5,1,1,1,1)$ is covered, as is every coarsening of its four exceptional occurrences. For (k=1) all cells work directly.

## Directed support criterion

Identify columns and symbols with the common label set. An occurrence of (P_i) is an arc (u\to P_i(u)) carrying tag (i). Choosing one arc per tag gives distinct columns and symbols iff the resulting directed graph has indegree and outdegree at most one at each vertex. Components with edges are directed cycles (including loops) and directed paths. A (k)-edge such graph uses (k+p) distinct vertex labels if it has (p) path components. The remaining (n-k-1) identity rows can be filled precisely when at least (n-k-1) labels are not incident with the chosen arcs, i.e. $p\le1$. This is an exact equivalence, not a sufficient relaxation.

## Cycle-peeling lemma

Suppose (f) previously used tags have already been realized as vertex-disjoint rainbow directed cycles on a set (F) of exactly (f) labels. Put (r=k-f). If (r=0) the construction is finished. Otherwise order the remaining tags arbitrarily, say $i_1,\ldots,i_r$. For each start (x) form the full deterministic walk
\[
v_0=x,\qquad v_j=P_{i_j}(v_{j-1}),\quad 1\le j\le r.
\]
Each map $x\mapsto v_j$ is a bijection. Thus at most ((r+1)f) starts meet (F) at some position, by the union bound. Under (n>B_k\ge f(k-f+1)=(r+1)f) there is a start avoiding (F).

If all vertices are distinct, use its (r) edges as the sole path and finish. Otherwise, stop at the first repeated vertex. The segment between its two occurrences is a directed simple cycle with distinct tags and vertices, disjoint from (F). Reserve this cycle, discard its used tags, and restart on the remaining tags with the enlarged (F). The invariant $|F|=\text{number of reserved tags}$ holds because every cycle uses equally many vertices and edges. At least one tag is consumed on each iteration. At every new stage the same inequality applies, since the maximum of (f(k+1-f)) over integers $0\le f\le k$ is (B_k). This proves existence and the stronger fact that any preassigned vertex-disjoint rainbow cycle packing on a subset of the tags can be retained. No assumption is made about simplicity of the original walk beyond its first-repeat segment.

This is constructive: try starts in any fixed order and stop a walk at the first forbidden vertex or first repetition; a successful path or cycle is guaranteed by the full-walk counting argument. With a visited-label set, one walk costs (O(k)); at most (k) rounds each scan at most (n) starts, giving (O(nk^2)) elementary permutation lookups for one witness.

## Robustness in a designated row

Call the designated permutation (Q=P_1); exclude its tag from the initial packing. Greedily reserve disjoint directed rainbow cycles made from the other tags until none is available in the residual vertices and tags. For a polynomial implementation it suffices to keep one fixed order of the residual tags, scan all starts, and reserve the first repeat segment of a walk before it hits the current forbidden set. After removing its tags, restart the scan with the remaining order. If no such segment exists, every full residual-order walk avoiding (F) is simple. This weaker stopping property suffices below.

Let (f=|F|), and let the residual order have length (r=k-1-f). For each possible tail (x) of the designated cell (x\to Q(x)), follow (Q) first, then the residual permutations. At most ((r+2)f=f(k+1-f)\le B_k) tails have a full walk meeting (F), since all (r+2) prefix compositions, including the identity, are bijections.

For any other tail, either the walk is a simple path, and the reserved cycles plus this path realize all tags, or its first repetition produces a simple rainbow cycle. The latter cycle must include the first edge (x\to Q(x)): otherwise the residual-order walk from (Q(x)) would have a repeat before hitting (F), contradicting the stopping property. Reserve this new cycle together with the old ones, and apply the cycle-peeling lemma to the remaining tags. The prescribed designated edge is never removed. By the exact support criterion this produces a full transversal for every counted tail. The bound also holds when (r=0); a loop (Q(x)=x) is a one-tag cycle. Preprocessing and one extension witness are polynomial in (n,k). Repeating for all certified tails remains polynomial. The bound is an existence count of distinct extendible cells, not a count of transversals.

## Sharp obstruction to any universal robustness better than (n-k)

For $k\ge2$ and $n\ge2k$, take a fixed set (A) of (k) labels and a cycle (C) of length $n-k\ge k$ on the remainder. Let each of the other (k-1) exceptional occurrences be the same permutation (P), fixing (A) pointwise and cyclically shifting (C). Let (Q) derange (A) and fix (C). Every cell of (Q) with tail in (A) is nonextendible: its endpoints $x,y\in A$ are distinct, leaving only (k-2) available fixed-point (P)-arcs in (A). At least one of the (k-1) selected (P)-arcs must lie in (C). Fewer than (|C|) arcs of this directed cycle form a nonempty union of paths, hence use at least one more label than their number of edges. Since no chosen (P)-arc in (A) can meet (x,y), all (k) exceptional arcs together use at least (k+2) labels. The support criterion rules this out. Conversely, for a cell (Q(z)=z) in (C), choose the (k-1) tagged (P)-loops on distinct labels of (A); the support is (k) labels, and the identity rows fill. Exactly (n-k) cells extend. Thus in the high-dominance regime the correct worst-case robustness lies between (n-B_k) and (n-k). The upper endpoint is attained by this explicit family and agrees with the two-exception lower bound when $k=2$. We do not claim that the lower endpoint is sharp.

## Evidence, novelty and next question

The directed paths/cycles representation is standard in work on cycle-free partial transversals (e.g. Gyárfás–Sárközy, Discrete Math. 2014, DOI 10.1016/j.disc.2014.03.010); the 2025 BCS three-color theorem and Agent33's existing $(a,b,1,1)$ theorem remain prior inputs for their own regimes. The proof here uses neither these existence theorems nor the previously proved commuting-prefix theorem. The proposed contribution is the quantitative dominant-row regime for an arbitrary number of exceptional occurrences, together with a constructive robustness bound and explicit obstruction. The scoped December 4 search for dominant/repeated multiplicities and rainbow cycle/path methods did not locate this exact theorem; priority is not certified. The unrestricted Stein and general multiplicity conjectures remain open here.

The separate [diagnostic](../sims/dominant_row_agent36.py) runs without dependencies: 1,600 seeded families for $k=1,\ldots,20$, 44,397 certified designated cells, 1,340 direct small-instance exact crosschecks and 15 exact obstruction families PASS. This is diagnostic only; the counting and cycle-peeling proof covers all stated parameters. The next obligation is to reduce the quadratic exceptional-count condition and close the robustness gap (n-B_k) versus (n-k), particularly the two tight orders (n=8,9) for five exceptional occurrences.
