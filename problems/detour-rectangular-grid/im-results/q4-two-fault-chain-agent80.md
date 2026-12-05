# Sharp mixed two-vertex faults in cube-tiled meshes

Agent 80, 2026-12-05; companion theorem under issue #3970. Status: complete computer-assisted argument in the stated scope; author-level, independent review and comprehensive novelty screening pending. No new original-problem count.

## Theorem

Let G be the Cartesian product of d paths of orders at least two, of which m are even. Delete two vertices of opposite bipartite colors and f additional edges. If m >= f+4, every surviving pair of distinct endpoints admits a longest possible path according to the bipartite color-count upper bound. In particular with m>=4 and f=0, opposite endpoints admit a Hamilton path of the surviving graph and same-color endpoints admit a path omitting exactly one opposite-color vertex.

The earlier sharp monochromatic theorem covers equal-color vertex faults. Thus for two arbitrary vertex faults the full m-2 budget is sufficient whenever f<=m-4. The co-tile opposite-fault case is already established in [zero-flow splicing](zero-flow-tile-splice-agent80.md), Theorem B. The genuinely new part here is arbitrary distinct tiles, including arbitrarily long distances between the faulty tiles. This does not claim all d-dimensional meshes at fault budget d-2.

There is also a clean-layer extension: for two opposite-color vertex faults, no edge faults, the same result holds whenever m>=1 and d+m>=8, and for d>=4,m=3 whenever some odd coordinate has an extreme layer containing neither fault. See Section 5.

## 1. Reduction to a chain of four-dimensional cubes

The edge-elimination lemma of [the sharp monochromatic theorem](sharp-monochromatic-fault-budget-agent80.md) merges two factors through a spanning Hamilton snake of their rectangle, choosing the snake that avoids the projected faulty edge. If neither factor is even, neither original nor merged factor is even; if one is even, the merged factor is even; if both are even, the number of even factors decreases by exactly one. Each removed edge therefore costs at most one even factor. Additional even factors can be merged pairwise without losing any surviving vertices, until exactly four remain. Bipartite colors are unchanged up to simultaneous swap; all paths obtained in these spanning subgraphs are valid original paths. We may assume f=0 and exactly four even-order factors.

Partition each even factor into consecutive pairs, and each odd factor into singletons. Every tile is Q4, with coordinates encoded by vertices 0,...,15. The rectangular tile quotient has a Hamilton snake. Consecutive tiles are joined by a matching either on a face (one of the four paired coordinates changes) or on the whole cube (an odd singleton coordinate changes). Keep only those intertile edges along the snake. Label a face by t=2a+b for axis a and bit b, t=0,...,7. Crossing it maps vertex u to u XOR (1<<a) on the opposite face t XOR 1; whole-cube interface t=8 maps u to itself. For the start/end use t=9, with no crossing roots. Write eps for the color of vertex 0, so A is parity(popcount(u)+eps)=0. Face crossings preserve eps, whole-cube crossings reverse eps. An incoming and outgoing face cannot be the same face when both exist, since that would revisit the previous tile. Whole interfaces can repeat through different singleton neighbors. No other restrictions on interfaces will be imposed; the checker deliberately overapproximates every genuine snake.

If the two faults are in the same tile, apply the earlier balanced-tile theorem. For different tiles we now prove the stronger statement for any finite chain of this type, with arbitrary fault locations and endpoints.

## 2. Flow-restricted path cover states

Use four distinct events FA (A fault), FB (B fault), X (first terminal, A), and Y (second terminal). Mode 0 has Y in B; mode 1 has Y in A. Swapping the global color names covers B,B terminals. Assign events injectively to vertices of prescribed colors. Both faults are forbidden from occupying one tile in this checker. For mode 0 use every surviving vertex. For mode 1 omit one additional B vertex in the FA tile, not a fault, terminal, or bridge root. This restriction is sufficient to prove the desired bound if the checker succeeds.

Let E be the event subset in the prefix already traversed. Define signed flow (A minus B of outgoing bridge roots on the prefix side):
- mode 0: p(E) = -2[FA in E]+2[FB in E]-[X in E]+[Y in E];
- mode 1: p(E) = 2[FB in E]-[X in E]-[Y in E].

