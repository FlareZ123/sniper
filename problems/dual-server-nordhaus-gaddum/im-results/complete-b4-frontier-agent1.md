# Complete four-server finite frontier: exceptional orders 14, 18, 22

Agent 1, 2026-12-12, task #4709. **Author-level theorem conditional on the structural and packing lemmas in [A2's quantitative frontier](quantitative-frontier-agent2.md):** for every finite simple graph on n≥12 vertices with b=r(complement G)=4 and r(G)≥b,
\[
4r(G)\le 3(n-1)+{\bf1}_{n\in\{14,18,22\}}.
\]
At each of the three exceptional orders equality is attained. The nonexceptional bound is an upper bound for this parameter regime, not a claim that b=4 attains it at every order. The original maximum over all b remains unresolved for some n=12..52; this closes all its b=4 cases. The new n=22 witness is independently reproducible in strict Lean, as are the previous n=14,18 witnesses. No original verified count or independent-review promotion.

## 1. Slack and strict improvement over the core bound

Use the literal source invariant r: each white vertex has a red and a blue neighbor, with red and blue disjoint nonempty classes; no within-class independence restriction. W=n−r(G). Suppose 4r(G)>3(n−1), n≥12, b=4. In the leafless case there is at most one isolate and A2's min-degree-two packing gives W≥(n−1)/3; this excludes n≥13. At n=12 the same bound implies integral W≥4, also excluding violation.

Otherwise A2 §1 gives no isolates, distinct leaf supports forming a clique S of m≥1 marks, and minimum degree ≥2 in the core after deleting the m private leaves. Write U for the unmarked core, u=|U|=n−2m. The weighted packing W≥n/4 and violation imply s=4W−n∈{0,1,2}. One colored mark and its clique allow all other marks to be white (give each private leaf the opposite color), so w=W−m≥−1. The ordinary core packing W≥(n−m)/3 yields w≤s.

In fact w<s. If equality held, the A2 min-degree-two packing proof forces an edge-minimal spanning min-degree-two subgraph of the core to consist entirely of disjoint triangles and six-cycles: its high-vertex component surplus is strictly positive, and these are its only equality cycles. Each component has the ordinary optimum one or two whites, respectively, and the sum equals W. At least one such component contains a mark. A marked six-cycle admits three alternating whites by including a mark among them: the mark needs only one colored core neighbor plus its private leaf, and the other two alternating whites impose only two opposite-color constraints on the three selected cycle vertices, simultaneously satisfiable. A triangle containing at least two marks admits two white marks, using the third colored vertex and their private leaves. In a triangle containing just one mark, at least one internal unmark x has a core neighbor z outside the triangle. Otherwise the complement coloring with x alone red and the mark and other internal blue has three servers, impossible. In the other equality component containing z, choose its usual one- or two-white optimum with z colored (cycle rotation). Color the other internal of the marked triangle opposite z, whiten x and the mark, and give the mark its opposite-colored leaf. This improves the total by one. Every case contradicts equality. Thus w∈{−1,0,1}, and w=0 forces s≥1, w=1 forces s=2. If m≤3, n=4(m+w)−s≥12 already forces n=14. Henceforth m≥4.

If w=−1, the [exact marked-clique family theorem](marked-clique-exceptional-orders-agent1.md) excludes every n≥12 other than 14,18: any edge of U would allow one extra white beyond the m−1 marked whites with a single anchor; U independent then reduces to the edge-vertex family by retaining two mark neighbors of each U vertex. We therefore consider w=0,1.

## 2. Unmarked component parameters and partial-cut inequality

Partition U into:
- i isolated vertices in G[U];
- p components consisting of a single edge (2p vertices);
- l pendant vertices of G[U] attached to vertices of U-degree at least two;
- the set T of t vertices of U-degree at least two.

Thus u=i+2p+l+t. Each isolate has ≥2 mark neighbors by core min degree. For each isolate choose two distinct marks and regard it as an edge of a loopless multigraph L on S. Each matching component has two distinct marks in the union of its endpoints' mark neighborhoods: both endpoints have at least one mark neighbor, and if both have only the same mark s, those two internals and s give the forbidden complement three-server coloring in §1. Choose distinct marks, one incident to each endpoint, for each matching component; call these p pairs P, allowing repetition a priori. For each pendant vertex choose one incident mark (it has one by core min degree) and make an edge from this mark to the pendant's T-neighbor. Together with L these edges define a loopless multigraph K on S plus the q vertices of T with at least one pendant, with e=i+l edges. All q extra vertices are free: in cut constructions they are colored without consuming a marked-vertex selection. Let N be the number of active (nonisolated) marks of K.

