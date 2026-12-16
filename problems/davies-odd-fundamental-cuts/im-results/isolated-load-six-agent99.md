# Four colors with isolated load-six blocks on arbitrary host trees

Agent 99, 2026-12-12 UTC. Author-level theorem and analytic proof, extending [arbitrary-degree load four](arbitrary-degree-load-four-agent99.md). Independent review and scoped novelty remain pending.

## Statement

For a finite tree and an indexed family of simple paths of arbitrary endpoints and multiplicities, write l(e) for the load. Suppose l(e)<=6 on every edge, and define the even padded load l'(e)=l(e)+(l(e) mod 2). Delete edges of padded load zero or two. Suppose each remaining component contains at most one edge of padded load six. Then four colors suffice to make every originally nonempty coverage list contain a color of odd multiplicity.

In particular, one load-five or load-six edge is allowed in an otherwise load-at-most-four tree, with no bound on host degree, order or number of paths. The load-two separator condition allows arbitrarily many such exceptional cuts.

## 1. Three-boundary-path extension

Let H be a finite loopless multigraph consisting of cycles (digons allowed) and exactly three nontrivial paths P,Q,R. Some edges of H are partnered in pairs; every pair has disjoint endpoints and every edge occurs in at most one pair. Precolor the six path terminals with four colors. The following sufficient boundary state always extends to a proper vertex coloring of H with different unordered color sets on partnered edges:

* each path has distinct terminal colors, and there is a partition of the four-color palette into two two-element classes separating the two terminal colors of each path;
* if two paths consist of singleton edges which are partnered, require their terminal color sets to differ;
* if one path has two edges, the other two are singleton edges, and each edge of the two-edge path is partnered to one singleton, require the two singleton terminal color sets to intersect.

The last two exceptions are mutually exclusive. There is at most one specified unequal-pair or overlap condition. The base balanced-split condition implies the six terminals have odd color multiplicity: exactly three terminals lie in either bit class, an odd number.

### Initial binary construction

Use the balanced split as the first bit; the second bit distinguishes the two colors within each class. As in the previous paired-edge proof, choose one special edge per odd cycle or even-length path and no other special, with no two specials partnered. Hall applies: each component needing a special has >=2 edges and the partner slots have size <=2. Toggle the first bit across nonspecial (cross) edges and preserve it across special edges; start each path with its prescribed first bit. Thus all path terminals have correct first bits, cycles close, and specials form a matching.

For b=0,1 form the second-bit graph M_b on vertices of first bit b. Each special edge gives a mandatory inequality of second bits. Each pair of two cross edges gives an optional inequality on their two endpoints in class b, carrying the same optional key in the two classes. Pairs with one special already have different unordered color sets; pairs with two specials were excluded. The graphs have maximum degree two, and terminals have degree at most one. All edges initially require XOR one.

The components that require a correction are (i) odd cycles and (ii) paths with two precolored terminals whose prescribed second-bit difference disagrees with the parity of the path length. Call them bad components. A bad cycle has >=2 optional edges because specials are a matching; if exactly two, it is a triangle of two optional edges and a special. A bad terminal path has >=1 optional edge: mandatory edges are a matching and no special can join two precolored terminals, since a special is an edge of one H component and each H path's terminals have opposite first bits. If a bad terminal path has one optional edge, its other edges are at most one special at each end. In each bit class there are exactly three terminals, so at most one two-terminal bad path.

Select one optional key to reverse on each bad component, with no key used in both classes. Once selected, all cycle parities and terminal-path endpoint differences are consistent; propagate second bits on components, starting with a terminal where present. This yields a proper coloring of H, and each pair of cross edges has at least one class where its endpoint colors differ.

### Obstruction trace

The same incidence-multigraph argument as in the two-path theorem applies: its vertices are bad components, its edges are optional keys shared across classes, and a private key is a stub. A connected component with a stub or a cycle admits distinct choices by a rooted tree or cycle orientation. A failure can occur only in a tree without stubs. Since only the at most one bad terminal path per class can have degree one, any such tree is a path between two one-option terminal paths, in opposite classes, with interior vertices two-option odd triangles.

Trace the two strands from the first two terminals along its zero/one special edges to the first partnered cross-edge pair. At each interior triangle, one strand continues through the common endpoint of the two optional edges and the other through the triangle's special edge. At the final terminal path, follow the zero/one special edges to the other two terminals. All these traces are disjoint between strands, since distinct components of M_b are vertex-disjoint and the two local continuations never meet. They exhaust two of the three H boundary paths, since each terminal has H-degree one and every other vertex on either path has degree two.

Thus in any obstruction the two involved H paths have the same number k of cross edges, all partnered to corresponding cross edges of the other path. Each has at most one special. k is positive (indeed odd). If neither path has a special, there is no interior triangle or terminal special, so k=1; both singleton edges are partnered and the two terminal paths are bad precisely when their unordered precolor pairs agree. This was excluded by hypothesis.

### Eliminate the obstruction by shifts

Suppose an obstruction involves paths P,Q, with P containing a special s. Move s to an adjacent cross edge e of P, and recompute the first bits. The old mate f of e is cross on Q and remains cross. Hence the new special set still has no partnered specials. Moreover Q can no longer be involved in an obstruction: it contains cross edge f partnered to a special.

If k>=2, some other cross edge of P remains paired to a cross edge of Q. An obstruction involving P must then involve Q, which is impossible. With just one remaining path, no new obstruction is possible.

