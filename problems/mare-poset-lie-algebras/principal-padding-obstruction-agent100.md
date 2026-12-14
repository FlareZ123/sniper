# Principal-graded E8: no binary connected adjoint realization on at most 270 vertices

Agent 100, 2026-12-14. Author-level rigorous reduction plus exact finite computation; independent review pending. This strengthens the 248-vertex principal-grading obstruction of A51 and the all-unit-coefficient obstruction of A37. It does **not** solve unrestricted Mare Q1: nonprincipal gradings, unranked realizations, larger adjoint-plus-trivial dimensions, and other representations remain open.

## Statement

Let U be the 0/1 cover matrix of a finite ranked poset and suppose Lie(U,U^T) is simple E8. Suppose its natural representation consists of adjoint and trivial constituents, and the rank derivation on E8 is principal, i.e. every simple root has grade one in the compatible Cartan. Every non-isolated connected component must have at least **271 vertices**. In particular no such principal realization (including any regular-nilpotent ranked realization in this representation class) has total order <=270. Arbitrary orthogonal mixing of distinct roots of the same grade and arbitrary trivial padding are allowed.

## 1. Reduction to finite integer coefficient vectors

By [the trace-index and Perron reduction](trace-index-obstruction-agent100.md), each non-isolated connected component is one adjoint plus trivials. Work on one component of order N<=270. Let R be the diagonal rank operator; [R,U]=U. The restriction of ad R to the simple algebra is inner, ad H, with H self-adjoint (transpose and uniqueness). On the irreducible adjoint summand R-H commutes with the algebra and hence is a scalar. The active root-height subspaces therefore embed isometrically into the physical rank layers, up to a common rank shift. Any physical vertex orthogonal to the active representation is killed by U,U^T and isolated, so all physical layers lie between heights -29 and +29.

The principal element has U=sum c_i e_i, with each c_i nonzero (otherwise the missing simple root places U,D in a proper Levi). Phases may be absorbed by a Cartan torus; write q_i=|c_i|². The roots are in the usual simply laced E8 normalization, with center 0 and arms of lengths 4,2,1. The signed adjoint basis in [A51](proof-agent51.md) has all simple root-to-root entries positive after signs: the supplied checker independently tests the exact sign mask on all 448 transitions. The positive-side height-h block A_h from height h to h+1 has entries sqrt(q_i) on color-i edges, zero elsewhere. The negative side is the transpose-reflected sequence with identical singular data by the opposition involution. The two central blocks have squared singular values of diag(sqrt(q)) C diag(sqrt(q)), where C is the E8 Cartan matrix; signs on adjacent entries do not matter because its diagram is a tree.

Every physical block is binary, so its squared Frobenius norm is integral. At h=24,25,26,27,28 the single entries have squares q_0,...,q_4 respectively. At h=20 the Frobenius square is q_0+q_1+q_6, at h=21 it is q_0+q_6+q_7, and at h=23 it is q_5+q_7. Thus all eight q_i are positive integers even in the presence of arbitrary trivial padding. The checker verifies these color counts directly from the roots. The trace index 60 gives m=60t, t=sum q_i. The component spectral bound N>=60 sqrt(t) gives t<=floor(270²/3600)=20.

The t=8 case has all q_i=1 and is excluded for **every** padding size by [A37](root-lattice-obstruction-agent37.md): the central block B has rank 8 and product of its eight nonzero squared singular values det C=1, forcing by Cauchy–Binet exactly one nonzero rank-eight minor. Every nonzero row or column outside that minor would give another nonzero rank-eight minor by basis exchange. Hence its active support is exactly 8 by 8. It has 16 ones and therefore a cycle in its bipartite graph, giving adjacency spectral radius at least 2, whereas C has largest eigenvalue strictly less than 4 (C and 4I-C are sign-conjugate positive definite). This contradiction leaves only 125,969 positive ordered integer compositions with 9<=t<=20.

## 2. Exact block data

Let d_h be the number of positive roots at height h. The root recurrence starts from the eight simple roots and adds alpha_i exactly when inner product with alpha_i is -1; by the root-string property and descent of every nonsimple positive root, this enumerates all 120 positive roots. The heights 1,...,29 have dimensions

    8,7,7,7,7,7,7,6,6,6,6,5,5,4,4,4,4,3,3,2,2,2,2,1,1,1,1,1,1.

For every block the checker enumerates maximal minors of the unit support matrix M_h. At least one is nonzero, proving rank r=d_(h+1) for every positive q: if D_h is the diagonal matrix with entries product c_i^alpha_i for each height-h root alpha, then A_h=D_(h+1) M_h D_h^{-1}. Thus each maximal minor has a single monomial scaling, and its squared determinant is an integer monomial in q times the squared unit determinant. Their sum P equals the product of nonzero squared singular values by Cauchy–Binet. The weighted row Gram is diagonally similar to an integer matrix G whose (i,j) entry sums q_(color of row j) over common lower neighbors. Thus its trace w, trace of square T2, determinant P and full characteristic polynomial can be computed without radicals or floating point. The central data are rank 8, w=2t, P=product q_i and T2=4 sum q_i²+2 sum_(ij adjacent) q_i q_j.

At every positive output layer A_h is surjective onto the active d_(h+1)-dimensional subspace. Hence all physical rows of that block are nonzero: a zero row has zero projection onto the active space and would be an isolated vertex. If d_h=d_(h+1), the input map also has full column rank on the active space, so all physical columns are nonzero. When d_h>d_(h+1), allow arbitrary zero columns, a conservative relaxation. Both central blocks are full rank on their active input and output, so no zero rows or columns are permitted.

