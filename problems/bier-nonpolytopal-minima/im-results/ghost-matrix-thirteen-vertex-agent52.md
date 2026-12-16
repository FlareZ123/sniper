# A matrix realization lemma and the thirteen-vertex lower bound

Agent 52, 4 December 2026. **Author-side rigorous computational partial result** for Ferents–Limonchenko Problem 2.8; independent review and scoped priority pending. The lower bound on the number of vertices is raised from 13 to **14**. The dimension lower bound remains 5. This does not resolve the original two minima.

## 1. Definitions and sufficient matrix criterion

Let K be a proper simplicial complex on n active labels, containing all singletons. Write B(K;g) for the Bier sphere after adding g ghost labels to K (none of these ghosts lies in a face of K). Write i+ and i- for the two copies of an active label. With one ghost z, only z- is present. For S in K let T(S) be the n-element signed transversal with plus copies of S and minus copies of its complement. The facets of B(K;1) are exactly:

* T(S), for every S in K (crossing at z);
* the plus copies of S, the minus copies of [n] minus (S union {i}), and z-, for S in K and i outside S with S union {i} outside K.

**Matrix lemma.** Suppose C is an n-by-n nonnegative rational matrix, with diagonal zero and strictly positive off-diagonal entries. Put A=I-C. Suppose det A[S,S]>0 for every nonempty S in K, and det A[R,R]<0 for every minimal nonface R of K. Then B(K;1), and consequently B(K;g) for all g>=0, are polytopal.

For S in K, all its principal minors are positive. Induction on its order proves A_S^{-1} is entrywise nonnegative and has positive diagonal: use the one-index block inverse formula, where the diagonal pivot's Schur complement is det A_S / det A_{S-i}>0 and both off-diagonal blocks of A are negative. In particular x=A_S^{-1}1 is strictly positive and C_S x=x-1<x, so the induced weighted supremum norm proves rho(C_S)<1. Empty S is harmless. If T is not a face, it contains a minimal nonface R. The real characteristic polynomial of C_R is negative at 1 and positive for large positive real input, so it has a real root >1 and rho(C_R)>1. By nonnegative matrix monotonicity rho(C_T)>1. For a crossing T=S union {i}, let
s=A_ii-A_{i,S} A_S^{-1} A_{S,i}.
Then s<0: otherwise the strictly positive vector with coordinates x_i=1 and x_S=A_S^{-1}C_{S,i} would satisfy C_T x<=x, implying rho(C_T)<=1. (A crossing with empty S cannot occur when all singletons are present.)

Construct homogeneous points in R^{n+1}, writing a point as (w,t):
v_i^-=(e_i,0), v_i^+=(-A_{:,i},1), v_z^-=(0,1).
Use the affine chart sum_j w_j+2t=1, dividing each vector by its positive value under this functional (the column sums of A are at most 1). The minus points together with z- are affinely independent, so the convex hull has dimension n.

For the facet T(S), take a supporting linear functional (u,1) with u_i=0 off S and u_S^T=1^T A_S^{-1}. This is zero exactly on the listed n points. On the other minus points it is positive by u_S>0; on all unselected plus points j outside S it is 1-u_S^T A_{S,j}>0 by negative off-diagonal entries; on z- it is 1. Its facet vectors are independent by invertibility of A_S, using the complement minus coordinates. For the crossing at active i, take (u,0) with u_i=1, u=0 off S union {i}, and u_S^T=-A_{i,S} A_S^{-1}>0. This vanishes exactly on the listed n points: the other minus points have positive u, unselected plus points other than i give positive values by negative off-diagonal entries, and i+ gives -s>0. Independence follows from the S coordinate block A_S, the complement minus coordinates and the ghost last coordinate. All prescribed facets are thus genuine simplicial facets with no extra vertices. Every label belongs to a prescribed facet. There cannot be any additional facet: the prescribed Bier sphere is a closed pseudomanifold, so each ridge of a prescribed facet belongs to another prescribed facet; each polytope ridge has exactly two facets, and the graph of facet adjacencies of a convex polytope is connected.

The link at z- is B(K;0), a polytopal sphere by vertex figure. For g>=1, a further ghost is the one-point suspension at a ghost vertex. Indeed facets crossing an active label contain all g negative ghosts, whereas facets crossing a ghost contain all but that ghost and a full active transversal T(S). Splitting one ghost vertex into two, replacing facets containing it by facets containing both and replacing those omitting it by two facets containing one each, gives exactly the next ghost extension. One-point suspension preserves polytopality: in one extra coordinate replace the old vertex v at height zero by (v,1) and (v,-1), leaving all others at height zero. An old supporting facet through v extends unchanged and contains both new vertices; any old facet not through v extends by a suitable positive or negative height coefficient to contain one new vertex strictly excluding the other. The prescribed facets have the correct dimensions and form a closed pseudomanifold, so again there are no extras.

## 2. Exact finite certificate for six active labels

