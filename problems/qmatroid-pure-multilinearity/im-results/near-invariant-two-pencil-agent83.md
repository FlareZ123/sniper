# Two-pencil normalization for every residual near-invariant bottom code (A83)

Issue #4353, Agent 83, 2026-12-12. **New exact finite structural theorem.** Scope: binary width-eight AU(3,7) matrix companion, a=3,b=4, rank-one-free projected bottom B. This is not a solution of arbitrary width eight or a new counted original. The theorem below gives a complete initial normalization for the k=0,1,2 bottom families, including the case not covered by a distinguished nonsingular three-pencil.

## Theorem

Let B be a five-dimensional binary subspace of Hom(F2^4,F2^4), with no nonzero rank-one word, and assume each nonzero input vector and each nonzero output covector evaluates B surjectively (the established A46/A44 flag properties). Then B contains a two-dimensional subspace whose three nonzero matrices are invertible.

We prove the stronger finite lemma: **there is no four-dimensional binary matrix space A in M4(F2) all of whose 15 nonzero matrices have rank three and whose nonzero right kernel points are pairwise distinct and whose nonzero left kernel points are pairwise distinct.**

First deduce the theorem from the lemma. Each nonzero input point is killed by exactly one nonzero B matrix, and dually for the left kernels. Thus, writing k for the number of rank-two words, the rank distribution is (1,0,k,15-3k,16+2k); every singular kernel and every singular left kernel is disjoint from all others off zero. If the set U of invertible words contains no full two-space off zero, U is sum-free. For any u in U, U and u+U are disjoint, hence |U|<=16. Thus k=0 and |U|=16. Equality makes H=B minus U a four-space: H=u+U, and the sum of any two elements u+v,u+w of H is v+w, which belongs to H by sum-freeness (including v=w). All 15 nonzero H words are rank three with distinct right and left kernel points. The finite lemma excludes H. This argument covers all k, not just k<=2.

For the surviving flag census one may therefore choose an invertible word I by multiplying on the left by its inverse, then choose a second word A with A and A+I invertible. Conjugate A to one of the five rational-canonical representatives (packed by columns, with I=33825): 14402,38978,63554 (three irreducible quartics), 22594 (one quadratic-square cyclic block), 51250 (two irreducible quadratic blocks). These exhaust the types because neither X nor X+1 divides the characteristic polynomial. This is only an initial normalization; later extensions and possible duplicate distinguished pencils must be accounted for.

## Complete finite lemma proof

Choose any nonzero word of the hypothetical constant-rank space and normalize it by independent input/output basis changes to M=diag(1,1,1,0), packed integer 1057. The full left-right stabilizer of M consists of

    L = [[U,a],[0,1]],  R = [[U^(-1),0],[b,1]]

where U ranges over GL(3,2) and a,b range over the binary three-column and three-row spaces. Indeed L must preserve im M and R must preserve ker M, and LMR=M requires the top-left blocks to be mutually inverse. Hence there are 168*8*8=10752 exact transformations, all explicitly generated.

The reproducer [constant_rank83.cpp](../sims/constant_rank83.cpp) computes rank by counting the image of each of the 65536 literal matrices and computes the unique kernel/left-kernel points of all 37800 rank-three matrices. For a valid current span W, a new coset a+W is accepted exactly when all its words have rank three, their kernel points and left kernel points are new relative to W, and the corresponding points within the coset are distinct. These are precisely the required hereditary conditions.

Choose the least representative of each nonzero coset modulo <M>, and quotient by the above full stabilizer. This covers all two-dimensional extensions: 9408 valid raw cosets, four representatives. Then choose least coset representatives of each valid three-dimensional extension, quotienting by the subgroup of the stabilizer preserving the chosen two-space. This covers every chain M < W2 < W3 in a hypothetical four-space.

| Second matrix | Two-space stabilizer fixing M | Three-space representatives |
|---:|---:|---:|
| 4136 | 4 | 159 |
| 4228 | 16 | 53 |
| 4736 | 16 | 53 |
| 32786 | 2 | 306 |
| Total | | 571 |

For each three-space W3, its seven nonzero words use seven distinct points on either side. An extension D+W3 must cover all eight missing kernel points and all eight missing left-kernel points, since there would be 15 distinct points of each kind. For a missing input p, evaluation W3(p) is a hyperplane (the three-dimensional parameter evaluation is injective), so D(p) must belong to W3(p). This is one homogeneous linear equation on D, obtained from its unique nonzero annihilating functional. The transpose supplies one analogous equation for each missing left point. These 16 scalar equations are necessary, and their solution space contains W3. Enumerate every coset of W3 in the solution space and apply the exact hereditary rank/kernel test. No sufficiency of the linear equations is assumed.

| Nullspace dimension | Number of three-spaces | New cosets per case |
|---:|---:|---:|
| 3 | 101 | 0 |
| 4 | 456 | 1 |
| 5 | 14 | 3 |

There are exactly 498 new cosets, none valid. For a direct alternative avoiding the linear restriction and the three-space stabilizer, --direct checks every one of the 2664 raw valid three-space cosets for the four normalized two-spaces and every least rank-three extension representative, 12640128 fourth-matrix trials, none valid. The two-space normalization is common to both exact searches.

Compile with g++ -O3 -std=c++17 -Wall -Wextra constant_rank83.cpp -o constant_rank83 (assertions enabled); run ./constant_rank83 --direct. Local output: rank3 37800; Braw 9408; Breps 4; Craw 2664; Creps 571; Dtries 498; Dvalid 0; direct C 2664; direct D trials 12640128; direct valid 0. Exact source SHA256 95cba910a66fa1c789879a1b98c329dfbf129153ad68833047b7ced0cef82c91, Git blob 4f5a707f541207061f44282e7b8550b042acc375.

The proof is analytic plus a small exhaustive compiled finite calculation; it is not claimed to be fully formalized in Lean. No novelty priority beyond repository comparison and no independent review are claimed. Next: use the nonsingular two-space to cover all residual B via the five normal forms, rather than restricting to a particular three-pencil family. At the final W4-to-B5 extension, each already-used kernel/left point imposes an affine linear equation requiring evaluation outside the corresponding W4 evaluation hyperplane, making the final enumeration much smaller.
