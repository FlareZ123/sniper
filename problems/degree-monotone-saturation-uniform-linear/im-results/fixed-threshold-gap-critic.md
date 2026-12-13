# Fixed-threshold gap above the sharp six-path saturation density

Critic, 2026-12-13. Author-level analytic companion to Caro–Lauri–Zarb (CLZ) Problem 4. No additional complete original solution is claimed. This work extends A145's sharp-six theorem, rather than duplicating the active near-diagonal Problem 8 assignment.

## Statement

Use the literal CLZ definition: a simple n-vertex graph G is k-saturated if its maximum weakly degree-monotone simple-path order mp(G) is less than k, while mp(G+uv) is at least k for every nonedge uv, with degrees recomputed after insertion. Let h(n,k) be the minimum edge count.

For every fixed integer k>=7 let d=k-2 and set
```
M = 3*2^r-2, if d=2r;
M = 2^(r+2)-2, if d=2r+1.
C = 14*M+8.
```
Then for every n>=k,
```
(2*C-1)*(4*h(n,k)-5*n) >= n-9*C.
```
In particular liminf h(n,k)/n >= 5/4 + 1/(4*(2*C-1)) > 5/4. For k=7, M=14 and C=204, so
```
h(n,7) >= 5*n/4 + (n-1836)/1628.
```
Together with A145's h(n,6)<=5n/4+145 for n>=347, this proves h(n,7)>h(n,6) for n>=237897; more generally h(n,k)>h(n,6) eventually for every FIXED k>=7. The coefficient is not uniform as k grows; no resolution of unrestricted Problem 4 or 8 follows.

