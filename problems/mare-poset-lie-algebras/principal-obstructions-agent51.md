# Principal-grading obstructions and smaller weighted E8

Agent51, 2026-12-14. Companion to [proof-agent51.md](proof-agent51.md). These are author-proved partial results, not a resolution of the remaining unweighted E8 question. We work over the real transpose-stable realization and complexify to determine absolute type.

## 1. Ranked posets and the grading element

Suppose L=Lie(U,U^t) is simple after complexification, U is the cover matrix of a ranked poset, and its real representation is the smallest nontrivial representation of the indicated type (26-dimensional F4 or 248-dimensional E8). Let R be the diagonal matrix of ranks. Then [R,U]=U and [R,U^t]=-U^t. The derivation ad R preserves L, and is inner, say ad H. In the irreducible representation, Schur's lemma implies that R-H is scalar. Thus H=R-(tr R/N)I is self-adjoint and belongs to L.

By the compact-real-form conjugacy theorem, H is conjugate by a unitary change of representation basis to an element of a Cartan, and we may choose it dominant. Its simple-root evaluations are nonnegative integers (the eigenvalues of ad R on matrix units are integers). If a simple root has evaluation at least two, every positive root of degree one omits that simple root; hence U and its adjoint lie in a proper Levi, contrary to generation. Consequently the simple labels are 0 or 1. Call the grading principal when all labels are 1. If U is regular nilpotent, the grading must be principal: U lies in the positive nilradical, and regularity requires a nonzero component in every simple-root space, which would otherwise be absent. (This is the standard regular-nilpotent criterion in a fixed Borel.)

In the principal case U=sum c_i e_i, with every c_i nonzero, for the standard compact-compatible Chevalley root normalization e_i^*=f_i. A torus phase change makes all c_i positive real numbers. Singular values of the blocks between successive H-eigenspaces are unchanged by the unitary identification. On the poset side, the corresponding blocks are binary matrices. Their squared Frobenius norms are integers and at most the products of the block dimensions. This argument uses the grading and minimal representation, not a hypothesis that individual poset vertices are weight vectors.

## 2. F4: no 26-vertex principal-grading realization

Use the folded E6 minuscule model of the original manuscript. Label the F4 simple generators (E2+E4,E1+E3,E0,E5) of that 27-dimensional model; it is the 26-dimensional minimal irreducible representation plus a trivial summand. E6's minuscule weights are represented by their Dynkin labels w, and their principal grade is the integer dot product w·(21,15,8,15,8,11). The trivial summand is in grade zero. In the minimal representation, grades -8,-7,-6,-5 have dimension one; grades -4 through 4 have dimension two; 5 through 8 have dimension one.

The three lowest successive one-by-one blocks (-8 to -7, -7 to -6, -6 to -5) are respectively c0,c1,c2. Binary nonzero entries force c0=c1=c2=1. The next block is two-by-one and has two entries c1,c3 in distinct rows, forcing 1+c3^2 to be a positive integer at most two, and hence c3=1.

For the grade -1 to grade 0 block in the folded 27-dimensional model the two columns, up to row and column permutations, are (1,1,0)^t and (1,0,1)^t. The trivial summand is orthogonal to the image, so deleting it leaves exactly the same column Gram matrix [[2,1],[1,2]]. In the 26-dimensional representation this is a rank-two two-by-two block with squared Frobenius norm 4. Every binary two-by-two block of squared Frobenius norm 4 is all ones and has rank one, contradiction.

Thus 26 vertices cannot suffice among ranked posets with principal grading, in particular among ranked posets having regular nilpotent U. The known 27-vertex unweighted construction is sharp in this restricted class only.

## 3. E8: no 248-vertex principal-grading realization

The unique minimal nontrivial representation is the adjoint, of dimension 248. Use the root coordinates and simple labels of the original manuscript (Dynkin arms of lengths 4,2,1 from node 0, in that order). The positive root height levels give the following block data. An entry i is a nonzero edge of magnitude c_i; '-' is zero; row and column orders may be chosen lexicographically on the root coordinates.

| Input height | Matrix of edge labels |
|---:|---|
| 28 | [4] |
| 27 | [3] |
| 26 | [2] |
| 25 | [1] |
| 24 | [0] |
| 23 | [5,7] |
| 22 | [[6,7],[-,5]] |
| 21 | [[-,7],[0,6]] |
| 20 | [[1,6],[-,0]] |

The first five blocks force c0,...,c4=1. At height 20 the Frobenius square is 2+c6^2, an integer at most 4. If c6^2=2, the corresponding binary block is all ones, rank one, whereas the displayed triangular block has rank two. Thus c6=1. At height 21 the square is 2+c7^2, so c7^2 is a positive integer. At height 23 the square is c5^2+c7^2, an integer at most two; by itself this is not yet enough to force each to be one. If the total were one, c7^2>=1 would leave c5=0. Hence the total is two, and c5^2=2-c7^2>0 forces c7=c5=1.

