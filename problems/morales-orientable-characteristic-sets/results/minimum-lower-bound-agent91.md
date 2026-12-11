# Morales Q5.1: exact exclusion through eight elements

**Computational theorem (complete local replay; independent review requested):** every orientable field-representable matroid on at most eight elements is representable in characteristic zero. The same holds for rank or corank three through nine elements. The minimum in Q5.1 therefore lies in {9,10} by the [ten-element example](tipless-spike-10-agent91.md). Only rank four on nine points and its dual remain.

## Exhaustiveness

The [normalization and minimality proof](../sims/characteristic_scan91.md) reduces a smallest counterexample to simple, cosimple, 3-connected rank 3 or 4 after duality. Within rank <=3 the same argument works: both summands of a 2-sum have rank <=3 since ranks add minus one.

The local generation is independent of the catalogue. A simple rank-three matroid is determined by rich lines (size >=3); all other pairs form two-point lines. In a simple rank-three same-rank extension, the old lines containing the new point form a family of pairwise disjoint lines. Conversely every such family extends to the new point; distinct rich lines still meet in at most one point. Add near-pencils from rank-two deletions separately. For rank four use Crapo's modular-cut theorem, as stated in Mayhew--Royle, JCTB 98 (2008), 415--431, Theorem 2.1, DOI 10.1016/j.jctb.2007.07.005: same-rank simple extensions are modular cuts containing E and no rank-0/1 flats. Branch each eligible rank-2/3 flat in/out; inclusion forces supersets, selected modular pairs force their meet, exclusions force subflats out. Rank(S+new)=rank(S) iff closure(S) belongs to cut, else rank(S)+1. Add rank-three deletions with a new coloop separately. Induction from U(3,3) and U(4,4) proves coverage. Isomorphism uses exact colored bipartite graph matching on rich lines or nonbasis r-subsets; WL hashes only bucket. A second generation used full hyperplane graphs for rank four, with identical counts.

Generated simple matroids: rank 3 n=3,...,9: 1,2,4,9,23,68,383; rank 4 n=4,...,8: 1,3,11,49,617. Exactly Mayhew--Royle Table 2 (indexed article inspected, screenshot unavailable). Retain r<=n/2, pair rank 2 and complement rank r, connectivity function >=2 on every partition with both sides of size >=2.

## Certificate types

The determinant scanner's universal elimination and generic rational branch are proved in [algorithm notes](../sims/characteristic_scan91.md). All no-field cases here follow from universal elimination without division by nonunit scalars. Successful rational branches give genuine characteristic-zero representations; failed branches never prove absence. In each remaining characteristic-zero case, the universal residual has exactly one equation f=0. Remove every factor shared with an inequation g or variable via exact gcd and quotient in Q[x]. If a nonconstant factor remains, take any irreducible factor h and the fraction field of Q[x]/(h), making f zero but every inequation nonzero. No Groebner solver needed.

Independent sign checker: one bit per basis; every two-term GP relation gives an affine XOR equation. The three-term relation demands that the first product differ from at least one of the others. Sorting parity is common across products. Reorientation and global sign act by basis incidence vectors augmented by a constant coordinate, so fixing signs on a maximal independent set of such vectors is WLOG. Gaussian elimination detects inconsistent equations, or forces both three-product differences zero. In all 42 excluded cases this gives contradiction with no branching, independently of CaDiCaL.

| n | rank | Char0 Laurent | Char0 rational | Char0 single equation | No field | XOR | GP |
|---:|---:|---:|---:|---:|---:|---:|---:|
| 6 | 3 | 5 | 0 | 0 | 0 | 0 | 0 |
| 7 | 3 | 17 | 0 | 0 | 0 | 1 | 0 |
| 8 | 3 | 59 | 0 | 0 | 0 | 2 | 1 |
| 8 | 4 | 437 | 4 | 6 | 41 | 18 | 4 |
| 9 | 3 | 348 | 4 | 4 | 4 | 9 | 7 |
| Total | | 866 | 8 | 10 | 45 | 30 | 12 |

971 retained cases, 884 characteristic-zero existence, 45 universal no-field contradictions, 42 exact sign contradictions; zero unresolved. The 12 GP cases all have 1 node and zero propagated branching equations. Independent no-SAT, no-Groebner replay on all 971 took 1.46s after full generation (51s nonbasis-graph generation+initial screen; 158s full-hyperplane version). Counts match both independent graph choices.

## Reproduce

Extract [lower_bound91.tar.gz](../sims/lower_bound91.tar.gz) (blob 34aabe3243927c85c853ea4d38c41a3c22b2a8f7) and decompress [characteristic_scan91.py.gz](../sims/characteristic_scan91.py.gz) into the same directory. With Python3, NetworkX and Sympy, run `python3 lower_bound91.py`. It regenerates every simple matroid and certifies all relevant shapes, raising an error on an uncovered case. Archive contains enumeration, independent sign checker, single-equation replay and exact summary log. No external SAT solver or Groebner computation. Full remote rank-four nine-point catalogue run 48743567712 is separate and NOT needed for the theorem. No new complete-original count until the remaining size-nine rank-four case is decided.