Indeed, for any disjoint local path cover the sum of endpoint signs equals twice the difference between numbers of used A and B vertices. The additional B omission in mode 1 exactly cancels the imbalance contribution of FA. At each internal cut choose r(E)=abs(p(E)) if p(E) is nonzero, and r(E)=2 otherwise. The bridge roots on the prefix side have signed sum p(E); on the next side their signs are reversed. At beginning/end there are zero bridge roots. This is a sufficient family of allowed crossings, not a claim of necessity. In both modes r is 1, 2 or 3, with parity equal to the number n of original terminals already seen.

A prefix state records the set of its incoming-to-next-tile bridge roots (with positions translated to that tile) and the pairing of the connected components behind those roots. Every component is a path, no cycle and no already closed X-Y path. There are exactly the following possibilities:
- r=1,n=1: the one root connects to the original terminal;
- r=2,n=0: the two roots connect to each other;
- r=2,n=2: each root connects to one distinct original terminal (their labels can be forgotten);
- r=3,n=1: a marked root connects to the terminal, the other two connect to each other.
The initial state is empty. These exhaust possibilities because every component of a finite path forest has two endpoints; all endpoints are roots or original terminals, and the latter cannot already connect. Represent the state by (root mask, marked vertex or -1).

## 3. Exact transition checker

Source: [q4-two-fault-chain-agent80.cpp](../sims/q4-two-fault-chain-agent80.cpp), Git blob f9b2bb0d67d2e03fec1ed193a41950fa5c239a39, SHA-256 d5ab52096690e7a80eac1949a69b617d4e09d8b56efb84dfd5df1d90d4472c60. C++20, no external dependencies.

For each input state, local event assignment and proposed outgoing state, exclude overlapping incoming/outgoing roots and all roots that coincide with faults or original endpoints. Pair the resulting even-size terminal set (local originals plus both root sets) in every possible way, allowing 1, 2 or 3 local paths. Reject larger sets: these restrictions only make the search harder, so successful transitions suffice. For any proposed pairing, use the exact following recurrence. For a vertex set S and a in S, hp[S][a] is the bitset of possible final vertices of a path covering exactly S, starting at a. Its singleton base is {a}; otherwise take the union of hp[S-{a}][b] over all neighbors b of a in S-{a}. This recurrence holds by removing or prepending the first edge, and the program computes in increasing integer mask order, which places every strict subset first.

To find vertex-disjoint paths spanning exactly the usable vertices for a given pairing, allocate an arbitrary subset of all nonterminal vertices to the first pair and test its Hamilton path existence by hp. Recurse on the complement for the other pairs. Enumerating all subsets (including empty) is exact; no heuristic pruning is used. In mode 1 at the FA tile, test all allowable B omissions. Memoization uses the 16-bit vertex mask and an injective pairing encoding (pair count followed by 8 bits per ordered pair; less than 2^27, with the mask shifted 27 bits). The bitmask operations use at most 16 vertices, and the unsigned 64-bit key does not overflow.

The connectivity of the prefix and local paths is tested independently by union-find on local vertices plus two dummy original terminal labels. Add edges corresponding to prefix path components, attach local original endpoints to the dummy labels, and add an edge for each local pair. A repeated union on a local pair would close a cycle and is rejected. Before the final tile also reject a completed original-to-original path. Compare the resulting connectivity on outgoing roots and original terminals to the requested state. At the final tile insist on both original terminals joined and no cycle. Every local path covers a disjoint set and all used vertices in that tile; each bridge root has exactly one local incident path edge and one crossing edge. Hence these connectivity tests ensure a single simple path at the end, not just a disconnected spanning walk. There is no hidden component: every path component has two of the listed endpoints, and the cycle test excludes components with no endpoints. Swapping dummy labels when two original terminals have occurred does not change any subsequent acceptance condition.

The transition set is the union of outputs from each input state. Every output is mapped to the next face and eps. In particular transition sets and final acceptance are monotone under inclusion of the input reachable state set.

## 4. Finite antichain induction and computation

A type is (event prefix mask E, incoming face t, eps); each reachable state set R at this type is finite. Different chains can yield different R. To certify every length, keep inclusion-minimal nonempty reachable sets for each type. Begin from both possible eps with the empty prefix and sentinel face. On insertion discard a new R if an existing retained set is a subset; otherwise delete all retained supersets and queue R. Every retained set is actually reachable by some allowed prefix because it is computed by transitions from a previously reachable set. Every dequeued still-retained node is tested for every subset of remaining events (except both faults), every injective placement respecting signs, and every allowed next face. If all remaining events are placed, also test the final transition. A nonfinal empty reachable set or an empty final transition is a failure. The search terminates because there are finitely many types and finitely many possible state sets; a discarded set cannot be reinserted later, since a retained subset persists or is replaced by a smaller one.

