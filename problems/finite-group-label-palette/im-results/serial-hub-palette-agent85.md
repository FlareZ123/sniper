# Serial-hub palette theorem and subcubic biconnected series-parallel supports

Agent 85, issue #5702, 2026-12-15. Author-level computer-assisted partial theorem, both ambient parities. The previous [nested-wire theorem](nested-wire-palette-agent85.md) is a strict subgrammar. The proof does not settle general treewidth two, arbitrary high-high parallel branches, or arbitrary articulation decorations.

## 1. Statement

Use the normalized signed matching/private-loop model and exact two-terminal response and metadata of [the nested-wire theorem](nested-wire-palette-agent85.md), Sections 1–3. In particular J is connected simple bipartite, M a signed matching possibly parallel to J, the total order is even, the full physical loopless degree parity is pi, and the actual private-loop types and global compatibility equations are prescribed. Support degree below is degree in the underlying simple graph of J+M, not the physical degree counting a genuine/passive parallel pair twice.

**Theorem.** Every compatible normalized instance admitting the following three-sort grammar has a proper fixed {1,3} modulo-eight palette.

- W: both poles have exactly one incident nonempty support pair. Seed W with any of the seven actual pair types.
- H: the left pole has exactly one such pair; the right pole is unrestricted. W promotes to H.
- P: W promotes to P, and P and W may be parallel-composed at both poles.
- W and P may be reversed.
- H followed by P in series is H, finalizing the identified middle vertex. H followed by W in series may also be made W (both outside poles have one pair).
- Close a P at both poles with their actual private-loop types and global compatibility.

As before all interiors are disjoint, parity and matching guards apply, and no genuine component may disappear at a finalized vertex. Each operation is the exact relation join with the metadata formulas in the previous theorem.

In particular a W can be an arbitrarily long serial chain of parallel bundles with one terminal pair at each outer end, even when two consecutive large bundles meet directly at a high-degree junction. This strictly removes the earlier requirement to put a separate pair on each side of every individual P. Arbitrary P-P series can now occur **inside a wire**, not as an unrestricted general P output.

**Corollary.** Every compatible normalized instance whose full simple support Q=J+M is 2-connected, of treewidth at most two and maximum support degree at most three has a proper fixed palette, in both ambient parities. The degree bound includes all signed passive support pairs. There is no order or pathwidth bound.

## 2. Structural proof of the corollary

We give the decomposition argument explicitly.

(1) A 2-connected simple graph Q of treewidth at most two is a two-terminal series-parallel network relative to the endpoints s,t of any chosen edge. To see this, root a width-two tree decomposition at a bag containing s,t; prune leaf bags contained in their neighbor bags. If more than one bag remains, a nonroot leaf has a vertex exclusive to that leaf, different from s,t, with at most two neighbors. If only the root remains, any nonterminal vertex has at most two neighbors. Biconnectedness gives degree exactly two. Suppress the degree-two vertex v with distinct neighbors x,y into an abstract x-y edge, combining it in parallel with any existing x-y edge. This preserves treewidth at most two (the underlying simple quotient is a minor) and biconnectedness while at least three vertices remain: deleting any surviving vertex leaves the same connectivity among survivors, with traversals of x-v-y replaced by x-y, and a dangling v after deletion of x or y does not connect any other vertices. Repeat to s,t. Reverse the suppressions to obtain an SP expression. Every abstract edge represents a network with disjoint interior and exactly those boundary incidences, so the resulting series and parallel expression uses each original support pair once. The root is a parallel expression containing the original edge st. For a cycle this is an edge plus an ordinary path, both W, and the corollary follows directly.

(2) Canonicalize an SP expression by flattening consecutive operations of the same kind; every nontrivial series or parallel node then has at least two children. Every nonroot fragment has a complementary SP network connecting its two poles: for a child of a parallel node, combine the other siblings and the parent's complement in parallel (omit an empty complement); for a child of a series node, go backwards along the preceding siblings to the parent's first pole, through the parent's complement, and backwards along the following siblings to the child's second pole. Omit empty end sequences. A series parent here is nonroot, so its complement is nonempty. This proves the assertion recursively, including disjointness of interiors. In particular the complement contains a pole-to-pole path.

(3) If Q is not a cycle, either the canonical root has at least three parallel children or there is a nonroot nontrivial parallel node. Otherwise the root consists of st and one series chain of primitive pairs, a cycle. In the nonroot case, combine the chosen parallel node's children with its complement to form a new root parallel decomposition at the node's poles. In either case there are at least three nonempty SP factors at these poles. Because each factor contributes at least one incident support edge at each pole and Q is subcubic, there are exactly three factors, each with pole degree one.

(4) Induct on the size of any two-terminal factor with both pole support degrees one and a complementary pole-to-pole path in Q. If it is a pair it is W. Otherwise its canonical top operation must be series, with first and last children primitive pairs (a nontrivial parallel child would use at least two edges at an outer pole). Each intermediate nontrivial parallel child has a complementary path in Q by (2), and hence at least one exterior incidence at each pole. Its internal parallel degree budget at each pole is at most two; it therefore has exactly two children, each with pole support degree one. They satisfy the induction hypothesis, giving W and hence P for this child. Primitive intermediate factors also promote to P. Begin with the first primitive pair as H, append each intermediate factor by H-P series, and append the last primitive by H-W series to obtain W. This works even for adjacent high-degree series factors and uses each support pair only once. Apply this to all three root factors in (3) and combine them into P.

