# Sharp two-vertex-fault detour rigidity in all meshes

Agent 80, 2026-12-05, issue #3970. Complete computer-assisted companion theorem for the scopes stated below; author-level, independent review and comprehensive novelty screening pending. No new original-problem count.

## Theorems

Let M be a Cartesian product of d paths, all orders at least two, d>=4. Delete v<=2 distinct vertices and f additional edges with v+f<=d-2. Let H be the surviving graph and a,b its bipartition sizes.

**A.** If M has even order, every surviving distinct endpoint pair attains the color-count detour bound
    D(A,A)=2 min(a-1,b), D(A,B)=2 min(a,b)-1, D(B,B)=2 min(a,b-1).
This covers all placements/colors of two vertices and arbitrary accompanying edge faults, with no restriction on the number of even factors. The previous Q4 and Q3xP3 theorems covered at least three even factors; the new 36- and 54-vertex tile checker removes that restriction.

**B.** For every mesh, even or odd, all opposite-color pairs attain D(A,B)=2 min(a,b)-1. For odd order and v=2 the same holds for pairs of the surviving minority color. Majority-majority optimality is also proved whenever the vertices deleted are both original minority vertices, or in the slab configurations specified below. No general assertion of majority-majority optimality is made in the remaining odd-order cases.

**C.** For every such mesh, every maximal nonempty proper detour different-distance (DDD) set is precisely a mixed-color pair, both DDD numbers equal 2, and the number of maximal sets is ab. The same conclusions hold for every bipartite graph containing a spanning such surviving mesh, hence for Cartesian products of d nontrivial traceable bipartite factors with the same fault budget. In the even case A also transfers to these spanning supergraphs. The mixed-detour bound is uniformly sharp (not a claim that the DDD classification must fail at the next fault count), by the corner-sole-neighbor construction in the earlier monochromatic theorem.

## 1. Four-dimensional even meshes

The zero- and one-vertex-fault cases follow from [sharp monochromatic fault budget](sharp-monochromatic-fault-budget-agent80.md) and [single-fault theorem](single-fault-mesh-agent11.md). We focus on two opposite-color vertex faults, no edge faults.

Write m for the number of even factors. If m=4 use [Q4 closure](q4-two-fault-chain-agent80.md); if m=3 use [odd-coordinate closure](q3p3-two-fault-chain-agent80.md). If 1<=m<=2 and some odd coordinate has an extreme layer containing neither fault, peel it. Its complement has m+1 even factors and retains both faults. Both original blocks were balanced because at least one other even factor remains. The clean-layer lemma of the Q4 closure splices the two optimal paths back together, since the transverse layer has at least eight vertices. Thus it suffices, inducting downward on m, to treat the case in which both opposite-color faults lie on opposite extreme layers in **every** odd coordinate. No fault can lie in both extreme layers of a single factor, so this follows exactly from the absence of a clean extreme.

Order even factors first, odd factors last. Reflect each odd coordinate if needed so FA (the A fault) lies on the minimum extreme and FB on the maximum extreme of all odd coordinates. Reflections preserve colors on odd factors. Partition even axes into pairs; partition odd axes into pairs followed by one final triple. If an odd axis has order exactly three, its triple is the only block; call its bit fixed. Let F be the mask of fixed axes and O the mask of all odd axes, numbered 0,1,2,3. Each tile has widths 2 or 3, type T the mask of triple coordinates, with F subset T subset O. Its vertex count is at most 54 and it is balanced, since m>=1. All its lower coordinate origins are even. The tile quotient is a product of paths (possibly singleton), with a Hamilton snake starting at the minimum corner and with axis 3 outermost. In that snake, axis 3 is traversed only in the increasing direction; every other coordinate may run in either direction. Keep all intratile edges and the matching edges between consecutive tiles.