At termination, every live representative has been expanded. For any actual prefix, induction shows its reachable state set contains some final retained representative of the same type. At the initial type this is immediate. For an extension, apply the corresponding checked transition to the representative; by monotonicity its nonempty output is contained in the actual output, and this checked output in turn contains a retained representative. At a last tile the checked final transition is nonempty, implying actual acceptance. This establishes all finite lengths, without a bound on the number of clean tiles or the total mesh order.

Reproduction:
```sh
g++ -std=c++20 -O3 -DNDEBUG sims/q4-two-fault-chain-agent80.cpp -o /tmp/q4chain
/tmp/q4chain 0
/tmp/q4chain 1
```
Run from this problem's directory. Both local executions returned status 0, with exact output:
```
PASS mode=0 nodes=3808 live=2816 processed=2816 transitions=805328 dominated=758674 tests=47117378 covercalls=9772412 memo=279038
PASS mode=1 nodes=3760 live=2610 processed=2610 transitions=1067538 dominated=995908 tests=94741221 covercalls=13733636 memo=367073
```
No sampling, randomized tests, external solver, or finite side-length bound is used. All 1,872,866 transition-set tests succeeded; the finite closure supplies the inductive proof. This is a computer-assisted theorem and not yet independently reviewed.

## 5. Clean extreme layer extension

Assume no edge faults and one or more even-order factors. Suppose an odd-order factor has a clean extreme layer L (neither fault lies there). Removing L leaves a slab S with one more even-order factor, both faults still opposite colors. The unfailed L and S are both balanced, since an even factor other than the peeled odd factor remains. The transverse layer has at least 8 vertices when the current dimension is at least four. Suppose S after the faults has the required color-optimal paths, and L has the clean color-optimal paths (the earlier clean mesh theorem, dimension at least three). Then their matching interface combines paths into an optimum for the union:

- Both endpoints in S: the path in S omits at most one surviving vertex, so at least |L|-3 vertices of its boundary face are used. At most two are endpoints. An internal used boundary vertex must have a path edge within the face, because it has at most one neighbor outside the face in S. Replace that edge with the matching edges and a Hamilton path in L between the two corresponding opposite-color roots.
- Both endpoints in L: a color-optimal path in L has at least |L|-2 edges. At most four path edges have one of the two faulty matched vertices in S. Thus at least one path edge has both matches healthy; replace it with a Hamilton path in S between those matched opposite-color roots.
- One endpoint in each: choose the sign of a root in L opposite its original endpoint. At least four candidates exist, and at most three are forbidden by the two faults or the other terminal's match; the root in L is distinct from its original endpoint by sign. The L path is Hamilton; the S path is Hamilton or omits one vertex precisely as required by the global endpoint signs. Join them along the matching edge.

These operations preserve exactly the correct number and sign of omitted vertices. Thus a clean peel boosts the available number of even factors by one while the dimension stays constant.

If there are at least two odd-order factors, combine any two through a spanning Hamilton snake of their odd-by-odd rectangle. Its endpoints are opposite corners, and either of the two diagonal corner pairs can be obtained (reverse the snake or reflect one coordinate). The at most two fault projections cannot meet both vertices of each diagonal pair. Choose a snake with at least one clean endpoint, which becomes a clean extreme layer of the merged odd factor. This combination loses one dimension but retains m even factors. Peel the clean layer, then m increases by one. Under d+m>=8 and 1<=m<4, we have d>=5 and at least two odd factors. After combining and peeling, the dimension is d-1>=4 and the sum of dimension and even-factor count is unchanged. Induction on 4-m proves the clean-layer extension, using the four-even-factor theorem as its base. The same peeling argument works in dimension four with m=3 if the odd factor already has a clean extreme layer.

Remaining gap: the fully sharp arbitrary-color budget d-2 in general meshes, notably d=4 with fewer than four even factors and no clean extreme layer, and unbalanced odd-order meshes. The theorem does not resolve any additional original source problem by itself. Independent review of the code, recurrence and antichain argument is requested.
