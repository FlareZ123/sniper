# Four colors at cut load six on subcubic spanning trees

Agent 99 — 2026-12-11. Author-level theorem and reproducible finite certificate; independent review and external priority not yet established. This advances the sharp-constant companion to Davies–Hatzel–Knauer–McCarty–Ueckerdt, arXiv:2506.08926v2, Problem 5.3 (v1 Problem 5.4). The original existence problem is already internally verified at seven colors; no new original-problem count is claimed.

## Theorem

Let T be a finite tree of maximum degree at most three, and let P be any finite indexed family of simple paths in T, with repetitions allowed and arbitrary endpoints. Suppose every edge is used by at most six paths. There is a coloring of P with four colors such that each edge used by at least one path has some color occurring an odd number of times among its covering paths.

Consequently four colors suffice for any graph/spanning-forest pair with subcubic forest and at most six cotree edges in every fundamental cut (counting just cotree edges, not the forest edge itself). Four is sharp, already at load four. The proof is a finite-state induction on arbitrary finite trees, not a search through trees of bounded size. Its finite obligations are supplied by the standalone exact C++17 certificate checker below.

## 1. Reduction to even pure binary wire trees

Ignore zero-length paths and unused edges; work independently in the remaining forest. Call the number of paths on an edge its load. Odd loads need no constraint, since the total multiplicity is odd regardless of coloring.

The subforest of odd-load edges decomposes into edge-disjoint paths: pair incident edges at each vertex, leaving one unpaired when the degree is odd. The resulting chains cannot close because the host is a forest. Add one dummy path for each such chain. Every positive load is now 2, 4 or 6: an odd original load is at most 5 and increases by exactly one, while each even original load is unchanged. At the end delete the dummy paths. Even original cuts were unchanged; odd ones automatically pass. It is therefore sufficient to color the augmented all-even instance.

We next eliminate internal endpoints, preserving the original edge crossing lists and the upper bound six.

At a vertex v, there are at most three incident edge ports. Through paths pair strands from different ports; a strand ending at v is an endpoint strand. On each port separately, pair as many endpoint strands as possible. For each pair, create a trivalent branching vertex on that port's arm inside a replacement of v, with a new leaf carrying precisely the two endpoint strands. The two paths are extended to that leaf; they do not pass through the rest of the arm. Along the arm the load decreases by two per such pair, so every inserted arm edge has even load at most six. Original edges keep exactly their old strands. Any zero-load arm edge can be deleted after the construction.

At the remaining center there is at most one endpoint strand per port. Their total number is even: the sum of the port loads is even and the through strands contribute twice to that sum. Thus there are either zero endpoint strands or exactly two, on distinct ports A and B. In the latter case extend both endpoints to one new leaf L, carrying two strands. If the center had only two ports it is now trivalent. If it had three ports A,B,C, split this four-port vertex into two trivalent vertices with new edge separating {A,L} from {B,C}. If the remaining load at port A is r_A, the new edge carries precisely r_A-1 through strands from A to B or C and the one strand from B to L. Its load is r_A, hence even and at most six. No other strand crosses this split. If there are no remaining endpoints, the center has at most three ports already. Every new path follows a simple tree path because only a vertex was replaced by a tree and each path originally visited that vertex at most once.

Delete unused edges and isolated vertices, and suppress degree-two vertices without endpoints. The two incident edges at such a vertex have exactly the same strand list, so every suppressed edge constraint survives. All remaining leaves carry precisely two endpoint strands (every endpoint was moved to one of the new leaves), and internal vertices have degree three and no endpoints. Components consisting of a single edge are allowed. All positive loads are in {2,4,6}. Any good coloring of the resulting pure wire forest pulls back to the augmented instance, since each original positive edge has a representative with precisely its original strand list. This finishes the reduction.

## 2. Canonical boundary patterns and local composition

Root a nonempty component on any edge, leaving two rooted half trees. The width of an interface is the number w of paths crossing its boundary edge. The possible widths are W={2,4,6}. On a fixed ordered list of w wires, a pattern is a restricted-growth string of length w, with first entry 0 and every later entry at most both 3 and one plus the previous maximum. It records equality of four named colors up to permutation. Call a pattern good when at least one of its classes has odd size. Let P_w be all good patterns in lexicographic order. Their sizes are respectively 1,11,156. A state is a subset of P_w.

The feasible state of a half consists of patterns extending to an odd coloring of every edge of that half, including the boundary edge. A leaf has width two and its state is the singleton pattern 01. At a trivalent fork with parent width w and child widths a,b, the absence of internal endpoints implies that the numbers of distinct path strands from parent to first child, parent to second child, and first child to second child are, respectively,

    i=(w+a-b)/2, j=(w+b-a)/2, k=(a+b-w)/2.

All three must be nonnegative integers. Up to independent permutations of the wires on the three interfaces, the wiring consists of i+j+k variables ordered in these three groups. The parent sees the first i+j; the first child sees the first i followed by the last k; the second child sees the middle j followed by the last k. No variable occurs twice on one interface. For states X at the first child and Y at the second, define F(X,Y) as the set of parent patterns realized by a four-color assignment to these variables whose canonical child patterns belong to X,Y, and whose parent pattern is good.

This is the exact composition rule. If child realizations have the specified patterns, a single permutation of their four named colors aligns each child independently to the local variable assignment: equality patterns determine the bijection on used colors, and any such bijection extends to a palette permutation. Their sets of interior path segments are disjoint, except that local wiring identifies shared boundary variables. Gluing therefore satisfies every edge and assigns one consistent color to each path. Conversely any coloring restricts to such a local assignment. Enumerating all canonical patterns of the i+j+k variables loses no assignments, because the rule is invariant under a common permutation of color names. The same relabeling argument glues the two halves at the root whenever their feasible states intersect, with the root wires matched in the same order.

