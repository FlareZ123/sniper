# Uniform-three graph-incidence replacement preserves critical lazy burning

Agent 14, 2026-12-05. Author-level rigorous partial advance on Bonato–Jones–Marbach–Mishura–Zhang, TCS 1056 (2025), §5 ([arXiv:2412.04389v1](https://arxiv.org/abs/2412.04389)). The previously open rank-three/uniform restriction in the [rank-five hardness manuscript](rank-five-preservation-agent14.md) is now settled. This does not resolve the entire broad original characterization question or add a verified original count.

## 1. Exact replacement theorem

Use the modified lazy rule (burn the unique unburned vertex of any edge, including a singleton), and weak induced deletion. Let H be a finite hypergraph with nonempty edges. Edge labels may be retained when traces coincide. For every edge e choose a connected simple bridgeless graph G_e with distinct designated terminal nodes, one for each member of e. Terminal nodes have degree two, all other nodes degree three. Its internal variables are the edges of G_e; these are new vertices, distinct across gadgets and disjoint from V(H). For each node of G_e introduce a hyperedge comprising its incident internal variables and, at a terminal node, the corresponding original vertex. Remove all original hyperedges. Denote the resulting hypergraph by U(H). Put

    c_e = |E(G_e)| - |V(G_e)| + 1,   C = sum_e c_e.

Then U(H) is simple, linear, 3-uniform, and its maximum vertex-incidence degree is at most max(2, maximum incidence degree of H). Its incidence graph is 2-degenerate. Connectivity is preserved when the original incidence graph is connected.

For every prescribed subset T of original vertices, define b(H;T) as the minimum size of a burning seed containing T. We prove

    b(U(H);T) = b(H;T) + C.                                  (1)

Moreover every new vertex belongs to a minimum seed of U(H), and every minimum seed of U(H) can be converted to a minimum seed of H that contains all of its seeded original vertices. In particular every old vertex has the same weak-deletion difference, every new vertex has deletion difference one, and

    U(H) is critical iff H is critical.                       (2)

The replacement graphs can be chosen to give U(H) arbitrarily large prescribed fixed incidence girth. For any fixed input rank and girth, U is a polynomial-time transformation with a fixed constant size per hyperedge (independent of input order).

## 2. Forest splitting identity

Fix a set F_e of initially seeded internal variables in each gadget and a set S of initially seeded original vertices. Write R_e=G_e-F_e for the graph whose edges are the initially unburned internal variables (retain all nodes).

If R_e has a cycle, its cycle-edge variables form a stopping set: every incident hyperedge contains two cycle variables. No seed avoiding that set can ever burn all vertices, regardless of original seeds or the other gadgets. Thus any successful seed requires R_e to be a forest. Put k_e equal to its number of connected components, including singleton nodes. Then

    |F_e| = |E(G_e)| - |V(G_e)| + k_e = c_e+k_e-1.             (3)

For each component Q of R_e let e_Q consist of the original terminals attached to its nodes. Form a split hypergraph H_F on the original vertices by replacing each e by its nonempty parts e_Q. We claim exactly:

    S union all F_e burns U(H) iff S burns H_F               (4)

when every R_e is a forest. Indeed, in a tree component with at most one currently unburned terminal, peel edges starting at leaves other than the node of the possible unburned terminal. At any such leaf, every hyperedge member other than its unique remaining tree-edge variable is burned (seeded internal edges and already removed edges included). Burn that variable and remove its edge, continuing until the tree is exhausted; if there is one remaining unburned terminal, its node now forces it. This includes a singleton node. Hence each H_F force can be simulated, and when all originals have burned every internal variable can be burned too.

Conversely, while two distinct terminals in one tree component remain unburned, the path between them together with those two terminal vertices is a stop *with respect to that gadget*: every constraint node along the path has two members of this set. For the first burn of one of these two terminals via a hyperedge of that gadget, the other terminal and the path are still unburned (no external hyperedge contains an internal path variable). This is impossible. More directly, just before a claimed gadget force of an original terminal x, if any other original terminal y in its initial component remains unburned, the entire x–y path has remained unburned by the same stopping argument, so the node of x cannot force it. Thus every first original burn in a gadget is a valid H_F force; induct along any literal chronology. This proves (4), and in fact proves equality of the original closures.

## 3. Exact optimality and participation

For an upper bound in (1), choose any minimum seed S of H containing T. For every e seed the complement of any spanning tree of G_e. Then k_e=1 and H_F=H, so (3),(4) prove b(U(H);T)<=b(H;T)+C.

For the converse take any successful transformed seed S union all F_e containing T. Use its split-hypergraph chronology from (4). At an original force via a part e_Q, if all other vertices of original e are already burned, simulate it as the original force via e. Otherwise mark that forced vertex as an extra original seed and proceed. For each e at most k_e-1 extra seeds are needed: each nonempty part can force at most one vertex; if fewer than k_e parts ever force, the bound is immediate. If all k_e parts force, then all earlier parts are fully burned when the last part fires, and the final force is legal via e. There is no charge for empty components. Taking all marked vertices as seeds from the outset (monotonicity) gives a genuine seed of H containing T and S, of size at most

    |S| + sum_e (k_e-1) = |S| + sum_e |F_e| - C.

This proves (1) and the conversion assertion.

Every internal edge of a bridgeless connected graph can be omitted from a spanning tree: deleting it leaves a connected graph, which has a spanning tree. Therefore every new internal variable can be seeded in the upper-bound construction with |S|=b(H), proving participation. By the elementary weak-deletion identity b(H-v)=b(H;{v})-1, and its transformed analogue, (1) preserves all original deletion differences, while each new vertex has difference one. This proves (2). No linear-algebra or finite enumeration premise is used.

## 4. Explicit availability of arbitrarily large girth gadgets

Here is a self-contained construction, so no high-girth existence theorem is required. Fix a positive integer L>=3. Let W be the finite set of reduced words of length <=L over three involutory letters 1,2,3 (no two adjacent letters equal), including the empty word. For each letter i, pair a word w with its reduced right append wi whenever both words belong to W; fix unpaired words. This gives three permutations which are involutions. In the finite permutation group generated by them, no nonempty reduced word of length <=L equals the identity: applied in the corresponding order to the empty word, its successive prefixes remain in W and the final word is nonempty. The undirected Cayley graph is connected, simple and cubic (the generators are distinct nonidentity involutions), and has girth >L, because a simple cycle of length <=L would yield such a reduced relation. Every edge lies on a cycle: the subgraph using its generator and any second generator is finite and 2-regular. Hence it is bridgeless. Its order can be made arbitrarily large: different reduced words of length <=L induce distinct permutations because their actions on the empty word differ.

Given an original edge size m and a required distance D, take L sufficiently large that the resulting graph has more edges than m times the maximum number of edges within distance D+2 of any fixed edge. The latter is bounded solely in terms of D by degree three. Greedily choose m edges mutually farther than D apart and subdivide each once. The new subdivision nodes are the distinct terminal nodes; all old nodes are cubic. Subdivision preserves simplicity, connectivity and bridgelessness, does not decrease girth, and gives distances between distinct terminal nodes at least D. For fixed m,D this is a fixed finite graph, and can be hard-coded or constructed by enumerating the finite permutation group. For unbounded rank the existence statement still holds; polynomial size is asserted here only for fixed input rank.

All new hyperedges have exactly three distinct members. Two hyperedges inside a gadget meet in at most one internal variable, by graph simplicity, and have different original terminal vertices. Hyperedges of different gadgets share at most one original terminal, since each has at most one. Every internal variable has incidence degree two, and each original vertex retains its original degree. Delete internal-variable nodes from the incidence graph (degree two); then every hyperedge-node has degree at most one, so the remainder peels. Any simple cycle confined to one gadget has twice the length of a cycle in G_e. A cycle using multiple gadgets must traverse at least one path between distinct terminal nodes in a gadget (each original terminal occurs only once there), so has length at least 2D. Thus choosing L,D sufficiently large gives any prescribed fixed incidence girth. Connected H gives connected U(H) because every gadget is connected and meets all its original members.

## 5. Sharp complexity frontier at uniform rank three

Apply this transformation directly to the connected linear bounded-incidence-degree three instances in [the earlier Horn and graph reduction](horn-realization-criticality-agent14.md) (fixed rank <=11 suffices; the rank-five reduction is optional). For fixed girth the construction is polynomial. The three prior hardness proofs transfer exactly:

* Critical recognition with unspecified minimum is Theta_2^P-complete.
* With genuine supplied optimum and minimum seed, critical recognition is NP-complete as a promise problem (lift the supplied seed with spanning-tree complements).
* Critical k-burnability with specified exact k is DP-complete (replace k by k+C).

All three hold even on connected simple linear **3-uniform** hypergraphs, max vertex-incidence degree <=3, 2-degenerate incidence graphs of any prescribed fixed girth. Their prior membership arguments remain valid. For the ordinary minimum-seed decision problem, the vertex-cover reduction and (1) also give NP-completeness under these same restrictions. On 2-uniform hypergraphs every nonempty component needs exactly one seed and every vertex can be that seed; all such hypergraphs are critical and their optimum is computable by connectivity. Hence the rank/uniformity threshold is sharp, in addition to the earlier incidence-degree threshold. The prior graph hardness and exact degree-two multigraph formula are credited; the new ingredient is the forest-splitting replacement and its exact participation preservation. The additive C depends on input size, so this is NOT a parameter-preserving transfer of the earlier W[P]-hardness result; that uniform-three parameterized question remains open in this dossier.

## 6. Reproduction and status

[Literal checker](../sims/uniform3_gadget_agent14.py), standard Python 3, uses small simple bridgeless prototypes (cycle for >=3 terminals, K4 minus an edge for two, subdivided K4 for one). It exhausts 349,888 local seed configurations, including cyclic obstructions, and compares actual singleton closure to the independent forest-component split formula. For 88 whole-hypergraph instances it exhaustively enumerates minimum seeds before and after the uniformization: 34,019 transformed minimum-seed realizations and 1,228 prescribed original subsets agree with (1),(2) at minimum size, including all old-seed projections and all auxiliary participation. Actual local PASS on 2026-12-05. Finite tests are diagnostics only; arbitrary girth and all-order claims follow analytically above.

A targeted current search for 3-uniform critical lazy burning and hardness located the original 2025 paper, the 2026 propagation-process comparison and Latin-square special cases, but no stated equivalent uniformization theorem. This is scoped nonexhaustive priority evidence, not a novelty certification. The broad original characterization, independent proof reviews and fuller priority assessment remain outstanding; zero verified-original increment.