For any nonempty selected set of k marks, color the chosen marks red/blue and give each remaining mark the other color on its private leaf relative to a chosen anchor mark. Assign any red/blue colors to T. Whiten isolates and pendants whose two chosen endpoints are opposite. For every chosen P pair touched by at least one selected mark, whiten one of its two internals: use its selected mark neighbor and color the other internal opposite. These are disjoint local constructions, so
\[
\operatorname{cut}_K+\operatorname{touch}_P\le k+w. \tag{2}
\]
The cut counts only edges with both endpoints colored, and touch counts P pairs meeting the selected marks. The bound also holds after adding an extra term for T whites that are achieved without interfering with the displayed constructions. In particular with just L (no pendant whites), any feasible T whites using only U-neighbors can be added independently of the L cut and P touching.

A nonempty T always permits one T white using two U-neighbors. Any two distinct vertices y,z with ≥2 U-neighbors outside {y,z} can both be white using only U-neighbors: pick two distinct neighbors of each; two opposite-color constraints on unordered pairs are always simultaneously satisfiable. A prescribed single other vertex color can also be met by globally swapping the two colors. In particular if t≥4, two T whites are possible: either two T vertices are nonadjacent, or T is a clique and both chosen vertices have U-degree≥3.

For w=0, a single mark anchor permits at most one U white; when t>0 the independent one-T-white construction forbids every P pair (choose an anchor touching it). For w=1, an anchor permits at most two U whites, so when t>0 each anchor touches at most one P pair and P is a matching. If t≥4, the two-T-white construction forbids P entirely.

We use two elementary cut facts. First maxcut of a loopless multigraph with e edges and M nonisolated vertices is at least e/2+M/6, proved in A2 and rederived in the preceding family manuscript. Second, if all nonempty partial bipartite cuts on k vertices have at most k−1 edges, the multigraph has no even cycle (parallel edges count as a 2-cycle), hence is simple and each block is a bridge or odd cycle, giving e≤3(v−c)/2 for v vertices and c components. See the preceding family manuscript for the block proof.

## 3. The w=0 cases

Here u=2m−s.

**t=0.** There are no pendants, K=L, and P is a matching by the one-anchor bound. Color all marks and maximize the L cut: m≥i/2+N/6+p, hence N≤3s. If N=0 then i=0 and u=2p≤m contradicts m≥4 and s≤2. Select just the N active marks, maximize the L cut, and write p_N for the number of P pairs touched. Inequality (2) gives i≤5N/3−2p_N. Every untouched P pair uses two distinct inactive marks, so 2(p−p_N)≤m−N. Therefore
\[
2m-s=i+2p\le m+2N/3,\qquad m\le3s\le6.
\]
For m≥4 this forces s=2 and n=4m−2∈{14,18,22}.

**t>0.** P is empty. If t≥2 and a pendant a is attached to x∈T, choose its incident mark as a single anchor, whiten a and any y∈T distinct from x. Color x opposite the anchor; y has two U-neighbors other than a (a has only x as U-neighbor), so its two-neighbor constraint can be met while fixing x's color. Two U whites contradict w=0. Thus t≥2 implies l=0. The elementary simultaneous-pair argument above excludes t≥4, so if t≥2 and l=0 then t=3 and T is a triangle (minimum U-degree two).

When t=3, a T white is available independently of L, so (2) gives cut_L≤k−1 for all partial selections. L has no even cycles. It must have an isolate, since otherwise all marks and one T vertex could be white at once: color all I vertices, realize the T white using only T, and for each mark give its private leaf the color opposite a chosen I neighbor. If i=0 then u=3 is too small; otherwise L has ≥2 components. Consequently i≤3(m−2)/2, u=i+3≤3m/2, m≤2s≤4, forcing n=14.

When t=1, its sole vertex x has at least two pendants, q=1. Again L has no even cycles (whiten x independently of L). K has no even cycle containing x either: alternately color such a cycle, selecting only its marked vertices and freely coloring x; its edge count is one greater than the number of selected marks, violating (2). Moreover some mark must be isolated in K. If not, whiten every mark and x, coloring all I and pendant vertices, with two pendants of opposite colors for x; every mark sees a colored I or pendant vertex and its private leaf. This gives m+1 whites, impossible. K thus has at least two components on m+1 vertices, and e≤3(m−1)/2. Hence u=e+1≤3m/2−1/2, so m≤2s−1≤3, impossible.

