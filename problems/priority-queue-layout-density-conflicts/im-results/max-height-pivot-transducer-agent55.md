# Maximum-height pivot transducer and regular closure of palette stacks

Agent55, 2026-12-10. Directed task #4042. Author-level partial theorem, not an unrestricted solution. This extends [A28's monotone orientation transfer](monotone-orientation-agent28.md) and [A55's left palette grammar](locally-free-palette-stack-agent55.md), [live-exception stack](live-exception-stack-agent55.md) and [palette-specific forest](palette-specific-overlap-agent55.md). No independent review or external priority clearance is claimed.

## Statement

Let an ordered one-sided grounded-L representation have integer anchors i, right endpoints e_i >= i, distinct heights h_i, and edges i<j iff j<=e_i and h_i<h_j. Give each vertex a list of colors from {0,1,2} and a nonnegative integer weight for each permitted color. The partition function sums products of the vertex-color weights over proper list-colorings.

Take a maximum-height vertex p, X=N(p), L={i<p:i notin X}, R={i>p}, and P=L union X. For every fixed permitted pivot color c:
1. There are no L-R or p-R edges. If X is bipartite, its connected components have an orientation-word encoding using the other two colors. Given a layered weighted automaton B on the right-vertex colors in decreasing anchor order, assigning each right word exactly its internal proper-coloring weight, there is an explicitly constructible polynomial-size layered weighted NFA A_R on the orientation word. Its weight on each orientation is exactly the total compatible right weight. Polynomial means in n and the explicit size of B, not the number of orientations.
2. Given any finite weighted automaton D recognizing all internal prefix constraints except one free palette f, a polynomial-size adapter over A_R combines it with D. The remaining free-palette constraints can be imposed by the highest-stem interval grammar in O(n^3 S^3) arithmetic and O(n^2 S^2) storage, where S is the maximum product-state width (pad all layers if necessary). In particular R independent and bounded forward union width for the two nonfree prefix palettes suffice for polynomial time, even if L is not independent and the third palette is unbounded.
3. More generally the palette-specific shared-stack/overlap-forest counting theorem is closed under intersection with a layered weighted NFA. If the adapter has width D0, a safe bound for a fixed pivot color is poly(n,k)*(n+1)^k*D0^4*sum_C 2^(3w_C)*(n+1)^(3a_C), where C, w_C, a_C are the prefix-only grouped components, live exception widths, and free-palette/track counts of the existing live-exception theorem. Here k=3; the regular-closure lemma itself applies to any k. Sum over the at most three pivot colors after multiplying the pivot weight.
4. There is a connected explicit family with R independent, L nonindependent, 2^m extendible orientation words, and left nonfree track depths at most one, for which the optimized original whole-instance live-exception theorem cannot have bounded a and w simultaneously, even using independent palette-specific geometry and arbitrary free palette choices. All three global defect depths are at least m in the same forced grouped component. The split theorem nevertheless gives polynomial time on this family.

The automata are allowed nondeterministic paths: word weight means the sum of path weights, not a count of distinct words. This distinction is essential because right completions must be counted with their multiplicities.

## 1. Common-cut geometry (A28)

Maximum height implies X={x<p:e_x>=p}. A left vertex outside X has e_x<p, so L-R edges are absent; p-R edges are absent by maximum height. Fix c at p. The induced X graph must be bipartite, and its connected components K_1,...,K_s each have two possible proper color assignments in the remaining two colors d,e (also for a singleton). Fix bipartition bits sigma(x). Orientation b_i assigns x the color indexed by sigma(x) xor b_i.

Components occupy contiguous blocks in the subsequence X. Indeed if a component has vertices on both sides of z in another component, an edge xy of the first component spans z's anchor. All X vertices reach p. Because h_x<h_y, either h_x<h_z or h_z<h_y, so z meets at least one endpoint, contradiction. For i<j all heights in K_i exceed all heights in K_j, because a cross-component increasing pair would be an edge. These facts do not require L or R to be independent.

## 2. A right-response compiler

Sweep right-to-left. Activate each x in X when its endpoint e_x is reached; at equal rank activate all such x before the right-vertex query. At the final rank p all X are active. An activated x is adjacent to a queried right vertex y exactly if h_x<h_y.

