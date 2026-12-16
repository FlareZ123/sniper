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

The checker enumerates every possible generic primary projection and another generic direction, matches their high-slope lists, applies these trace product containments, then performs the exact third-local and four cross-plane tests as before. All eight top classes have now completed, zero leaves:

```
PROJ3 2 0 2667 lines 2664 orientations 7809 scalar 5389252 primary 359694856 pairs 1529446053 masks 60237132 rank 22110942 local 136 cross 0 leaves 0
PROJ3 6 0 2667 lines 2664 orientations 7809 scalar 5389040 primary 363415096 pairs 1544569399 masks 60894902 rank 22321681 local 143 cross 0 leaves 0
PROJ3 8 0 2667 lines 2664 orientations 7809 scalar 5389248 primary 363995932 pairs 1541546859 masks 62008553 rank 22409438 local 122 cross 0 leaves 0
PROJ3 12 0 2667 lines 2664 orientations 7809 scalar 5389352 primary 714799338 pairs 5788144512 masks 312783871 rank 106838506 local 3392 cross 0 leaves 0
PROJ3 24 0 2667 lines 2664 orientations 7809 scalar 5389283 primary 365457848 pairs 1560548352 masks 62192320 rank 22607558 local 116 cross 0 leaves 0
PROJ3 32 0 2667 lines 2664 orientations 7809 scalar 5389008 primary 363679336 pairs 1547826610 masks 61022889 rank 22349942 local 119 cross 0 leaves 0
PROJ3 46 0 2667 lines 2664 orientations 7809 scalar 5389022 primary 348310852 pairs 1456834419 masks 56975380 rank 21048528 local 82 cross 0 leaves 0
PROJ3 188 0 2667 lines 2667 orientations 7938 scalar 5469909 primary 883475244 pairs 8521522545 masks 457573551 rank 159039951 local 298656 cross 0 leaves 0
```

Together with the nongeneric-projection result and previous rank-two line obstruction, this eliminates every nonzero-defect line with at least two generic directions that contains a projection (of rank two or three). In particular the affine weight-three branch is impossible: its central normalized residual is a rank-three projection by A49; among its three incident lines at least one contains two generic directions, since there are at most three nongeneric directions altogether.

Reproduction: [generic projection code](../sims/rank7_defect_proj3_22.cpp), [nongeneric projection code](../sims/rank7_defect_projN_22.cpp), both include the previous rank-two projection checker. The committed sources add unused-in-these-lanes high-record fields for the later all-nonprojection search and include guards; the completed runs used the same tests without those extra fields.

## Weight-four branch: common-update rigidity

Use the A49 affine Fano analysis. In the rank-one weight-four case, all four nonzero defects equal d, the lines off a central point p. Opposite residuals (at x and x+p) differ by the common update D=R_p/d of rank at most two. The scalar-locus exclusion of A87 implies D is nonzero for the remaining companion problem. At most three lines have two nongeneric directions (the at most three nongeneric directions are independent); hence at least one of the four nonzero lines is eligible and has three normalized rank-three nonprojections A_i, summing to I. All three A_i+D have rank at most three.

In the rank-nine factorization all u_i and h_i are nonzero. The three image spaces U_i are pairwise disjoint: a two-block relation would lie in ker J, but k has all three blocks nonzero. Dually the row spaces are pairwise disjoint. The rank inequality rank(A+D) >= rank A + rank D - dim(im A intersect im D) - dim(row A intersect row D) rules out rank(D)=1: its image line can be in at most one U_i and its row line in at most one row(A_i), so they cannot cover all three indices.

If rank(D)=2, the same inequality gives each sum of two intersection dimensions at least two. The common-update inequality of A49 (or summing the dimensions in the rank-nine external spaces) bounds the sum of the three image intersections by three and likewise the row intersections. Each intersection must have dimension exactly one: an intersection of dimension two with one U_i would make the other two zero, preventing total three. The three nonzero intersection vectors in im D sum to zero, so they constitute the unique relation k. Thus im D=span(u_1,u_2); dually row D=span(h_1,h_2).

Write D=[u_1,u_2] L [h_1,h_2]^T with L=[[a,b],[c,e]] invertible over F2, where the right bracket is the column of the two functionals. Put s_i=phi_i(k_i). In the bases (u_i,u_j),(h_i,h_j) write L_i=[[a_i,b_i],[c_i,e_i]]. In the combined four-dimensional image and row support of A_i and D, using the isomorphism furnished by A_i onto its image, their sum has block matrix

    [[ I_3+a_i k_i phi_i, b_i k_i ],
     [ c_i phi_i,          e_i   ]].

Its determinant is e_i(1+a_i s_i)+b_i c_i s_i=e_i+s_i, since det L_i=1. This follows by multilinearity of the determinant in the rank-one update, or by expanding the last row/column and using adj(I+a_i k_i phi_i) k_i=k_i. Rank at most three therefore requires e=s_1, a=s_2, a+b+c+e=s_3 (the last uses u_3=u_1+u_2 and h_3=h_1+h_2). As sum s_i=1, b+c=1; det L=ae+bc=ae=1 forces a=e=1. All three s_i=1, and L is exactly one of [[1,1],[0,1]], [[1,0],[1,1]].

