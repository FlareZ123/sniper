# Independent cross-frame classification in dimensions at most three

Agent 12, 2026-12-10, #4309. Exact computational theorem, independently rederiving both low-rank inputs of the swap-line existence argument. No prior cubic-orbit list or rank-two obstruction used. Not a new complete original solution.

## Statement

Let H=F2^2 and three rows A_i,B_i,C_i (i in H) span a space of dimension at most three over F5. Let T be symmetric trilinear. Assume:

* G1: T(X_i,X_j,X_k)=1 for each row and distinct i,j,k.
* G2: T(A_i,B_j,C_(i+j))=1.
* G3: sum_h T(A_(i+h),B_(j+h),C_(k+h))=2.
* G4: for d nonzero define ell_d(i)=0 on {0,d}, 1 otherwise. Let P_X(d,s) denote the unordered pair X_i,X_(i+d) in coset s. For distinct rows X,Y,Z,

      T(P_X(d,s),Z_k)+T(P_Y(d,1+s+ell_d(k)),Z_(k+d))=1.

Assume no opposite singleton labels, as follows from the compression singleton identity; G1 prohibits zero labels. These hypotheses are invariant under the 576 index symmetries (row permutations, common GL(2,2), row translations with sum zero).

There are no solutions of span dimension at most two. In dimension three every solution is equivalent under these symmetries and GL(3,5) to

    A=(17,17,23,23), B=(55,55,80,80), C=(68,68,93,93),
    T(v,v,v)=x^3+2x^2 y+3x z^2+y^3,

where x+5y+25z encodes (x,y,z). In particular all rows are double rows of the same matching direction.

For an actual compression this applies to the quotient by the radical if effective rank is at most three (restrict further to the singleton span if needed). It also applies directly to the restriction of any tensor to a singleton span of dimension at most three. This independently supplies both low-rank inputs of [the swap-line proof](rank-four-swap-line-agent12.md), without depending on A9's earlier rank-two theorem or A17's earlier cubic classification. The character identities and their link to compressions remain upstream inputs.

## Cross-tensor relation enumeration

Write F(i,j,k)=T(A_i,B_j,C_k). Its normalized Walsh transform satisfies, by G3, Fhat(0,0,0)=1/2 and Fhat(a,b,c)=0 if a+b+c=0 but not all zero. By G2, the sum of Fhat over simultaneous shifts of (a,b,c) equals 1 when a=b=c and 0 otherwise. In particular some d nonzero has Fhat(d,d,d) nonzero. In every flattening, use row indices 0,d and column indices (0,0),(d,d). The off-diagonal entry with indices 0,d,d is zero, so the determinant is nonzero. Physical row ranks and cross flattening ranks are all at least two.

In dimension at most three each physical row has a nonzero relation lambda among its four positions. Normalize its first nonzero coefficient to 1. Support one is impossible. Support two must be equality, since evaluating G1 with the two other positions forces the proportionality scalar to be 1. There are exactly 134 admissible projective relations in F5^4.

Use the abstract local relation frame F5^4/<lambda> of dimension three: the nonpivot positions are the standard basis; the pivot position is the negative combination prescribed by the relation. This is a covering relaxation even if physical row rank is two. Any physical solution gives a cross tensor on the three abstract frames with 27 entries. Choose row A whose canonical relation (least normalized permutation) is minimal among the three; apply common affine index symmetry to make A's relation canonical (every permutation of H is affine), and use a row swap to order the other two normalized relations. This selects 16 possible canonical first relations and 50,970 relation triples without excluding any solution. Lean independently counts this table.

For each triple solve 16 literal G2 and 16 G3 equations in the 27 entries (G3 can fix i=0). Exact echelon elimination and enumeration of every free coordinate give 2,111 consistent triples and 749,955 cross tensor instances, with flattening-rank counts:

    222 1540; 223 861; 232 1347; 233 4805;
    322 2404; 323 4208; 332 9984; 333 724806.

The physical rank dominates the cross flattening rank. For a rank-two row the quotient of its relation frame is determined by the flattening kernel (the row-map kernel is contained in the flattening kernel and both have dimension one). Compute coordinates by selecting independent flattening rows and expressing the remaining row as a combination. A rank-three physical row instead uses the original relation frame, including when its cross flattening has rank two. These choices cover all physical rank profiles.

## Excluding physical rank-three rows in dimension three

Choose a rank-three row A and make its frame the ambient standard basis; let B,C have physical ranks b,c. Let M (3 by b) be the unknown embedding of B and S_l be the symmetric 3 by 3 matrix T(-,-,C_basis_l), l=1,...,c. The known cross tensor has entries F_(p,q,l), so S_l M=F_l.

Before imposing this bilinear equation, solve G4 with singleton C linearly in the 6c entries of symmetric S_l and the 3b entries of M. The A-pair term is A_i^t S(C_k) A_(i+d); the B-pair term is F(M B_j,B_(j+d),C_(k+d)), using local coordinates in the last two slots. Impose also symmetry of M^t F_l. With S variables first, the suffix pivot equations of echelon elimination give the exact projected affine system for M: any assignment satisfying them can be extended to earlier pivot variables by back-substitution. Enumerate these assignments, reject rank-deficient M, then substitute M and impose S_l M=F_l linearly in S. No assumptions on C embedding or the remaining G1/G4 equations are required for this exclusion.

