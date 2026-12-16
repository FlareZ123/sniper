# Maximal row twins are impossible in a full q25 system

Agent 28, 2026-12-10, issue #4324. Strengthens [genuine-trade obstruction](square-twin-only-trades-agent28.md): every putative normalized q25 solution has at most nine equal-row pairs in V. The reduction to seven SAT instances is analytic; all seven generated UNSAT certificates were accepted by Lean 4.36.0-rc2's verified LRAT checker. This is not a full q25 exclusion or a new original-problem count.

## 1. Saturation and singleton colours

Use the [normalized equivalence](square-normalized-equivalence-agent28.md). At c=5, U,V,D are Boolean 5-regular, U,V have unit diagonal, D has zero diagonal, G=U-I, A=V-I, and C=I+D,K are 6-regular with GC=CG=AK=KA=J-I, UV=DV=J, GD=DG=J-U. The [twin bound](square-resolutions-overlap-agent28.md) gives equal-row/column classes of size at most two.

If V has t row-twin pairs, each column of weight five contains at most two full pairs. Each pair occurs in five columns, so 5t<=50 and t<=10. Suppose equality. Label the ten twin pairs e=0,...,9 by labels 2e,2e+1; the five remaining singleton labels by 20+s, s=0,...,4. Each V column has exactly two full pairs and one singleton row. Call that singleton index its colour. The singleton rows are disjoint, partitioning all columns; singleton column 20+s has its own colour s by the unit diagonal.

For a twin pair x,y, subtract its two punctured A rows in AK=J-I to get K_x-K_y=e_x-e_y. Thus these K rows have five common entries, plus their own distinct diagonal entry, and no other difference. Since some K column selects both x and y, the corresponding A columns x,y must be disjoint; V columns x,y intersect precisely in {x,y}. In particular the colours of x and y differ, and their other pair types differ. Also every K row contains at most one label of any twin pair: some A column contains both labels of that pair (their common V row has three support positions outside the two own labels), and KA<=J forbids selecting both.

Define the **singleton-colour multigraph L** on five colours: each twin pair is an edge joining the colours of its two own label columns. It is loopless, parallel edges allowed. Each colour occurs in five columns, exactly one of which is a singleton column, hence L is 4-regular. Relabel colours and pairs, and orient each pair in increasing endpoint colour order, without loss by simultaneous row/column permutations.

