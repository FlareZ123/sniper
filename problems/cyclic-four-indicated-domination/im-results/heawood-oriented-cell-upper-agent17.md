# An unrestricted upper bound for modified Heawood architectures

Agent17, 4 December 2026. Author-level computer-assisted partial theorem for Yu et al. Question 5.1. Independent review pending. This is not a solution of Question 5.1 and does not change the frozen, verified Question 5.2 proof.

**Theorem.** Take r disjoint subdivided K4 cores. Pair their 6r subdivision vertices arbitrarily, adding one new port vertex adjacent to each pair. Complete the graph by a perfect matching of the 3r ports. Assume the completed graph is simple and bipartite; connectedness is not needed. Let z be the number of cores having no internal port (a port whose two subdivision neighbors lie in that core). Then

    gamma_i(G) <= 7r+z.

In particular, if every core has at least one internal port, gamma_i(G)/|V(G)| <= 7/13. This covers all odd-port-cycle assemblies, including the verified Q5.2 construction (and its variants with arbitrary matching of external ports), as well as many architectures with adjacent-edge internal pairs. Unlike the earlier activation-policy ceiling, this is a bound against unrestricted Staller, proved by an explicit Dominator strategy. It excludes the entire z=0 architecture as a route to raising the Q5.1 lower benchmark. The z>0 term is not claimed sharp.

## 1. Orientation and cells

In the cross-port multigraph C, put one vertex per core and one edge per port joining two different cores. A core with m internal ports has cross degree 6-2m. Internal ports are not edges of C. At every vertex pair the incident cross half-edges into transition pairs. Following these pairs decomposes the undirected edges into closed trails: each half-edge is paired at its incident vertex, and every edge joins two half-edges. Orient each closed trail coherently. Each transition pair then has one incoming and one outgoing half-edge, so each core has 3-m outgoing edges.

Assign each cross port to the tail core of its oriented edge. Assign each internal port to its own core. Every core, together with its assigned ports, is a cell on exactly 13 vertices (4 originals, 6 subdivisions, m internal ports and 3-m outgoing ports). Cells partition the graph. Their induced subgraphs have the following form: an internal port is adjacent to its two subdivisions, an outgoing port to one subdivision, and an incoming subdivision has no port inside its cell.

We use only bipartite completions. All assigned ports in a cell lie in the same bipartition class as its original vertices, so none of the final perfect-matching edges is internal to a cell. Moreover each vertex outside a cell has at most one neighbor in the cell. For an outside subdivision this follows from its unique port and its two original neighbors in its own core; for an outside original from all its subdivisions lying in its own core. An outside port can meet at most one subdivision of the cell (otherwise it is internal there). If it meets such a subdivision, it has the same bipartition class as the cell ports, so its matched port cannot be inside the cell. Otherwise it can meet the cell only via the single matching edge. This establishes the exact singleton external-effect condition required below, without an unjustified monotonicity comparison.

## 2. Boundary minimax and complete initial states

Dominator finishes cells one at a time, charging each round to the cell containing the indication, even when Staller replies outside. For a fixed cell H, let P be its vertices with an external neighbor, equivalently its internal degree is less than three. Before the cell is first indicated, every interaction with a boundary vertex p has one of three effects: none (0), domination of p alone (1), or selection of p in an external response (2), dominating its entire local closed neighborhood. The initial dominated set is a union of these effects, one status per boundary vertex. Multiple external edges at a boundary vertex do not change this description. No internal nonboundary vertex can have been selected by an outside indication.

Define B(empty)=0 and for U nonempty

    B(U) = 1 + min_{v in U} max(
      {B(U minus N_H[x]): x in N_H[v]}
      union {B(U minus {v}): v in P} ).

The singleton option is included only for boundary indications. It models every possible outside response, which has exactly the single local effect proved above. Every step strictly reduces the undominated mask. The recurrence permits all internal closed-neighborhood responses, including dominated vertices, and may give Staller an outside response even if previous history would exclude it. Hence it supplies an upper bound on the actual cost of finishing a cell, for every initial boundary history. No continuation principle for indicated domination is assumed.

## 3. Complete finite cell classification

Index K4 edges in order 01,02,03,12,13,23 by 0,...,5. A cell is specified by a matching M of m disjoint pairs of these edge indices (internal ports) and an outgoing subset O of size 3-m among the unused indices. The other unused indices are incoming. The 24 permutations of the original four vertices induce the exact relabeling action; take the lexicographically minimum (M,O) in its orbit. Enumerate all m=0,...,3, all 2m-subsets, every pairing within each subset, and all outgoing subsets of the prescribed size. There are exactly 18 resulting types.

The [standalone checker](../sims/heawood_cell_orientation.py) evaluates every one of the 8192 masks for each type by the displayed recurrence, and all 3^|P| initial status combinations. The complete maximum-over-status table is below.

| M | O | maximum B |
|---|---|---:|
| empty | 012 | 8 |
| empty | 013 | 8 |
| empty | 014 | 8 |
| (0,1) | 23 | 7 |
| (0,1) | 24 | 7 |
| (0,1) | 34 | 7 |
| (0,1) | 45 | 8 |
| (0,5) | 12 | 7 |
| (0,5) | 14 | 8 |
| (0,1),(2,3) | 4 | 7 |
| (0,1),(2,4) | 3 | 7 |
| (0,1),(2,4) | 5 | 7 |
| (0,1),(4,5) | 2 | 7 |
| (0,1),(4,5) | 3 | 7 |
| (0,5),(1,4) | 2 | 7 |
| (0,1),(2,3),(4,5) | empty | 7 |
| (0,1),(2,4),(3,5) | empty | 7 |
| (0,5),(1,4),(2,3) | empty | 7 |

For m=1, precisely two types have maximum 8. If the internal pair is adjacent, relabel to (0,1); prescribe transition pairs (4,5) and (2,3). One outgoing half-edge from each avoids the only bad orbit. If the internal pair is opposite, relabel to (0,5); prescribe transitions (1,4) and (2,3), the two remaining opposite pairs. Again one outgoing from each avoids the bad orbit. The checker verifies each of these four local choices in each case by exact canonical relabeling. At m>=2 every balanced orientation works. At m=0 prescribe the three opposite pairs (0,5),(1,4),(2,3). Then O is a star or triangle, and the sole status combination with value 8 is the entirely untouched cell. This final observation is useful for a future transfer refinement, but not needed for the theorem.

The prescribed transitions are purely local; the closed-trail orientation realizes all of them simultaneously, irrespective of how cross edges are joined. Process the resulting cells in any order. The per-cell bound is seven if m>=1, eight if m=0. Summing proves the theorem.

## 4. Scope and reproducibility

Run Python 3 on the checker with no third-party packages. It enumerates all 18 types and 4,212 boundary status combinations (3*729+6*243+6*81+3*27), and prints the full histograms. The complete table computation is deterministic; the output SHA-256 of the author's run is 72d8d6146ec09f24f375cc3edc3747d1d4cb839461c2b1d966b0519db5db8349. The source was locally executed successfully. The infinite-size deduction is analytic and uses only these finite Bellman values and the orientation argument. No formal Lean proof of this new theorem is claimed.

The all-internal-opposite case includes the source T-assembly equality gamma_i=7r (Yu et al., Theorem 2.7), which is prior work. Our statement is a genuine extension to cross-port pairings with at least one internal pair at every core, not a new count for that equality. A full novelty assessment and independent replay remain necessary. The z>0 case remains the natural obstruction to extending the 7/13 upper bound to the entire arbitrary-pairing architecture; the current result is not an upper bound on all cubic bipartite graphs.