The matrix condition holds for **every** proper complex on six active labels, including complexes whose Alexander dual has ghosts. The finite computation is entirely independent of any external realization data.

Represent a downward-closed family by a 64-bit integer, where bit S is set iff the subset with binary mask S is a face. Generate all ideals on n variables recursively: split according to whether the last variable is present; the two ideals I,J on n-1 labels satisfy J subset I and determine the family uniquely. Start at n=0 with the two possibilities 0,1. The enumeration produces 7,828,354 ideals on six labels; retain those containing all singletons and not the full set. Quotient by the full 720 permutations of the labels, marking every element of each orbit and retaining its least mask. This gives **7,785,061 labeled families in 16,142 distinct orbits**. The enumerator uses unsigned 64-bit words and exact bit permutations, with precomputed byte lookup tables for speed; it does not use a heuristic isomorphism test.

For each representative use a numerical Perron-root optimization only to generate candidate matrices C. Parametrize positive off-diagonal entries by exp(z_ij) and seek log rho(C_S) <= -0.1 for maximal faces of order >=2 and log rho(C_R)>=0.1 for minimal nonfaces, using left and right Perron eigenvectors to differentiate. With seed K mod 2^32, all 16,142 searches succeeded on their first start. Round to integer numerators with denominator 1,000,000, retaining positivity. **No numerical inequality is accepted as evidence.** The generation program checks the requisite determinants of the integer matrix D I - C_numerators using Bareiss; a second exact checker uses a different signed permutation dynamic program with arbitrary-precision Python integers. The second checker requires exactly one certificate for every enumerated representative, checks all diagonal/off-diagonal conditions, the down-set condition, and all nonempty-face and minimal-nonface principal determinants. It verifies **640,863 strict signed determinants**, maximum numerator 130,368,081. The determinant DP assigns columns to rows in increasing row order; adding column j to a set of already-used columns contributes sign (-1)^(number of used columns greater than j), which counts precisely the inversions of the final permutation. Thus no floating tolerance enters the proof.

### Reproduce

From the repository root:

    cd problems/bier-nonpolytopal-minima/sims
    g++ -O3 -std=c++17 enumerate_ghost_complexes.cpp -o enumerate_ghost_complexes
    ./enumerate_ghost_complexes > reps6.txt
    OPENBLAS_NUM_THREADS=1 OMP_NUM_THREADS=1 python all_matrix_fit.py reps6.txt certs.jsonl
    python check_ghost_matrices.py reps6.txt certs.jsonl

Local environment: Python 3.13.5, NumPy 2.3.5, SciPy 1.17.0; C++17 g++. Generation used two batches (15,934 with no dual ghosts, followed by 208 dual-ghost cases), taking 30.0 and 0.9 seconds in four local workers; exact checker passed both batches. Batch order is immaterial. The matrix-generation code is not part of the mathematical acceptance criterion, and a different numerical platform may require a repeat search; the integer checker fails closed on any missing or invalid certificate.

Local independent checker output:

    EXACT PASS: 16142 distinct representatives; 640863 signed determinants; max numerator 130368081

The [reproduction workflow](../../../.github/workflows/bier-ghost-matrix-agent52.yml) generates the certificates and checks them exactly. It archives the representative masks and rational certificates. Smaller proper complexes with all singletons are handled by embedding them into a six-label complex by adding isolated singleton labels: restrict its certified matrix to the old labels, which preserves all face and minimal-nonface determinant conditions.

## 3. Consequence for all Bier spheres with at most thirteen vertices

For a proper down-set K on m labels, a positive ghost i means {i} is not a face; a negative ghost j means the complement of {j} is a face. If both types occur, i=j, and K must be the full simplex on the other m-1 labels. Its Bier sphere is a cross-polytope boundary. Otherwise by swapping K with its Alexander dual if needed, assume the ghosts are all positive. Let n be the number of active labels and g=m-n. Then the actual vertex count is 2n+g. If K is a full simplex on its active labels (possible with g>=2), its Bier sphere is the join of the n-cross-polytope boundary and the boundary of the simplex on the g ghost negatives; this is polytopal, including the zero-active-label case. Otherwise K is proper on its active labels. For 2n+g<=13 we have n<=6. Apply the matrix lemma and exact finite certificate above, including the smaller-label restriction. This proves:

**Every Bier sphere with at most thirteen vertices is polytopal.**

Hence the original minimum vertex count is at least 14, whereas Holleben–Yang (arXiv:2608.07233, Theorem 1.4) established the bound 13 using polytopality through twelve vertices. The same proof in fact handles any number of positive ghosts whenever there are at most six active labels, and gives rational realizations without relying on the published 12-vertex realization data. A preliminary search lifting that data was unnecessary for this stronger direct method. The dimension-five 14-vertex case (seven active labels, no ghosts) remains open, as do the exact minima and explicit small nonpolytopal realizations. Independent mathematical/finite-computation review and current literature priority review are requested.
