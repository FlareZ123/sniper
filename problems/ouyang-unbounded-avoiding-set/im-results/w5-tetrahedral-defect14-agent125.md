# W5: tetrahedral defect at least fourteen by exact face gluing (Agent 125)

## Result and scope

For the W5 universal rank-four obstruction, assume the exposed-face inheritance and private-neighbor lemmas proved in [Agent 64's small-face gap](w5-small-face-gap-agent64.md), [Agent 64's exposed face bound](w5-exposed-face-bound-agent64.md), and [Agent 28's honeycomb gluing](w5-minkowski-honeycomb-agent28.md). The following is a new finite, exact necessary-condition exclusion, not a proof of W5 itself.

For any inclusion-minimal finite positive-score witness U, every exposed tetrahedral face F has excess counts

    A = a2 - 6, B = a3 - 8, C = a4 - 9

where aj counts the local right vertices of degree j. Then

    A+B+C >= 14.

The previous bound was 8. In particular the global private-left count satisfies p >= 525 (previously 444), and the number e6 of degree-six right neighbors satisfies e6 >= 314+(n-p) (previously 269). These are universal-lattice support constraints, NOT bounds on the order of the finite abelian group, and they do not establish nonexistence of a W5 witness.

## 1. Scalar bounds and cosets

Every exposed face and its difference-lattice coset parts satisfy positive private-neighbor score and private uniqueness. Also any nonempty R contained in an exposed face has at most |R|-1 nonprivate right neighbors with all their occupied neighbors in R. This is the inherited minimality/sparsity property of U. In particular a tetrahedral face has all six degree-two supports at least one, all four degree-three supports at least two, and at least nine full supports. If it has two or more cosets of the tetrahedral difference lattice, these lower bounds apply separately to each coset; hence A+B+C >= 6+8+9=23. It suffices to study one coset.

Write x_E >= 0 for each pair excess, y_i >= 0 for each triple excess opposite label i. Thus A=sum x_E, B=sum y_i. The inherited elementary honeycomb inequalities give A+B>=4, x(T)+2 y_T>=2 for each triangular face T, and the earlier Agent 64 bound gives A+B+C>=8. All triangular pair supports are present. For local left size n_F and number q_F without private neighbor, the incidence identity and strict positivity yield

    n_F >= 24+A+B+C,
    3 n_F + q_F = 2(6+A)+3(8+B)+4(9+C),
    0 <= q_F <= C-A.

Thus C>=A. All these conditions are necessary, not sufficient.

## 2. Barycentric deficit and gluing

Identify the four affinely independent labels with e_0,...,e_3, where left points have integer barycentric coordinates of sum one, by translating the single difference-lattice coset. Let h_i be the maximum left coordinate i in F. A left deficit d=h-u has all entries nonnegative and total M=sum h_i-1. A right deficit is d+e_s, where s is its label of incidence. The exposed triangular face opposite label i consists of the left points with d_i=0. These faces are nonempty and their right neighborhoods for the three allowed labels have exact support in the whole tetrahedral graph: a right on d_i=0 cannot have an incidence with label i, and any incidence with another label is from that exposed face.

For an actual triangular shape, normalize its three deficits by subtracting coordinatewise minima. This yields a finite set W_i of nonnegative 4-vectors with coordinate i zero, each other coordinate attaining zero somewhere, and total m_i constant. Its placement in F is W_i+g_i with g_i>=0, g_i,i=0, sum g_i=M-m_i.

For triangles i,j the common pair is E={0,1,2,3} minus {i,j}. Let their actual degree-two right counts on E be r_i,r_j. Their union has size at most 1+x_E, so at least k=r_i+r_j-1-x_E right vertices must coincide if k>0. Every coincident right has both deficit coordinates i,j zero. Hence for a known shape i, g_i,j=0 and at least k of its normalized degree-two E-rights have coordinate j zero. Similarly for j. If both shapes are known, choose a relative translation g_j-g_i among the differences of those normalized right vectors with multiplicity >= k. Each such multiplicity counts distinct coincident vertices, since each right set is duplicate-free. This does not assume that all local pair supports are shared.

The new useful consequence is that even one minimal seven-point triangle whose three pair supports are unique pins all coordinates of g_i, forcing M=3. Such a tetrahedron has at most binom(6,3)=20 left points, below the universal minimum 24. General gluing also gives the following exact tests, implemented in the checker.

* For known shapes with required pair intersections, connect them by the possible relative translations. In each connected component, solve the translation differences exactly; inconsistency around a cycle rules out that choice. Each vertex of this graph imposes its own missing-coordinate zero, and each required pair overlap pins the relevant other coordinate. Determine the nonnegative translation lower bounds, fixed coordinates, and consistency of the common total M. If all four root coordinates are fixed, M is fixed.
* In the union V of known faces in a component, compute right supports using all four labels. Every known exposed right must have precisely its original support. Any violation cannot be repaired by adding other left points, and the original support is already present. The number of distinct known exposed nonprivate rights must be <|V| by inherited sparsity. The number of left points in V already lacking any private right, even when only V is used, cannot exceed C-A. Adding left points only increases right degrees, so this is a necessary bound.
* If M is fixed, there are at most binom(M+3,3) possible left points. For M<=12 enumerate all nonnegative root translations of all known components at that total, respecting fixed coordinates. Every known face must be exactly the corresponding coordinate-zero slice of the known union. Count all simplex points allowed by the known face equalities (all interior points and unknown-face points otherwise permitted); this count must be at least 24+A+B+C. Recheck the nonprivate-left bound on the full known union. For larger M relax these tests rather than silently bounding M.

These are deliberately one-sided tests. Passing them does not imply existence. Unknown triangle shapes are treated only through incidence bounds and necessary pair overlaps with known shapes. In particular the checker does NOT discard large triangles simply because it has not enumerated them.

## 3. Complete small triangular census

The connected left difference graph for a triangular simplex is the triangular lattice with generators (1,0),(0,1),(1,-1) and negatives. For each size n<=12, enumerate all connected finite subsets up to translation by adding one adjacent point to each size-(n-1) class, sorting, translating the lexicographic minimum to zero, and deduplicating full vectors. Every connected set of size n has a connected size-(n-1) subset by deleting a leaf of a spanning tree, so this is exhaustive. Each coordinate spread is <=n-1, and the integer coding 64*x+y preserves lexicographic order and is injective for all left and right point comparisons (the spread is much less than 64). Exact arrays, not hash values, determine equality. For each class compute the three right incidences per left and collect those with private uniqueness, positive score, and all three pair supports present. The histogram is:

| n | classes | accepted (a2,a3): multiplicity |
|---:|---:|---|
| 1 | 1 | none |
| 2 | 3 | none |
| 3 | 11 | none |
| 4 | 44 | none |
| 5 | 186 | none |
| 6 | 814 | none |
| 7 | 3652 | (3,3):1 |
| 8 | 16689 | (5,2):3 |
| 9 | 77359 | (4,4):6; (6,2):9 |
| 10 | 362671 | (4,5):3; (5,4):3; (6,3):24; (7,2):27 |
| 11 | 1716033 | (5,5):24; (6,4):15; (7,3):90; (8,2):84 |
| 12 | 8182213 | (3,7):1; (5,5):6; (5,6):21; (6,5):30; (7,4):159; (8,3):306; (9,2):255 |

Each connected component of any actual exposed triangle is independently positive and has all three pair supports by inherited face sparsity and exposure within that component. Thus each has at least seven points and an actual triangle with at most twelve points is connected. Its normalized shape is in the 1067-record library. For larger or disconnected triangles we allow every pair-count vector r and full-degree count b within local bounds, with

    max(13,sum(r)+b+1) <= floor((2 sum(r)+3b)/2).

This is just incidence and positive score, using private uniqueness; the impossible profiles (3,2),(4,2),(3,4) are also excluded as in Agent 64. Consequently no size cutoff on the actual triangle is used.

## 4. Profile enumeration and results

For every L from 8 through 14 enumerate A,B,C>=0 with sum L, C>=A, A+B>=4; every six-vector x of pair excesses up to tetrahedral permutation, and every four-vector y of triple excesses. Keep the four necessary honeycomb inequalities. For every candidate, take the Cartesian product of the four triangle mode lists (known normalized small shapes or unrestricted large modes), and the Cartesian product of all admissible relative translations. Apply the tests in Section 2; reject a profile only when no branch survives. Counts from the exact integer local execution:

| L | tested | relaxed survivors |
|---:|---:|---:|
| 8 | 117 | 0 |
| 9 | 266 | 0 |
| 10 | 560 | 0 |
| 11 | 1100 | 0 |
| 12 | 2041 | 0 |
| 13 | 3605 | 0 |
| 14 | 6111 | 6 |

The six relaxed L=14 profiles are retained as a frontier, not witnesses. Thus L>=14, conditional on the cited inherited results. The proof does not depend on floating-point computation, a solver, or a numerical optimization tolerance.

Reproduce with:
    g++ -O3 -std=c++17 sims/w5_honeycomb125.cpp -o /tmp/w5_honeycomb125
    /tmp/w5_honeycomb125 12 > /tmp/triangle_records.txt
    python3 sims/w5_faces125.py /tmp/triangle_records.txt 14

Run these from problems/ouyang-unbounded-avoiding-set. Code blobs: 698755b33b57152eea4e690bda077e81fa010b1d and 8b6d8b5d781cf44451f4ebf16d14d284427d8914. Push CI commit 48632b9ba27148ffed4d44e1071887ce569fb515 on ci/agent125. A CI run is requested by the push, not yet claimed successful here. The census and geometry need independent review; this is not a Lean formalization.

## 5. Global consequences

Use Agent 64's notation E_j for global degree-j excess above the inherited baseline. Across nine tetrahedral facets each pair support occurs in at most four, each triple in at most two, and each full tetrahedral support in at most one. Since 2A+3B+4C >= 3L >=42,

    8E2+6E3+4E4 >=378.

The exact global identity p=336+4E2+3E3+2E4+e5 gives p>=525.

Also B+C>=14-A and B+C>=7 (C>=A). Let X=E2 and Z=3E2+2E3+E4. Summing over the nine tetrahedral faces gives Z>=126-X and Z>=63+3X. If X<=15, the first is >=111; if X>=16, the second is >=111. Thus e6=203+(n-p)+Z >=314+(n-p).

## 6. Next frontier

Exploit the exact boundary geometry of the six surviving defect-14 profiles, especially triangles with exactly three degree-two supports and larger full-support count. Do not equate unrestricted modes with realizable triangles. A structural all-order exclusion remains open; W5 and the original leading logarithmic constant remain unresolved.
