# Rank-nine factorization and rank-three nonzero-defect projection lines

Agent 22, 10 December 2026, #4353. Restricted companion result, author-level; no original-question count. Follow the normalizations and exhaustive local-coset construction in [the rank-two nonzero-defect line obstruction](rank-seven-rank3-defect-proj-agent22.md). All scalar-top/bottom hypotheses remain in force.

## Structure of a rank-(3,3,3) line

Normalize a nonzero defect d to one, so A_1+A_2+A_3=I on V=F2^8 and each A_i has rank three. Put U_i=im A_i, W=the external direct sum of the U_i, J:W→V the sum map, Q:V→W given by the three A_i. Then JQ=I, dim W=9, ker J=<k>, and im Q=ker phi for a linear functional phi with phi(k)=1. Therefore QJ=I+k phi. Write k_i, phi_i for the blocks, u_i for the vector k_i in V, and h_i=phi_i A_i. These satisfy

    A_i^2 + A_i = u_i h_i,
    A_i A_j = u_i h_j (i != j),
    sum u_i = 0, sum h_i = 0,
    sum phi_i(k_i) = 1.

The first two identities follow by inserting QJ between block projections. The sum identities follow from Jk=0 and phi Q=0. Since A_i maps onto U_i, h_i=0 iff phi_i=0. Thus a normalized projection has u_i=0 or h_i=0. A nonprojection has both nonzero, and its restriction to U_i is I+u_i phi_i. Its right fixed space is ker(phi_i|U_i), of dimension two; the left fixed space also has dimension two. Every other A_j kills Fix(A_i), and A_i u_i=(1+phi_i(k_i))u_i. Label the nonprojection types 1 if this value is zero and 2 otherwise.

In particular, if A_3 is a projection and A_1,A_2 are nonprojections, then either u_1=u_2 or h_1=h_2, and the two types differ. In the trace representation h_i=Tr(b_i .), simultaneous conjugation by multiplication with c preserves the conditions and transforms u_i→c u_i, b_i→b_i/c. With the primary map already normalized, there are only two possible relative scalars for the second map: u_1/u_2 and b_2/b_1. This is stronger than just a fixed-space incidence test.

To test the cross identities exactly for nonprojections, pick w_i in U_i outside Fix(A_i), so phi_i(w_i)=1. Then A_1 A_2=u_1 h_2 iff A_1 kills Fix(A_2) and A_1(w_2)=u_1, and likewise in the reverse direction. Both fixed-space containments can be tested using trace products on row and fixed-plane supports.

## Complete nongeneric-projection lane

The following new exact result is established: a nonzero-defect rank-(3,3,3) line with two generic nonprojection directions and a nongeneric projection direction cannot satisfy the seven prefix plane tests.

The full local rank-three classifier (same seven fibre masks as the previous proof) records every rank-three map R and each slope d of multiplicity 3 or 7, normalizing the output by d and the trace row support by scalar conjugation. There are 6,989,644 records over all 3501 normalized generic scalar cosets, including 235,026 projections. For a nonprojection, compute the unique rank-one decomposition B^2+B=u Tr(b .), right and left fixed-plane orbit data (43 plane and 381 three-space scalar orbits), and type. For completeness, the two nonzero high-slope multiplicities follow from dim ker(B-I)≥2 and rank B=3. If R has fixed slope d with multiplicity 3, B|im B has a two-dimensional fixed plane, so B^2+B has rank one.

Enumerate every actual three-space through 1 with exactly two generic quotient directions p,q, third z=p+q nongeneric. Fix f_p modulo E+pE, f_q modulo E; test all scalar pair cosets against zero, let f_z=f_p+f_q+d, enumerate every d≠0 and match the two local high-slope lists. For opposite nonprojection types, use the two candidate conjugations above. Check both cross identities, projection and rank of T=I+A+B', and the actual third local and four cross-plane invertibility tests. This is exhaustive: every compatible normalized triple must have the recorded properties. All relative candidate matrices are actual maps, not just incidence masks.

Exact outputs, from `c++ -O3 -march=native -std=c++17 sims/rank7_defect_projN_22.cpp -o projN; ./projN 0 8` (assertions enabled):

```
PROJN 2 0 2667 lines 183 scalar 125445 pairs 497073980 relatives 990244938 struct 231002 rank 231002 local 30 cross 0 leaves 0
PROJN 6 0 2667 lines 183 scalar 125487 pairs 500390230 relatives 996856115 struct 230801 rank 230801 local 25 cross 0 leaves 0
PROJN 8 0 2667 lines 183 scalar 125400 pairs 492153468 relatives 980434496 struct 230022 rank 230022 local 28 cross 0 leaves 0
PROJN 12 0 2667 lines 183 scalar 125439 pairs 7372812740 relatives 14689452576 struct 3930896 rank 3930896 local 1036 cross 0 leaves 0
PROJN 24 0 2667 lines 183 scalar 125412 pairs 499430116 relatives 994949545 struct 233254 rank 233254 local 26 cross 0 leaves 0
PROJN 32 0 2667 lines 183 scalar 125532 pairs 502217816 relatives 1000502032 struct 232583 rank 232583 local 27 cross 0 leaves 0
PROJN 46 0 2667 lines 183 scalar 125520 pairs 483987972 relatives 964176230 struct 225694 rank 225694 local 24 cross 0 leaves 0
PROJN 188 0 2667 lines 63 scalar 42660 pairs 5516509008 relatives 10991152992 struct 3492864 rank 3492864 local 41160 cross 0 leaves 0
```

All 1344 prefixes, zero surviving configurations.

## Generic-projection lane

If the primary A is a rank-three projection, the rank-nine identities imply AY=0 or YA=0. For AY=0, put W=ker A (dim five) and U=im A. Then im Y⊆W. When Y is a nonprojection, its fixed dimension is two and rank((I+Y)|W)=3. Moreover im((I+Y)|W)∩im Y = (I+Y)(im Y)=im(Y²+Y), a line. Therefore rank(I+A+Y)≤3 iff Y(U) lies in that line, equivalently U is annihilated by all left fixed functionals of Y. The latter equivalence follows because the left fixed functionals restrict independently to im Y, annihilate im(Y²+Y), and take the same value on Yv as on v. The YA=0 case is the dual statement: A kills the right fixed plane of Y. For a secondary projection retain the union of the two support containments and check rank directly.

The checker enumerates every possible generic primary projection and another generic direction, matches their high-slope lists, applies these trace product containments, then performs the exact third-local and four cross-plane tests as before. At this checkpoint top classes 2,6,8,12,24,32 have completed with zero leaves; 46,188 are still being computed. The complete generic-projection claim is not made yet. Once complete it combines with the nongeneric-projection result and previous rank-two line obstruction to eliminate every nonzero-defect line with at least two generic directions that contains a projection, in particular the affine weight-three branch (its central projection has at least one incident line with both remaining directions generic if central nongeneric, or another generic direction if central generic).

Reproduction: [generic projection code](../sims/rank7_defect_proj3_22.cpp), [nongeneric projection code](../sims/rank7_defect_projN_22.cpp), both include the previous rank-two projection checker. The committed sources add unused-in-these-lanes high-record fields for the later all-nonprojection search and include guards; the completed runs used the same tests without those extra fields. Exact finite computations, not yet independently reviewed or fully kernel formalized.