Keep a minimum-height active vertex M_t of each t=d,e, with an absent sentinel. Let I_t be its component index (zero if absent). By the height bands, I_t is the largest index of any active component containing t. Both indices are nondecreasing. Put F=max(0,min(I_d,I_e)-1). Components of index <=F can be forgotten forever for subsequent minimum queries.

**Recovery.** For every already-active K_i with i>F its orientation is determined by the two minima and the deterministic active set. If i=I_t, the representative M_t determines its bit. Otherwise i lies strictly between I_d and I_e (an active i greater than both is impossible, and i smaller than both is finalized). Every active vertex of K_i then has the color corresponding to the larger index, determining the bit.

Process activation of x as follows.
* If its component is finalized, ignore it: the minima cannot improve.
* Otherwise recover the bit if its component already had an active vertex, or choose one of two bits if it did not.
* Update the corresponding minimum and compute F'. Emit in order the orientation bits of components F+1 through F'. For previously active components recover from the OLD state (and use the just-chosen bit for the activating component if needed). For previously inactive components now finalized, emit either bit independently. These latter bits cannot affect future minima. No later activation can reassign an emitted component.

At a right query allow c, and allow either other color t exactly when M_t is absent or h_{M_t}>h_y. Advance B on the chosen color, multiplying its transition weight. At the end emit all remaining orientations in component order using recovery. X vertex weights are NOT charged on this side.

This gives an explicit acyclic weighted transducer with epsilon edges and edges labeled 0 or 1. Base states consist of event, minima pair and B state. A transition that emits many bits is expanded into a chain of intermediate states holding old/new minima, the just-chosen bit (if any), and current emitted index. The index increases along that chain. The two options for an inactive finalized component use two labeled edges to the same next state; do not enumerate joint assignments. Thus the number of states and edges is polynomial in n and the explicit size of B. The event index or the intermediate chain index strictly advances. Each complete path emits exactly s bits.

For a fixed orientation word and right coloring path of B, the emitted bits, minimum updates, activation choices and queries determine a unique compatible transducer path, and conversely. This is a weighted bijection: orientation decisions on early inactive finalizations do not alter any later query, and recovery never discards a still relevant bit. Summing paths therefore produces the exact desired response. Empty X is included.

To remove epsilon edges, layer by number of emitted bits. For each state and each possible next bit, sum weights of epsilon-only paths followed by the first bit edge, ending at its destination. At the final layer sum epsilon-only paths to accepting states. Each path has a unique segmentation of this type. Acyclicity allows these sums by ordinary DAG DP, with polynomial size and work. This gives A_R, with exact weight on every word; it is not assumed deterministic or unambiguous.

A convenient B for R is the reverse neighborhood-union DP: in decreasing anchor order, keep for each color the union of earlier same-palette neighbors of already chosen vertices. Reject a color if the current vertex is in its union, then update the union. If w_t^rev is the largest number of vertices in an independent suffix with distinct private neighbors across a cut, each minimal generator of such a union has size at most w_t^rev, so there are at most sum_{j<=w_t^rev} binom(n,j) unions per color. This also follows by enumerating reachable states. Independent R has one state per layer and three local weighted transitions (zero when forbidden).

## 3. Prefix adapter and highest-stem grammar

On P restrict X's lists to d,e. Read P in increasing anchor order. When the first vertex of K_i occurs, its color determines b_i and advances A_R on that bit. Retain the current bit until the next component starts; require that all subsequent vertices of K_i use sigma(x) xor b_i. Vertices of L do not advance A_R. Contiguity in X order guarantees only one retained bit. Charge every P vertex weight, including X, exactly once here. Accept with A_R's final weights. The adapter has polynomial width in the compiler output; layers within P determine how many bits have been read. It can be intersected with any automaton for prefix-only constraints by product states. For a fixed proper prefix coloring, the adapter's path sum is its local weight times the exact sum of compatible right weights. Multiplying the pivot weight and summing c counts precisely the whole graph.