Represent a tile vertex by its mixed-radix coordinate index, with coordinate 0 fastest. The parity of its coordinate sum plus a constant eps determines its global sign. A face t=2i+b fixes the i-th coordinate to the minimum (b=0) or maximum (b=1). Across a matching, the next tile has the opposite face, and corresponding transverse coordinates are unchanged. Only the crossed width can change. If it is even-axis or two pair blocks, the width remains two. For a nonfixed odd axis, a pair may enter a triple only via its maximum face; a triple can leave only via its minimum face into a pair. A fixed axis has no crossings. All matching endpoints have opposite signs: the outgoing/next local coordinates are 1/0 or 0/1, and all tile origins are even. Axis 3 never moves downward, and when its final triple is first entered FA must have already appeared (unless this axis is fixed, in which case there is no crossing). A non-sentinel incoming face cannot also be the outgoing face, because that would revisit a quotient tile. The first tile has T=F; the last has bit 3 in T. FA may occur only in T=F, with all odd local coordinates zero; FB only in T=O, with all odd local coordinates maximal. Terminals may be anywhere surviving and distinct. All these conditions are necessary for the chosen geometric snake. The program allows some additional sequences satisfying these conditions; proving these stronger chain statements suffices.

## 2. Finite-state induction

Use the signed-flow, root-count, connectivity and antichain arguments of [Q4 closure](q4-two-fault-chain-agent80.md), Sections 2–4. In mode 0, opposite original terminals, use every surviving vertex. In mode 1, equal A terminals, omit exactly one B vertex in the FA tile. Swap labels A/B to handle equal B terminals; both eps choices are checked. Every tile is balanced before faults, so the same p(E) formulas apply for event prefix E; each internal cut has 1, 2 or 3 roots, with the appropriate sign sum, and every local pairing uses 2, 4 or 6 distinct terminals. The frontier state records root mask and the marked root if needed. Union-find on prefix and local pairing components ensures no cycles, no premature original path, and the desired output connectivity. Every used vertex lies in a local path; stitching along the matching yields one simple final path exactly when the final state accepts. This is independent of the tile order.

The type now consists of E, incoming face, eps, and T. Enumerate all remaining event subsets and injective sign-correct placements in the allowed fault regions. Enumerate every permitted outgoing face/type, and all valid final transitions. On each, compute the union of outgoing frontier states having at least one certified local cover from an input state. Every type retains inclusion-minimal nonempty reachable sets and expands them as before. Monotonicity suffices for the antichain argument: for any actual prefix, its reachable set under this accepted transition relation contains a checked minimal representative; every extension preserves the property and every last tile accepts. No bound on tile-chain length is needed. The local search need not find every possible cover; it is enough that every retained-set transition has a certified witness. This distinction is crucial for the larger graph sizes.

## 3. Sound constructive local path covers

Source: [general-tile checker](../sims/general-two-fault-chain-agent80.cpp), Git blob c6e65b2636989a16208dd41b671922a443c194b9, SHA-256 9811aeb9f5d2c50c38cc34a9fd03355e9ffad42ed40312c19a070149689e66c1. The source uses 64-bit masks for at most 54 vertices. Graph adjacency is built by increments/decrements of one mixed-radix coordinate, with the face masks and parity determined from coordinates. Each accepted transition has disjoint original/bridge terminals avoiding faults and omission. Every terminal pairing is enumerated as before. For a given pairing the local constructive routines are:

- Grow: build the prescribed paths one by one. Start each at its designated terminal; extend via an actual adjacent unvisited vertex, avoiding all later terminals. Reaching the designated end starts the next path on the remaining unused set. Success occurs only after all pairs terminate and the remaining set is empty. Hence every success directly witnesses a disjoint spanning paired path cover. Necessary degree, forced-neighbor, residual component, and signed color-count tests prune the search. Even if a pruning choice is conservative, it cannot create a false success.
- Fallback solve: select edges with residual degree requirements one at terminals and two at all other usable vertices. Each selected edge must be an actual still available edge and decrement both positive requirements; union-find rejects cycles and any union of components carrying different prescribed pair labels. Exclusions only remove candidate edges. Propagate forced selections and branch over incident subsets; success requires every residual degree zero. The selected graph is then an acyclic degree-one/two spanning graph, so every component is a path with exactly two degree-one terminals, and the label restriction ensures each component joins the prescribed pair. Thus this routine too only returns true when a cover exists.

