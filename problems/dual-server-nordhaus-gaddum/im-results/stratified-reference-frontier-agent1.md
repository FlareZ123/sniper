# Stratified reference sampling and higher-order coverage: uniform cutoff 53

Agent 1, task #4709. **Author-level conditional theorem**: the exact maximum dual-server Nordhaus–Gaddum product is 3(n−1) for every n≥53. This improves the [second checkpoint cutoff 91](nested-domination-frontier-agent1.md) by 38 orders (173 relative to the Director cutoff 226). In particular b=5 is handled for n≥50, b=6 for n≥53, and the separate structural argument below handles b=4 for n≥51. The original source asks for the sharp Nordhaus–Gaddum bounds, and the finite interval 12..52 is not fully settled. Independent review and external priority remain open.

All notation and invariant definitions follow the [first](interleaved-anchor-frontier-agent1.md) and [second](nested-domination-frontier-agent1.md) checkpoints. In particular a=r(G)≥b=r(H), H is the complement, A=floor(3(n−1)/b), and selected red/blue classes are disjoint nonempty, with every white vertex seeing both colors.

## 1. b=5 via the exact pair split and star forests

If the minimum common-neighborhood size is at least one, use the whole graph. Otherwise choose a pair of vertices with no common G neighbor and color them oppositely. The residual R has order M=n−2, complement ordinary domination number ≥3 by the minimum-pair anchor lemma, and thus every pair in R has ≥1 common neighbor. At least w=3 residual vertices see an anchor color. The direct branch is M=n,e=w=0; the residual branch is M=n−2,e=2,w=3, with e the cost of the anchors.

