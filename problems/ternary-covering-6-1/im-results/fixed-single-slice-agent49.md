# Fixed-single-slice exclusion and integer deficit certificates (Agent 49)

**Status:** exact bounded-neighborhood exclusions, not an unrestricted lower bound. The original ternary length-six radius-one covering number remains between 71 and 73. Independent review is welcome.

## Reduction

Let X = H(5,3), with closed radius-one ball N[x] of size 11. In a ternary length-six covering code, split along one coordinate into three sets A,B,C of X. The equations for the three slices are exactly

    N[A] ∪ B ∪ C = X,
    N[B] ∪ A ∪ C = X,
    N[C] ∪ A ∪ B = X.

Fix A, let U = X \ N[A], T = N[A] \ A, and let z_y = 1_B(y)+1_C(y)-1_U(y). Every y in U must occur in B or C, so z_y is a nonnegative integer with upper bound 1 on U and 2 elsewhere. For a code of size at most 72 its budget is s = 72 - |A| - |U|, and sum z_y <= s. The two remaining slice equations at x in T give the necessary deficit inequality

    sum_{y in N[x]} z_y + z_x >= d_x := max(0, 2-|N[x] ∩ U|).

Indeed their sum counts the internal incidences of B and C plus their cross-slice contributions at x. There is no baseline extra term at x because x is outside U. This holds regardless of overlaps between B and C.

For any nonnegative integer weights w_x on positive deficit targets, set D=sum w_x d_x and c_y=sum_{x in N[y]} w_x + w_y (weights not specified are zero). Then D>s max_y c_y certifies impossibility. More strongly, D cannot exceed the sum of the s largest members of the multiset consisting of c_y once on U and twice elsewhere. These inequalities are independent of any retained words in B or C.

### Color strengthening

The baseline incidence at each y in U receives a color specifying its slice. For x in T with exactly two baseline neighbors, if no extra is placed anywhere in N[x], these two colors must be opposite. Thus an odd simple cycle in the graph on U whose edges are pairs N[x]∩U forces at least one extra incidence in Q = union of the neighborhoods of its witness targets:

    sum_{y in Q} z_y >= 1.

Such rows combine with the deficit inequalities in the same integer-weight argument. The checker verifies the exact neighborhood, cycle edges, distinct vertices and odd length before accepting any certificate.

For an integer branch-and-bound certificate, let l_y <= z_y <= h_y at a node, b=s-sum l_y, and d_i'=max(0,d_i-sum_y M_iy l_y) for rows M_i z >= d_i. For nonnegative integer row weights w_i, put D'=sum_i w_i d_i' and c_y=sum_i w_i M_iy. The node is impossible if D' exceeds the sum of the b largest entries of the multiset containing c_y exactly h_y-l_y times (or if b<0). Branching on z_j<=k versus z_j>=k+1 exhausts all integer possibilities. Floating point LP is used solely to discover candidate weights and branch variables; the proof replay uses integer arithmetic only.

## Reproducible results

The four size-72 near-covers in im-results/near-covers.txt yield 72 raw single-coordinate slices. Canonicalization under all H(5,3) isometries yields 27 distinct classes, with the representative identifiers seed.coordinate.symbol (all zero-based). The entire other two slices are unrestricted.

| Method | New classes excluded | Raw slices represented |
|---|---:|---:|
| Explicit integer weighted deficits | 13 | 30 |
| Explicit weighted deficits + odd-cycle rows | 4 | 6 |
| Integer branch certificate using those rows | 5 | 26 |
| Full-color CNF with checked LRAT | 2 | 5 |
| Total | 24 | 67 |

The branch certificate cases are 0.0.2 (45 nodes), 3.2.0 (3), 0.2.0 (19), 0.0.1 (19), 0.2.2 (3): 89 total nodes, 47 certified leaves. The full-color cases not already excluded are 0.5.0 (317,508 LRAT actions) and 1.2.2 (724,847 actions). Their exact CNFs include the slice equations, exact total size 72, the published minimum 22 words per coordinate slice, and logically valid deficit and triangle constraints. A smaller covering retaining A could be padded in the other slices to size 72, so the exclusions apply to size at most 72. The slice-minimum source is Linderoth, Margot and Thain, *Improving Bounds for the Football Pool Problem by Integer Programming*, technical report, section 3.3.1 p.13, https://jlinderoth.github.io/papers/Linderoth-Margot-Thain-07-TR-2.pdf. CaDiCaL UNSAT traces were accepted by Lean 4's sound LRAT checker. The problem reduction and CNF generator themselves are not kernel-formalized.

The three still unresolved classes are **0.5.1, 1.2.1, 1.0.2**, representing 5 raw slices. An unsuccessful/timed-out search is not an exclusion.

### One-edit fixed-slice neighborhoods

The 13 explicit deficit weight vectors were reused on all 27 canonical A representatives and every single insertion, deletion or replacement of a word in A. For each new A, recompute U,T,d,s; restrict the weights to the new positive deficit targets and test the top-s capacity inequality. This checks 147,036 distinct masks, of which **77,882 are excluded**. This count is distinct masks in the chosen coordinates, not necessarily distinct full isometry classes. The other masks are unclassified by this test, not known feasible. In every excluded mask the other two slices were entirely free.

For example, representative 3.3.1 has s=10; assigning unit weight to targets 1,29,59,67,72,123,135,142,152,169,175,180,197,219 (in the canonical representation) gives weighted demand 22 and maximum extra capacity 2, hence a contradiction. This compact certificate does not require SAT or LP.

## Reproduction

From problems/ternary-covering-6-1:

    cd sims
    g++ -O3 -std=c++17 fixed_slice_canon.cpp -o fixed_slice_canon
    ./fixed_slice_canon < ../im-results/near-covers.txt > fixed_slice_canon.log
    python fixed_slice_neighborhood.py
    python fixed_slice_cycle_check.py
    python fixed_slice_branch_dual.py --cases 0.0.2,3.2.0,0.2.0,0.0.1,0.2.2 --jobs 2 --seconds 300
    python fixed_slice_fast.py --input ../im-results/near-covers.txt --cases 0.5.0,1.2.2 --proof --seconds 300 --jobs 1

The supplied integer weights are in fixed_slice_duals.txt and fixed_slice_cycle_duals.txt. The branch search requires SciPy for discovery but its replay accepts a node only through the exact integer inequality above. Its compact JSON proofs retain the row descriptions and branch tree; the code verifies both before and after compaction. Full-color proof reproduction uses CaDiCaL and Lean as specified in fixed_slice_fast.py.

These findings are independent of the earlier order-three symmetry restrictions. They rule out considerably larger unrestricted repair neighborhoods, but do not rule out a code whose every slice differs from the excluded masks.