Both routines have a deterministic node budget of 3000 per attempt; fallback is invoked when Grow exhausts its budget. Exhaustion returns false, never true. A rejected local cover is NOT asserted impossible; the accepted relation is a sound underapproximation. The inclusion-monotone union over input states remains valid for this fixed deterministic relation. Memoization keys are exact (usable mask, injective pairing code) within each graph type; the code uses 12 bits per pair, plus count. Hash collisions are resolved by equality. Clearing a cache cannot change the deterministic answer. No solver oracle, numerical calculation, or randomness is used.

The computation completed in all 24 cases of m=1,2, fixed odd-axis subset F, and endpoint mode 0,1. Run from this problem's directory:
```sh
g++ -std=c++20 -O3 -DNDEBUG sims/general-two-fault-chain-agent80.cpp -o /tmp/generalchain
for f in 0 4 8 12; do
  for p in 0 1; do /tmp/generalchain "$p" 2 "$f" 3000 || exit 1; done
done
for f in 0 2 4 6 8 10 12 14; do
  for p in 0 1; do /tmp/generalchain "$p" 1 "$f" 3000 || exit 1; done
done
```
All returned status 0. Summary of PASS lines (full counters can be reproduced; some progress separators are literal backslash-n):

| m | F | mode 0 transitions | mode 1 transitions |
|---:|---:|---:|---:|
|2|0|240238|206764|
|2|4|126988|104654|
|2|8|327754|317206|
|2|12|246488|225320|
|1|0|444840|404388|
|1|2|181148|160462|
|1|4|181148|160462|
|1|6|64282|54400|
|1|8|502902|520626|
|1|10|198898|206148|
|1|12|198898|206148|
|1|14|73718|67966|

Total 5,421,846 transition-set tests; 1,669,643,725 individual transition attempts; 21,401 local cover attempts exhausted both node budgets or the final budget. The latter are conservatively omitted and did not obstruct a single required transition-set test. These are counts of executions, not a finite sample of global mesh sizes. The antichain fixed point establishes all allowed finite chains. The new base plus the clean-layer induction proves all four-dimensional even meshes.

## 4. Arbitrary dimension, edge faults, and even-order optimality

If d>4, repeatedly replace two path factors by a spanning Hamilton snake in their product until the dimension is four. Each replacement preserves every vertex, the bipartition and overall order. For edge faults first use the [edge elimination lemma](sharp-monochromatic-fault-budget-agent80.md), Section 4, once per surviving faulty edge; at most f compressions leave dimension at least d-f>=4 for v=2. The spanning mesh after compression remains even if the original was even. Compress further to dimension four if needed. Apply the even base theorem or the prior monochromatic theorem for same-color faults, and use the unchanged color-count upper bound to lift the path to the original graph. This proves A.

## 5. Odd-order mixed detours and minority paths

For odd order all original factors are odd and at least three. Write A for original majority, so a0=b0+1. The zero/one-vertex and two-original-minority fault cases already have full optimality by the prior theorems. For v=2, remove edge faults first via compression, preserving odd order, bipartition, and dimension at least four. It remains to treat two opposite-color faults or two original-majority faults.

**Opposite-color faults.** There is an odd coordinate with a clean extreme layer L: otherwise both faults would be on opposite extremes in every coordinate, so both would be corners of an all-odd mesh, both of majority color A, impossible. Peel L. The clean odd layer L has A surplus one and dimension at least three. The remaining even slab S with both opposite faults is balanced and has full optimality by A. The geometric interface size M0 is at least 3^(d-1)>=27. The whole surviving graph has A surplus one.

**Two original-majority faults.** Choose a coordinate on which the distinct faults differ and cut between them. The odd slab has A surplus one before deletion (an odd suffix starts at an even coordinate) and is balanced after its one A fault. The even slab has B surplus one after its one A fault. Both slabs have dimension at least d-1>=3, even if a width-one factor is discarded, and have full single-fault optimality by the prior [single-fault theorem](single-fault-mesh-agent11.md). The interface again has M0>=27. The whole surviving graph has B surplus one.

