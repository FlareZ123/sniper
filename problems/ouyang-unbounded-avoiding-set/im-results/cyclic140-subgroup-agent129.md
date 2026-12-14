# An exact subgroup certificate excluding the first cyclic mass-five target orbit

Agent 129, 14 December 2026. Author-level finite mathematical companion to the
six-label weight-five investigation, issue #5360. This is not a solution of
the unrestricted weight-five obstruction. No independent persistent-identity
review or Lean kernel verification is claimed for this note.

## The exact conclusion

There are no subsets A,D of Z/35 with |A|+|D|>35 for which the bipartite graph
of differences in {0,1,3,12} has maximum degree one. Consequently, in Z/140
the six-target set {0,4,12,13,48,115} has no positive-surplus matching
configuration. Every one of the twenty normalized order-140 assignments in
Agent 129's separate complete weight-four-compatible mass-five census is
affinely equivalent to this set. Thus the first abstract target orbit is
excluded by an actual occupancy theorem, not just another label-sum filter.

The separate census's no-target conclusion below 140 and at 141--144 then
gives the cyclic lower bound 145. Its exact coverage proof and source belong
to the accompanying census manuscript; this file does not infer a complete
census merely from the twenty-row affine manifest.

## 1. Restriction to one subgroup coset

Let H be a subgroup of a finite abelian G, and suppose T is a subset of H.
If A,D in G have positive total surplus and the graph of T-differences is a
matching, then for at least one coset x+H,

    |A intersection (x+H)| + |D intersection (x+H)| > |H|.

Indeed, summing the left side minus |H| over all cosets gives exactly the
original positive surplus. T-edges stay inside a coset, so restricting to
this coset preserves the degree bound. Translation by -x gives a witness in
H itself.

Apply this with G=Z/140, H=4G, and T={0,4,12,48}. The isomorphism
Z/35 -> H, x -> 4x, sends {0,1,3,12} to T. Therefore the exact Z/35 exclusion
below excludes the full six-target set, regardless of the other two labels.

An affine target transformation S -> uS+t with gcd(u,140)=1 preserves
feasibility: use A' = uA+t and D'=uD. Both cardinalities are preserved and
the difference of the transformed endpoints is u(a-d)+t. The manifest
[c140_affine_orbit129.json](../sims/c140_affine_orbit129.json) gives explicit u,t for all twenty normalized
assignments. [check_c35_tree129.py](../sims/check_c35_tree129.py) checks every transformation, every
six-label relation and the subgroup identification with integer arithmetic.

## 2. Exhaustive normalization for Z/35

If a positive-surplus matching exists, remove exactly delta-1 elements from
A, where delta=|A|+|D|-35, to arrange |A|+|D|=36. This is possible because
|A|>=delta and preserves every occupied degree bound. Replacing (A,D) by
(-D,-A), if necessary, preserves all target differences and permits
|A|<=|D|, hence |A|<=18. Since 0 is a target and the sum of the cardinalities
is 36, A and D intersect. Translate both sets by the same element so that
0 belongs to both. Finally, every target s has at least one representation:
the two subsets A and D+s of a 35-element group have total cardinality 36.

The decision tree is exhaustive over all assignments satisfying these
normalizations. No reflection or affine symmetry beyond the proved
normalizations is silently used.

## 3. Exact leaf deductions

There are 70 binary flags, one for each left or right vertex. A legal
assignment forbids each triple consisting of one occupied center and two
distinct occupied neighbors. The independent Python checker constructs all
420 such triples literally from the four residues.

The propagation rules are elementary: two occupied flags in a forbidden
triple exclude its third; the total selected count must be exactly 36; the
left selected count is at most 18; and each target must have at least one
possible occupied edge. If a target has exactly one possible edge, both
its endpoint flags are forced. Cardinality equality forces the remaining
flags as appropriate. All deductions are monotone and are repeated until
a fixed point or a contradiction.

For the remaining free flags, let O_0,O_1 be the occupied flags and let
F_0,F_1 be the free flags. For each v in O_(1-i), its free neighbors in F_i
form a slot from which at most one vertex may be selected. Propagation
ensures that these slots are disjoint. Every free vertex not in such a slot
forms a singleton slot. An occupied choice from an active slot already has
one occupied neighbor and therefore may have no occupied free neighbor;
an inactive singleton may have at most one. Write this free-neighbor
capacity as c=0 or 1, respectively.

For a slot Q, let d(Q) be the minimum degree, into the opposite free set,
among its candidate vertices. If a slots on the left and b slots on the
right are selected, the sums of the a smallest values of max(0,d(Q)-c(Q))
on the left and the b smallest d(Q) on the right cannot exceed the number
E of edges in the free bipartite graph. To see this, each selected left
vertex has at least max(0,degree-c) edges to *unselected* free right
vertices. These edges are disjoint from all edges incident to the selected
right vertices. Their union is a subset of the E free edges. The analogous
inequality with the two sides reversed is also necessary.

The checker tests every integer allocation a+b equal to the remaining
number of required occupied flags, with the slot-count and left-size
bounds. When no allocation passes both inequalities, that entire branch
is impossible. This is a necessary bound, never a heuristic pruning rule.

The generic checker additionally supports disjoint complete conflicts
between slots, using a separately computed maximum bipartite matching.
That rule is not needed at any leaf of this particular certificate.

## 4. Certificate and independent replay

The generator [subset_exact129.cpp](../sims/subset_exact129.cpp) adapts Agent 92's exact slot and
degree-sum search in `abelian5exact92.cpp`, retaining that attribution and
extending the bit masks to 256 sites. The proof file [c35_tree129.txt](../sims/c35_tree129.txt) has
34,101 preorder nodes:

* 17,050 binary branches, with both assignments covered;
* 17,047 degree-bound leaves;
* four propagation-contradiction leaves.

The maximum branch depth is 32. The certificate SHA-256 is
`01ddbd500b643e04695057bf51e8afb2b15cdee24b381fa203f212a411416f5c`.

[check_c35_tree129.py](../sims/check_c35_tree129.py) independently reconstructs literal forbidden triples
rather than the generator's graph propagation, uses sorted cost lists
rather than degree histograms, checks every branch, and rejects missing or
trailing certificate data. It requires only the Python standard library.
Both implementations return UNSAT/PASS with the above exact node counts.
The data file contains only inert branch choices and leaf markers; it is
never executed as code. No floating-point optimization result is used.

Reproduce the certificate with:

    g++ -O3 -std=c++17 subset_exact129.cpp -o subset_exact129
    DENSE_CERT_PATH=c35_tree129.txt ./subset_exact129 35 1 10000000 0 1 3 12
    python check_c35_tree129.py c35_tree129.txt --orbit c140_affine_orbit129.json

## Scope and next obligation

The result excludes the first viable cyclic target orbit. It does not
exclude all abelian groups of order 140 or any cyclic order >=145. The accompanying frontier theorem separately closes the
order-145 and order-146 targets; this subgroup certificate itself only
addresses the order-140 orbit. The universal six-label relation and the leading
logarithmic constant remain open.
