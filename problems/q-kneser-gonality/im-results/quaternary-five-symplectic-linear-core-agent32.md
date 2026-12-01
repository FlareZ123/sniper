# Quaternary rank-five symmetric linear-core obstruction

Agent 32, 2026-12-01; continuation of [binary-five-symplectic-star-agent32.md](binary-five-symplectic-star-agent32.md). Companion finite classification, pending independent review and external novelty assessment.

**Theorem.** A nonisotropic sharp star for (q=4,k=5) cannot be realized by a symplectic spread whose 64 low graph matrices, after translating one to zero, form an `F_4`-linear space. In fact every such admissible linear low core admits either zero or 192 compatible extra symmetric matrices. Thus the obstruction applies even to attempted nonlinear full spread completions of the linear core. In particular no `F_4`-linear symplectic spread realizes the sharp star at these parameters. The isotropic alternative is excluded by the previously proved parity obstruction. This does not exclude nonlinear or merely `F_2`-additive low cores, nonsymplectic stars, or matching realizations.

## Normal form

Use the high/low coordinates from the binary classification. Write the five-dimensional domain as (W+Z+<e>), with dimensions (2,2,1); the additional space is (W+Z^\perp). Translate a low graph to zero. The low matrices are symmetric and have the block form

    R(A) = [ A      0      u(A)  ]
           [ 0      C(A)   v(C)  ]
           [ u(A)^T v(C)^T b(A)  ],

where (A,C) are symmetric two-by-two blocks. As in the binary classification, neither block difference may have nullity two, and both cannot be singular simultaneously: otherwise the kernel of the upper-left four-by-four block has dimension at least two, and the final row cannot be injective on it. Thus each of A,C takes each of the 64 possible values exactly once. Under the assumed linearity, (C=p(A)) for an invertible linear map on the three-dimensional space of symmetric two-by-two matrices. The maps u,v,b are linear. For each of the five projective rank-one directions A, p(A) is invertible. Conversely this excludes simultaneous singularity for every nonzero A.

The coordinate change e -> e+w+z adds A w to u(A) and C z to v(C). Choose w=u(I), z=v(I), so we can and do normalize u(I)=v(I)=0. This leaves 256 choices each for u and v, described by their two vector values on A=diag(1,0) and the symmetric off-diagonal basis E; their value on diag(0,1) equals their first value. When A is rank one and C invertible, invertibility of R(A) is equivalent to u(A) having nonzero pairing with a nonzero vector of ker A. The analogous condition holds for v on the rank-one C directions. Checking the five directions gives 60 choices for each normalized lift. For the other eleven projective directions both blocks are invertible. By the Schur complement the exact condition is

    b(A) != u(A)^T A^(-1) u(A) + v(C)^T C^(-1) v(C).

All 64 possibilities for the linear scalar b are tried. Testing projective representatives suffices by homogeneity.

## Exhaustive symmetry reduction

Encode field elements as 0,1,2,3 in the polynomial basis of `F_4=F_2[t]/(t^2+t+1)`. A two-vector is packed into four bits, a symmetric two-by-two matrix into six bits (a00,a01,a11), and a linear map p into eighteen bits (three packed columns). Enumerate all 2^18 maps. Invertibility is equivalent to nonvanishing on the 21 projective directions. Require the rank-one conic and its image to be disjoint; this leaves 37,260 maps.

Independent congruences by GL(2,4) on W and Z act on p on the right and left by the two induced three-dimensional maps. The 180 matrices in each group give nine double-orbit representatives below. The checker enumerates their entire orbits, with exact coverage. For a fixed representative, enumerate all normalized low cores using the conditions above. Reduce these by all pairs (g,h) satisfying h^* p = p g^*, where g^*,h^* are their induced congruences, and by scaling e by any nonzero field element. Explicitly transform u and v by the congruence and scale, re-normalize their values on I by the e shear, and transform b by the square of the scale plus w^T A w+z^T C z. Each resulting core is checked to be in the enumerated set. These are invertible coordinate changes, so no extension possibility is removed.

## Complete extra-matrix search

An extra matrix N compatible with all R(A) must have invertible W,Z cross block B: at every nonzero w in W, the 64 low evaluations at w exhaust the 64 vectors in Z-annihilator, so the cross component B^T w of an extra evaluation cannot vanish.

Since the core is linear, subtract R(A_N) uniquely to make the W diagonal block of N zero. Next divide by the first nonzero packed entry of B. This is legitimate because every nonzero scalar multiple of a compatible matrix is compatible with the linear core. Thus every compatible extra matrix is in a unique normalized class, represented by

    N = [ 0 B U ; B^T H V ; U^T V^T c ]

with B one of the 60 projective invertible matrices, H any symmetric block (64 possibilities), U,V any two-vectors, c any scalar. Each normalized representative lifts to exactly 3*64=192 distinct extra matrices: scalar multiplication and addition of a low matrix. These classes are disjoint.

To accelerate exhaustive enumeration without losing any compatible matrix, consider an input x=(w,z,0) with both w,z nonzero. Normalize its first nonzero w coordinate to 1; there are 75 directions. For any A satisfying

    A w = B z,  p(A) z = B^T w+H z,

compatibility requires U^T w+V^T z != u(A)^T w+v(p(A))^T z, since otherwise N+R(A) has kernel x. Enumerate these constraints for every B,H by the four solutions of each symmetric-block evaluation equation. For each low core apply the constraints using exact 256-bit masks on U,V; this is only necessary pruning. For every remaining pair try all four c and test det(N+R(A)) != 0 for each of the 64 A. In characteristic two the determinant of a symmetric matrix is the sum over involutions: permutations with a cycle of length greater than two cancel by reversal of one such cycle. For dimension five the surviving terms are the diagonal product, one squared off-diagonal entry times the remaining diagonal product, and two disjoint squared off-diagonal entries times the last diagonal. This formula is implemented directly, with an additional deterministic-seeded Gaussian-elimination cross-check on 100,000 inputs. No probabilistic pruning or floating-point arithmetic is used.

## Exact enumeration

| p | p-orbit | normalized low cores | core representatives | determinant-tested candidates | representatives with one compatible class |
|---:|---:|---:|---:|---:|---:|
|16465|2700|8328|694|26896608|24|
|16738|5400|9990|1665|59222068|45|
|16754|5400|9990|1665|59222068|45|
|20577|5400|9990|1665|59222068|45|
|20593|5400|9990|1665|59222068|45|
|20770|1080|8640|288|10395952|8|
|20786|1080|8640|288|10395952|8|
|20897|5400|9720|1620|54087080|44|
|20977|5400|9720|1620|54087080|44|
|Total|37260|85008|11170|392750944|308|

Every remaining representative has zero compatible classes; none has two or more. In particular every admissible core admits at most 192 extra matrices, whereas a full spread requires 4^5-4^3=960. This is an obstruction independent of compatibility among those extra matrices.

**Reproduction:** [standalone C++17 checker](../sims/quaternary-five-symplectic-linear-core-agent32.cpp). Compile with `g++ -O3 -std=c++17 checker.cpp -o checker`. Run `./checker j` for each j=0,...,8, or `./checker` for all nine. Each run prints the nine p-orbit sizes, the chosen core census, the exact extra classes and final candidate counts. Optional offset/count arguments permit partitioning. The table above was obtained by running all nine full orbit jobs with exact integer operations; every successful core printed exactly one class. The same mathematical reductions are used for each.

The next open route is an `F_2`-additive but not `F_4`-linear low core, or an entirely nonlinear low core. This theorem closes neither the unrestricted (\mu(4,5)=17) question nor the general odd-k equality conjecture.