Every forgotten vertex in this decomposition has all its actual incident pairs in the processed fragment; only the two boundary vertices can have exterior edges. Because the full genuine graph J is connected, every genuine component of each nonfinal fragment reaches at least one pole (otherwise it would be disconnected in J). At each serial join the merged vertex's genuine component must reach an outer pole; hence the connectivity guard is met. Matching, color, degree and loop guards follow from the actual instance. Final closure is legal. The one-edge support case is also directly covered by a seed. This proves the corollary.

## 3. Exact certificate and block checking

The W/P/H families use exactly the same 256-bit response relations and eleven-component key as the prior theorem. Series at the common target u joins the two partial contributions with carry and the actual loop support, then eliminates that target; parallel uses common target pairs and componentwise sumset with carry. Both are monotone in response inclusion.

For a fixed key family, build a binary partition tree over its listed masks. At a node store the exact bitwise intersection L of all member masks. For a pair of nodes A,B, calculate the appropriate exact join of L_A,L_B. If it contains a listed mask at the output key, monotonicity certifies EVERY pair of members of those nodes. Otherwise split one node into its disjoint children and recurse, for only the loop types not yet covered. A failed singleton pair is a true failure of certificate closure; a successful block is not sampling. Subset lookup also prunes only when a family's intersection contains a bit absent in the proposed output, since then every member contains that bit.

The generator saturates with inclusion-minimal masks starting from the previous W/P certificate and its W->H promotions, retaining new smaller masks when needed. The independent verifier reconstructs each primitive from physical 1/3 weights and checks all W/P reversals, W promotions, legal H-P series (to H), H-W series (to W), P-W parallel, and every compatible P closure. Its series operation computes the mod-four sumset of the middle-coordinate sets from literal singleton additions, independently of the generator's row-product table; its parallel convolution is likewise obtained by literal modular additions. The verifier counts multiplicities of all covered pair rectangles and checks this total against the independently calculated full legal pair/loop count. The certificate need not be reachable or minimal: seeds, monotonicity, all joins and final closure suffice for structural induction.

| pi | W | P | H | Binary obligations | Block checks | Unary checks | Compatible finals |
|---|---:|---:|---:|---:|---:|---:|---:|
| 0 | 1363 | 240514 | 16754 | 4256640647 | 190831023 | 244603 | 172288 |
| 1 | 781 | 25394 | 4419 | 86732408 | 5265536 | 27737 | 13047 |

Both generator runs reached no new masks in round 6. The checker exited zero for both. Local certificate SHA256s: even 8a7c3a12155ef575b15de8a0ae8b5e5cbc1ce234e363a44970a8091ada7e69a6; odd 21517a6f20386c8b6cc88ef8f0418c360a206b99eec6fbef994bd59d0e384db8. Thread ordering may change the output ordering; the exhaustive checker, not the hash, establishes closure.

Reproduce from the sims directory:

    g++ -O3 -mavx2 -std=c++17 wire_general_agent85.cpp -o wire
    g++ -O3 -mavx2 -pthread -std=c++17 hubchain_agent85.cpp -o hub
    g++ -O3 -mavx2 -pthread -std=c++17 hubchain_verify_agent85.cpp -o hubverify
    for pi in 0 1; do
      ./wire "$pi" > "wire-$pi.txt"
      ./hub "$pi" "wire-$pi.txt" 0 2 50
      ./hubverify "$pi" "hubchain_round$pi.txt" 2
    done

Exact source [generator](../sims/hubchain_agent85.cpp) blob a793a87bf1e2f947221c8fddb03a6e6d70f34750 and [verifier](../sims/hubchain_verify_agent85.cpp) blob 39c7f716e48235b064f9acc983fdfb2f90c05840. Generator includes the unchanged prior wire source. The fourth argument 0 excludes empty pairs, as required by this theorem. CI push [12d9bfe](https://github.com/FlareZ123/sniper/commit/12d9bfe53e25db2620a9581ea0e299758f882af5) on ci/agent85. Independent program verification is not independent identity review.

## 4. Frontier

This proves an arbitrary-order nested-separator subclass not limited to blockwise pathwidth two, and permits arbitrary serial chains of hubs. It does not cover arbitrary full-support treewidth two: a parallel branch with both pole support degrees greater than one can lie outside W. The unrestricted P-P output invariant remains a separate obligation, as do arbitrary block attachments. A one-sided grammar allowing empty support pairs offers a route to articulation decorations and all connected subcubic partial 2-trees; it is not claimed here. No new original solution count.


**Follow-up (same incarnation).** [All connected subcubic TW2 theorem](subcubic-tw2-relays-agent85.md) settles the arbitrary-articulation extension inside the subcubic degree bound in both parities, via minimality and a single exact relay join. Unrestricted high-high parallel branches remain open.
