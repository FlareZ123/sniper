# One-apex circular-interval double Hall theorem and chain splicing (A25)

**Status:** new complete proof of the one-interior-point subcase of P5.3, even in the abstract circular-interval-plus-arbitrary-apex model. General P5.3 remains open. Independent review and scoped novelty assessment pending; no original count change. The stronger conjecture that one can always insert the apex into a single boundary gap is proved below in the proper-surplus-block case, but is not claimed in the full-surplus-block case.

Source: [Barát et al., Discrete Math. 347(9), 114079 (2024), Problem 5.3](https://arxiv.org/html/2310.02909v2#S5). Extend A5's [convex-boundary theorem](convex-boundary-agent5.md) and its finite one-apex experiments. We use exactly n distinguished colors (different colors may have identical supports) and n points; a color can label an undirected pair iff both vertices belong to its support.

## 1. Statement

Let m>=3, let B0={v0,...,v_(m-1)} be cyclically ordered, and let p be one additional vertex. There are m+1 colors, each of whose intersection with B0 is a circular interval (empty and full intervals allowed); membership of p is unrestricted. Assume the double Hall property (DHP):

For every T subset B0 union {p} with |T|>=2, at least |T| colors have at least two vertices of T.

Then there is a cyclic ordering of all m+1 vertices and a bijective coloring of its consecutive edges, with each edge contained in the support of its color. The algorithm is polynomial in the incidence size: ordinary bipartite matching, alternating graph reachability, and deterministic path-component joins.

This resolves the planar case with at most one point strictly interior to the convex hull: the other points have a cyclic boundary order, and any halfplane intersects them in a circular interval (including boundary points on collinear hull edges). No geometric restriction on the apex incidence is needed. The all-boundary case is A5's earlier theorem. Degenerate collinear configurations admit a linear order, regarded cyclically. For n=2 the two slots may use the same unordered pair with distinct colors; DHP ensures two eligible colors. For n=3 each pair has >=2 eligible colors and every color is useful by DHP on the full set; Hall matches the three pairs to three colors. These handle small exceptional m.

## 2. Boundary matching and surplus color block

Use the m distinct boundary slots e_i=(v_i,v_(i+1 mod m)); a color is eligible iff both endpoints lie in its support. A color's eligible slots form a circular interval. For any set X of >=2 slots, let T be their distinct initial vertices in the cyclic order. Each color meeting at least two T-vertices covers at least one of X: a circular interval has at most one exit (source inside, successor outside). Thus DHP gives >=|X| eligible colors in their union. For a singleton X the pair form of DHP gives >=2 eligible colors. Hall's marriage theorem gives a matching of all m slots, leaving exactly one color c0 unused.

On colors form the alternating directed graph x->y if x is eligible for the slot assigned to y. Let U be the colors reachable from c0, F the slots assigned to U minus {c0}. The union of the eligible boundary slots of U is exactly F: any eligible slot's assigned color is reachable, and every reached matched color covers its own slot. Consequently |U|=|F|+1. A simple directed path c0,c1,...,ct permits rotation: assign c_(i-1) to the slot formerly assigned c_i, leaving c_t unused. In particular every U-color can be unused without changing assignments outside F.

If F is nonempty it is a connected circular interval of slots. Indeed start with the interval eligible for c0; add reachable colors in discovery order, each matched slot lies in the preceding union, so its eligible interval meets that union. If c0 has no eligible slot, U={c0} and F is empty.

## 3. Proper surplus block: actual insertion in a boundary gap

Suppose F is not the whole boundary cycle. If F is nonempty, its f consecutive slots have a vertex block B of size f+1, and all U-colors have hull support contained in B. To see the last assertion, all U-colors have a nonempty eligible interval (including c0); any circular vertex interval of size >=2 is the union of endpoints of its eligible slots. If F is empty, the only U-color c0 has no eligible slot but must be useful (at least two vertices in its support) by DHP on the full m+1 vertices. Its hull support is a singleton b and it contains p. Take B={b}.

Let H be the outside slots E\F. If |H|=1, its one slot could be eligible only to the one color outside U, contrary to DHP on its endpoints. Therefore f<=m-2. Write W for the hull vertices outside B; let s=|W|>=1. H is the path of s+1 slots
b_R,w1,...,w_s,b_L
where b_R,b_L are the right and left endpoints of B; they agree if B is a singleton. The s+1 colors C'=C\U are matched bijectively to H, and no U-color contains a vertex of W.

For each b in B, apply DHP to T={p,b} union W, of size s+2. There are only s+1 colors outside U. Hence some U-color contains both p and b. In particular rotate the matching to expose a color c containing p,b_R, retaining the assignments on H.

We need a matching on the outside path with its first edge b_Rw1 replaced by pw1, still using all C'. The following endpoint lemma supplies it.

**Endpoint lemma.** With the above outside path H and its bijective C'-matching, there is a rotation after deleting the first slot that exposes a color d containing p,w1.

Proof. Let the seed be the color assigned the first slot, and take its alternating reachable colors S in the full outside matching (only H slots considered). Let J be their assigned slots; |S|=|J|=r, and all H-eligible slots of S lie in J. Every reached color can be exposed after deleting the seed's slot: take a simple alternating path from the seed, which never uses the seed again, and rotate along it.

J is connected circularly in H's slot order (first followed by second,...,last, then first), contains the first slot, and is the union of the eligible H-slot sets of S. Indeed, deleting the contiguous block F from the circular order preserves circular interval supports on H; grow the union along the discovery tree, as in section 2. Assume no S-color contains p,w1. If J=H, DHP on {p,w1} contradicts this, since U contains no w1. Otherwise J is a proper circular interval containing the first slot; it consists of a nonempty prefix of H and possibly a suffix, of combined length r<=s. Exactly r vertices of W are incident to it, and w1 is one of them. Each S-color has at least one eligible H-slot (its own), so has a hull interval of >=2 vertices. If it contains a W-vertex, at least one of that vertex's two adjacent hull slots is eligible; both adjacent slots lie in H. Thus no S-color contains any of the s-r untouched W-vertices. Apply DHP to T={p,w1} union those untouched vertices. Its size is s-r+2, and no S-color contains two of its vertices. No U-color does either. Only |C'\S|=s+1-r colors remain, a contradiction. This proves the lemma.

Delete b_Rw1, rotate to expose d and assign it to pw1; assign c to b_Rp. Keep the matching on F using U\{c}. All m+1 colors occur once, and this is the boundary-order cycle with p inserted at b_Rw1. QED for proper F.

## 4. General cut-edge chain lemma

Consider disjoint rainbow cycles, with distinct colors across their edges; a cycle of length two can be understood as two distinguishable parallel slots. Take r>=1 distinct cut slots e1,...,er in ANY order, meeting each of the cycles to be joined. Delete these slots. The remaining graph on the touched vertices is a disjoint union of exactly r red paths, singletons permitted. Each removed edge contributes two distinct free endpoint STUBS; two stubs can belong to the same singleton vertex, but they are still distinct.

Suppose for each i<r a separate blue color can join any endpoint of e_i to any endpoint of e_(i+1). Then one can perform the r-1 joins consecutively in that order, reserving either prescribed endpoint stub of e1 for closure and leaving one endpoint stub of er free, with exactly one spanning red-blue path remaining.

Proof. Reserve one stub of e1 and call its other stub current. Before step i, the current stub is free, and both stubs of e_(i+1) are free (that label has not been used yet). The red-blue component containing current is a path with exactly two free stubs, so at most ONE of these next two distinct stubs can belong to that component. Choose a next stub on a different component, join by the prescribed blue color, and designate its other stub as current. This merges distinct paths, so the resulting component remains a simple path with two free stubs. The reserved stub is never consumed. After r-1 steps the r components have merged to one. Exactly the reserved stub and current remain. For r=1 no joins are needed. This is constructive and also handles adjacent cut slots: the stubs may then represent the same original vertex, but joining different components cannot repeat a vertex. End of proof.

Lean source [ChainSplice25.lean.gz](../sims/ChainSplice25.lean.gz) formalizes this endpoint-component joining argument on a finite list of endpoint pairs with unique stubs. The inductive Chain constructors enforce that each consecutive link consumes current and precisely one next stub, joining distinct components, leaving the other stub current. The main theorem reconnect_to_one returns a sequence of actual join operations, the reserved and last endpoints, and a singleton final component list. The code does not formalize expansion of endpoint pairs to original path vertex traces, geometric circular intervals, or Hall's theorem; those are the elementary analytic parts above.

## 5. Full surplus block: Hamiltonian cycle, not necessarily boundary order

Suppose F is the whole boundary cycle. All m+1 colors belong to U, so every color can be exposed. DHP on {p,v0} gives at least two distinct colors containing p; expose one of these, a0, by rotation. In this new matching every color is still reachable from a0. Indeed if the reachable block were proper, all outside slots would be eligible only to the outside colors, with the same number of slots and colors, forcing every outside color to be used in ANY boundary matching. This contradicts the preceding exposure property.

Choose a distinct apex-containing color a_t and a simple alternating path a0,a1,...,a_t from a0 to a_t, t>=1. For i=1,...,t let e_i be the slot matched to a_i. These t slots are distinct; a0 contains both endpoints of e1 and p; a_i contains both endpoints of e_i and e_(i+1) for i<t; a_t contains both endpoints of e_t and p. Cut the t slots, preserving all other boundary edges and colors. Apply the chain lemma with blue link colors a1,...,a_(t-1). Close the spanning hull path through p with colors a0 on the reserved first endpoint-p edge and a_t on the last free endpoint-p edge. Each closure edge is legal regardless of the endpoint choices. The resulting simple cycle contains all m+1 vertices and uses exactly the old colors plus the formerly unused a0, once each. QED.

This completes the theorem without assuming the stronger one-gap insertion conjecture in the full block. In particular the need to find a suitable *single* gap in the full block is not an obstacle to the actual question.

## 6. General merge criterion beyond one apex

In an arbitrary rainbow cycle cover with support-clique colors (no geometry needed), define a directed graph on used colors: c->d iff the support of c contains both endpoints of the edge labeled d. Suppose a simple directed color path c1,...,cr meets at least two of the original cycles and the terminal color cr contains **at least one endpoint** of the edge labeled c1. Cut the slots labeled c1,...,cr. In the chain lemma, use intermediate link colors c1,...,c_(r-1), and reserve at e1 an endpoint contained in cr. Close by cr from the final free stub to that reserved endpoint. Every link is legal, all colors are retained, and the touched cycles merge into one. This includes any directed eligibility circuit meeting several components, but permits just one endpoint at the final closing step.

Consequence: in a minimum-cycle cover, each strongly connected component of the full-eligibility graph lies within one cover cycle; more strongly no simple directed path visiting two cycles can have a terminal color meeting an endpoint of its first edge. These are necessary conditions only; the general P5.3 geometry has not been shown to force such a chain.

This criterion strictly strengthens naive two-edge switches. For A5's seven-point local-merge obstruction (color masks [7,6,71,125,125,122,122], cycles [0,1,2] and [3,4,5,6], consecutive edge colors 0,...,6 respectively), use chain 5->3->2: color5 covers e3, color3 covers e2, color2 contains endpoint 6 of e5. The algorithm gives vertices (0,1,2,4,5,3,6) with edge colors (0,1,3,4,5,6,2). All seven colors preserved. A5 already gave a global Hamilton cycle; the new fact is the explicit general chain criterion that overcomes its two-edge obstruction.

## 7. Exact artifacts and limits

- [Lean endpoint theorem](../sims/ChainSplice25.lean.gz), compressed Git blob 505c85116d1ad88186be674036e979f2533a2526; decompressed ea9fcadff978cc3c4f531df63570fe60b3c92b1b. Lean 4.36.0-rc2, -DwarningAsError=true, exit 0. Four printed axiom reports join_consumes, join_available, connect_chain, reconnect_to_one; all only propext, Quot.sound, Classical.choice (no sorryAx). Reproduce by gzip -dc to ChainSplice25.lean and run Lean.
- [Constructive Python algorithm and independent output verifier](../sims/one_apex_chain.py.gz), compressed Git blob 51f7f63f45d865bc1e388870333e80f910c82b8e, decompressed b03bc5d73bb0fbb51e1c068c453fc240e4d65ea4. Standard library only, deterministic seed 251225. Exhaustive multisets for m=3,4, then 3,000 random trials each m=5,...,9; total 81,781 candidates, 3,450 satisfying DHP. All constructed cycles independently checked for every vertex, every color and each legal edge; 1,228 proper-block and 2,222 full-block instances. Small exhaustive accepted counts 59 and 2392. Seven-point chain witness verified. The proof, not sampling, establishes the unbounded theorem.
- No claim of full Lean formalization or of independent review. P5.3 remains open in general for two or more interior vertices. A5's stronger boundary-order single-gap conjecture is still open in the full-surplus case. No new internally verified original result count.