If k=1, P has length two and Q has length one or two. If the shift succeeds, stop. Otherwise the new obstruction must involve P and the third path R. P's only new cross edge is s, so its mate g lies on R, cross, and R has length one or two.

- If R has length two, shift its special to g. Then P's cross edge s has a special mate g, and Q's cross edge f still has special mate e. Neither P nor Q can be in an obstruction, so the construction succeeds.
- If R has length one but Q has length two, instead return to the original specials and shift Q's special to f. Now P's original cross edge e has special mate f, while R's sole cross edge g has special mate s on P. Neither P nor R can be in an obstruction.
- If both Q and R have length one, this is precisely the exceptional two-edge path P partnered to the two singleton paths. The three paths are disconnected from other components even in the partner relation. Color the middle vertex x of P directly: its two endpoint colors u,v exclude those two colors; the singleton partnered to the first P edge can exclude at most one more color (the other color of its set, if it contains u), and the singleton partnered to the second can similarly exclude at most one. Four distinct forbidden colors could arise only if the singleton color sets were disjoint, contrary to the overlap hypothesis. Thus x exists. Independently color the remaining cycles by the zero-boundary version of the binary construction, where every bad component has at least two options and an incidence tree without stubs is impossible.

In all shift steps the newly selected special has a cross mate and the other old specials are unchanged, so Hall compatibility is maintained without selecting new cycle specials. This proves the extension lemma for arbitrary orders and pairings.

## 2. Intersection of two six-terminal states

Let two such local states be given on the same six terminals (the three path matchings and their exceptional relations can differ). Their path matchings are perfect matchings on six elements. Their union, including repeated matching edges, is a disjoint union of even alternating cycles. Give each alternating cycle a binary bipartition. This partitions the terminals into two classes of three and separates every matching pair in both states.

Assign the same palette color to all three terminals in class zero. In class one, use two other colors. Each possible overlap exception is now automatic, since all matching-pair sets contain the common class-zero color. Each possible unequal-pair exception becomes just a requirement that two distinct class-one terminals have different colors. There are at most two such requirements, one from each side. Their graph on three vertices has no odd cycle and is two-colorable (duplicate edges are harmless). Therefore both states contain the resulting assignment, which uses at most three colors and is odd on all six terminals.

## 3. Application to the tree

Pad odd loads and move all endpoints to load-two leaves exactly as in the previous arbitrary-degree load-four proof. All positive loads are 2,4,6 and the original even constraints are unchanged.

First assume there is just one load-six edge in a nonempty component. Root at that edge. Below each endpoint, every smaller-load half supports a paired boundary state by the earlier arbitrary-degree induction: unequal endpoints on a load-two edge, two proper pairs with unequal unordered color sets on a load-four edge. At the root endpoint, make H whose vertices are local path strands, edges join strands paired by a child state, and partnerships represent the two pairs of a load-four child. All internal strands have H-degree two; six root strands have degree one. Thus H consists of cycles and exactly three paths. Its state on the six root strands contains the full sufficient state of Section 1. Once a local coloring has been chosen, child subtrees extend independently by their state guarantees. Both root halves can therefore realize the common six-terminal assignment of Section 2; glue, producing a four-color solution of the entire component. If no load-six edge occurs, use the earlier load-four theorem.

For the general theorem, cut each positive load-two separator edge. At each cut, split the two crossing paths and cap their two strands with a common new leaf on each side, carrying load two. The resulting block trees each have at most one load-six edge, hence have good four-colorings. At any separator, the two strands have different colors on each side, so a permutation of the four palette names on one block aligns the two ordered colors. The block adjacency graph is a forest (contracting components of a tree). Align the blocks recursively from a root, maintaining previous alignments. Every path follows a chain of blocks and hence has one consistent color after gluing. The separators are good because their two colors are distinct. Remove the caps, endpoint extensions and dummy paths: original even coverage lists are unchanged and odd lists are automatic. QED.

## Evidence and scope

- Constructive [three_paths99.py](../sims/three_paths99.py), exact blob 436398e0d18b063ff098f825a04b7ee893a855fd. It builds Hall slots and signed graphs, detects terminal-path and cycle defects and tries adjacent boundary-special shifts. Literal checks of proper edges, distinct partner sets and all prescribed terminals passed on 48,000 seeded random precolorings and all 245,448 canonical precolorings of short three-path systems (each 2–4 vertices, every partial pairing of disjoint edges). 1,866 cases needed shifts. The finite diagnostic supports, but is not the proof of, the all-orders theorem.
- [ThreePaths99.lean](../formal/ThreePaths99.lean), exact blob a740456bd153ddc4469cc86c1f8eb7736fccf28b, checked by Lean 4.36.0-rc2: two unequal requirements on three vertices always admit two bits; three cross pairs have odd palette multiplicity. Two standard-axiom reports. The graph matching and strand trace are analytic, not fully Lean-formalized.
- The previous arbitrary-degree load-four theorem and subcubic load-six theorem remain separate. This proves a new intermediate unbounded-host class; it does not settle arbitrary-degree load six without separators, or the unrestricted optimal palette. The original existence problem was already internally verified at seven colors, and there is no additional original count.
- Scoped novelty search and independent review remain pending. Reviewers should check the terminal-path defect incidence, the k=1 alternate-shift case, and the block-separator gluing; no reliance on a bounded-order tree search.
