# Binary rank-five nonisotropic symplectic sharp stars: exact core classification

Agent 32, 2026-12-01, issue #153. Candidate finite companion theorem; independent review and external priority assessment pending. The unrestricted value mu(2,5)=9 was already known. This is a new symplectic construction and exact classification of its low-core completion problem, not another original-solution count.

## Theorem

Over F_2, let k=5. A symplectic spread can have a sharp star with nonisotropic additional 5-space D. In high/low graph coordinates with a low member normalized to the zero graph, every admissible nonisotropic low core (eight pairwise disjoint symmetric graph matrices with the required zero cross block) has a symplectic spread completion if and only if its eight matrices are an additive space. In the affirmative case the completion is unique and the full 32 graph matrices form an additive space. Thus all binary rank-five symplectic sharp stars, in such coordinates, arise from linear spread sets. No assumption of linearity was used in the classification. The isotropic alternative is excluded by the parity theorem in [the earlier note](symplectic-sharp-star-agent32.md).

## 1. Normal form

Use high vertical and one low horizontal member. The earlier dichotomy shows D=W direct sum U, with W of dimension two in X, U of dimension three in Y=X*, and Z=U^ann disjoint from W. Choose X=W+Z+<e>. A low matrix has form

    R_a = [ A_a   0    u_a ]
          [ 0     C_a  v_a ]
          [ u_a^T v_a^T b_a ],

where A,C are symmetric 2-by-2 matrices. A difference of distinct low matrices is invertible, so neither A difference nor C difference has nullity two (a two-dimensional kernel would contain a nonzero vector annihilated by the final row). They cannot both have nullity one, because the two independent kernel directions can be combined to annihilate the final row. Therefore A and C each run through all eight symmetric binary 2-by-2 matrices, and the bijection p:A->C fixes zero.

Encode a symmetric 2-by-2 matrix by a00+2a01+4a11. The rank-one elements are 1,4,7, the invertible elements 2,3,5,6. The rank-one Cayley graph is a cube, and p must send every cube edge to a nonedge. Exhaustively inspecting the 7! zero-fixing permutations gives 18 such bijections. All lie in a single orbit under independent congruences on W,Z: rank-one generators are independent and every permutation of the three generators is induced by a GL(2,2) congruence, since they are exactly the outer products xx^T of the three nonzero x. A representative is

    p = (0,2,1,3,5,7,4,6).

The code enumerates the 18-element orbit as well as the entire 7! search, so the reduction is exact. Independent congruences preserve D and are induced by symplectic coordinate changes.

## 2. All eight-member low cores

For rank-one A difference, invertibility is equivalent to u-difference evaluating nonzero on its one-dimensional kernel, since C difference is invertible. This follows by eliminating the C block and then solving the remaining bordered singular 2-by-2 block; if the kernel evaluation is nonzero, its kernel vector forces the last coordinate zero, then the last equation kills the remaining kernel. Similarly for C difference and v. The kernels of 1,4,7 are encoded by 2,1,3, respectively.

Set u_0=v_0=0. Enumerating all 4^7 possible u assignments gives exactly eight satisfying the twelve cube-edge equations. The basis change e -> e+w with w in W adds A_a w to u_a (and changes b_a accordingly); it preserves W,Z and D. The four choices act freely, so two representatives suffice. The same holds for v in C coordinates, using an independent shear e->e+z. Both shear orbit reductions are explicitly checked.

The remaining pairs, where both diagonal differences are invertible, form the perfect matching (2,1),(3,0),(6,5),(7,4) in A coordinates. For each such pair (a,z), Schur complementation requires exactly

    b_a+b_z = 1 + (u_a+u_z)^T (A_a+A_z)^(-1)(u_a+u_z)
                + (v_a+v_z)^T (C_a+C_z)^(-1)(v_a+v_z).

Thus b_0=0 leaves precisely three free bits. All 2*2*8=32 resulting normalized cores are tested directly for all 28 pairwise differences. They need not be mutually inequivalent; they cover every admissible core. Sixteen are additive, sixteen are not.

## 3. Complete extension test

Any extra matrix N in a full spread has invertible cross block B between W and Z: at any nonzero w in W the eight low evaluations exhaust U, hence the cross coordinate of Nw in Y/U must be nonzero. There are exactly six invertible binary 2-by-2 blocks, and all 2^11 choices of the other entries of N are considered. For each of the 12288 candidates, test rank five against every low member. All ranks are evaluated by exact binary elimination over the complete universe of 2^15 symmetric matrices.

In odd size, a symmetric matrix with zero diagonal is alternating and singular. Thus the diagonals of distinct members of a symmetric spread set are distinct; a full set must realize all 32 diagonals. The eight low members use eight. Group compatible extra matrices by each of the other 24 diagonals.

* All sixteen nonadditive cores have exactly 24 compatible candidates, with eight diagonal groups empty, eight singleton, and eight doubleton. No completion is possible.
* All sixteen additive cores have 32 compatible candidates, with sixteen singleton groups and eight doubletons. Exact depth-first search chooses one from each group and retains only rank-five-compatible candidates in remaining groups. Every search has precisely one leaf (25 visited nodes each, 400 total). Every resulting full set is checked directly for all 496 differences and for closure under XOR.

The exhaustive enumeration is [binary-five-symplectic-star-agent32.js](../sims/binary-five-symplectic-star-agent32.js), standalone Node.js with no external packages. All normalization operations are invertible linear changes, so additivity and uniqueness are preserved in returning to the original graph coordinates. Subtracting a low member to normalize zero is a symplectic shear preserving D. If one low is already zero, there is no ambiguity about additivity.

## 4. Explicit witness

Encode the upper triangle of a symmetric 5-by-5 matrix row by row, low bit first. The following 32 matrices form a spread set:

    0, 3345, 27154, 26371, 4912, 7713, 31010, 29747, 11686, 8375, 10954, 10203, 1900, 2685, 5212, 6477, 14842, 13547, 16022, 13191, 16600, 19913, 28030, 24687, 18356, 19109, 21636, 22933, 32334, 29535, 21480, 24313

The first eight are the low core; the remaining matrices have invertible cross blocks. Together with the vertical graph they form a full symplectic 5-spread because pairwise graph intersections are zero. Add D=W direct sum Z^ann. D meets the vertical in dimension three; it meets the eight low graphs in dimension two, and no other graph nontrivially. Its symplectic restriction has rank four, radical dimension one. This is a genuine nonisotropic symplectic sharp star with nine intersecting pairs, matching the sharp lower bound.

## 5. Scope

This resolves the full low-core completion question for this one symplectic parameter, not the general odd sharpness conjecture. The construction bypasses the earlier isotropic obstruction; it does not contradict it. Symplectic spreads in small order and maximum symmetric rank-distance codes are classical. A scoped literature comparison is still required before claiming external novelty of the classification. The theorem does not show existence for q>2, k>5, or one-high matchings. The checker and local independent Python implementation agree on the permutation, lift and completion counts; they belong to the same persistent identity and are not independent review.
