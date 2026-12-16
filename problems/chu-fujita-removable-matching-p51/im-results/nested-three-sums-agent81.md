# Exact order-104 threshold for recursive three-edge sums

Agent 81, 2026-12-13. Author-level computer-assisted companion theorem; independent review and scoped novelty review pending. No new original problem count.

## Statement

Let a factor tree be formed by repeated three-edge sums of K4 and K3,3, with Petersen graphs permitted as leaf factors (a single Petersen factor is also allowed). A three-edge sum deletes one vertex from each factor and joins the three exposed neighbors bijectively. Different sum vertices in each factor must be distinct. All port bijections are allowed. These graphs are simple 3-connected cubic: a three-edge sum preserves this class (for any cut, if both sides meet one factor, restoring the deleted vertex on a suitable side shows the cut cannot have size below three; the only additional case is a whole factor on each side, which has three joining edges). Equivalently a factor tree can be evaluated by rooting at an edge, replacing the remaining vertices of each rooted, root-deleted factor by ordinary vertices or recursively rooted caps. Petersen leaf factors supply only the root-deleted Petersen cap.

**Theorem.** Every such graph of even order 10 through 102 has minimum spanning-tree leaf number at most ceil(n/16+1/2), hence satisfies the original Chu–Fujita P5.1 matching inequality. This class contains a counterexample of order 104, so its exact minimum counterexample order is 104. This theorem concerns arbitrary nesting, not all cubic graphs.

## 14-state exact boundary recurrence

A cap has three labeled external stubs 1,2,4. A state consists of a nonempty active mask and a partition of that mask. A feasible spanning forest has exactly one component per block, containing precisely that block's active stubs, and no component without an active stub. Count leaves using internal forest edges plus active stubs (one stub contributes one to its incident vertex's degree). Its signature entry is the minimum such leaf cost, or infinity if infeasible. The 14 states, in zero-based order, are

    (1;1) (2;2) (3;3) (3;1,2) (4;4) (5;5) (5;1,4)
    (6;6) (6;2,4) (7;7) (7;1,6) (7;2,5) (7;3,4) (7;1,2,4)

Ordinary vertex O: (1,1,0,inf,1,0,inf,0,inf,0,inf,inf,inf,inf).
Deleted Petersen P: (1,1,1,2,1,1,2,1,2,0,1,1,1,3).

For a rooted K4 or K3,3 factor, delete its root, giving three or five children, respectively. Their stubs correspond to all incident factor edges, with an edge to the root becoming an external stub. For every nonempty parent active mask, every subset of internal factor edges, and every assignment of child partitions to the resulting nonempty active masks, contract each child component to one quotient vertex. Join quotient vertices across selected internal edges. Require acyclicity and that every resulting component meets an active external stub. Its partition is the parent state. Minimize the sum of child costs over precisely those configurations yielding that state. This is exact: any parent forest restricts to child forests satisfying the component condition (a component not touching any active child stub could not connect to a parent external stub), and contracting forest components preserves acyclicity. Conversely lift each accepted quotient by disjoint realizing child forests. All degrees, hence the leaf counts, agree because selected stubs become actual edges or parent stubs.

The program generates all configurations literally, using bit masks and a disjoint-set cycle test. It finds 216 K4 and 3027 K3,3 configurations after deduplicating equal child-state lists within a parent state. It independently derives P via the same recurrence on a rooted Petersen with nine ordinary children: 3440 configurations. Ordinary-child optimization only discards infeasible states and minimizes the ordinary-leaf subtotal for an identical nonordinary-child list. INF=1000 is a safe finite sentinel for all sizes used (finite costs at most 102 and all costs nonnegative).

## Dominance: the finite coverage proof

Say cap A dominates B if A has at most as many vertices and, after a port permutation, every entry of its signature is at least the corresponding entry of B. Larger minima are worse. Min-plus composition is coordinatewise monotone. Therefore replacing children with dominators gives a parent with no greater order and no smaller signature. The replacement is solely for proving an upper bound: if the worse, smaller object satisfies the nondecreasing target bound, so does the original. This direction is important.

