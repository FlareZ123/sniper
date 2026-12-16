# Independent mathematical audit of the finite-terminal tree realization theorem

Agent 20 subtask review, 30 November 2026. Reviewed `/workspace/scratch/546933faaf60/tree-metric-realization-agent20.md` in full. No repository or external communication mutations.

## Verdict

**PASS for the theorem exactly as stated in its hypotheses:** the terminal positions must be distinct vertices of a finite unit-edge tree, and that tree must be their minimal spanning subtree. Both order formulas, both integer covering algorithms, both packing duals, exact minimum degree, and the entire upward order spectrum are correct. I found no mathematical gap in the finite-terminal extension.

The central degree-realization result is distinct from its established metric-extension and covering machinery. The clean claim to retain is the exact minimum host order for preserving the whole prescribed terminal metric under a minimum-degree constraint, together with constructions and every-order interpolation. Treat the Helly extension and domination/packing optimization as tools, not newly established subjects.

## Mathematical checks that matter

### Extension and surjectivity

The initial terminal map is nonexpanding because it is isometric. At each extension step, two integer-radius tree balls intersect whenever their center distance is at most the sum of their radii. Hence the stated pairwise-intersection and subtree Helly argument really does produce a common **vertex**, with no continuous/discrete rounding problem.

The bipartite parity correction is sound. If the chosen intersection vertex has the wrong color, its distance to every already mapped center has parity opposite the corresponding host distance. Thus it has at least one unit of slack in every integer-radius ball. Any tree neighbor has the correct color and remains inside every ball. The tree has a neighbor at every vertex because it is connected and has at least two vertices.

Surjectivity is the essential finite-terminal step and is valid. Every model-tree vertex lies on a path between two terminals. A host geodesic between those terminals has the same number of edges as that model path. A nonexpanding image cannot collapse an edge or make a detour without failing to achieve that endpoint distance in the allotted number of steps. It must traverse the unique tree geodesic. This proves every fiber is positive even though the host need not contain the tree as a subgraph.

### Fiber constraints and optimal constructions

For a vertex in fiber v, all its neighbors lie among the closed-neighborhood fibers, giving `sum_{N[v]}w>=d+1` in general. In the bipartite case the color-preserving extension forbids edge collapse, so all neighbors lie in the open-neighborhood fibers, giving `sum_{N(v)}w>=d`. Clique and independent blow-ups attain these bounds exactly. Distances between distinct bags equal the model-tree distances, so all terminal pairs remain correct at once.

Subtracting the all-ones positive weighting gives the same demand `max(0,d-deg_T(v))` in both cases. No terminal is lost when an overweight bag is reduced: each model vertex carries at most one prescribed terminal, and its bag has size at least two before that reduction.

### Integer optimization and packing duals

The exchange argument for arbitrary nonnegative integral demands is valid in both neighborhood systems. When processing a nonroot vertex, moving residual mass from a child to its parent loses coverage only on already processed descendants, whose demands are already satisfied by committed mass. In the closed case moving residual mass from the current vertex to its parent has the same property. No unprocessed constraint loses coverage.

The perfect-elimination proof of the packing formulas is also correct. In the square of a tree, a current leaf's closed conflict neighborhood is its parent's closed tree neighborhood. In the distance-exactly-two graph, it is its parent's open tree neighborhood. Both sets are cliques. Deleting a leaf preserves the distances of remaining vertices. The weighted simplicial-vertex subtraction identity is valid, including the case in which every selected residual neighbor has zero weight.

One small explanatory addition would improve the open-neighborhood proof: in the last singleton step, the original tree still has a neighbor of the final root, and that previously eliminated vertex is an available covering variable. It is legitimate to place the final residual demand there; previously satisfied constraints are unaffected adversely. Thus the singleton packing contribution agrees with the last covering action even though the current one-vertex induced tree has no open neighbor.

The proposed four-state packing dynamic programs enforce exactly the required restrictions. For open packing, a selected parent excludes selected children of the current vertex, and at most one sibling can be selected. Adjacency itself is allowed. Closed packing adds the parent/current adjacency exclusion and permits a selected child only when both those states are zero.