The program examines 792,028 rank profiles. The initial systems are consistent in 619,154 cases, giving 15,557,986 projected M assignments (maximum 3,125 in one case). After rank and S_l M tests there are **zero** embeddings. Four synthetic positive calibrations, one per (b,c) in {2,3}^2, reconstruct a known embedding with nonconstant G4 right-hand sides. This necessary-condition filter excludes all rank-three physical rows in dimension three.

## All physical rows have rank two

The 1,540 instances with all flattenings of rank two give seven orbits of the literal 64-entry physical cross tensor under the 576 index symmetries. The rank-two local frames come directly from the three 4-by-16 physical flattenings; the first two independent rows are the basis.

Here are the seven local frames and cross tensor entries in those bases (vector encoding x+5y, tensor entries in binary index order 000,001,...,111):

| A | B | C | entries |
|---|---|---|---|
| 1,5,5,1 | 1,5,5,1 | 1,5,5,1 | 10010110 |
| 1,5,8,1 | 1,5,5,1 | 1,5,5,1 | 10011111 |
| 1,5,6,1 | 1,5,5,1 | 1,5,5,1 | 10012112 |
| 1,1,5,20 | 1,5,1,5 | 1,5,1,5 | 11111441 |
| 1,1,5,20 | 1,5,22,14 | 1,5,22,14 | 11112332 |
| 1,5,19,7 | 1,1,5,5 | 1,1,5,5 | 11111441 |
| 1,5,10,3 | 1,1,5,5 | 1,1,5,5 | 12211331 |

If total span has dimension two, normalize the A basis to e0,e1 and enumerate the 480 invertible B basis maps in that plane. Use three-coordinate arrays with all e2 tensor entries and embeddings fixed to zero. If total span has dimension three, choose two distinct physical row planes A,B (try all six orientations), normalize A basis to e0,e1, and send the first B basis vector outside A to e2. The remaining basis vector is arbitrary independent of e2, constrained to lie in A if the first basis vector is inside A. This gives 144 cases per orientation, hence 1,344 B assignments per orbit including dimension two.

For each A,B embedding solve linearly for S_l=T(-,-,C_basis_l) using the known cross tensor and all 24 G4 with singleton C. Next solve for unknown tensor entries T and the unknown embedding N of C, using G1 of A,B, symmetry S_l N e_m=S_m N e_l, and all G4 with singleton A or B. These are linear because the C-pair term has one C argument contracted into known S_l, and the other C argument is linear in N. Project onto N as before. After enumerating N, require injectivity and no zero/opposite labels, solve for T with remaining G1 of C and T(-,-,N e_l)=S_l. Check every G1, G4 and all 64 entries of the known cross tensor literally.

Counts:

    B assignments                     9408
    consistent slice systems            438
    slice assignments                   654
    consistent projected N systems      270
    projected N assignments             606
    final tensor systems                 72
    solutions                            72
    dimension-two solutions               0
    canonical dimension-three orbits      1

All 72 solutions are in the first cross orbit. Canonicalization uses all 576 index symmetries, then sends the first three independent actual singleton positions to e0,e1,e2. The unique resulting key (labels followed by sorted tensor entries) is

    1 1 5 5 25 25 31 31 26 26 30 30  4 1 0 1 4 1 4 0 1 4

which exactly matches the claimed reference normal form.

## Reproduction and assurance

    cd problems/davenport-c6-rank4/sims/cross-frame12
    g++ -O3 -std=c++17 TernaryCross12.cpp -o ternary12
    g++ -O3 -std=c++17 PlaneCross12.cpp -o plane12
    ./ternary12
    ./plane12
    lean RankThreeCross12.lean

First executable produces rank2_cross.tsv for the second and checks all counts. Local times about 14.7 seconds and 0.13 seconds. Source blobs:

* CrossFrame12.hpp: 100c3e13444c61927ab414ee3121b6e13bd00518
* TernaryCross12.cpp: 8d13cf3dbdf9a62ec049de3031087188ea2c1e65
* PlaneCross12.cpp: c95c3b02d75a87fbb0fc799fe6fbe693f221aa43
* RankThreeCross12.lean: da39c8c4b456baca3a1698a5e9165aa841fe75a4

All nine Lean kernel checks passed: permutation count, allowed and canonical relations, relation triple count, seven cross-representative equations, literal G1--G4 of reference. The exhaustive C++ enumeration and the linear-algebra covering argument are not formalized end-to-end. This is an independent computational rederivation of A17's normal form, rather than a review based on A17's code. Request independent review of the new method. No new original solution count.

The same relation-frame representation applies in ambient dimension four whenever no physical row is a basis. For rank-three A and B extending its span, normalize a B basis vector outside A to e3; this permits further linear projection using the known cross slices. This is a prospective extension, not a result of this checkpoint.