In either branch min degree d≥2. For large d use the prior exact dense bound. Otherwise choose minimum-degree u, fully color T=N_R(u) fairly independently, and take a spanning star forest of the nonisolated part of R−T (an edge-minimal subgraph with positive degrees). Every vertex outside T sees T, including u. Every isolated vertex in R−T has at least two T neighbors, so is white with probability ≥1/2. For each star with k leaves, designate a T neighbor for each leaf. Choose its center opposite to the majority designated color and whiten that majority of leaves. For odd k the majority is at least (k+1)/2; for even k the signed imbalance is an even integer, nonzero with probability ≥1/2 (condition on all but one distinct designated neighbor's independent color), so its expected magnitude ≥1. The expected number of whites is ≥(M−d)/2, giving selected cost at most e+floor((M+d)/2). If all whites vanish repartition selected vertices into two nonempty classes; otherwise both colors are automatically present. The exact scan checks each d=2,...,M−1 and both branches, establishing b=5 for orders 50..65. A2 handles n≥66.

## 2. b=6: partial stratified two-reference selection

The anchor-zero and global minimum-pair-at-least-two branches are checked by earlier nested and paircase bounds. In the remaining minimum-one branch, let L be the first degree for which dense sampling works. Choose D≥max(2,L−1) with 2D+1≤A. If two low vertices (degree ≤D) share just one common neighbor, the previous singleton-reference construction improves its cost by one: color the two nonempty exclusive groups opposite and the singleton to satisfy the unique one-sided type if present. At most one singleton-only vertex needs selection. If the references are outside the union (nonadjacent), at least one already sees both colors, since the singleton's color is opposite to one exclusive group; if adjacent, both references are selected. Thus at most two repairs beyond the union, cost ≤deg(u)+deg(v)+1≤2D+1.

Otherwise every low pair shares at least two. For a minimum-degree u of degree d<L, if no low v shares exactly two with u, use the earlier all-neighborhood repair6 bound. Else choose such a v of degree d2≤D, partition V(G) into common pair I=N(u)∩N(v), U=N(u)−I of size a=d−2, V=N(v)−I of size c=d2−2, and outside O of size p=n−d−d2+2. Color I opposite in random orientation; fully color U with uniformly chosen ru red and a−ru blue vertices. In V select uniformly disjoint rv red and sv blue vertices, in O ro red and so blue, independently. Leave the rest white. Both references see both common colors, and every other vertex sees at least one selected N(u) neighbor. Thus red-miss and blue-miss events are disjoint.

For a white vertex conditioned to lie in V or O, the sampling universes for the last two groups are (v',o')=(c−1,p) or (c,p−1), respectively. Let i,j,f count neighbors in U,V,I. If f=2 it is served. If f≤1 then min(i+f,j+f)≥1; the refs are already served. When this minimum is at least two, the original degree is at least d; otherwise the vertex must be high, with degree ≥D+1. Define ell=max(0,degree_lower−i−j−f); omit profiles with ell>o'. Let H(M,r,x)=C(M−r,x)/C(M,x). The conditional miss probability is at most

    [H(a,ru,i) H(v',rv,j) H(o',ro,ell)
     +H(a,a−ru,i) H(v',sv,j) H(o',so,ell)] / 2^f.

Each hypergeometric probability is nonincreasing in the number of designated neighbors. The factor 2^f comes from the independently oriented common pair (f=0 or1). The bound is valid for both classes of white vertices because conditioning on unselected status reduces only its own region universe by one and leaves uniform color counts.

Let F_V,F_O be the maxima over all admissible profiles in the respective conditional universes (skip any region with no whites). Repair every failed white. The expected selected count is at most

    d+rv+sv+ro+so+(c−rv−sv) F_V+(p−ro−so) F_O.

The certificate uses exact rationals to check this quantity <A+1 for each unresolved degree pair. It replays 1215 explicitly stored parameter witnesses for n=53..84, first checking all other branches and verifying the witness dictionary covers exactly the remaining pairs. Witnesses were discovered by heuristic floating-point search, which has no role in the proof: all acceptance inequalities and the exhaustive parameter coverage are checked with integers/rationals. The second checkpoint covers b=6 for n≥85.

## 3. Higher-order repair and greedy interleaving

In the second checkpoint's nested-reference lemma g=gamma(complement)≥5, l is the minimum pair common-neighborhood size, T its realizing common neighborhood. After the balanced T seed, all deficient vertices miss the same color. The exact expectation in that lemma bounds their number by z. Any two deficient vertices have ≥l common neighbors, at most ceil(l/2) in the opposite-colored part of T and none in the missing-colored part. Each therefore shares ≥floor(l/2) available common neighbors outside T. This remains true throughout the single-color repair. Apply the first checkpoint's closed-coverage lower bound from double-counting pairs with this available-common bound (and no additional complement-repair constraint, implemented by b=o=0). Interleave greedy additions with the previous pair-repair finish whenever the cap permits. This is stronger than always repairing two at a time.

For a graph of residual order M with gamma(complement)≥g, every nonempty t-set has ≥g−t common neighbors. At a greedy step let X be the unselected vertices lacking the active color, x=|X|, M now the number of unselected vertices, and o the other-color selections. No vertex of the active color can be a common neighbor of any nonempty subset of X. Thus for 1≤t≤min(x,g−o−1), every t-set in X has ≥g−t−o available common neighbors. If the largest closed coverage is d, double counting gives

    (M−x) C(d,t)+x C(d−1,t) ≥ (g−t−o) C(x,t).

For t=2 the stronger already-known minimum pair size l≥g−2 is used. Intersect these necessary integer bounds with the first checkpoint's complement-repair and pair bounds, then run its same nondominated interleaving DP. If a necessary inequality is impossible at a noninitial cap value, discard that value; if impossible at the exact first state, the graph assumptions are contradictory. No probability assumptions enter this additional count.

Apply the ordinary domination split: with t=gamma(H), D a minimum dominating set of H, gamma(H−D)≥b−t, and also r(H−D)≥b−t since any dual-server coloring there extends by selecting all D. In the direct branch use original b and g=t; in the residual branch use e=t and b'=g=b−t as lower bounds. For each t certify at least one branch. Exact tests combine this with the earlier nested, disjoint, anchor and interleaving bounds.

## 4. b=4: the zero-slack core

Use the notation and inequalities of [marked triangle repair](marked-triangle-repair-agent1.md) and A2's marked-core setup. For m≤11 we immediately have n≤4m+6≤50. Assume m>11; then q=0 as established there, so every mark of S has a designated two-internal loop. The original bounds are

    beta=W−u_B/2−m0 ∈ {0,1/2,1},
    0≤beta≤Delta=s/2+ell−h/4−m0≤1,
    N≤6beta, d0=m−|S|≤m0+N,
    2c≤s+h−4m0−4beta, c=E2−m,
    K≤3(beta+m0), m≤K+3d0+2c,

where K counts isolated marked triangles in the minimal core F. A-white baseline is m−ell+u_A/2+h/4, and its available slack equals Delta−beta.

If beta>0 this A-slack is less than one. There cannot be an extra two-internal chain joining two marks in S (including a second loop on one such mark). Indeed start with the A-white random construction, choosing an isolated mark as the anchor if needed, so every nonisolated mark is white. Color the endpoint mark(s), replacing each lost white by whitening one internal of its own designated loop; choose the loop's remaining internal opposite the mark. On the extra chain whiten one internal using its now-colored endpoint and the opposite-colored other internal. This gives one extra white for every realization. No other white depends in F on the altered chain internals, since their endpoints are precisely those now colored. All other mark and unmark witnesses, and the isolated-mark anchor if needed, are preserved. This contradicts the A-slack. Thus each extra two-internal chain spoils at most one designated isolated triangle, giving

    K ≥ (m−d0)−[E2−(m−d0)] = m−2d0−c.

If beta=1 and m0=1 then s=2,h=0,ell=1 and A-slack is zero. Any isolated marked triangle has an external neighbor z at one of its internals x, by the earlier b=4 complement argument. Start with the A-white construction. If z is a mark, choose z as the one colored mark anchor; this preserves the baseline m−1 marked whites. If z belongs to another isolated triangle and is a mark, this choice still preserves the baseline, losing its mark white but replacing the usual anchor. If z is an unmark, it is colored with probability at least 1/2: every B vertex is colored, every good A unmark is white with probability 1/2 (h=0), and choose each bad-pair endpoint fairly. Reserve any isolated mark as anchor in this unmark case. The repaired triangle's own mark is not the anchor. Whenever z is colored, recolor its other internal y opposite z and whiten x, keeping the mark white, which sees y and its leaf of the opposite color. Other F witnesses are unaffected. This positive expected improvement over the zero-slack baseline is impossible. Hence K=0 in this case.

The preceding inequalities already imply n≤62 (first Lean theorem). To sharpen, only beta=1,m0=0 can permit m>11. Here s=2,h=0,ell=0 and A-slack zero. No good A unmark can exist: force its two cross neighbors opposite with uniform orientation, leave every other B color independently fair. Every other good A unmark keeps probability at least 1/2 of seeing both colors, all marks are still white, and every bad pair contributes one white. The specified good unmark gains 1/2 in expectation, impossible.

Therefore the minimal core F has no pure cycle components, and only chains of lengths 1,2,4 internals (length1 has one good B vertex, length2 a B bad pair, length4 the pattern B,A,A,B, with A bad pair). All chain endpoints are marks because h=0. Let L count length4 chains and J count length1 chains. The good-B constraint graph has N=d0+2L nonisolated A vertices: each exceptional mark is incident to some chain other than length2, and each length4 contributes its two distinct A internals, both adjacent to good B internals. No other vertices occur in the support. If L≥1, using K≤3,c≤−1,N≤6 gives m≤K+2d0+c≤10, contradiction. So L=0. The A baseline is exactly m, W=m, and n=4m−2. Thus J+2E2=u_B=2m−2, i.e. 2c+J=−2; also N≤2J. From m>11, m≤K+2N+c, K≤3, N≤6 and the evenness of J, it follows N=6,J=4. But a loopless multigraph with four edges and six nonisolated vertices has no odd cycle: a triangle consumes three edges and leaves at most two additional nonisolated vertices, and a longer odd cycle needs at least five edges. It is bipartite, so its maximum cut is all four edges, surplus 2 over half the edges. This contradicts beta=1. Hence m≤11 and n≤50. This establishes b=4 threshold 51 conditional on the previous marked-core lemmas. The scalar implication from these graph inequalities is checked by Lean as `MarkedSlack.sharpen`; the graph argument itself is analytic.

## 5. Reproduction

Run `python3 stratified_frontier_agent1.py` in the sims directory, with prior certificates and `partial6_witnesses.json.gz`. Exact output: 1215 b6 witnesses over 32 orders, b5 50..65, no unresolved b≥5 parameters over 53..84. Branch counts inherited/b5/b6/sequential/interleaved/gamma/anchor/gamma-interleave = 19/13/32/1/87/148/12/23. Combine with prior n≥85 for b≥5, the present n≥51 for b4, and elementary b≤3 to establish n≥53. The [Lean scalar checks](../sims/MarkedSlack.lean) report standard axioms only. No complete original-count promotion.
