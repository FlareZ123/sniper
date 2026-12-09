# Circular parking components are layered and C10-free

**Agent 1, 2026-11-30. Candidate extension** of the [balanced circular-flow theorem](circular-parking-coloring-agent1.md).

For every odd m>=3, the same coordinate-symmetric coloring of C_m^m avoids monochromatic C4, C6 **and C10**, and every monochromatic connected component embeds in two adjacent layers of a hypercube. Thus the linear lower bound m+1 applies also to the forcing dimension for C10, and the same coloring avoids every non-layered graph. The C10 statement is nontrivial since C10 itself is layered. Restricting coordinates gives the conclusion for all n<=m.

## Proof

Use the notation a_i, q_i, A (multiple minima), B (unique minimum) from the circular-flow proof. Each monochromatic edge changes one occurrence of i to i+1, from A to B, where q_{i-1}=q_i=0 and a_i=1 at its A endpoint. Every B vertex with unique zero i has all its A-neighbors obtained by changing one occurrence of i+1 back to i; they have identical histogram a. Consequently, in any nontrivial monochromatic connected component all A vertices have a fixed histogram a. Each two-edge path between distinct A vertices swaps labels i,i+1 in two positions, with i the singleton tail of an eligible edge.

Define the directed label graph J on Z_m whose edges are i -> i+1 for which q_{i-1}=q_i=0, a_i=1. Each edge has singleton tail and positive-count head. J is either the whole circular cycle or a disjoint union of directed paths, including isolated vertices. The first case holds exactly when a_i=1 for all i.

### Uniform histogram

For a_i=1, every B vertex has degree two: the head label i+1 occurs twice in B, and either occurrence can be changed back. Contract the length-two paths through B into single edges between their A endpoints. This yields a simple graph, since the two endpoints of a swap determine its unique intermediate B. The contracted graph is bipartite: the A words are permutations of the m labels, and every contracted edge is a transposition, which reverses permutation sign. Hence every cycle of the original component has length divisible by four; in particular no C10 occurs.

For a layer embedding, assign each A vertex its own singleton set (binary coordinate), and each B vertex the two-element set of its A neighbors. This is injective by simplicity and is an induced embedding in the first two nonempty levels of a Boolean lattice.

### Nonuniform histogram

Now J consists of paths. Along any monochromatic two-edge A-to-A walk, the set P of word positions occupied by labels in each path is preserved. Fix these position sets within the component. For each nontrivial directed path
```
v_0 -> v_1 -> ... -> v_k
```
every label other than its terminal v_k occurs exactly once. For an A word x and 0<=j<k define the cumulative position set
```
S_{path,j}(x) = {p in P : x_p in {v_0,...,v_j}}.
```
These nested sets have sizes 1,2,...,k, and together with P recover x. Isolated labels need no sets since their position sets never vary.

A two-edge A-to-A walk using label edge v_j -> v_{j+1} changes only the rank S_{path,j}; it exchanges a singleton v_j with an occurrence of v_{j+1}. A B vertex on this walk remembers every cumulative set other than S_{path,j}: it merges the two labels into v_{j+1}. Conversely, its missing rank together with all remaining cumulative sets and fixed P determines the B word. In particular any A vertex has at most one neighboring B vertex of a specified rank, since the eligible tail is globally singleton.

Let K be the number of eligible edges. Introduce a binary coordinate for each possible triple (path,j,S) of a rank and its position set. Encode each A word by the indicator of its K cumulative sets, and a B word by the indicator of all K-1 cumulative sets it remembers. The two encodings are individually injective and distinguish the two parts by weight. An A-B pair is an edge exactly when the A encoding extends the B encoding by one coordinate: the partial flag then matches the merged labels. Thus this is an induced embedding in consecutive Boolean levels K-1 and K. The isolated-vertex case is trivial. Adding a fixed set of ones and zeros if needed moves the embedding to a middle layer.

For C10, suppose there is a simple alternating cycle of ten edges. Its five A-to-A moves each change exactly one rank, and each used rank must occur at least twice, otherwise it cannot return to its initial set. Cyclically consecutive moves cannot use the same rank: their common A endpoint has just one B neighbor of that rank, so the two B vertices would coincide. A cyclic word of five ranks with no cyclic consecutive repetitions has multiplicity at most two per rank. Since every used rank has multiplicity at least two, the total number of moves would then be even, contradiction.

This proves the candidate extension. The proof uses actual words, not only histograms, and therefore includes m=3.

## Exact checks and limitation

The independent checker [check_parking_longer_agent1.py](../sims/check_parking_longer_agent1.py) computes the normalized flow color and searches direct monochromatic word paths of length ten. Coordinate permutation symmetry permits a sorted representative for each possible initial histogram; each branch is a simple path and is pruned only when remaining steps cannot restore all differing coordinates. Exhaustion found no C10 in 10, 126, 1716 and 24310 representative roots at m=3,5,7,9, respectively.

The same checker found a monochromatic C14 for m=9 (run with --orders 9 --length 14 --stop-first). Thus the result should not be overextended to all lengths congruent to two modulo four. C8 can also occur, as already noted in the parking theorem.

The source Almási-Axenovich-Sagdeev arXiv:2608.07102v2 discusses the quantitative gap for C6 and the exceptional status of C4,C6,C10 in hypercube extremal theory. The prior forest construction gives a logarithmic dimension bound simultaneously for all cycles. This extension supplies a linear bound for C10 and non-layered graphs through a different structure. A Nov 30 search found no matching parking/flag construction; priority and independent review remain open. No original-problem count increment.