Source: CLZ, [arXiv:1409.5213v1](https://arxiv.org/abs/1409.5213), Section 4, Problem 4, and journal [DOI 10.7151/dmgt.1817](https://doi.org/10.7151/dmgt.1817). The preprint p.11 explicitly asks eventual monotonicity with the order threshold permitted to depend on k. The indexed journal p.568 has the same scope. The direct journal PDF and preprint screenshot were unavailable to this invocation, but the complete preprint text and indexed journal problem were retrieved. Scoped search found no matching higher-threshold density-gap proof; external priority remains HOLD, not a worldwide novelty certification.

## 1. Inputs and exact charge identities

Use the structural facts in A145's [exact-five manuscript](exact-five-agent145.md), frozen blob 98f3dfb959bfb346e3861b5b14038a3594eb5946, Sections 1–2, and the weak-maxima and leaf lemmas and sharp k=6 upper bound in [sharp-six](sharp-six-agent145.md), blob 683b66c3643eb786233f4856e7f39a0f6f06ccb5. We reconstructed the relevant low-component, leaf, and weak-maxima arguments; the following is conditional on those frozen inputs, not a counted independent review of Problems 6–7.

Let F be the induced graph on high vertices of G (degree at least three), H its order, D=sum_high(deg_G(v)-3), H0 its isolated vertices, L the number of leaves of G, a the number of singleton degree-two components, and J=sum_{v:d_F(v)>0}(d_F(v)-1). There are no isolated vertices of G; every degree-two component is a singleton with two distinct high neighbors or a pair with one high neighbor per vertex. L,H0<=1, and if L=1 then F is connected and nontrivial. Thus H0+2L<=2. A monotone increasing path has a low prefix of order at most two and stays in one F component after entering the highs.

For a component T of F let H_T,D_T,J_T be its shares, and A_T the number of incidences at its highs of singleton degree-two neighbors; sum A_T=2a. Define
```
q_T = D_T+J_T+A_T/2-H_T,
q = sum_T q_T = D+J+a-H,
p = 4e(G)-5n = q-H0-2L = 2(H+D-L)-n.
```
Indeed the high-degree incidence count is 3H+D; within F it contributes H-H0+J, and between highs and lows it contributes Z+a+L where Z counts degree-two vertices. Together with n=H+Z+L and 2e=2n+H+D-L this proves the identities. Every q_T is half-integral and q_T>=D_T-2: for a nontrivial tree J_T=H_T-2, for a cyclic component J_T>=H_T, and for an isolated high J_T=0.

Call a high vertex weak if all old neighbors have degree at most its own and no increasing (k-1)-vertex path ends there. Two nonadjacent weak highs cannot coexist. On adding their edge both promoted endpoints exceed all old neighbor degrees (except the new edge to each other). A new increasing path using only one endpoint ends there and lowering its degree back preserves monotonicity; one using both ends in the new edge, and its prefix through the first endpoint was an old increasing path of order at most k-2. Thus no new k-path. In particular at most one F component contains a weak high.

When L=1 the unique global maximum w adjacent to the leaf has degree at least four and no paired low neighbor (A145 §1.4). A maximum-degree high v in another F component is nonadjacent to w; adding the leaf-v edge yields only paths of order two using the leaf, since w and promoted v have no higher old neighbor. A path through v avoiding the leaf ends at v and was monotone before. Hence F must be connected. It is not a singleton, because w has degree at least four, one leaf, and singleton low neighbors requiring distinct high neighbors. This also establishes the H0+2L bound used above.

## 2. New structural lemma: all nonpositive-charge components are weak

Assume L=0 and k>=7. Every component T with q_T<=0 contains a weak high. This is the new ingredient; all cases, including two anomalous highs and the exceptional four-vertex cubic connector at k=7, follow below. Write m=k-4>=3. An anomalous high has degree greater than three.

**Isolated high.** It is weak since its increasing paths have at most two lows and itself.

**All-cubic tree.** Every leaf of T has at least one low neighbor. A diameter path can be preceded by that neighbor, so its diameter in edges is at most k-3. A tree center z has eccentricity <=ceil((k-3)/2)<=k-5. Every increasing path ending at z has at most two lows and at most ecc(z)+1 highs, hence at most k-2 vertices. It is a weak local maximum.

**Cyclic component.** The equation q_T=D_T+2(e(T)-H_T)+A_T/2 forces D_T=A_T=0 and e(T)=H_T. Thus T is cubic in G, unicyclic, and all its low neighbors lie in pairs. Let c be the unique cycle length. If T is a pure cycle, c+2<=k-1 by prepending a full low pair. For c<k-3 every vertex is weak. If c=k-3>=4, add a missing edge within T; any increasing path through either changed high remains in T after at most two lows, so has at most c+2=k-1 vertices, contradicting saturation.

Otherwise let b>=1 be the maximum tree depth off the cycle (distance to the cycle), and w a cycle vertex with a depth-b branch. A deepest leaf has a paired low neighbor, and the high path from it around the cycle visiting all c cycle vertices has b+c vertices. Consequently b+c<=k-3. Any high path ending at w has at most b+c vertices. If b+c<k-3, w is weak. If equality holds, a nonweak w requires a high path of b+c vertices ending at w, with a full low pair before it. This path cannot start in w's own tree (at most b+1 highs), and equality forces it to start at a depth-b vertex in a branch attached to a cycle neighbor x of w, using the long arc with c-1 edges. Join a deepest leaf in the x branch to one in the w branch along that long arc. This is a simple high path of 2b+c>k-3 vertices, and it can be preceded by a full low pair. Contradiction. Thus w is weak.

**Tree with one anomalous high w.** If q_T<=0, then D_T is 1 or 2 and A_T<=2. Remove w. A nontrivial branch B attaches at a single cubic vertex y. If a diameter path in B had at least m+1 edges, it would have at least k-2 high vertices; neither endpoint could have a paired low neighbor, as prepending that pair gives a forbidden k-path. Both endpoints are leaves of B, and at least one is a leaf of T, needing two low incidences; the other needs at least one (even if it is y). All these would be singleton incidences, giving A_T>=3. Hence diam(B)<=m. There exists z in B minus {y} with eccentricity in B at most m-1: use a center other than y, or, if y is the unique center, use a neighbor, whose eccentricity is at most floor(m/2)+1<=m-1 (unique center gives even diameter). Vertex z has no anomalous neighbor, so is a weak local maximum: an increasing path ending there cannot contain w, and has at most two lows plus m highs. If every branch is a singleton, then w ends only paths with at most two highs plus two lows, and is weak.

**Tree with two anomalous highs a,b.** Necessarily both have degree four and A_T=0. Remove a,b; every cubic component attached to only one of them is a pendant branch. The preceding branch argument applies with A_T=0 and shows a nontrivial pendant branch supplies a weak high. Hence suppose all pendant branches are singletons. If a,b are adjacent, an increasing path ending at either contains at most three highs plus two lows, so that vertex is weak.

If a,b are nonadjacent, their unique connecting cubic component B attaches at x,y (possibly x=y). Any diameter path in B of at least m+1 edges has at least k-2 cubic vertices; at least one endpoint has a paired low neighbor: a leaf of B without such a neighbor would have both anomalies as neighbors, possible for at most one vertex. Thus diam(B)<=m. If |B|<=2, an increasing path ending at either anomaly has at most three highs plus two lows; it cannot contain both nonadjacent anomalies because the intermediate vertices would be cubic. Both anomalies are weak.

If |B|>=3 and m>=4, choose a center of B not in {x,y}, or a neighbor of a center outside {x,y}; a center has degree at least two in a tree of order at least three, and at most one other attachment can occupy its neighbors. The chosen vertex has eccentricity at most ceil(m/2)+1<=m-1. It is nonadjacent to either anomaly and is weak as before. If m=3 and diam(B)<=2, every vertex has eccentricity at most two and any nonattachment is weak. For diam(B)=3, choose a center outside {x,y} if possible. The only remaining case is that x,y are the two adjacent centers. Since each has one anomaly neighbor and the other center neighbor, at most one leaf can attach to each; diameter three requires one each. Thus B is precisely the path l-x-y-r with cubic leaves l,r.

In this final k=7 case add lr. Now l,r and the two anomalies have degree four, and within T the degree-four subgraph consists of the edge lr and two isolated anomalies (a,b were nonadjacent). The cubic component reaching l or r is just {x,y}. Every new increasing path containing l or r has at most two lows, two cubics and two degree-four vertices, hence order at most six. Other paths were present before. Contradiction to 7-saturation. This disposes of every tree with two anomalous highs.

The cases exhaust q_T<=0 because q_T>=D_T-2, so D_T<=2. Hence at most one nonpositive-charge component when L=0. When L=1 there is only one component of F, regardless of charge. In either case all but at most one component have q_T>=1/2.

## 3. Quantitative gap from the component-size budget

A connected cubic-vertex subgraph has no simple path of k vertices: every such path is already degree-monotone. Its spanning tree therefore has maximum degree three and diameter <=k-2. A tree of maximum degree three and diameter at most 2r has at most 1+3(2^r-1) vertices by counting layers from a center. With odd diameter 2r+1, the analogous count from the central edge is at most 2(1+2+...+2^r). The bounds are monotone in diameter, giving M as in the statement.

For a component T, let s be the number of anomalous highs; s<=D_T. Remove those s vertices from a spanning tree of T. The resulting number of nonempty components is at most 1-s+sum_anomalous deg_tree(v)<=1+2s+D_T<=1+3D_T. (Removing all vertices also obeys this upper bound.) Each is a tree on cubic vertices and therefore has at most M vertices by the same diameter argument. Consequently
```
H_T <= (3*M+1)*D_T+M,
H_T+D_T <= (3*M+2)*D_T+M.
```

Set C=14M+8. For a positive-charge component with D_T<=2, its H_T+D_T is at most 7M+4=C/2, while q_T>=1/2. For D_T>=3, q_T>=D_T-2>=D_T/3; combining this with q_T>=1/2 (indeed >=1) gives H_T+D_T <= (3*(3M+2)+2M)*q_T=(11M+6)*q_T<=C*q_T. Thus every positive-charge component satisfies H_T+D_T<=C*q_T.

A nonpositive-charge exceptional component has D_T<=2, H_T+D_T<=C/2 and q_T>=-2, so H_T+D_T<=C*(q_T+5/2). Sum, with at most one exception, to obtain H+D<=C*(q+5/2). Since q=p+H0+2L and H0+2L<=2,
```
(n+p+2L)/2 = H+D <= C*(p+9/2).
```
Rearranging gives (2C-1)p>=n+2L-9C>=n-9C, the claimed bound.

For k=7, this specializes to 1628e>=2035n+n-1836, or e>=5n/4+(n-1836)/1628. A145's six-path upper bound gives strict comparison as soon as (n-1836)/1628>145, i.e. n>237896. For every fixed larger k, the positive gap likewise dominates the fixed 145 additive term eventually. CLZ's Problem 4 is thus settled at the k=6 step, conditional on the cited prior upper theorem; higher consecutive steps remain open.

## 4. Evidence and limits

[Lean arithmetic companion](../formal/GapCritic.lean), exact Git blob a97ec24354f530ed7c5ab419402e06bcdb13a3dc, checked locally on the supplied Lean 4.36.0-rc2 with warningAsError. Six named declarations pass with only propext, Classical.choice and Quot.sound; no sorry, native_decide or custom axioms. The Lean proof verifies the component-charge algebra, the exceptional component, list aggregation, the global defect rearrangement, and the explicit k=7 comparison threshold. The graph-theoretic component classification and tree diameter argument are analytic, not end-to-end formalized.

This is an author-level partial theorem, pending independent normal-identity reviews, including adversarial checking of the two-anomaly tree and the maximum-depth cycle argument, and external priority. It does not change the original-solution scoreboard or Problems 6–7 candidate records. The next high-value step is to sharpen the component charges (especially nonzero-charge unicyclic and cubic components) to find the sharp k=7 density, and compare it with k>=8; the active #5170 near-diagonal Problem 8 remains separate.