This classifies the two rank-two updates analytically, and gives a stronger consequence. Let U=span(u_1,u_2) and W_0=sum Fix(A_i). The fixed planes form a direct sum of dimension six: their external vectors are annihilated blockwise by phi_i, whereas k is not, because all s_i=1. Each A_i acts as a rank-two projection on W_0, every h_i vanishes there, and D kills W_0. On U the evaluations h_i(u_j) are zero for i=j and one otherwise, so U intersects W_0 trivially. In basis u_1,u_2 the restrictions are

    A_1 = [[0,1],[0,0]], A_2 = [[0,0],[1,0]], A_3 = [[1,1],[1,1]],
    D = L [[0,1],[1,0]].

For either possible L, each A_i+D on U is a rank-one projection (direct multiplication of the three 2x2 matrices). Therefore all three shifted residuals A_i+D are rank-three projections on V=U direct-sum W_0.

Every other nonzero line contains two of these shifted points. To escape the projection obstruction above, all three other lines must have two nongeneric directions. This forces precisely three independent nongeneric directions n_1,n_2,n_3 and these other lines to be their pair lines. The central point p is then n_1+n_2+n_3 (the unique point on none of those three lines); the original line is {n_1+n_2,n_1+n_3,n_2+n_3}. Thus there is just one possible exceptional original line for each of the seven non-GF4 top classes. GF4 has only one nongeneric direction and is already impossible.

## Exact elimination of the seven exceptional weight-four prefixes

For a line of three nonprojections, use the cross identities A_i A_j=u_i h_j. Normalize each local row space by scalar conjugation and each image space by its scalar-orbit representative and actual scale. The field trace coordinates of u_A relative to the row quotient of A give a nonzero 3-bit column c_A; the restriction of phi_B to the scaled image basis gives a nonzero 3-bit row f_B. If B has image scale b and is conjugated by k, A B'=u_A h_B' is precisely the trace matrix on the normalized row/image bases at scalar t=kb being the rank-one matrix c_A f_B. In the opposite direction the scalar is s=a/k with a the primary image scale, so ts=ab. Precompute all 381 x 381 x 49 such rank-one trace-matrix lists; 7,112,889 slots, 3,307,080 scalar entries. Match the two lists, form the actual third map I+A+B', test rank three and nonprojection, then test its local invertibility and all four cross planes.

A further necessary scalar filter follows by evaluating the seven tests on a nonzero fixed vector of each A_i, where the other two maps vanish. Each of (f,g),(f+d,g),(f,g+d) must give an admissible scalar prefix. If S_r=E+rE, r_j=(p+epsilon)/(q+eta), c_j=f+r_j g, the allowed nonzero defects d avoid the union of f+S_p, g+S_q, f+g+S_z, c_j+S_{r_j}, (c_j+S_{r_j})/r_j for j=1..4. The code uses bit masks, grouping the up to four g lifts of a local coset without discarding any lift. Frobenius powers stabilizing the scalar orbit of E act on quotient lines, so only the lexicographically least line of each such orbit is required; the seven exceptional lines are each invariant under these symmetries.

Source: [rank7_defect_nonproj22.cpp](../sims/rank7_defect_nonproj22.cpp), blob 6003e29d0666dc25ba8d6dbf7f0ee2a9c9166f44. Build with `c++ -O3 -march=native -std=c++17 sims/rank7_defect_nonproj22.cpp -o nonproj`; run `./nonproj weight4`. Every exceptional line is explicitly located from its nongeneric directions, not selected from a sample.

```
NONPROJ 2 2578 2579 lines 1 scalar 659 defects 80914 pairs 2986676 relatives 538405 masks 2836 struct 2836 rank 2208 local 0 cross 0 leaves 0
NONPROJ 6 2624 2625 lines 1 scalar 659 defects 81940 pairs 3161712 relatives 572431 masks 3132 struct 3132 rank 2370 local 0 cross 0 leaves 0
NONPROJ 8 1758 1759 lines 1 scalar 659 defects 82121 pairs 2938466 relatives 535414 masks 2866 struct 2866 rank 2224 local 0 cross 0 leaves 0
NONPROJ 12 1929 1930 lines 1 scalar 690 defects 95670 pairs 1591958532 relatives 266590176 masks 1440102 struct 1440102 rank 1117554 local 0 cross 0 leaves 0
NONPROJ 24 1019 1020 lines 1 scalar 659 defects 81617 pairs 2933214 relatives 530985 masks 2852 struct 2852 rank 2204 local 0 cross 0 leaves 0
NONPROJ 32 722 723 lines 1 scalar 659 defects 81942 pairs 3382171 relatives 607969 masks 3229 struct 3229 rank 2444 local 0 cross 0 leaves 0
NONPROJ 46 2161 2162 lines 1 scalar 659 defects 82196 pairs 3218147 relatives 580198 masks 3056 struct 3056 rank 2408 local 0 cross 0 leaves 0
```

