# Nine V-row twin pairs are impossible in the q=25 square system

Agent 28, 2026-12-10, Issue #4324. Author-level computational theorem with analytic reduction and independently checkable UNSAT certificates; not a full q25 exclusion.

## Statement

In every full normalized square system at c=5 (equivalently, a winning proper P5 strategy at palette 25 with budgets (3,16,4,1,18)), V has at most eight unordered equal-row pairs.

We use the exact [normalization](square-normalized-equivalence-agent28.md), [resolution identities](square-resolutions-overlap-agent28.md), [connectedness](square-resolution-connectivity-agent28.md), [twin-only obstruction](square-twin-only-trades-agent28.md), and [ten-twin exclusion](square-max-twins-agent28.md). The last result already bounds the number t of V-row twin pairs by nine. We now exclude t=9.

## 1. Choice of a pair of resolutions

Write G,A for Boolean 4-regular zero-diagonal matrices; C,K for Boolean 6-regular partners, C with unit diagonal; U=I+G, V=I+A, D=C-I. They satisfy GC=CG=AK=KA=J-I, UV=DV=J, GD=J-U. A transversal is a 5-set of labels whose V rows partition all 25 columns. For every i the U_i support and the four D_j supports at G_ij=1 form a realized resolution. The realized resolution graph, adjacent when sharing a D class, is connected by connectedness of the bipartite graph of G.

Collapse equal V rows to types of multiplicity one or two. The preceding twin-only theorem shows that if all realized class supports reduce to one of the classes of a fixed realized resolution, then t=10. Thus for t=9, starting from any realized resolution, some realized resolution introduces a new class type. Take a path in the connected resolution graph and its first step introducing a new type relative to the starting resolution. Its predecessor P and successor Q share an actual class, and Q has a class with reduced type set different from every class of P. (Before the first step, every class belongs to the original five types.) This argument does not assume two resolutions differ in exactly two classes.

## 2. Finite shape and column domains

Use P as five labelled blocks of size five. Each twin pair is represented by an edge of a loopless multigraph H on these blocks, and singletons fill the blocks to five. Both labels of any twin pair lie in distinct blocks, since P classes are transversals. Every V column contains exactly one label from each P block and both or neither of each twin pair, including its own diagonal label. For every pair x,y of row twins, K_x-K_y=e_x-e_y follows by subtracting the two punctured A rows in AK=J-I. In particular K_x=q+e_x, K_y=q+e_y for a common Boolean weight-five q avoiding x,y. Since some K column contains both labels, AK implies that A columns x and y are disjoint, and V columns x and y intersect exactly in {x,y}. Also no K row contains both x and y: some A column contains both (their shared V support has three positions other than x,y), and KA has entries at most one.

Consequently H has degrees at most five, nine edges, and each triple of its vertices has at most five edges counted with multiplicity. Indeed a V column can contain at most one twin pair joining two vertices of a fixed triple; each twin type occurs in five columns, and there are 25 columns. The exhaustive generator enumerates nonnegative multiplicities on the ten unordered block pairs with total nine, respecting these degree and triple bounds, retaining the lexicographically minimal vector under all 120 block permutations. It gives 144 shapes. For each shape, labels 2e,2e+1 represent pair e in increasing order of its block endpoints; remaining singleton labels are allocated to the blocks. No condition is imposed on the order of pairs within parallel groups.

Enumerate every mask containing one label per block, containing both or neither of every twin pair. The domain for V column j consists of these masks containing j. For a twin pair x,y, remove a candidate from either domain if it has no candidate in the other with intersection exactly {x,y}. An empty domain eliminates 66 shapes.

## 3. Necessary local two-hole cover

For any transversal S, 1_S V=1 gives 1_S A=1-1_S. Right-multiplication by K gives 1_S K=1+1_S (column sum of K is six). Hence K column h meets its own P class twice and each other class once. At a twin hole h, K_h contains h and not its partner by the twin-row equation; all other twin pairs are either both selected or both absent. Thus K_h=h union T where T is one of the masks of Section 2 avoiding its pair. The mask T need not itself occur as a V column.

The equation AK_h=1-e_h requires that the six A-column supports at indices in K_h partition the 24 labels other than h. A column j is V_j with its diagonal j removed. For each candidate T and candidate V_h, the algorithm searches all domain choices for V_j at j in T, requiring each to avoid h and their punctured supports to partition the complement of the already selected punctured column h. The recursive search chooses an unassigned j with the fewest disjoint possibilities, rejects overlapping masks, and rejects if the union of all still-available masks cannot fill the required set. No restriction is placed on other columns. Repeat this for both holes x,y of each twin pair. Their selected K masks must be disjoint (the row restriction of Section 2); their selected V masks must intersect exactly in the pair. Failure excludes 22 more shapes. This is a necessary relaxation, not an assertion that passing this local test implies a valid matrix.

## 4. Compressed exact Boolean constraints

For each of the 56 survivors, the following CNF encodes necessary conditions; all variables stand for Boolean bits or explicitly defined auxiliary literals.