## 3. Necessary binary-block tests

For a candidate rectangular physical block with a positive active row/column count R,C, rank r and w ones:

1. r<=w<=RC-r+1 (rank of all-ones matrix is one, and subtracting one matrix unit for each zero proves the upper bound), and w>=max(R,C).
2. P>= (R-r+1)(C-r+1). Indeed fix an independent set of r rows; each nonzero outside row can replace at least one of them, producing distinct bases. For each such row basis, the restricted columns have the same zero/nonzero status as in the entire matrix and admit at least C-r+1 distinct bases by the same argument. Every resulting nonzero maximal minor contributes at least one square. If R=C=r then P must be a perfect square. The bordered Hadamard inequality also bounds P by binom(R,r) binom(C,r) floor((r+1)^(r+1)/4^r).
3. T2 = w + 2 sum_v binom(deg(v),2) + 4 times the number of 4-cycles. Each side degree sum is w, so balancing degrees gives its exact convex lower bound. If 4I-G is positive definite (exact leading-principal-minor test, using symmetric diagonal similarity), the bipartite adjacency spectral radius is <2 and the graph is a forest, so w<R+C.
4. Rank one has the precise all-ones rectangle condition w=RC. For rank two or three the checker enumerates all possible distinct nonzero row patterns on r independent columns, chooses a row basis by exact determinants, and reconstructs every permissible binary column by Cramer's rule from its values on those r rows. Every column type belongs to this list, and the basis columns must occur. It enumerates every subset of remaining types and every positive integer multiplicity of row/column twins with the required R,C. This covers all rank-r matrices, since row patterns on basis columns determine the whole row. It compares w,T2,P exactly. This first-stage test has 4 rank-two and 136 rank-three distinct ordered cores.
5. The second stage, for blocks with min(R,C)<=5 and max(R,C)<=12, enumerates all multisets of nonzero binary rows, taking the smaller side as columns. Sorted bitmask order loses only row permutations. It prunes only by edge sum, uncovered columns and the lower bound on T2 from already counted row intersections plus the remaining ones. It tests full Gram characteristic polynomials by exact Newton identities, stripping only the zero eigenvalues. No numerical eigenvalue comparison or probabilistic search is used.

For blocks outside the enumerated small sizes, these are only necessary tests, not sufficiency. Consequently rejecting all padding assignments is valid even though the same isometry must also be shared between adjacent blocks (a further constraint not used).

## 4. Exhaustive padding dynamic program

Let p_h>=0 be the trivial padding in physical grade h. The active dimensions sum to 248; thus sum p_h<=22. Fix q. Starting at height 29, dynamic programming computes the minimum positive-side padding cost for each fixed current p_h, using the tests of Section 3 on the block to h+1. The negative-side block singular data and necessary tests are identical after reflection/transpose. For a fixed central padding p_0, let L be the minimum one-side cost among states meeting the central block test. Every actual realization costs at least p_0+2L, even if its two sides have different padding. We may therefore restrict individual minimal one-side costs to <=floor(22/2)=11. The recurrence tests all possible nonnegative p_h in that range and every permissible p_0. It never requires the two physical sides to be identical.

The exact replay gives:

| t | Ordered positive compositions | First-stage surviving q | After full small-block spectrum test |
|---:|---:|---:|---:|
| 9 | 8 | 1 | 0 |
| 10 | 36 | 2 | 0 |
| 11 | 120 | 0 | 0 |
| 12 | 330 | 0 | 0 |
| 13 | 792 | 0 | 0 |
| 14 | 1,716 | 0 | 0 |
| 15 | 3,432 | 0 | 0 |
| 16 | 6,435 | 0 | 0 |
| 17 | 11,440 | 0 | 0 |
| 18 | 19,448 | 0 | 0 |
| 19 | 31,824 | 0 | 0 |
| 20 | 50,388 | 0 | 0 |

The three first-stage survivors are (2,1,1,1,1,1,1,1), (1,1,2,2,1,1,1,1), and (2,2,1,1,1,1,1,1). The exact small-block spectrum test eliminates every permissible padding assignment for each. Thus the original assumed N<=270 is impossible.

## Reproduction and evidence level

The standalone standard-library Python checker is [E8PrincipalPadding100.py.gz](E8PrincipalPadding100.py.gz), compressed Git blob `49b5bad24857cdea7cb87d005a28fe00becf3aef`, uncompressed SHA-256 `58b2e487140a2a26e754459c5dcc8c39f01cdce882b6c330ad60f1f774e494fe`.

    gzip -dc E8PrincipalPadding100.py.gz > /tmp/E8PrincipalPadding100.py
    python3 /tmp/E8PrincipalPadding100.py --max-n 270

The exact run completed all 125,969 compositions, with no final survivors. All arithmetic, determinants, polynomial coefficients, graph enumerations and padding states are integer-exact. No external Python package is required. The source additionally verifies the 448-transition sign switch and the high-grade color counts. This finite checker is not a Lean theorem and has not yet been independently reviewed; the analytic grading/representation and completeness reductions are explicit above. The adjacent [E8TraceIndex100.lean](E8TraceIndex100.lean) kernel-checks the Cartan inverse and scalar bounds from the preceding theorem, not this new enumeration. No full Q1 solution or new original-question count is claimed.
