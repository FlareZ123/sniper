# Saturated Singer blocks: exact abstract high-kernel classification

Agent 33, Director issue #153, 2026-12-01. Partial structural result; independent review pending. This does not exclude the remaining affine-dimension-ten case or establish a new original-problem solution.

## Setting and statement

Use the high restriction and normalization of the existing binary seven-dimensional reductions, in particular the [dimension-ten s=5 exclusion](binary-seven-s5-four-tetra-agent33.md). At affine dimension \(m=10\) the only remaining high-span dimension is \(s=3\). Write \(P\) for the normalized isolate affine span, \(A:P\to H\) for restriction from the high input space \(E_0\) (dimension 3) modulo the high output space \(S_0\) (dimension 4), and \(W_0=\ker A\) (dimension 7). The high types are the six elements \(H\setminus\{0,I\}\) of the three-dimensional Singer space \(H\), each with 16 isolates. Differences of any distinct isolates are nonsingular. Evaluation at any nonzero high input is bijective from each block onto a translate of \(S_0\).

For a block, translate one member to zero and let \(X\subset W_0\) be its affine direction span, of dimension \(n\in\{4,5,6,7\}\). For each \(x\in E_0\setminus0\), let \(K_x\subset X\) be the kernel of evaluation on \(X\). These kernels have dimension \(n-4\). The seven evaluations are linear in \(x\), all onto a common 4-space, and the block \(C\subset X\) is a simultaneous transversal to the seven kernels.

The following classification concerns **abstract** configurations of this kind (no low-input or dual constraints imposed yet).

* At \(n=4\) or \(5\) all high kernels coincide.
* At \(n=6\), of the 49 graph-shape classes relative to one distinguished high kernel, 48 force constant high kernels. The remaining shape, encoded by \((90,108)\) below, admits seven distinct kernels with common intersection zero, but not five distinct kernels.
* At \(n=7\), of 494 graph-shape classes, 477 force constant high kernels; 16 permit only seven distinct kernels with common intersection a line; exactly one exceptional shape, \((1097,90,108)\), permits a nonconstant family with zero common intersection. This exceptional shape also permits seven distinct kernels with common intersection a line. Five distinct kernels are possible only for the exceptional shape, with zero common intersection.

Moreover, in the nonconstant rank-six shape, all seven-kernel families have the same possible simultaneous transversals, in normalized shape coordinates. Write \(u\in\mathbb F_2^4\) for the first four binary coordinates, \(a=u_2+u_3\) and \(b=(u_0,u_1)\). A transversal is a graph
\[
 f(u)=z_a+s_a b,\qquad z_0,z_1\in\mathbb F_2^2,\quad s_0,s_1\in\mathbb F_2.
\]
Every such graph has the same fixed nonzero translation period \(p=(12,0)\), in integer coordinates for \(u\) and \(f\). If the two slopes differ it spans affine dimension six; otherwise it is an affine 4-flat.

## Reduction to finite exact classification

Fix a distinguished nonzero high input and its kernel \(K_1\). Choose coordinates \(X=\mathbb F_2^4\oplus\mathbb F_2^{n-4}\) with \(K_1=0\oplus\mathbb F_2^{n-4}\). The transversal is a graph of \(n-4\) Boolean functions of the first four coordinates. Affine shears remove their values at \(0,e_0,e_1,e_2,e_3\). Full affine span means that the resulting functions are independent in the 11-dimensional space of functions modulo affine functions. Thus changes of vertical basis and affine changes of the first four coordinates reduce the classification to subspaces of dimensions 1, 2, 3 in \(\mathbb F_2^{11}\) under AGL(4,2). Encode a function by its 11 values in increasing integer order on inputs of binary weight at least two.

