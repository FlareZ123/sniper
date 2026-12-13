# Exact order-104 threshold for recursive factors through order eight

Author A81, 2026-12-13. Author-level theorem and finite certificates; independent mathematical review and scoped priority review pending. This strengthens the earlier [K4/K3,3 recursive theorem](nested-three-sums-agent81.md), not the unrestricted minimum-order problem.

## Theorem

Let G be a simple 3-connected cubic graph admitting a three-edge-sum factor tree whose internal factors belong to K4, K3,3, the cube, and the Wagner graph (the eight-vertex Möbius ladder), and whose terminal factors may additionally be Petersen graphs. Arbitrary nesting and arbitrary port bijections are allowed. If 10<=n=|V(G)|<=102 then ml(G)<=ceil(n/16+1/2), equivalently the original removable-matching bound holds. The first counterexample order within this class is exactly 104.

The factors K4, K3,3, cube and Wagner are all simple 3-connected cubic indecomposable types through order eight; see the rooted census in [atoms81.py](../sims/atoms81.py). Vertex-deleted Petersen is allowed as a leaf cap, not asserted closed as an internal factor.

## Certificate proof

Use exactly the fourteen-state augmented-leaf signature and quotient forest min-plus composition of the earlier theorem. A catalogue entry (m,s) means a cap of actual size M>=m and signature coordinatewise <=s after an allowed permutation of its three ports. This is a conservative upper-bound abstraction; entries do not need a realizing graph. For every coordinate, the quotient forest configurations determine a minimum of sums of child signature coordinates. Thus child coordinatewise domination implies parent coordinatewise domination, and certified smaller sizes add.

The supplied [115-entry catalogue](../sims/finite_seed1.txt) contains the literal ordinary cap (size 1) and the literal vertex-deleted Petersen cap (size 9). Port permutations are enumerated as before. It was obtained from the earlier exact 116-profile catalogue by adding four profiles discovered at cube transitions (sizes 15,45,71,97), then discarding profiles dominated by a no-larger profile. Its provenance is not needed for the induction: the following finite closure test is sufficient.

For each of the four factors delete a root and enumerate all feasible quotient forest state assignments exactly. The root-deleted factor has K=3,5,7,7 children. For every tuple of catalogue entries and port orientations of total size w<=99, verify that its min-plus output is dominated by an oriented catalogue entry of size <=w. All states are indexed as in the previous theorem.

The [C++ checker](../sims/finite_atoms81.cpp) uses the earlier exact forest generator and FastEval. It partitions the catalogue into 36 groups using the five shifted rays only as a grouping heuristic. Every catalogue entry belongs to a group, including any not covered by the rays, and the group envelope is the coordinatewise maximum over the actual oriented members, with minimum size over its members. Consequently a passing pessimistic group transition dominates every actual member tuple at its actual total size. On a failure it enumerates all actual members and all port orientations within the size budget; no unresolved group is silently omitted. Group assignments related by a root-fixing automorphism of the factor need only one representative, since all port orientations are available independently, the root port permutation is also allowed, and the candidate sets are port-invariant. State-column merging is used only for the pessimistic group costs where it preserves every row cost; actual fallback retains the full exact configuration set. Every passing finite coordinate uses a feasible configuration of cost at most the accepted bound. Candidate profiles of no larger size that dominate other candidates can safely replace them. The 1000 sentinel is infinity; all finite costs and all accepted finite thresholds are far below it.

Results (the two order-eight rows are Wagner and cube respectively):
 
| Root-deleted factor | Forest configurations | Group representatives | Exact oriented fallback cases | Failures |
|---|---:|---:|---:|---:|
| K4 | 216 | 974 | 100445 | 0 |
| K3,3 | 3027 | 18066 | 1946830 | 0 |
| Wagner | 40089 | 955725 | 21847246 | 0 |
| Cube | 39285 | 333006 | 12805936 | 0 |

Induct on the rooted factor tree. Whenever the actual cap size is <=99, each child cap is also <=99, and its abstraction has size no larger than the actual child size. Composition is thus among the certified tuples. The base cases are the ordinary and Petersen caps. This proves catalogue domination for every rooted cap of size <=99, not merely those with a bounded number of factors.

If a graph of order <=102 has a nontrivial factor-tree edge, cut there. Both cap sizes are at least 3 and at most 99. The [closing checker](../sims/finite_close81.py) evaluates every catalogue pair of size sum <=102, allowing all oriented choices, via the same 17 feasible glue-state pairs. It finds 16,894 oriented pair cases and zero violations of max(2,floor((m1+m2+23)/16)). This bound is nondecreasing in the certified total size, and for actual graph order n>=10 equals ceil(n/16+1/2). Graphs consisting of a single factor satisfy the inequality directly (the only allowed single factor of order >=10 is Petersen, which has a spanning path). This completes the exclusion.

The already proven all-D13 expansion of the eight-vertex K4/K3,3-sum skeleton attains ml=8 at n=104, with required original bound 7. It belongs to this enlarged recursive class. Thus the threshold is sharp.

## Reproduction

From sims/:
```sh
g++ -std=c++17 -O3 -Wall -Wextra -Werror finite_atoms81.cpp -o finite_atoms
python3 atoms81.py 8 | ./finite_atoms finite_seed1.txt 3 99
python3 finite_close81.py finite_seed1.txt
```
All four C++ rows must have bad=0, unique=0, and the Python run must show closing=16894, bad=0. The catalogue's finite exact checker uses the analytic signature recurrence; it is not an end-to-end Lean proof. The earlier Lean monotonicity and glue lemmas remain applicable.

Internal Petersen and the other order-ten factors are not included in this exact finite-threshold result; the distinct all-order coefficient 1/13 theorem through order twelve does include them. Unrestricted minimum order remains open. No original-problem count change.