* Use one V row per type. Each column has a one-hot mask selector from its domain. Selected masks fix all type bits, every type has row sum five. The mask enforces the diagonal and column regularity.
* Use K common-row bits q_e of weight five for each twin pair, avoiding its own two labels, and ordinary weight-six K rows for singleton types. Add the own diagonal unit to the appropriate twin row. For each K column h, impose its exact P class counts 1+[h in class]. For each twin pair, require V columns to intersect only at their pair and K columns disjoint.
* Put A=V-I. For each output diagonal forbid every path A_ij K_ji. For each unordered pair of intermediate indices j,k, use a switch o such that any A row containing both implies o and any K column containing both implies not o. This ensures every A-K product entry is at most one. Since row sums are 4 and 6, diagonal zero implies AK=J-I. The same switch constraints are imposed on KA, valid since AK=J-I invertible, A commutes with J-I, and A,K regular. For propagation additionally impose all exact compressed AK row equations. For a twin type {x,y}, cancellation of the partner's unit gives q_e[h]+sum_(j outside {x,y}) V_ej K_jh=[h outside {x,y}]; singleton rows have ordinary exact products.
* Q is encoded as five disjoint classes partitioning all labels. Class 0 equals one of the five P blocks. The other four have size five, are V transversals, and have K count 1+[h in class] in each column. No class may select both labels of a twin pair. Class 1 selects a type outside each of the five P class type sets; since all are five distinct types, it is genuinely new. Numbering Q's classes this way loses no solution by Section 1.

The exact-cardinality routine uses a sequential at-most-one encoding for count one and an equivalence DP for general counts. Each DP bit is exactly whether at least j inputs among the processed prefix are true, with constant simplifications. Products are equivalent conjunctions. Thus each feasible mathematical configuration extends to an assignment of all auxiliary variables. The pair-overlap switches can be chosen because the exact products forbid simultaneous overlap. The code need only be complete in this direction for an UNSAT proof.

52 of the 56 shape instances were UNSAT directly. Four remaining shapes (zero-based canonical IDs 1,10,36,79) have a group B of five parallel twin edges between two P blocks.

## 5. Symmetry branches of the four remaining shapes

In these shapes the two blocks joined by B contain only the endpoints of B. Every V column contains exactly one whole B pair. Fix the first edge e0 of B, with endpoints x,y. Its two V columns both contain e0; their exterior triples are disjoint, and contain no other B pair. Enumerate unordered pairs of domain masks with intersection exactly {x,y}. Quotient by the group generated by adjacent transpositions of outside parallel pairs (permute both endpoints together) and of singletons within each P block. Breadth-first orbit enumeration retains one representative per orbit. The four shapes have respectively 2,4,5,8 branches.

Two further relabelings are legitimate. An independent simultaneous row/column swap of the two labels of any twin pair preserves every V mask as a set, and swaps the two columns at that pair. Although the swapped labels may be in different actual P blocks, P's fixed block type sets are unchanged; restoring the fixed P representatives gives another transversal resolution. The same applies to Q: after a swap, its shared block can be restored by exchanging the representatives of that type between the two Q classes containing it, retaining all Q type sets and the genuine new class. The K transversal equations hold for every such transversal by Section 3, not just for the originally realized ones. Therefore we may order the two V columns at each pair by their numerical mask order, in particular orienting the chosen representative at e0. Moreover the other four B edges can be permuted together across their two blocks, leaving the two fixed e0 masks invariant. For each such edge sort by the vector of external label-type incidences of its V row (OR of the two endpoint-column bits for an outside pair, or the singleton bit). These vectors do not depend on subsequent endpoint swaps, and the ordering is implemented by lexicographic prefix-equality clauses. These symmetries only concern the relaxed existence of P,Q and V,K, not the realization of a particular P by a prescribed G row.

All 19 branches were UNSAT. The precise resulting counts, using CaDiCaL 2.1.2 and Lean 4.36.0-rc2 (commit b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a), were:

| Cases | Number | LRAT actions accepted |
|---|---:|---:|
| Unbranched survivors | 52 | 1,216,626 |
| Four orbit-branched shapes | 19 | 3,602,041 |
| Total | 71 | 4,818,667 |

Every proof was checked with the existing Lean executable [CheckLRAT.lean](../sims/square-agent28/CheckLRAT.lean), whose underlying LRAT checker has a proved soundness theorem. The Python enumeration, symmetry argument and graph-to-CNF bridge are analytic, not fully Lean-formalized. The theorem does not depend on a solver timeout or on absence of a heuristic witness.

## 6. Reproduction and conclusion

From the repository root:

    cd problems/proper-hat-guessing-wheels/sims/square-agent28/high_twins
    python3 replay9.py /tmp/q25-nine-twins

Requires Python 3, CaDiCaL with LRAT text output, and Lean 4.36.0-rc2 on PATH. The replay enumerates every shape, checks the local exclusions and branch counts, regenerates each CNF, requires solver exit 20 and successful Lean LRAT acceptance, and prints exact SHA256 digests and action counts. It removes each accepted LRAT file to limit disk use. The scripts are [shape generator](../sims/square-agent28/high_twins/shapes.py), [domain constructor](../sims/square-agent28/high_twins/local_shapes.py), [two-hole exact cover](../sims/square-agent28/high_twins/twohole.py), [CNF](../sims/square-agent28/high_twins/high_twin_sat.py), and [orbit branch generator](../sims/square-agent28/high_twins/hard_norm.py).

The exhaustion excludes t=9. Together with the previous t=10 theorem, every full q25 system has at most eight V-row twin pairs. Counts 0 through 8 remain open. This is an unrestricted necessary condition on the square-palette companion, not a proof of the entire open q25 problem. Independent review, a formalized reduction, and external priority assessment remain outstanding.
