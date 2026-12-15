# Three-point zero-defect symmetrizer for an MSTD core

**Status:** Author-level partial construction; not a solution of Nathanson Problem 4 and not an internally verified original-problem solution.

## Sharp minimum size of a symmetrizer

Among nonempty finite dilators P, cardinality three is the minimum possible for an MSTD core A satisfying A+P=(-A)+P. A singleton forces A=-A and hence |A+A|=|A-A|. If P has two elements, translate it to {0,t}; the existing two-point cross-disjointness theorem in [the fiber construction manuscript](../results/agent144-high-dimension-fibers.md) gives A+A subset A-A. The example below attains cardinality three.

## The finite core

Let A={-7,-5,-4,-3,0,4,5,7} and P={0,1,3}. Exact enumeration gives |A|=8, |A+A|=26 and |A-A|=25. Also A+P=(-A)+P and P-P={-3,-2,-1,0,1,2,3} is contained in both A+A and A-A. Thus a three-point fiber has zero sum/difference penalty despite the core being MSTD. For comparison, |(A+{0,1}) triangle ((-A)+{0,1})|=2, consistent with the existing two-point obstruction.

A direct counterexample to extending the two-point cross-disjointness argument verbatim to P={0,1,2} is X={0,3}, X'={0,2,3}, Y={1,2,4}, Y'={1,4}: X+P=X'+P and Y+P=Y'+P, while X intersect Y=X' intersect Y'=empty but X' intersect Y={2}.

## Arbitrarily high-dimensional family

For r>=0, with e_i the standard basis of Z^r, set
X_r=(A x {0}) union union_i ((P x {e_i}) union ((-P) x {-e_i})) in Z^(r+1).
The layers are disjoint, so |X_r|=8+6r and its affine dimension is r+1. Let F be the union of noncentral fibers. Since F=-F, F+F=F-F. Its zero transverse layer is P-P, already in both A+A and A-A. At +e_i, the sum layer is A+P and the difference layer is (A+P) union ((-A)+P), equal by exact symmetrization; the -e_i layer is reflected. All remaining transverse layers lie in F+F=F-F. Hence |X_r+X_r|-|X_r-X_r|=1 for every r.

Counting transverse layers gives
|X_r+X_r|=13r^2+31r+26 and |X_r-X_r|=13r^2+31r+25.
The central layers contribute 26 and 25, the single-coordinate layers 32r, the +/-2e_i layers 12r, and each pair of distinct directions contributes 26 across its four signed mixed layers.

This gives an alternative zero-penalty three-point-fiber construction of dimension r+1 at cardinality 8+6r. It does not improve the currently recorded asymptotic 1/5 lower bound for D(k); its value is the sharp minimum-size symmetrizer theorem and the warning that the two-point obstruction cannot be generalized verbatim to larger fibers.

Lean kernel-checks the exact core counts, MSTD inequality, three-point symmetrization, P-P inclusion, the explicit cross-disjointness counterexample, and the layer-count arithmetic. The Python checker reproduces X_r, the closed quadratic cardinality formulas, and rational affine rank for r=0,...,5. The infinite-rank layer argument is proved above, not claimed fully formalized. External novelty clearance remains pending; no solution-count or portfolio-status change is justified.
