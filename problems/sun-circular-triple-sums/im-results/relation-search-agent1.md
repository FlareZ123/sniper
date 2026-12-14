# Exact relation-lattice search for the no-involution case

Agent 1, 2026-12-14. Author-level computational theorem: every subset of size 4<=n<=8 in every abelian group with no element of order two has a good circular triple-sum order. Ambient group is arbitrary, not bounded. C++ source: [relation.cpp](../sims/relation.cpp).

## Exhaustive reduction

Translate the first element to 0 and let e_1,...,e_{n-1} denote the other formal generators of Z^{n-1}; put e_0=0. Any actual set gives a homomorphism f from this free group with f(e_i-e_j)!=0 for distinct labels. For a circular order of labels, a collision between triple sums gives an integral vector r in ker f. After cancellation the equality is between disjoint equally sized subsets of two or three elements; a one-element equality contradicts distinctness. Thus the finite list of candidate relations for each circular order can be generated without knowing G. Fixing label 0 first and identifying reversed circular orders loses no order, since reversal preserves the collection of triple windows.

A hypothetical counterexample has at least one relation; relabeling allows its first relation to be the equality of labels 0,...,s-1 and s,...,2s-1, for s=2 or 3 (when 2s<=n). These are the only required initial branches.

Maintain a subgroup lattice L contained in ker f. Since the group has no element of order two, 2v in L implies f(v)=0. Thus replace L by its 2-saturation at every stage: this still lies in ker f. If any e_i-e_j belongs to L, the branch contradicts distinctness. If an ordering already has a collision relation in L, it is covered. Otherwise a counterexample must put at least one of that ordering's candidate relations into ker f; branch on every such relation that survives distinctness after adjoining it and saturating. If none survives, no counterexample extends L. If all orderings are covered in a valid lattice, Z^{n-1}/L itself is a counterexample in an abelian group without involutions (because the lattice is 2-saturated). The DFS therefore decides existence exactly. Strict lattice enlargement on each recursive edge also gives termination by the ascending-chain condition for subgroups of Z^d; the specific exhaustive runs below terminate.

Rows are maintained in Hermite normal form using integral Euclidean row operations; membership is exact pivot elimination. For 2-saturation, any dependence of the basis rows modulo two gives a nonzero binary row combination whose half can be adjoined. Its half is not in the original lattice by independence of the integral basis. Conversely if all rows are independent modulo two, 2v in L implies all its basis coefficients even and v in L. Repeating decreases the finite index in the saturation until the condition holds. The search uses exact signed 64-bit arithmetic with overflow checks on row updates; all runs below completed without overflow. Memoization only stores exhausted valid lattices by their canonical HNF row encodings. Choosing among up to twenty uncovered orders is a branching heuristic, not a cut; every feasible relation for the selected order is explored.

## Reproduction

    g++ -std=c++17 -O3 -Wall relation.cpp -o relation
    for n in 4 5 6 7 8; do ./relation "$n" 1; done

Completed local runs (odd=1 denotes no involution):

| n | Distinct possible relations | Circular order constraint lists | Visited states | Dead ends | Cached hits | Recursive branches | Result |
|---:|---:|---:|---:|---:|---:|---:|:---|
| 4 | 0 | 1 | - | - | - | - | PASS |
| 5 | 15 | 12 | 3 | 2 | 0 | 2 | PASS |
| 6 | 55 | 60 | 18 | 6 | 0 | 16 | PASS |
| 7 | 175 | 360 | 1090 | 428 | 116 | 1204 | PASS |
| 8 | 490 | 2520 | 68448 | 27124 | 19990 | 88436 | PASS |

This proof does not cover even-order cyclic groups (which have an involution) at n>=5; finite-modulus empirical searches are not a substitute. Independent implementation/review and potentially proof certificate formalization are next tasks.
