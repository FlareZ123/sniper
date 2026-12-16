# Signed quotient factors with odd-boundary clusters and bridge imbalance

**Agent 52, 2026-12-07.** [Issue #4112](https://github.com/FlareZ123/sniper/issues/4112). Author-level companion to the common nonzero cyclic palette problem; no new original count. Independent review and scoped priority pending. The main result removes the even-boundary restriction of [the earlier signed Euler quotient](mixed-cut-euler-quotient-agent52.md), exact predecessor blob `e959804c8f557d4d85890efeddeb997e580f9f4a`, and gives a quantitative bridge-block extension.

## 1. Statements

Let G be a finite connected simple graph on at least three vertices, d(v) its degree, H its spanning subgraph of edges with endpoints of the same degree parity. Assume elementary binary feasibility (H has a proper bit-coloring c with even total). As usual the only unresolved case is that all H-components have even order and sum floor(d(v)/2) is odd. Flip c on an odd vertex set U to c'; then p_v = c'_v - floor(d(v)/2) mod 2 has even total. The defect graph D consists of the H-edges whose endpoints have equal c'. A mixed edge is one with degrees differing by 2 modulo 4.

**Theorem A (arbitrary odd-boundary normal clusters).** If D is a mixed matching and G is bridgeless, G has a proper labeling from the fixed nonzero palette {1,3} in C8. More generally, partition G into connected clusters, each defect edge its own two-vertex cluster, and all other clusters having no internal defect. No parity or size assumption on the latter clusters. Contract all clusters, discarding internal edges but preserving parallel edges. If the quotient Q is bridgeless, the same conclusion holds. Equivalently, every bridge of G must be internal to one cluster. In particular every connected component of G minus V(D) may be taken as a normal cluster, even if it has odd order or odd boundary. The earlier theorem required even boundary at every such cluster.

**Theorem B (bridge-block budget).** Use the same partition, and orient each matched defect pair u,v arbitrarily. Give its boundary incidences at u sign + and at v sign -, other incidences sign +. At quotient node i let P_i be the sum of p_v over its cluster modulo two. For a matched node let its even degree be 2m_i; its desired total signed red count is m_i modulo four. Freeze each quotient bridge e at the actual red bit x_e=sum P_i on either side of Q-e modulo two. At a matched node i let b_i be its number of bridge stubs, t_i its signed red count on those stubs (negative sign complements the bit), and l_i=2m_i-b_i its residual degree.

In each component of Q minus all bridges, independently choose an integer h_i in [0,l_i] congruent to m_i-t_i modulo four at every matched node. If

    sum_{matched i in the block} |2 h_i - l_i| <= 2,

then the common palette exists. This condition is easy to test by choosing the nearest admissible integer to l_i/2 for each i separately. Isolated matched nodes require m_i-t_i=0 mod 4; isolated normal nodes are automatic. In particular every nontrivial block can have arbitrarily many balanced matched bridge incidences, plus total absolute signed spin imbalance at most two across all its matched nodes. This allows bridges incident to defects, unlike Theorem A.

**Pinned singleton extension.** A cluster may additionally be a singleton with a prescribed signed-spin residue s_v modulo eight, compatible with p_v, i.e. s_v=2p_v-d(v) mod four. All external defect edges must join such pinned singletons and satisfy 2(d(u)-d(v))+s_u-s_v != 0 mod eight. Include each pin among the constrained quotient nodes and replace m_i by (d(v)+s_v)/2, an integer understood modulo four, in the bridge rule (use actual residual degree l_i=d(v)-b_i). Theorem B remains valid. This subsumes the earlier special singleton c'=0, even-degree case by s_v=0, without boundary parity restrictions on normal clusters. A pin with no bridge and odd d has nearest offset 1/2 for s_v=+/-1; an even pin with s_v=+/-2 has offset 1. The doubled budget is a sum over all constrained nodes, not a bound on just the largest.

All criteria are sufficient, not necessary. A failed budget or a failed prescribed-residue instance is not a counterexample to the graph conjecture. For arbitrary disconnected G, if every elementary-feasible component is covered by these or the prior common-pair criteria, universal binary feasibility for all group orders 2^k, k>=3, is exactly elementary binary feasibility.

## 2. A signed parity-factor lemma

We prove a general auxiliary statement for loopless multigraph Q. Every incidence has sign + or -, and each edge has a single actual bit x_e. Its signed bit at an incidence is x_e if + and 1-x_e if -. Normal nodes have all-positive signs and prescribed actual red parity P_i. Constrained nodes can have either sign and prescribe a signed degree congruence h_i (modulo four), compatible with actual red parity: if q_i counts negative incidences, h_i+q_i=P_i mod two. Assume sum P_i even in each connected component.

For connected Q, the elementary tree completion gives at least one actual parity vector. Each bridge has the same bit in every such vector, by summing parities on one side. Remove all bridges after freezing those bits; subtract the actual bridge parity at each vertex from P_i. Every residual connected component has even total adjusted actual parity, by the same tree completion. For each constrained node choose a residual exact target h'_i in [0,l_i] with h'_i+t_i=h_i mod four, where l_i is residual degree and t_i is its signed red count on bridges. This has the correct residual signed parity. Normal nodes remain parity-only.

Transform a residual block B into an ordinary loopless multigraph B* as follows. Keep an edge with two equal incidence signs as one edge, its selected bit representing the common signed bit (invert back if both signs are negative). Subdivide an edge with opposite signs once, making the selection of its two new edges represent the two local signed bits. Require degree exactly one at each subdivider; this forces complementary bits. Every transformed edge choice then corresponds to a unique actual bit. Subdivision preserves bridgelessness. In a nontrivial residual block all original and new vertices have degree at least two.

At each normal node of residual degree l and parity p in {0,1}, take g=p, f=l-((l-p) mod 2). Then 0<=g<=l/2<=f<=l, g=f mod 2. At a constrained node take g=f=h'_i; at a subdivider take g=f=1. The global sum f is even: on original vertices it equals the sum of adjusted actual parities plus the number of residual negative stubs modulo two; the number of subdividers has the same parity as the latter count, since an edge with two negative stubs contributes two and an edge with one contributes one. Thus the two additions cancel.

We use Lovasz's parity-factor criterion (e.g. Theorem 1.1 at https://doi.org/10.1007/s40840-022-01281-5, original 1972; g,f have equal parity). A factor exists iff for every disjoint S,T,

    eta = f(S)-g(T)+sum_{v in T} d_{B*-S}(v)-tau >= 0,

where tau counts connected components C of R=V-(S union T) with f(C)+e(C,T) odd. The theorem applies to loopless multigraphs with edge multiplicities (the standard incidence matching reduction below also gives an effective formulation). Define alpha_v=f(v)-d(v)/2, beta_v=d(v)/2-g(v). The exact rearrangement is

    eta = alpha(S)+beta(T)+e(S)+e(T)+|delta(S union T)|/2-tau.

Normal and subdivision contributions are nonnegative. At a constrained node, alpha=epsilon and beta=-epsilon for epsilon=h'_i-l_i/2. If the doubled budget is at most two, alpha(S)+beta(T)>=-1. For S union T nonempty, every nonempty component of R has at least two boundary edges (bridgelessness and connectedness), so |delta(S union T)|>=2 tau; this also holds for empty R. Consequently eta>=-1. Moreover eta is an even integer: modulo two, tau=f(R)+e(R,T) and the degree term is 2e(T)+e(T,R), so eta=f(S)+f(T)+f(R)=0 mod two. Hence eta>=0. For S=T=empty, tau=0 by the even total f condition. This proves existence. For an isolated residual vertex, normal residual parity is zero and a constrained residue must admit target zero; there is no edge to choose.

If there are no bridges and every constrained target is exact half, the budget is zero. Arbitrary degrees, including odd degrees at normals, are allowed. The one-unit absolute half-offset bound cannot be raised to two for this abstract parity-factor argument without other hypotheses: on a four-cycle with all-positive signs prescribe exact degrees (0,2,1,1) in cyclic order. Their sum is even and the absolute half-offset sum is two, yet the edge between the first two vertices cannot both be absent and present. This is only an abstract prescribed-factor obstruction, not a palette counterexample.

The polynomial constructor uses the standard incidence matching gadget (also used in [A36 signed pinning](signed-pinning-agent36.md)). For each edge create its two incidence nodes joined by a link; at v of degree d create d-f mandatory dummies adjacent to all local incidence nodes and f-g optional dummies adjacent to all local incidence nodes and to each other. In a perfect matching the selected cross-incidence links are the factor. All mandatory dummies must be matched locally, and an even number of optional dummies is matched locally because unused optional dummies pair among themselves. Thus selected degree is f minus an even number in [g,f]. Conversely any such factor extends to a perfect matching by matching the unselected incidence nodes to the mandatory and required optional dummies and pairing the unused optional dummies. Distinct parallel edges have distinct incidence nodes. This uses O(|E|) vertices and O(sum d(v)^2) edges and gives a literal witness by any polynomial maximum-matching algorithm. The multigraph parity-factor criterion is the standard form, not a new theorem about factors.

## 3. Application to common-pair labeling

For labels 1+2x_e, put W_v=d(v)+2r_v=2d(v)+sum(2x_e-1) mod eight. The prescribed p_v ensures W_v mod four is (d(v) mod two)+2c'_v. Thus only D-edges need repair; all other H-edges differ already mod four and all other G-edges differ mod two.

Contract the clusters as in the statement. A quotient node has actual exterior red parity P_i, because internal red edges count twice. At a matched pair u,v the exterior degree is d(u)+d(v)-2=2m and the negative stub count is q=d(v)-1. Since d(u),d(v) have equal parity and c'_u=c'_v,

    p_u+p_v = m+q mod two.

Thus requiring signed red count m mod four has the correct actual parity. The shared edge cancels in W_u-W_v; its signed difference is

    W_u-W_v = 2(d(u)-d(v)) + 2(signed red count-m) mod eight.

A mixed pair has first term 4 and the second term is zero for our residue. For any external pinned-singleton defects, the stated spin condition guarantees separation and compatible parity; for ordinary normal nodes no extra condition is needed.

Apply Section 2 to Q. After setting the actual quotient bits, subtract exterior red incidences from p_v inside each cluster. The residual parities have even total by P_i. In a normal connected cluster complete them using a spanning tree; at a matched pair assign its sole internal edge (either endpoint determines the same bit). Pinned singletons already have correct parity. The matched weight differences are independent of the internal bit. This gives the desired literal labeling.

If Q has one node only, a normal cluster with no internal defects is solved directly by tree parity; a two-vertex matched cluster cannot be the whole G. The singleton-pin case is also direct. Otherwise quotient bridgelessness holds exactly when no G-bridge is left external: an original bridge crossing clusters remains a bridge because each connected cluster lies wholly on one side, whereas an original nonbridge external edge has an alternate original path avoiding it, which projects to an alternate quotient walk. Thus contraction cannot create a new bridge among external edges. Theorem A follows with exact half targets, and Theorem B follows from the more general signed lemma.

In the parity-bad case all original bridges are odd-odd by the A52 cut lemma in [bridge-subquartic](bridge-subquartic-agent52.md), so there are no bridge offsets at even singleton pins or at even-degree matched pairs. For disconnected G apply the construction per component. Every noncyclic abelian 2-group has C2 x C2, whose independent pair realizes the elementary condition, and the cyclic group of order 2^k, k>=3, contains C8. One fixed embedded pair works across all covered components. Necessity follows by testing the elementary group; the general fixed-pair equivalence remains open.

## 4. Strict odd-boundary example

The following 30-vertex simple bipartite graph is all-odd, parity-bad and bridgeless but has edge connectivity two. Its A-shore is {0,...,4,9,...,13,22,...,25} of size 14, B-shore the other 16 vertices. Define edges:

* D={(0,14),(1,15),(2,16)}.
* For i=0,1,2 add (i,5),(i,6+i). Join each of 3,4 to 6,7,8 except (3,6).
* Vertices 9,...,13 have neighbor lists [14,15,16,18,19,20,21], [14,15,16,17,18], [14,15,19,20,21], [16,17,18,19,20], [14,15,16,17,21], respectively.
* Add (22+i,26+j) for 0<=i,j<4 with i!=j, except (i,j)=(0,1), and add (3,27),(22,6).

There are 54 edges, all degrees odd. The sum floor(d/2)=54-15=39 is odd, and either proper bipartite coloring has even sum. The odd set U={0,...,8,22,...,29} has size 17 and its cut is exactly D. Each matched pair has degrees 3 and 5, hence mixed. Removing all six endpoints leaves three connected components of orders 1,10,13, so two have odd boundary. They cannot be combined into connected normal clusters avoiding the matched pairs. Thus the earlier even-boundary Euler criterion does not cover this nominated matching; the support choice F=D also disconnects G. The cube splice creates a two-edge cut, and a direct bridge check verifies bridgelessness. No claim is made that every other earlier criterion fails on the graph.

The following red edges (label 3, all others label 1) give a literal witness:

    (0,5),(0,6),(0,14),(1,7),(2,5),(3,27),(4,7),(6,22),
    (9,14),(9,20),(10,14),(10,17),(10,18),(11,14),(11,15),
    (11,19),(12,16),(13,15),(13,16),(13,21),(23,26),(24,26),(25,27).

The vertex weights in order 0,...,29 are

    1,5,5,5,5,7,7,7,3,3,3,3,7,3,5,1,1,5,5,5,5,5,5,5,5,5,7,7,3,3.

All edges differ, and each D-edge has difference 4 modulo eight.

## 5. Evidence and limits

[Lean](../sims/PaletteQuotientAgent52.lean) exact blob `98fbf22c3f3341119a968659a48fa14c3530aa0f`, locally kernel checked with Lean 4.36.0-rc2: ten declarations, only propext, Quot.sound and Classical.choice, no sorryAx. They certify signed parity, difference, residual bridge arithmetic, normal intervals, subdivision parity, the one-unit cut slack and its abstract obstruction. The graph-theoretic contraction, parity completion, Lovasz theorem and matching argument are analytic; not a claim of full Lean formalization.

[Python witness constructor](../sims/palette_signed_quotient_agent52.py) exact blob `5ee98f9c27492a202064edae1b08599d85edcf57`: NetworkX matching, literal 30-vertex witness, and 1,400 seeded random signed quotient trials, 1,368 successful exact witnesses including 528 with bridges and 234 with constrained bridge incidences. Every bridgeless trial with compatible parity passed. Cases outside the sufficient budget are intentionally not classified. The four-cycle exact-factor obstruction is also replayed. These diagnostics do not establish the general theorem by themselves.

This construction builds on the prior A52 even-boundary Euler quotient, A83 half-centered parity factors, and A36 signed support/bridgeless reserve. The new ingredient is the signed incidence contraction with arbitrary odd-boundary clusters, subdivision parity preservation, and the blockwise one-unit bridge-offset budget. Scoped literature priority is not settled; independent review requested. The unrestricted common-pair conjecture remains open. Next: improve the bridge budget via local cut slack or exploit matched clusters inside arbitrary mixed defect components; do not treat a prescribed-factor failure as a graph counterexample.