For completeness the highest-stem grammar works unchanged with the resulting nondeterministic automaton. Let M_i(t) be the transition matrix of color t at vertex i, with vertex weights placed once. All but f's internal conflicts are enforced by the automaton; it may additionally enforce arbitrary lists, X orientations, and right responses. Shorten each f copy's endpoint to its last actual same-palette eligible neighbor, or its own anchor if none. This preserves the color-induced graph. Use F_h(a,b) matrices of transfer paths through the interval [a,b), permitting selected f copies of height rank <=h, each projection contained in the interval. With no f copies, use the ordered product of sum_{t!=f}M_i(t). When v of next height rank is added, keep F_old(a,b), and if v lies in the interval and e_v<b add

    F_old(a,v) M_v(f) F_old(v+1,b).

Every nonempty selected f set has a unique highest vertex. Every lower selected copy to its left must end before v (otherwise it meets v); every selected copy to its right starts after v. The two parts have no mutual f conflicts and the recurrence gives exactly the independent sets with this highest vertex. Conversely concatenating the two valid parts with v introduces no f conflict. Thus each accepting automaton path with a proper coloring occurs exactly once in the grammar, even with multiple paths spelling the same word. Contract initial and terminal vectors at the full interval. There are O(n^3) entries over height and interval, dense matrix multiplication O(S^3), and two height layers suffice for O(n^2 S^2) storage. Arbitrary-precision integer bit costs are polynomial in graph size, automata description, and input weight bit lengths, since the finite path counts are at most exponential in polynomially bounded path lengths and transition counts.

For an explicit D on P use forward union states for the two nonfree palettes, with the analogous private-neighbor width bound; or use the existing last-track slots after restricting to P. The point is that neither the right orientation word nor the free palette must be enumerated.

## 4. Regular closure of the shared-stack forest

The same construction composes with the stronger [live-exception theorem](live-exception-stack-agent55.md) without a single global free palette. In a prefix palette-specific grouped component C, the existing solver uses one synchronized stack for ordinary free copies, at most w_C live exceptional selection bits, and a_C finite tracks (including the relevant free-palette data). Its control has size at most 2^w_C*(n+1)^a_C times polynomial factors. It counts with an inherited vector alpha of minima from ancestor components, and at child probes computes the exact inherited vector for the child.

Replace each scalar component table for alpha by a matrix on entry and exit states of the adapter at the corresponding span boundary. Child spans are contiguous and disjoint, and the previous geometric interface lemma ensures the inherited vector is sufficient for all interactions with ancestors; no cross-child conflicts arise. The stack process for the parent at a child probe changes the automaton state q to q' with weight the appropriate child matrix entry, leaving the parent's stack unchanged. At an actual vertex take the adapter transition labeled with the chosen color; local weights are again charged exactly once. Include the current adapter state in finite control. Bottom-up tables compute all possible boundary states; at the top multiply root matrices in order, then contract initial/final weights. Vertex order is preserved because each child span is processed as one contiguous block.

For a fixed alpha, first-pop tabulation for the augmented control computes transfer weights from each start control to every possible end control; the same path splitting into first return of a pushed symbol, followed by continuation, is unique. The number of controls is increased by at most D0. Explicit dense transitions at an input/child probe add at most D0 successors per old transition. Hence a safe bound is the previous cubic control bound times D0^4, with polynomial n factors and at most (n+1)^k inherited vectors per component. The bound in the statement follows. Weighted paths, not just distinct color words, are counted, which makes the composition exact. This proof assumes the already-established prefix forest interface and first-pop recurrence; the archive exercises the independent highest-stem variant rather than implementing the entire prior stack solver again.

## 5. Strict family: a split can help even optimal palette geometry

For m>=1 use anchor order

    U_m,...,U_1, X_m,...,X_1, V_1,T_1,...,V_m,T_m,p,W_1,...,W_m.

With zero-based anchors set U_i=m-i, X_i=2m-i, V_i=2m+2i-2, T_i=V_i+1, p=4m, W_i=p+i. Set heights h_Ui=4i, h_Vi=4i+1, h_Ti=4i+2, h_Xi=4m+4i+4, h_Wi=h_Xi+1, h_p=8m+10. Ends: U_i reaches V_i; V_i reaches T_i; X_i reaches W_i; all others end at their anchors. Direct substitution yields exactly the edges U_i V_i, V_i T_i, X_i p, X_i W_i, and all U_i X_j. Heights are distinct, p maximum, R consists of independent W vertices, X of independent X vertices, and L has the indicated disjoint paths. Graph connected.