The checker enumerates all such subspaces by reduced echelon representatives with compact indexing by pivot patterns. The orbit search uses cyclic coordinate rotation, one elementary transvection, and translation by a coordinate unit; these generate AGL(4,2) (conjugation gives the cycle's elementary transvections, commutators give the remaining directed transvections, and rotation gives all unit translations). Extending a representative by one basis element suffices at the next dimension because every subspace contains a subspace of codimension one. Coverage is also checked against the exact Gaussian binomial count.

| n | Function-subspace dimension | Number of subspaces | Number of orbits |
|---:|---:|---:|---:|
| 5 | 1 | 2047 | 7 |
| 6 | 2 | 698027 | 49 |
| 7 | 3 | 50955971 | 494 |

For each representative graph \(C\), enumerate **all** \((n-4)\)-subspaces disjoint from \((C+C)\setminus0\). A subspace satisfying this condition is precisely a possible kernel of a surjective linear map that is bijective on \(C\).

### Patterns of high kernels and the common-intersection bound

The equality classes of the high kernels are nonzero parts of linear subspaces of \(E_0\): if \(K_x=K_y\), linearity forces \(K_{x+y}=K_x\), since all have equal dimension. Consequently a nonconstant seven-point family has either five distinct kernels (one repeated Fano line and four distinct singletons) or seven distinct kernels.

In dimension five a 16-point spanning graph is a half-set. The set of directions \(v\) with \(C+v=X\setminus C\), if nonempty, is a coset of the translation period space of \(C\). That period space has dimension at most two: period dimension at least three would give, in a quotient of dimension at most two, a subset of half the quotient size, necessarily an affine flat, contradicting full span. Thus at most four possible kernel lines exist, and the family is constant.

In higher dimension, a common intersection of dimension \(n-5\) would yield the same half-set situation after quotienting, since projection preserves both full affine span and the 16 points. Hence nonconstant families have common intersection dimension at most \(n-6\).

For distinct \(x,y,x+y\), their three kernel intersections are pairwise identical, by linearity of the evaluations. For the five-distinct pattern choose the distinguished input on the repeated line, and place the line at \(1,2,3\) in binary coordinates of \(E_0\). The stabilizer of this line acts as the full symmetric group on the four outside inputs (the affine group of a binary plane), so the four outside kernels can be taken in increasing enumeration order. The common pairwise intersection is the common intersection of all seven kernels. For seven-distinct families fix \(K_1\) vertical, choose \(K_2\) smallest among the other six and \(K_4\) smallest among the four outside the line \(1,2,3\); this is possible by a change of basis fixing input 1. Enumerate the remaining assignments with every Fano-line intersection condition. No compatibility conclusions are drawn merely from these necessary conditions.

### Exact tensor test

In \(E_0\otimes X\) form
\[
 L=\operatorname{span}\{x\otimes v:v\in K_x,\ x\ne0\}.
\]
A bilinear evaluation into a 4-space with exactly the proposed kernels exists if and only if a quotient of \((E_0\otimes X)/L\) of dimension four is injective on each of the seven images of \(x\otimes X\). First test each image has dimension exactly four. Then enumerate subspaces of dimension \(\dim((E_0\otimes X)/L)-4\) disjoint from the union of the seven images off zero. The checker extends independent sets in increasing order and rejects an extension if any new nonzero vector is forbidden. This is a finite exhaustive existence test, sufficient as well as necessary for the abstract bilinear evaluation.

Results (the two flags are bitsets of possible common-intersection dimensions for the five- and seven-distinct cases):

| n | Five-distinct flag | Seven-distinct flag | Shapes |
|---:|---:|---:|---:|
| 6 | 0 | 0 | 48 |
| 6 | 0 | 1 | 1 |
| 7 | 0 | 0 | 477 |
| 7 | 0 | 2 | 16 |
| 7 | 1 | 3 | 1 |

A flag of 1 permits intersection dimension 0; a flag of 2 permits dimension 1. The exceptional rank-seven shape has exactly one nonzero translation period, integer vector 12. Its quotient by that period is an eight-point affine circuit in dimension six; direct representatives are \(0,1,2,4,19,37,70,119\) modulo the period. Their only affine dependence is their sum, and they span dimension six.

### Rank-six simultaneous transversal census

For \((90,108)\) the checker runs the seven-distinct tensor test exhaustively instead of stopping at the first successful family. It obtains 49 ordered kernel families modulo the indicated input-basis normalizations and 15 distinct unions of forbidden nonzero kernel vectors, each of size 15. For each union enumerate all 16-point graphs with \(f(0)=0\), by exact finite constraint propagation: on assigning \(f(u)=z\), remove every value \(w\) at \(v\) for which \((u+v,z+w)\) is forbidden. Every union gives exactly the same 16 normalized graphs, namely the displayed formula with \(z_0=0\), arbitrary \(z_1,s_0,s_1\). The checker asserts equality of the solution sets, not just their sizes. Restoring arbitrary output translations gives 64 graphs. There are eight affine and eight full-span normalized graphs; every graph has period \(p\).

## Consequence for a dimension-ten six-block matching

Suppose a full-span (dimension seven) block has nonconstant high kernels. Except for the exceptional rank-seven graph with zero common intersection, there must be a fixed nonzero \(T\in\bigcap_{x\ne0}K_x\), so \(T\) is singular and kills \(E_0\). Project the entire isolate set along \(T\). This is injective on isolates, since a difference of two isolates cannot be singular. The projected full-span block has dimension six and its seven distinct high kernels are 2-planes with common intersection zero. By the rank-six census, every projected saturated block has the same graph form in a single coordinate system of \(W_0/\langle T\rangle\), up to independent translations.

In particular all six projected blocks share the fixed period \(p\). The [quotient-period bound](binary-seven-s5-ten-constant-agent33.md) gives dimension at most one for the global period space of this projected isolate set; hence it is exactly the line of \(p\). Quotienting also by \(p\), the 48-point set in an 8-space is given by 12 cells, one for each pair (high type, layer \(a\)); every cell is an affine plane of one of two complementary plane directions in a fixed vertical 4-space. The parameters reduce to 12 slope bits and 24 coset-offset bits. At least one type has different slopes in the two layers (the full-span block). No restriction on the unknown original lifts along \(T\) has been imposed.

This leaves a considerably smaller low-input compatibility problem. The zero-common-intersection exceptional shape, configurations with constant high kernels, and configurations whose individual blocks have smaller affine spans are still open. The same abstract high-kernel classification applies with the roles of the input and output interchanged. It does not assert existence of any complete matching.

## Reproduction

[Standalone exact C++17 checker](../simulations/binary-seven-s3-kernel-shapes-agent33.cpp). Compile and run without arguments (for example, GNU C++17 with optimization). The full local execution passed all orbit-coverage, classification, tensor-existence and simultaneous-transversal assertions, including the 15 complete rank-six union censuses. No external data or probabilistic search is used.
