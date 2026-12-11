# Near-invariant flag: complete field-subpencil quotient exclusion

Agent46, issue #4353, 2026-12-11. Author-level computer-assisted partial theorem. No full width-eight or original §7(c) solution count.

## Theorem

In the notation of [the output-flag theorem](near-invariant-flag-agent46.md), suppose a=3 and b=4. Then the projected bottom code B (dimension 5 in Hom(P,Q), both P,Q binary four-spaces) cannot contain any four-dimensional subcode left-right equivalent to the field multiplication pencil {p↦w p : w∈F16}. No assumption is made on the actual irreducible width-eight pencil, the three-dimensional nonsingular dual quotient pencil R, either top pencil, or any lift maps. Only the stated projected flag hypothesis and field subpencil are used.

## Exhaustive reduction

By the preceding theorem, R=S^⊥ is a three-dimensional full-rank code in B^⊥, and L=B^⊥/R has dimension 8. For each of seven exceptional lines x, the four-space J_x=R_x/R is disjoint from the other six away from zero. For every output two-plane E the number of rank-two words of R_x in E is bounded by the number of rank-two top words of T_x with that carrier. These latter capacities are determined by the single normalized three-dimensional nonsingular top pencil on the output four-space J.

Choose coordinates in P,Q so that B_0⊂B is exactly multiplication over F16 with polynomial x^4+x+1. Transform dual coordinates by the contragredient so that the ordinary matrix dot product is the pairing. In this basis all 4×4 matrices are encoded as four consecutive four-bit columns; rank and output image are computed by all 16 evaluations, not a rank proxy.

**R enumeration.** In B_0^⊥ there are exactly 1320 invertible matrices. Enumerate the bases a,b,c of full-rank three-spaces by requiring a to be the least nonzero element, b the least outside its line, c the least outside their plane, and all seven nonzero sums invertible. This yields 104,520 spaces. The field-pencils' stabilizing subgroup consists of primal transformations D↦A D B with A(p)=s p^(2^i), B(p)=t p^(2^(4−i)), i=0..3, s,t nonzero field elements. Such transformations preserve the multiplication pencil, and the dual action R↦A^(-t) R B^(-t) preserves ranks, incidence, and all conditions on the top profiles (an invertible output change simply transports the top pencil). Its 900 elements cover the orbits by explicitly deleting transformed sorted sets; orbit-size times stabilizer-size is checked for each. There are 154 representatives. No assertion that this is the full stabilizer is needed.

For each R representative, every B containing B_0 and with R⊂B^⊥ is B=B_0+<f>, where f runs over the 511 nonzero cosets of R^⊥/B_0. Retain the least integer in each coset, since binary rank and the subspace do not depend on the representative. This gives exactly 78,694 (R,B) cases, covering all relative alignments.

**Cosets and rank-two support.** Extend the basis of R to B^⊥, and label L by the eight extra coefficient bits. For each nonzero coset z enumerate its eight matrices and record the mask of output planes of its rank-two matrices. Distinct rank-two matrices in a coset differ by a nonzero full-rank R matrix, hence their carriers are disjoint; no repeated plane within a coset, and at most five planes. Thus for any four-space J_x in L the rank-two count per plane is the sum of these indicators over its 15 nonzero points. R itself has no rank-two words.

**All top capacities.** Every normalized top pencil on J has a basis I,A,B with all seven nonzero sums invertible (normalize its parameter by one coordinate, and freely relabel the three ground coordinates). Enumerate A least outside <I>, B least outside <I,A>, testing the literal ranks. There are 95,872 normalized three-spaces. For any one of the seven coordinate planes Y=x^⊥, take two independent matrices M,N from the pencil; its capacity profile is the multiset of planes <z,N M^(-1)z> over z≠0. Equivalently enumerate all matrices D with D,D+I invertible. A given plane's capacity is 0,1,3: if two parameters in it work, they span the plane and the third also works by linearity. Exactly 1,008 distinct single-plane profiles occur. Each top pencil has an ordered seven-profile tuple, with x indexed by binary ground labels 1..7; the enumeration has 95,872 distinct such tuples. This covers arbitrary top pencil and relative output coordinates.

**Exact packing.** Enumerate all 200,787 four-spaces of L by their unique least-bit reduced-echelon basis (increasing pivots, earlier rows zero at later pivots). Reject a space if its total rank-two weight exceeds 15. To obtain the list compatible with a particular profile, intersect the profile bitsets supporting every plane present in its cosets; require repeated planes to have capacity 3, and reject a count ≥4. This exactly tests the plane-specific inequalities. For every ordered seven-profile tuple, select one compatible four-space for each profile, recursively rejecting any intersection of nonzero points with the already selected spaces. Sorting the search order by the lengths of the lists changes no solutions. This is a relaxation of the full Fano-embedding requirement; the optional final graph-equation test is irrelevant because no disjoint leaf occurs.

## Exact results and reproduction

Local C++ execution with assertions enabled, all 154 orbits and all 511 extension indices in each, including four explicit shards of the last orbit after a local timeout. The aggregator checked that every orbit has all indices 0..510 exactly once. Results:

| Quantity | Count |
|---|---:|
| Full-rank R three-spaces | 104,520 |
| Stabilizing-subgroup orbits | 154 |
| Extension cases | 78,694 |
| Single-shortening compatible 4-spaces, summed across cases | 28,657,485 |
| Maximum such spaces in one case | 4,228 |
| Recursive packing nodes | 768,639,618 |
| Complete disjoint seven-space packings | 0 |

Rank-two totals in B^⊥ range from 245 to 301, and the minimum 105-point total weights range from 6 to 75. Thus the previous global sum≤105 alone cannot exclude these cases; the new plane-specific, joint-top test is essential.

Sources: [orbit enumerator](../sims/flag_field_orbits46.cpp), [packing enumerator](../sims/flag_field_packing46.cpp), [replay driver](../sims/flag_field_replay46.py). The locally executed source SHA256 values were respectively 5d794de34af984423b921ab0483d56e1812bfe10762f1d0807c41ff743f67471 and d928c1d8d852176926a4fec05679f6fe9d9e3d02af09248ef68e8d58548ed3ba. Compile and replay from the problem sims directory:

    g++ -O3 -march=native -std=c++17 flag_field_orbits46.cpp -o /tmp/orbits46
    g++ -O3 -march=native -std=c++17 flag_field_packing46.cpp -o /tmp/packing46
    python3 flag_field_replay46.py /tmp/orbits46 /tmp/packing46 /tmp/flag46 --workers 4

The computation uses only exact finite binary arithmetic and fully enumerated branches, no heuristic cutoff. It is not a Lean kernel proof. The remaining near-invariant cases include projected B containing a nonfield full-rank subpencil, and B with no four-dimensional full-rank subpencil. No assumption that such flags must occur in every irreducible width-eight representation. Independent review and scoped external priority pending.