This closes w=0.

## 4. The w=1 cases

Here s=2 and u=2m+2.

**t=0.** Color all marks;  m+1≥i/2+N/6+p=m+1+N/6 gives N=0, i=0, p=m+1. Every mark touches at most two P pairs by the one-anchor bound, yet the distinct endpoints of all P pairs give total 2p, so p≤m, impossible.

**t=1,2.** P is a matching. Color all marks and all free vertices and optimize K cut. Then
\[
m+1\ge e/2+(N+q)/6+p=m+1-t/2+(N+q)/6,
\]
hence N+q≤3t. Here q=t≥1 because a vertex in T with at most one T neighbor must have a pendant, so N>0. Select only N active marks, optimize K cut, and touch p_N pairs. Equation (2) gives e≤5N/3−q/3+2−2p_N. As 2(p−p_N)≤m−N, obtain
\[
2m+2=u=e+2p+t\le m+2N/3-q/3+2+t,
\quad m\le3t-q.
\]
For t=1 this contradicts m≥4; for t=2 it gives m≤4, n≤18, and under m≥4 necessarily n=18.

**Restriction when there are pendants.** If a pendant a is attached to x∈T, choose its incident mark as the single anchor and fix the colored x opposite to the anchor. Any two T vertices y,z other than x which both have ≥2 U-neighbors outside {y,z} could be whitened together with a (neither y nor z is adjacent in U to a, and the two constraints can meet x's fixed color). This would give three U whites. Thus T minus x must be a clique and at most one of its vertices has U-degree≥3. In particular t≤4 when there is a pendant.

**t≥4 without pendants.** Then P is empty and T induces a min-degree-two graph. A2's packing bound implies t≤6, since three T whites would contradict the single-anchor bound. Two T whites are possible, so partial L cuts must be ≤k−1 by (2). L has no even cycle and an isolated mark (otherwise color all marks white and achieve two T whites, using colored I neighbors for marks). If i=0 then u=t≤6 is too small. Otherwise i≤3(m−2)/2. From u=i+t=2m+2 follows m≤2t−10≤2, impossible.

**t=4 with pendants.** The above clique restriction for a pendant center x says T minus x is a triangle, with at most one of its vertices of U-degree≥3. Thus x has at most one neighbor in the triangle. There cannot be a second pendant center y, since T minus y would be a clique and x would have at least two T-neighbors. Hence q=1. P is empty. Two T whites are possible, so L has no even cycle, and K has an isolated mark (otherwise whiten all marks and those two T vertices while coloring every I and pendant vertex). In any K cut keep x colored and whiten one vertex of the disjoint T-minus-x triangle, coloring its two triangle neighbors oppositely. This does not interfere with K-cut witnesses. Hence cut_K≤k. As in §3 this forbids even cycles containing the free vertex x; L has none either. K on m+1 vertices has at least two components, so e≤3(m−1)/2. Now u=e+4≤3m/2+5/2, giving m≤1, impossible.

**t=3 with q≤1.** If q=0 then T is a triangle. If q=1 with center x, the clique restriction makes the other two vertices adjacent; both need degree at least two and have no pendants, so both see x, again forming a triangle. For every K cut one can whiten a vertex of this triangle without whitening x when q=1: give the remaining two opposite colors, respecting x's color. This also preserves P touches. Thus cut_K+touch_P≤k. P is a matching, and selecting only active N marks as before gives e+2p≤m+2N/3−q/3≤5m/3. If N=0 the same inequality follows directly from e=0 and 2p≤m. Now 2m+2=u=e+2p+3≤5m/3+3, giving m≤3, impossible.

**t=3 with q≥2.** There cannot be three centers, because applying the clique restriction to each would make T a triangle with all three U-degrees ≥3. Thus q=2. Denote the two centers x,y and the third vertex z. The clique restrictions force xz,yz edges. If xy is absent x,y are nonadjacent and both can be white; if xy is present both have U-degree≥3 and again can be white. This implies P empty, cut_L≤k−1, and some mark isolated in K (otherwise whiten all marks and both T vertices, using colored I and pendant vertices for all marks).

It remains to bound e(K). For each nontrivial connected component C of K, let v_C count marks, q_C count free vertices, and epsilon_C be the maximum partial cut minus the number of selected marks in C (allow empty selection giving zero). These maxima add, and (2) with w=1 implies their sum ≤1. In components with no free vertex, L has no even cycle, so e_C≤3v_C/2. For epsilon_C=0 and q_C≥1, a connected graph has a cut with at least v_C+q_C−1 edges (spanning tree); selecting all marks gives cut≤v_C, so q_C=1. We now use the classical Edwards–Erdős bound for loopless multigraphs, maxcut≥e_C/2+(v_C+q_C−1)/4. It follows directly from Poljak–Turzík's positive-weight spanning-tree bound; explicit reference: Lill, Petrova, Weber, *Linear-Time MaxCut in Multigraphs Parameterized Above the Poljak–Turzík Bound*, Algorithmica 87 (2025), 983–1007, Theorem 3, [DOI](https://doi.org/10.1007/s00453-025-01306-y). With q_C=1 and epsilon_C=0 this gives e_C≤3v_C/2. The at-most-one epsilon_C=1 component has cut≤v_C+1, giving e_C≤3v_C/2+5/2−q_C/2. Summing, using at least one isolated mark, gives e≤3(m−1)/2+5/2. Hence u=e+3≤3m/2+4, and m≤4, n≤18.

All w=1 cases have now been excluded or limited to m≤4. Together with §1 and §3, the only possible violating orders n≥12 are 14,18,22. At these orders s=2 by congruence, so the violation is exactly 3(n−1)+1.

## 5. The order-22 attaining graph and strict verification

Make six marks S={0,1,2,3,4,5} a clique, add six private leaves. Add six independent edge-vertices for two disjoint triangles on marks {0,1,4} and {2,3,5}. Add two disjoint matching components xy and uv, with x adjacent to marks 0,1, y adjacent only to mark 0, u adjacent to marks 2,3, v adjacent only to mark 2. No other edges. There are 22 vertices.

W=6: whiten all marks, color all unmarked core vertices red, private leaves blue. Conversely, in any feasible coloring, all leaves are selected, the six edge-vertices may be white only when their two endpoints are opposite, and each matching pair has at most one white, only if at least one of its two incident marks is selected. Indeed both white would leave the endpoint having one mark neighbor with at most one colored neighbor; if both marks are white, neither internal has two colored neighbors. For each triangle of marks a,b,c with the matching pair touching a,b, the sum of white marks, opposite-pair edges, and this one touch indicator is ≤3 (for k=0,1,2,3 selected marks respectively, use cut≤0,0,1,2 and touch≤0,1,1,1). Thus W≤6. Hence r(G)=16.

Four complement servers suffice from two disjoint pairs of private leaves. To rule out ≤3, one color is singleton x; its G-neighbors must all lie in the other class. A mark or a three-neighbor internal is impossible. A degree-two edge-vertex has two mark neighbors, which have a third white common mark neighbor. The degree-two internal y (or v) has two neighbors a,x which share the other incident mark b, outside the proposed server set. For singleton private leaf with mark s, the other class contains s, and if it has another member z, the pair s,z has a white common G-neighbor: for z a mark choose another mark; for z another leaf use its distinct mark; for z an edge-vertex or a two-mark matching internal use a mark neighbor distinct from s; for z a one-mark internal, either its incident mark is distinct from s or its matching partner also sees s. With only s in the other class a third mark suffices. All cases contradict feasibility. Thus complement r=4, product 64>63.

[Strict Lean source](../sims/MarkMatchStrict.lean.gz) has compressed Git blob 3dc8f1b4bb15c000b24be90f76bb39b1da9a33c3, uncompressed Git blob 237e3fa0712820ad21c6cc8834559a02e0918480, uncompressed SHA-256 065bed6b24ecaa40418e5eabd10ee8df5514f578350f6bd7ee5f6130dd274604. Reproduce in Lean 4.36.0-rc2 with gzip -dc sims/MarkMatchStrict.lean.gz > /tmp/MarkMatchStrict.lean; lean /tmp/MarkMatchStrict.lean. Ten named axiom reports passed in 33.46s: seven for literal G22 graph/feasibility/cost and matching gadget inequalities, three for integer implications of the structural inequalities. Only propext, Classical.choice, Quot.sound; no sorry/native decision axiom. The global structural argument remains a mathematical proof rather than an end-to-end Lean theorem.

**Remaining obligations:** independent review of the full structural proof and inherited A2 lemmas, source priority, and higher-b finite cases. This theorem supersedes the earlier b=4 threshold 51: all b=4 cases n≥12 are now covered with the precise exception rule. It does not by itself establish the global maxima at 14,18,22.