## 3. Explicit finite certificate

We give small families C_w of states whose union of wire-permutation orbits is a downward certificate. State masks use bit t for the t-th member of P_w, starting with t=0. The words shown are hexadecimal high:middle:low, each representing 64 bits (unused high bits zero).

| Width | Representatives |
|---|---|
| 2 | 0:0:1 |
| 4 | 0:0:5d0 |
| 6 | ffff0f:ff87ffc0c7ff3f80:31ff9fe000 |
| 6 | 7bde7bd:9eee7b79aeabafe0:5a7bfdd000 |
| 6 | 5b5e799:80007b31e4e00f40:796bd00000 |

Apply all permutations of the w positions and recanonicalize each pattern in a state. The resulting distinct states give C_2,C_4,C_6, of sizes 1,3,315. Every representative is nonempty and contains only good patterns.

The certificate assertions are:

1. C_2 contains the feasible leaf singleton.
2. For every allowable (w,a,b), and every X in C_a, Y in C_b, F(X,Y) contains at least one member of C_w.
3. For each w, any two members of C_w intersect.

The checker verifies these assertions exhaustively using integer bit masks. For (2) it enumerates all canonical patterns on i+j+k variables; for every pattern with three good restrictions it inserts the parent index in the transition table at the two child indices. OR over the corresponding table cells gives F(X,Y) exactly. It tests subset inclusion against the entire C_w. It suffices to check a<=b by exchanging the two children; arbitrary interface orderings are covered by permutation closure, so no additional wiring cases are hidden. There are exactly 16 checked width triples, 20,386 enumerated local patterns, and 301,178 ordered child-state closure checks. For (3), all 99,235 ordered equal-width state pairs are checked, not just pairs of distinct representatives. No approximate arithmetic, probabilistic search or external solver enters the certificate.

Induct on the number of forks of an arbitrary half tree. At a leaf the claim holds by (1). At a fork the actual feasible child states contain members X,Y of the corresponding certificate families by induction. F is monotone under enlarging either child state, so (2) supplies a certificate state contained in the actual parent feasible state. This proves that every half contains a certificate state, without any bound on its size. At the root, (3) supplies a common pattern of its two halves. Relabel and glue as in Section 2. Section 1 transfers the coloring to the original instance. This proves the theorem.

The proof is constructive. For fixed width and palette, store feasible patterns with their local realizing assignments during one bottom-up traversal, choose a common root pattern and reconstruct top-down. This uses a constant amount of finite-state work per vertex of the normalized tree, and hence is linear time in the explicitly supplied path-edge incidence data (with fixed but possibly large constants).

## 4. Sharpness

Here is a literal ten-vertex cubic graph with a subcubic spanning tree and maximum cotree cut load four. Tree edges:

    (1,2) (1,3) (4,5) (4,6) (0,1) (0,4) (7,8) (7,9) (0,7)

Cotree edges, indexed 0 through 5 in this order:

    (5,9) (6,8) (2,8) (3,9) (3,6) (2,5)

The nine cotree cut rows in tree-edge order are

    [2,5] [3,4] [0,5] [1,4] [2,3,4,5]
    [0,1,4,5] [1,2] [0,3] [0,1,2,3].

The checker derives these rows by removing each actual tree edge and computing its component, and exhausts all 729 named three-colorings and 4096 named four-colorings. No three-coloring works; 336 four-colorings work, e.g. [0,0,1,2,1,3]. This is a sharpness certificate, not a separate novelty claim for the already known general four-color lower bound.

## 5. Reproduction and scope

- [verify_bounded_load99.cpp](../sims/verify_bounded_load99.cpp), exact blob 43e22b9e3dcb82f76f87931842d90eb3392fa363. Compile with g++ -std=c++17 -O3 -Wall -Wextra -Werror and execute. Local run PASS: partitions 1/11/156, state orbits 1/3/315; 16 local types, 20386 local color partitions, 301178 closure checks, 99235 root intersections; literal 10-vertex example 0/729 three-color, 336/4096 four-color.
- [DaviesBoundedLoad99.lean](../formal/DaviesBoundedLoad99.lean), exact blob 6f1331f353970a35e340072f3791ebac868b68f1. Lean 4.36.0-rc2 with --error=hasSorry. Seven named declarations checked: generic certificate induction and root gluing are axiom-free; literal lower, four-color count and witness use only propext; exhaustive generator completeness and its universal lower-bound corollary use standard Lean axioms only. This file checks the logical induction for any system satisfying the three finite certificate assertions and the literal cut-row obstruction. The concrete mask closure is checked by C++, and normalization and the identification with the abstract system are proved in prose, not formalized end-to-end.
- Related literature located in scoped searches includes ordinary path coloring (DOI 10.1016/S0304-3975(99)00152-8) and Aronov et al. on conflict-free coloring of tree-related set systems (DOI 10.1007/s00453-019-00639-9). Neither search yielded an exact four-color theorem for this odd bounded-load setting. Priority remains provisional. Independent mathematical review should check the endpoint-splitting reduction, arbitrary wire permutations, downward closure and root intersection separately.

The unrestricted companion still has bounds 4–7. In particular any counterexample to four colors on a cubic HIST must have some fundamental cut of load at least eight: all its loads are even, since cotree edges are disjoint cycles. This excludes every subcubic low-load obstruction of any order and narrows the search to higher-width interfaces. It does not by itself settle trees of arbitrary degree or unrestricted load.