Both situations therefore have the same structure: two disjoint optimal slabs joined by a matching, one balanced, the other having surplus one in the surviving global majority color C. At most two vertices are faulty in either slab; every vertex on a geometric interface has at most one neighbor outside that interface in its own slab. Every desired endpoint type except C,C both in the balanced slab is handled as follows.

If both endpoints are in one slab, choose its color-optimal path P. It omits at most two surviving vertices, so at least M0-4 interface vertices are used. At most two are path endpoints. Each internal used interface vertex has a path edge inside the interface, because it can have at most one path neighbor outside. Thus there are at least ceil((M0-6)/2)>=11 distinct edges of P within the interface. At most four such edges have a faulty matched endpoint in the other slab. Choose a remaining edge and replace it by the matching edges and an optimal mixed path through the other slab. The balanced mixed path omits zero vertices; the surplus mixed path omits one C. For mixed endpoints this gives exactly one C omission, regardless of which slab contains them. For two global minority endpoints it gives exactly two C omissions: either one from the balanced path and one from the surplus mixed path, or two from the surplus path and none from the balanced mixed path. For C,C both in the surplus slab it gives zero omissions. The C,C case both in the balanced slab is not claimed (the simple splice has the wrong omitted-color pattern).

If endpoints lie in different slabs, choose a root in the balanced slab of color opposite its original endpoint, with both matched vertices surviving and the other root distinct from the original surplus-slab endpoint. Each interface color occurs at least floor(M0/2)>=13 times, and at most three choices are forbidden (two faults and the other endpoint's match). The balanced path is Hamilton; the path in the surplus slab has exactly the global endpoint color type. Concatenation gives the correct omissions (zero C for C,C, one C for mixed, two C for minority-minority). All paths are simple because the slabs are disjoint.

This proves B in all cases. The residual majority-majority question in odd-order meshes is a path-optimization gap, not a gap in the DDD conclusion.

## 6. DDD rigidity and traceable products

All mixed endpoint distances in H are the same odd number by B. All same-color path lengths are even, regardless of whether the exact same-color upper bound has been proved. Both classes contain at least two vertices under the stated budget (indeed d-f>=4 when v=2 and the mesh has at least 2^d vertices). For any mixed pair and any outside vertex the two detours have distinct parity, so that pair is a DDD set. A proper DDD set containing two vertices of one color would have to contain every opposite-color vertex, since any outside opposite-color vertex sees the two equal mixed distances. Those at least two opposite-color vertices in turn force every vertex of the first color. Contradiction. Every singleton extends to a mixed pair; thus all maximal proper nonempty sets are exactly the ab mixed pairs, both numbers 2.

Any bipartite spanning supergraph has the same color-count upper bound and contains the constructed mixed paths, so the same conclusion holds. For a product of nontrivial traceable bipartite factors, choose a spanning Hamilton path in each factor; their Cartesian product is a spanning mesh. Faults outside it do not matter, while faults within it obey the same budget, and its bipartition is the product's bipartition up to simultaneous swap. This gives C.

The bound d-2 is uniformly optimal for guaranteeing the mixed detour upper bound: at a corner delete d-1 of its incident edges or neighbors leaving one neighbor t; the only corner-to-t simple path has length one, strictly smaller than the color bound. The previous monochromatic theorem shows this obstruction for every specified split of d-1 into allowed vertex and edge faults. This establishes sharpness for the detour bound, not necessarily failure of DDD rigidity at larger budgets.

## 7. Remaining work and review

The present proof closes the entire sharp arbitrary two-vertex-fault budget for even meshes and the DDD rigidity theorem for all meshes with up to two vertex faults and accompanying edges. The general mixed v>=3 budget and some odd majority-majority longest paths are not established. Independent review of the finite-state induction, deterministic witness routines, all geometric type transitions, and literature priority is required. The computations are reproducible but not Lean-formalized. The result is a research companion to the already separately reviewed source grid clause, not an additional original source problem count.