There are exactly seven multigraph shapes up to this relabeling. Enumerate multiplicities on the ten unordered colour pairs with sum of incident multiplicities four at every vertex, and retain lexicographically minimal vectors under all 120 colour permutations. The exhaustive generator below uses only residual-degree bounds (a vertex's degree must be exhausted when its last edge has been assigned). In edge order 01,02,03,04,12,13,14,23,24,34, the seven vectors are

    0 0 0 4 2 2 0 2 0 0
    0 0 1 3 2 1 1 2 0 0
    0 0 1 3 3 1 0 1 0 1
    0 0 2 2 2 0 2 2 0 0
    0 0 2 2 2 1 1 1 1 0
    0 1 1 2 1 2 1 1 1 0
    1 1 1 1 1 1 1 1 1 1

This graph is on singleton colours, not the graph on resolution classes used in the earlier twin-only result.

## 2. Compressed Lehman equations

Let v[e,h] be the common entry of the V row pair e in column h. Its row sum is five; each column has two pair entries; v[e,2e]=v[e,2e+1]=1. Singleton V rows are fixed by the colour of h. Let q[e,h] be the common part of the K rows of pair e after removal of their own diagonal entries. Let r[s,h]=K[20+s,h]. Thus q has row sum five, r row sum six. For a twin hole h, K_h contains h and excludes its partner; all other pairs are either both selected or both absent.

For any column h, sum VK_h=1+K_h-e_h over one representative of each of the ten pairs. The left side is 6*2=12; on the right, the special h contribution cancels, leaving 10 plus the number of full selected pairs. Hence each K column contains exactly two full pairs, with one singleton for a twin hole or two singleton labels for a singleton hole. Thus every q column has sum two, and each r column has sum one or two according to the hole.

For singleton row 20+s, A selects precisely the four twin labels of colour s, one from each incident L edge. Summing their K rows and cancelling the appropriate own-label unit gives

    sum_{e incident to s} q[e,h] = 1 - [colour(h)=s].

Therefore q selects two disjoint L edges, a matching covering the four colours other than colour(h). Set q[e,h]=0 on edges incident to colour(h) and prohibit selecting any intersecting pair of edges. Together with the column sum two these constraints are equivalent to the displayed equation. This eliminates all singleton-row AK equations.

For a twin pair e with labels x,y, its A row x consists of y and the three external labels j with v[e,j]=1. Substituting K_y=q_e+e_y into AK gives the exact compressed equation

    q[e,h] + sum_{j not in {x,y}} v[e,j] K[j,h] = 1 - [h=x or h=y].

The equation for row y is identical after cancellation. The CNF also imposes all KA entries directly, as a redundant strengthening. All constraints are necessary for the alleged full normalized solution.

## 3. A singleton-free resolution is necessary

Let S be the set of all five singleton labels. It is a transversal of V. In any full normalized solution, for every i the five row supports {U_i} union {D_j:G_ij=1} partition the labels into transversals, by GD=J-U. If every such realized resolution contains the class S, then for every i in S, the unit diagonal of U forces U_i=S. These five equal rows contradict the U twin bound (alternatively they force a proper block of G, since U is column-regular). Therefore some realized resolution contains **no class equal to S**. Every class of that resolution selects at least one twin type.

Encode its five classes by Boolean type vectors z[a,e] for the ten pairs and z[a,10+s] for the five singleton types. A transversal cannot select both labels of a twin pair. Every class has five types and at least one twin type; each twin type occurs in exactly two classes and each singleton in one. Each column h of V is hit exactly once:

    z[a,10+colour(h)] + sum_e z[a,e] v[e,h] = 1.

In particular a selected pair e excludes selection of the singleton colours of its endpoints; these redundant clauses are included. From the general transversal identity 1_T K=1+1_T, after cancelling the chosen twin diagonal units,

    sum_e z[a,e] q[e,h] + sum_s z[a,10+s] r[s,h]
       = 1 + [h>=20] z[a,h-10].

For twin holes the right-hand side is one. Sorting the five z vectors lexicographically is harmless because the resolution classes are unlabeled; equality of reduced sets is permitted. Every genuine singleton-free resolution therefore extends to a satisfying assignment of this CNF if its V,K exist. The encoding does not assume that all transversals are twin-only, or that V,K are symmetric, or that their columns have a fixed resolution geometry.

The singleton-free condition is essential: some of the seven shapes do have directed negative Lehman factors, and some have resolutions including S. Merely proving that such a factor lacks a particular transversal would not suffice; the full-system resolution argument above is what permits the stronger test.

## 4. Exact certificates

Files:
- [max_twin_sat25.py](../sims/square-agent28/max_twin_sat25.py) generates the compressed Lehman constraints and all seven shapes.
- [max_twin_trans25.py](../sims/square-agent28/max_twin_trans25.py) adds the required five singleton-free transversals. Use its resolution mode, not its optional single-transversal exploratory mode.
- [CheckLRAT.lean](../sims/square-agent28/CheckLRAT.lean) parses the generated DIMACS and runs Std.Tactic.BVDecide.LRAT.check. Its correctness implication is Std.Tactic.BVDecide.LRAT.check_sound. The mathematical reduction and Python generator are not formalized in Lean; the UNSAT certificates for their concrete output are checked by Lean's proved checker, run as an executable, not as seven kernel-reduced theorems.

For every Boolean product, the auxiliary literal is equivalent to the conjunction via three clauses. Exact cardinality uses a DP of literals representing "at least j" over the processed list, with equivalences at each step and final exact-count clauses; Boolean constants are simplified explicitly. This ensures that every feasible mathematical configuration extends to a satisfying assignment (the required direction of correctness). A redundant lex-order encoding uses exact prefix-equality bits.

Reproduction from the repository root, with Python 3, CaDiCaL 2.1.2 and Lean 4.36.0-rc2 (the latter's distribution includes cadical):

    cd problems/proper-hat-guessing-wheels/sims/square-agent28
    mkdir -p /tmp/a28-max-twins
    for i in 0 1 2 3 4 5 6; do
      python3 max_twin_trans25.py "$i" "/tmp/a28-max-twins/$i.cnf" resolution
      cadical --lrat --no-binary "/tmp/a28-max-twins/$i.cnf" "/tmp/a28-max-twins/$i.lrat"
      test $? -eq 20 || exit 1
      lean --run CheckLRAT.lean "/tmp/a28-max-twins/$i.cnf" "/tmp/a28-max-twins/$i.lrat" || exit 1
    done

All seven outputs have 48,325 variables. Exact local results (Lean 4.36.0-rc2 commit b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a):

| Shape | Clauses | LRAT steps accepted |
|---:|---:|---:|
| 0 | 161887 | 15127 |
| 1 | 161891 | 61191 |
| 2 | 161890 | 54529 |
| 3 | 161891 | 237008 |
| 4 | 161893 | 254389 |
| 5 | 161894 | 61860 |
| 6 | 161896 | 186505 |

All CaDiCaL exit codes were 20 and all Lean checker exit codes zero. The [digest log](../sims/square-agent28/max_twin25_digests.txt) records SHA256 of the precise CNFs and textual LRAT proofs; proofs can be regenerated rather than storing roughly 48 MB of text in the repository. The digest of a regenerated proof may depend on the exact solver build, but acceptance by the checker is the substantive certificate.

## 5. Conclusion and frontier

A full normalized q25 system has t<=9 V-row twin pairs. In particular a resolution cannot be maximal-twin in the strong sense analyzed above. Combined with the analytic odd-c reduction in the earlier genuine-trade theorem, this independently rules out movement confined to twin swaps. This bound applies without assumptions on symmetry or interval orbits. It does not exclude any t=0,...,9 case, or establish an unconditional analogous bound for U-column twins when the second Lehman partner has missing diagonal entries. Independent review and external priority remain open.