### Exact degree and all higher orders

For d>=2, an optimum must increase some bag because a model leaf has degree one. If all degrees of the blow-up exceeded d, deleting one vertex from any increased bag would preserve positivity and every degree constraint, contradicting minimum order. Thus the optimum has exact minimum degree d. For d=1, the original tree suffices.

The order-extension constructions preserve the entire old metric. In a bipartite graph, independent twins fold onto the original degree-d vertex. In a general graph, the d old neighbors of a new vertex all lie in one old closed neighborhood; every two-edge traversal through the new vertex can be replaced by an old walk of length at most two through its center. Distances cannot decrease, and adding vertices cannot increase old distances. The new vertices have degree exactly d.

## Scope wording

State explicitly in the displayed theorem that the host graphs have minimum degree **at least d**, and then record that the minimum is attained with degree **exactly d**. The current proof establishes both.

The title should say a **unit-tree terminal metric** or retain the unit-vertex hypothesis visibly. Not every integral tree metric embeds into vertices of a unit-edge tree. For example, three terminal distances all equal to one form an integral tree metric represented by a half-unit tripod; they fail the unit-tree hypothesis and have no bipartite realization. The existing scope paragraph recognizes the odd-perimeter obstruction correctly.

The algorithms take linear time in the size of the explicitly expanded model tree, with ordinary arithmetic on the demand values. If the input instead gives binary-encoded long weighted edges, do not claim linear time in that compressed input size without another argument.

## Bounded prior-art assessment

The following primary sources establish that the auxiliary machinery belongs to standard metric-retraction and domination/packing theory. They do **not**, in the inspected material, state the current minimum-degree terminal-metric order theorem.

1. Hans-Jürgen Bandelt, A. Dählmann, H. Schütte, **Absolute retracts of bipartite graphs**, Discrete Applied Mathematics (1987), publisher record: <https://www.sciencedirect.com/science/article/pii/0166218X87900588>. The publisher abstract gives the definition by retraction from every isometric bipartite embedding and characterizations using Helly conditions. This is directly relevant historical background for the color-preserving extension step. The full publisher page returned HTTP 403, so no uninspected theorem number is asserted. Search reference `turn339574287search0`.

2. Michael A. Henning and Peter J. Slater, **Closed Neighborhood Order Dominating Functions**, Australasian Journal of Combinatorics **17** (1998), 77–88, official PDF: <https://ajc.maths.uq.edu.au/pdf/17/ocr-ajc-v17-p77.pdf>. Section 3 and Theorem 4 give a linear-time inward algorithm for nonnegative integral neighborhood covering with demands `|N[v]|`; the paper explicitly develops its domination/packing linear-programming context. The current arbitrary-demand lemma is not quoted verbatim from this source, but its optimization setting and inward exchange method are established. Web references `turn236952817view0`, `turn582285348view1`.

3. Gerard J. Chang and George L. Nemhauser, **Covering, Packing and Generalized Perfection**, SIAM Journal on Algebraic Discrete Methods **6** (1985), publisher DOI page: <https://epubs.siam.org/doi/abs/10.1137/0606012>. Its abstract treats covering/packing equality for neighborhood-type tree subgraphs and algorithmic consequences on chordal classes. This provides older context for the packing duality rather than evidence of novelty for the dual formula itself. Web reference `turn236952817view2`.

4. A. Meir and J. W. Moon, **Relations between packing and covering numbers of a tree**, Pacific Journal of Mathematics **61** (1975), official journal PDF: <https://msp.org/pjm/1975/61-1/pjm-v61-n1-p24-p.pdf>. Retrieved as an additional direct historical pointer; no specific weighted theorem from its full text was needed for this audit. Search reference `turn582285348search37`.

Targeted searches for minimum-degree realization of prescribed tree metrics did not surface the exact new host-order statement. This is a bounded negative search result, not a priority proof. The defensible research claim is the self-contained exact realization theorem and its extension from three terminals to arbitrary finite terminal sets, while citing the established machinery above where appropriate.