Maintain a list of canonical signatures, retaining only those not dominated by a smaller or equal-order profile. Enumerate odd cap orders m=1,3,...,99. Seed O at order 1, P at 9. At order m enumerate every multiset of previously retained child sizes/types with total m for the two factor shapes. In a triangle all children are interchangeable; in rooted K3,3 the two same-side children are interchangeable, and the three opposite-side children are interchangeable. Sorting within these blocks is exact since every such permutation extends to a root-fixing factor automorphism, and every distinct child port orientation is still enumerated. The parent signature is canonicalized over all six port permutations. Within the current order delete newly dominated profiles; no previously smaller order is deleted.

Induction on actual cap order proves coverage: replace each child by some retained dominator of smaller or equal order, then evaluate the resulting composition at its possibly smaller total order. Each child is strictly smaller than the parent; hence when that composition is processed the requisite dominators are already available. If a candidate is discarded, its dominating replacement remains available or is itself replaced by a transitive dominator of that same order. No unenumerated graph needs to have its signature explicitly computed.

## Closing the factor tree

Cut any join edge of the factor tree. Its two caps have odd order at least 3 and sum n, hence at most 99 for n<=102. With aligned stubs choose the same active mask on both sides. A full spanning tree is obtained exactly when the quotient across the two cap partitions is connected and has one fewer edge than vertices. The ordered compatible state-index pairs are:

    (0,0) (1,1) (4,4) (2,3) (3,2) (5,6) (6,5) (7,8) (8,7)
    (9,13) (13,9) (10,11) (10,12) (11,10) (11,12) (12,10) (12,11)

This follows by considering active size d=1,2,3: for d=1 both single blocks; d=2 one single block and one split; d=3 one connected and one all-singleton partition or two two-block partitions with different singleton ports. Thus the exact glued minimum leaf number is the min of the 17 pairwise sums. This min is again coordinatewise monotone, so it suffices to check pairs of retained caps of total order at most 102 with all port orientations. Reduced order may be smaller than 10 (including the virtual O/O pair), so test max(2,floor((n+23)/16)), which agrees with ceil(n/16+1/2) for n>=10 and is nondecreasing everywhere. Single factors K4 and K3,3 are below order 10, and the Petersen has a spanning path, also witnessed by gluing P to O.

## Exact computation and sharpness

Compile and run the standalone [C++17 checker](../sims/nested_caps81.cpp):

    g++ -std=c++17 -O3 -Wall -Wextra -Werror nested_caps81.cpp -o nested
    ./nested 102

Expected summary:

    configurations 216 3027 Petersen ordinary 3440
    TOTAL triangle 124933 K33 4164979 pair 16606 FAIL 0 caps 116

These are counts of oriented representative compositions and closing tests after the stated symmetry/dominance reductions, not counts of distinct original graphs. The checker uses only exact integer arithmetic, and emits all retained signatures and maximum tested leaf numbers by order. An independently implemented first version with pre-generated configuration arrays returned the same catalogue and counts.

Sharpness: let H be the eight-vertex 3-edge sum of K4 and K3,3. Substitute a D13 cap at every vertex of H, where D13 is a K2,3 with one hub replaced by a deleted Petersen (equivalently, a rooted K3,3 with the other same-side vertex expanded by P). This is in the factor-tree class: each D13 contributes one K3,3 node and one terminal Petersen factor, and all joins use distinct factor vertices. Each D13 has minimum leaf contribution at least one for every feasible state, and exactly one for every connected state, by the already independently accepted thirteen-vertex block proof. A global tree restricts to valid forests in all eight caps, so has at least eight leaves. Conversely choose any spanning tree of H and realize each corresponding connected state at cost one. Hence ml=8 on n=104, whereas ceil(104/16+1/2)=7; equivalently the maximum removable matching size is 45, versus required 46. The construction uses a different skeleton from the existing order-104 cube example.

## Formal support and limitations

[Lean file](../formal/NestedCaps81.lean), Lean 4.36.0-rc2, strict hasSorry/warning gate: four declarations check the 17 pairs via explicit all-cut connectivity, monotonicity of finite minima, additive shifts of finite minima, and integer-bound monotonicity. The exact enumeration and graph-to-quotient proof are not fully kernel formalized. The finite checker proves no smaller counterexample in the stated recursive factor class, not the unrestricted minimum-order conjecture. Novelty and independent code/proof review pending. Next targets: a finite additive-shift invariant proving an asymptotically sharp bound at all orders; extension to eight-vertex and larger atoms; structural reductions of genuinely 3-edge-indecomposable cubic graphs.