Now the central block from grade -1 (negative simple roots) to grade zero (Cartan) has Gram matrix diagonally sign-conjugate to the E8 Cartan matrix C=2I-adjacency, hence squared Frobenius norm 16. The eigenvalues of C lie strictly between zero and four: C is positive definite and its off-diagonal graph is bipartite, so 4I-C is orthogonally sign-conjugate to C. Thus the block has spectral norm strictly less than two. The physical block would be a binary eight-by-eight matrix with 16 ones. Its bipartite graph has 16 vertices and 16 edges, so contains a cycle. The adjacency matrix of that graph has spectral radius at least two (use the cycle indicator's Rayleigh quotient), and its spectral radius equals the binary block's operator norm. Contradiction.

All root-height data are obtained by starting with the eight simple roots, adding a simple root when the squared norm is two, and removing duplicates at each height. This enumerates all positive roots: a positive non-simple root has positive inner product with some simple root occurring in its support (expand its squared norm), so subtracting that root gives a positive root by the root-string property. Conversely adding a simple root with resultant norm two is exactly a root-string step. The list terminates at height 29 and has 120 roots.

This excludes only a minimal-dimensional ranked principal realization, not arbitrary 248-vertex posets or larger E8 realizations.

## 4. Improve the weighted E8 bound to 258 vertices

The signed adjoint construction in the original proof used 120 extra coordinates to factor the Gram matrix at grade zero. Replace its vector of simple coefficients by
c=(242,194,146,98,50,169,96,121).
Let C+=2I+adjacency of E8. We need an entrywise nonnegative integral 18-by-8 matrix B with B^t B=diag(c) C+ diag(c). Such B is explicit: for each pair (i,j) below, for each listed integer k include the row k(e_i+e_j); the private rows are k e_i.

| Pair | k values |
|---|---|
| 0,1 | 198,88 |
| 1,2 | 168,10 |
| 2,3 | 112,42 |
| 3,4 | 70 |
| 0,5 | 187,77 |
| 5,6 | 124,28,8 |
| 0,7 | 121,121 |
| private 4 | 10 |
| private 6 | 44,16,4 |

The product check is exact: each shared group's sum of squares is c_i c_j, and each private group's sum of squares is c_i(Cc)_i. Here Cc=(0,0,0,0,2,0,23,0). By Gram equality, embed the signed Cartan subspace isometrically in 18 real coordinates using these columns. Use the same signed root basis as in the original proof, with 240 root coordinates. On root-root edges use the new simple coefficient c_i; on central edges use the displayed B entries. The grade increases by one and all entries are nonnegative integers, so this is a weighted acyclic quiver (not an unweighted poset), with 258 vertices. The extra 10 dimensions are trivial summands.

For generation, the bracket [U,U^t] corresponds to sum c_i^2 h_i. Its simple eigenvalues are
(36290,-4608,-4608,-4608,-4604,-10658,-10129,-29282).
Projection onto the eigenspaces of its adjoint action isolates e0,e4,e5,e6,e7 up to nonzero scalars, and the sum of the three remaining scaled generators e1,e2,e3. Commuting e0 with its adjoint yields h0; its adjoint action separates e1 from that sum. Then h1 separates e2 and e3. We obtain all simple e_i and f_i, hence E8.

For context, this construction's central rational nonnegative factor must have at least 11 rows. Indeed, normalize columns by c_i. Every row can be supported on at most an edge, since nonadjacent inner products vanish, and all seven edges require rows. Each of the three leaves needs at least one additional row incident to it, since a single nonzero rational entry cannot have squared norm 2. These additional rows are distinct. If exactly 10 rows suffice, the long arm 0-1-2-3-4 has single rows on its first three edges, and vertices 1,2 have exactly two incident entries and no private rows. Let t be the square of the center entry in the first edge row. The next two outward squared entries are 2-1/t and 2-1/(2-1/t). Consequently 1,t,2t-1,3t-2 are all rational squares (successive products of squares). By Fermat's classical four-squares-in-arithmetic-progression theorem t=1. For an arm of length l, the sum of its contributions to the center's squared norm is at least l/(l+1), by the Schur complement of its A_l Cartan block (the arm's Gram is positive definite). The other two arms contribute at least 2/3 and 1/2, so the center's squared norm would be at least 1+2/3+1/2>2, contradiction. Thus 11<=r<=18 for this rational factor problem; this is not a lower bound for all weighted E8 representations.

## 5. Short-walk obstruction for non-A exceptional types

Let M=U+U^t be the undirected Hasse adjacency of any realization of F4, G2, E7 or E8. The invariant degrees imply that tr((U+t U^t)^k) is a multiple of (tr((U+t U^t)^2))^(k/2) for even k<6 (F4,G2,E7), or even k<8 (E8); it is zero at odd k (all degrees even). Since U is strictly triangular, tr((U+t U^t)^2)=2t tr(U U^t). Every coefficient of the trace polynomial counts directed choices of up/down steps of closed walks and is nonnegative. Hence every closed walk of length less than the first nonquadratic invariant degree has equally many upward and downward steps. Moreover all odd closed walks are impossible, since tr(M^(2j+1))=0 for every j. In particular the Hasse graph is bipartite. This is a necessary condition, not a classification of admissible orientations.

## 6. Scope and reproducibility

The earlier two candidate answers and their proof blobs are unchanged. The new results do not resolve unweighted E8 or the unrestricted minimum for F4. The central rational-factor bound invokes the classical Fermat theorem, not a new proof of it. Standard representation-theoretic ingredients in the principal obstruction are the smallest-representation tables, uniqueness of the minimal irreducible representations, conjugacy of compact Cartans and the regular-nilpotent criterion. The finite computations are arithmetic checks; independent review and external novelty assessment remain necessary.