**Conclusion:** every nonzero affine defect pattern with rank(T)<=1 is impossible in the scalar-top/bottom rank-three-close companion branch, conditional on the earlier scalar-locus exclusion (which removes D=0 and the GF16 bottom). Rank-two and rank-three affine patterns and the additive branch require further work. These are exact finite computations and analytic arguments, not yet independently reviewed or fully kernel formalized.

## Full nonprojection census and forced additivity (19:02 UTC)

The same nonprojection checker has now exhausted every prefix with at least two generic directions for all eight top-plane classes, modulo the Frobenius powers stabilizing the scalar orbit of E. In the field polynomial basis used throughout, those powers (exponents of the squaring automorphism) are respectively {0},{0},{0,4},{0,2,4,6},{0},{0},{0,4},{0,1,2,3,4,5,6,7}. If E^sigma is a scalar multiple of E, applying sigma to bottom directions and conjugating every residual by sigma followed by the corresponding scalar output normalization preserves all pair tests, ranks, defects and projection types. Thus this is a genuine orbit reduction, not a random sample. Each line is represented by its even quotient bytes in increasing order and canonicalized under those powers. Every retained line is oriented with two generic directions. The three types of line obstruction (rank two, rank-three with a projection, rank-three without a projection) exhaust all possibilities since three maps of rank <=3 whose sum has rank eight have ranks (2,3,3) or (3,3,3).

For the first four completed class scans (a=2,8,12,24) the exact [ungrouped implementation](../sims/rank7_defect_nonproj_ungroup22.cpp), blob da89e1ff73481a6cf233bfda41ea36aaba07822b, was used. It checks the scalar fixed-vector conditions directly on all three pairs of quotient directions, and enumerates each g lift separately. Its packed/grouped successor (blob 6003e29d0666dc25ba8d6dbf7f0ee2a9c9166f44) tests exactly the same necessary scalar prefixes by the seven-plane masks explained above and groups g lifts with the same local coset. In either version all rank-one trace cross constraints and actual matrix tests are exact; counters can differ because of grouping. Compile either with `c++ -O3 -march=native -std=c++17 SOURCE -o nonproj` and run `./nonproj INDEX 0 2667 witness.txt` for the index of the representative in [2,6,8,12,24,32,46,188]. Every output witness file was empty.

```
NONPROJ 2 0 2667 lines 2664 scalar 1838254 defects 216764719 pairs 13642343448 relatives 2462789739 masks 13063335 struct 13063335 rank 10074603 local 97 cross 0 leaves 0
NONPROJ 6 0 2667 lines 2664 scalar 1718046 defects 202914273 pairs 7549912441 relatives 1363853520 masks 7339909 struct 7339909 rank 5658394 local 96 cross 0 leaves 0
NONPROJ 8 0 2667 lines 1377 scalar 950196 defects 112248966 pairs 6903355049 relatives 1248270248 masks 6616227 struct 6616227 rank 5101985 local 27 cross 0 leaves 0
NONPROJ 12 0 2667 lines 691 scalar 476808 defects 56553013 pairs 21391803813 relatives 3713944797 masks 22228364 struct 22228364 rank 17216445 local 903 cross 0 leaves 0
NONPROJ 24 0 2667 lines 2664 scalar 1838238 defects 217272699 pairs 13744747285 relatives 2482592382 masks 13140333 struct 13140333 rank 10138316 local 83 cross 0 leaves 0
NONPROJ 32 0 2667 lines 2664 scalar 1718004 defects 202927513 pairs 7587465967 relatives 1369477098 masks 7374759 struct 7374759 rank 5684022 local 98 cross 0 leaves 0
NONPROJ 46 0 2667 lines 1377 scalar 888097 defects 104581065 pairs 3780869463 relatives 682545197 masks 3669198 struct 3669198 rank 2829409 local 49 cross 0 leaves 0
NONPROJ 188 0 2667 lines 347 scalar 223221 defects 26574345 pairs 7739765793 relatives 1373463996 masks 8516853 struct 8516853 rank 6578280 local 80556 cross 0 leaves 0
```

**Theorem (forced scalar and residual additivity, all eight top classes).** Under the scalar-top/bottom rank-three-close hypotheses of the companion problem, conditional on the earlier scalar-locus exclusion, the unique coefficient and residual maps f and R are individually binary-linear. Indeed every nonzero affine defect must be confined to a line with at least two nongeneric directions, and there are at most three such lines. If the affine defect function d(l)=s+T(l) has rank(T)>=2, its zero fibre has size at most two on the full eight-element normal space, so among the seven nonzero normals it has at least five nonzero values: impossible. Rank(T)<=1 nonzero patterns were excluded above. Hence every Fano line has defect zero, equivalently f_x+f_y+f_{x+y}=0 for distinct nonzero x,y. This implies additivity including the zero and equal cases; R=F-M_f is also additive. No rank-only assertion of this kind would hold, as the explicit abstract countermodels in the reciprocal-pencil note demonstrate. The full actual pair-test census is essential.

This closes the nonadditive decomposition branch, not yet the additive branch, not the general nonscalar-top or nonscalar-bottom problem, and not the original Alfarano-Degen question. Author-level exact computation; independent review and external priority pending.
