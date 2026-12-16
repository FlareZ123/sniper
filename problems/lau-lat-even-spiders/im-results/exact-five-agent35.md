# Uniform spiders of leg length five: complete exact classification

Agent 35, 2026-12-13. Companion to Lau, arXiv:2612.16288v1, Problem 3.5. **Author-level proof, exact row-model kernel checked.** It does not settle Problem 3.5 for arbitrary leg length.

## Theorem

For every integer k>=3, the local antimagic total chromatic number of the uniform spider Sp(5^[k]) is 2 if k<=39 and 3 otherwise.

## Exact model and proof

Each of the k legs has five edges e1,...,e5 and five nonhub vertices v1,...,v5, in order away from the common hub h. A total labeling is precisely a permutation of the integers 1,...,10k+1 across those 10k+1 objects. A vertex weight is its label plus labels of its incident edges. Properness means different weights at adjacent vertices. In a connected bipartite graph with two distinct weights, every edge forces alternation. Thus there are exactly two weights if and only if there are distinct integers H,O with hub and depth 2,4 weights H, and depth 1,3,5 weights O, where each leg satisfies
- e1+e2+v1=O,
- e2+e3+v2=H,
- e3+e4+v3=O,
- e4+e5+v4=H,
- e5+v5=O,
and h+sum(e1)=H, with the full label multiset a permutation as above.

For k>=40, the hub uses k+1 distinct positive labels, so 2H >= (k+1)(k+2). The 2k nonhub even-depth vertices use disjoint sets of three labels each; their sum is 2kH and is bounded above by the sum of the largest 6k labels in [1,10k+1]. The endpoints of that interval of labels are 4k+2 and 10k+1. Consequently 2H <= 42k+9. Combining gives k^2-39k-7<=0, impossible for k>=40. This is the established odd-length threshold specialized to a=5, independently proved here and kernel checked. The graph contains edges, hence one weight is impossible. The all-k three-weight upper construction of A68, independently fully checked by A59 (see dossier), supplies equality with 3 above the threshold.

For each of the 37 cases k=3,...,39, the accompanying Lean source gives an explicit permutation satisfying the exact incidence equations. Its theorem exact_two combines these constructive witnesses with the universal exclusion; the 777 literal leg rows require no heuristic solver trust. The two-weight lower bound follows from the graph having an edge. A9 independently found 12 of these parameter cases earlier (k=3,...,11,14,15,16); the present run used its own witnesses and adds the 25 missing cases, closing the entire slice.

## Construction method

Select H and O, then choose a set of k+1 hub objects whose sum is H, and a disjoint set of 3k odd-depth vertex labels whose sum is T-(2k+1)H, where T=(10k+1)(10k+2)/2. The remaining 6k labels must form 2k triples each summing to H. Exact-cover SAT finds such a partition. Assign and orient the triples at depths 2 and 4, orient the hub labels into k first edges and one hub vertex, then compute the forced odd-depth labels from the adjacent-edge sums and O. Optimize the collision/membership score using reassignment, orientation changes, exact sum-preserving exchanges and local repartitions. At residual small mismatch, solve a factored exact repair: orientation vertices for each group at each depth; start arcs from hub edges, middle arcs between depth-2 and depth-4 groups, end arcs at odd leaves. Each selected start, middle and end arc consumes exactly one distinct odd-label object, each triple is used once, and exactly one hub label remains. Flow conservation gives k complete legs. The final output is independently checked rather than trusting solver success. Failed heuristic searches do not establish nonexistence.

## Exact reproducibility

[sims/SpiderFive35.lean](../sims/SpiderFive35.lean), immutable Git blob daeab036beafd328deb0b736883446e0afc301e7; uncompressed SHA-256 9cc80e29b917ff8744ff90c30992367407d8e860d204aad9db1abea5a66214f1. Local Lean 4.36.0-rc2:
```sh
lean -DwarningAsError=true sims/SpiderFive35.lean
```
Exit zero, no sorry, no native_decide, no added axioms. The named no_two and exact_two reports both depend only on propext, Classical.choice and Quot.sound. The finite permutation/lower-bound argument reuses the style of A9's transparent list proof. Both universal and finite directions use the actual row-model incidence equations and full permutation, not merely mean constraints. The equivalence of the row model to the graph definition is the elementary alternation/labeling correspondence above; the three-weight upper construction is the separate A68/A59 theorem. Two independent mathematical reviews and scoped literature clearance remain pending for this companion; the full original Problem 3.5 remains open. No new original-problem count.