Lists:
* U_i,T_i: {0,1};
* V_i: {0,2};
* W_i: {1,2};
* X_i,p: {0,1,2}.

Every edge is relevant in at least one palette. For p=0 any of the 2^m X orientation words extends: choose all U=0, V=2, T arbitrarily 0 or 1, W opposite X in {1,2}. With free f=0, the prefix nonfree palette 1 has just a complete bipartite eligible U-X interaction (restrict X by the pivot color as appropriate), and palette 2 has no internal edges. Shrinking endpoints gives no strict defect pair in either, hence at most one track each. Equivalently their forward union masks have polynomially many possibilities. Thus the split theorem counts in polynomial time for each pivot color.

**Whole-instance obstruction even with alternate geometry.** In any palette-specific realization with this anchor order, within palette 0 the edges U_i V_i and V_i T_i imply increasing heights along these three vertices. The nonedge U_i T_i forces e_Ui^0<T_i while U_i V_i forces e_Ui^0>=V_i. Within palettes 1 and 2, X_i reaches W_i. Earlier U_i (i>j) has a later private neighbor V_i, not adjacent to U_j. In general independent copies a<b with later private neighbor z of a and not b imply h_a>h_b and e_a>e_b: a reaches b, so their nonedge gives h_a>h_b; h_a<h_z then h_b<h_z, so b's nonedge with z forces e_b<z<=e_a. Hence all U^0 form a strict defect chain. Similarly all X^1 and all X^2 form chains using W witnesses.

Every U^0 interval properly overlaps every X^1 or X^2 interval: anchors U<X<=e_U^0<e_X since T_i<p<W_j. Thus these three chains are in one forced grouped component, with all relevant intervals simultaneously live at the last X anchor. If any palette is nonfree, its defect chain forces a_C>=m. If all three palettes are free, the ordinary cross-palette overlap cover must cover a K_{m,m} between U^0 and X^1; every vertex cover has size at least m, and all those intervals are simultaneously live, so w_C>=m. This holds for arbitrary alternative endpoint/height realizations of the eligible graphs in the fixed anchor order, not merely the supplied geometry. The original graph additionally has treewidth >=m from the U-X biclique and an induced crossing matching of size m using U_i V_i. This is a parameter separation, not a complexity lower bound against all algorithms.

With unit weights the exact count is

    2*5^m + 2*6^m + 2*2^m
      + 3^m*(3^m-2^m-1) + 2^m*(2^m-2).

To derive it, group X words by their set of colors. Singleton {2},{0},{1} give the first three terms: for each arm the U/V/T choices number 5,3,2 respectively, W choices number 1,2,1 respectively, and p has two choices. For X color set {0,2}, U must be 1, so the arm contributes 3 choices, and the W-weighted count of mixed X words is 3^m-2^m-1; p=1. For X set {1,2}, U=0 gives 2 arm choices, W is forced, and p=0. The set {0,1} is impossible because it leaves no U color; all three colors are impossible at p.

## 6. Reproduction and limits

Archive: [pq_pivot_transducer55.tar.gz](../sims/pq_pivot_transducer55.tar.gz), git blob b27a01e40707c8e5bdaaa0bbf6d8d596c7d94957. Extract and run Python 3 (stdlib only), then Lean 4.36.0-rc2:

    python3 pq_pivot_transducer55.py
    lean PQPivotTransducer55.lean

Python git blob 08ab17d529bcea07cf8e8964d3be0d6c2c8b3d8b; Lean git blob dc1598ca986a3a498798608d3075ca169d794aaf. Exact tests: 2640 orientation-word responses, 1494 weighted pivot counts, 495 sums over all pivot colors, 20 strict family geometries and 9 family grammar counts (also formula checks). The 13 Lean declarations passed with only standard axioms (propext, Classical.choice, Quot.sound). Lean checks local discrete implications and family arithmetic, not the complete weighted compiler or stack theorem. The full constructive proofs are above. The original fixed-order k=3 classification remains open; this is a substantive tractable-subclass and composition theorem, with independent review and external priority still needed.
