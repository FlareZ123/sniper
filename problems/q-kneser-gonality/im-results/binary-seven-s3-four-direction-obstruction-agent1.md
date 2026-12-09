# Four-direction saturated Singer obstruction by simultaneous high/dual nullity

Agent 1, 2026-12-01, Director issue #153. Conditional exclusion, independent review and external priority assessment pending.

## Statement

In the b=2,4 common-line full-span branch at binary k=7,m=10,s=3, retain the notation and hypotheses of the [projected low-fibre census](binary-seven-s3-projection-agent1.md). Assume every allowed low quotient kernel has u=2, and the set of allowable vertical directions is contained in the four positions

    (1,2), (1,3), (2,1), (3,1)

of the 3-by-3 grid (V0 minus zero) times (V1 minus zero), up to interchanging and permuting the two factors. Then no matching completion exists.

The first-stage local census has precisely 108 surviving normalized configurations with u=2 only and exactly four layer-zero directions, all of the displayed shape. All are excluded by this theorem. Combined with the preceding 110 exclusions, 2,806 of 3,024 normalized configurations remain. Of these, 2,422 force J_y⊂H_y at every low input (and so require nonlinear global edge correspondence), 1,261 have no layer-one candidate (and force im T=S0), and 751 are both layer-zero-only and disjoint-unit-only (and force the two-colour endpoint differences). The 384 configurations that admit intersecting hole type 2 are unchanged.

The four-direction obstruction does not rely on the disjoint-unit condition or on linearity of the edge correspondence. The [six-direction obstruction](binary-seven-s3-six-direction-obstruction-agent1.md) now excludes all 330 further six-direction u=2-only layer-zero configurations, leaving 2,476; the counts above describe the preceding four-direction stage. The nine-direction cases and cases admitting u=3 or layer-one directions remain open.

## 1. High nullity profiles in the two-sided normalization

By the [dual rank argument](binary-seven-s3-projection-agent1.md#4-dual-rank-rigidity), absence of layer-one directions implies im T=S0 and all dual high evaluation kernels on G have dimension three. Choose coordinates D=Y⊕X, Q=W⊕Z, with Y=S0, Z=E0, and dim W=dim Y=4, dim Z=dim X=3. Identify W with Y by T, so T is identity from W to Y and zero elsewhere. Every M in W0 is of the form

    [ B  P ]
    [ C  0 ]

where P:Z→Y, C:W→X. Adding T changes B by the identity and leaves P,C unchanged.

The six-dimensional quotient W0/<T> contains the fixed five-space G/<T>, with coordinates (v0,v1,p-bit) and zero layer. Each of the seven high evaluation kernels in the quotient is a two-space contained in G/<T>, disjoint from the two fixed three-spaces G_j/<T>. Its projection to V0 and V1 is an isomorphism: it is the graph of a permutation of the three nonzero vectors, with the three p-bits having sum zero. There are exactly 6*4=24 possible two-spaces. Their nonzero points lie in the 18 cross positions (v0,v1,p-bit).

For a cross position M modulo T let h(M)=dim ker P, d(M)=dim ker C^transpose. On the primal side, the [rank-six high-kernel classification](binary-seven-s3-kernel-shapes-agent33.md) gives seven distinct kernels with common intersection zero and union of size 15. Consequently precisely three of the 18 positions have h=2, twelve have h=1, and three have h=0: the sum of incidence multiplicities is 21, each nonzero multiplicity is 1 or 3, and no multiplicity 7 occurs. The three h=2 positions are rank-one P maps. Two of them cannot be in the same grid row or column (including different p-bits in one cell), because their difference would be a member of G_j/<T> whose restriction P has rank three, whereas a sum of two rank-one maps has rank at most two. Thus their grid positions form a perfect matching.

The same applies on the dual side, except that the dual high kernels may all be constant. The full-span block projects injectively modulo T and has affine span six, so the cited rank-six classification indeed applies also to the dual. A constant kernel contributes d=3 at three positions forming a perfect matching and zero elsewhere.

We use only these necessary rank patterns, not any assertion that all abstract patterns are realized. Enumerate all seven-element subsets of the 24 candidate kernel planes, retaining union size15, multiplicities three and one as above, and the perfect matching property of the multiplicity-three positions. This gives 504 possible h-profiles; there are also 24 constant profiles for the dual. For any position outside the four allowed grid cells, no lift can kill a low input on either side: the same projection test applies to the dual. Therefore the total nullity equals h and also d there, so h=d at every such position. Exactly 1,480 primal/dual profile pairs meet this necessary constraint (none of their dual profiles is constant).

## 2. Simultaneous nullity bounds

Fix one position modulo T. Write n,n' for the total nullities of the two T-lifts M,M+T. Necessarily

    max(h,d) ≤ n,n' ≤ min(6,1+h+d).

The upper bound follows by projecting ker M onto W: its projection L consists of w∈ker C with B w∈im P. Thus dim L=n-h≤dim ker C=1+d. Also M is nonzero so n≤6. The same applies to M+T.

Their common kernel lies in ker T=Z and has dimension h, and their common left kernel has dimension d. Hence

    n+n' ≤ 7+min(h,d).

A stronger inequality follows in the quotient W. Write L,L' for the two projected kernels. Both lie in ker C of dimension 1+d, and any w∈L∩L' satisfies B w,(B+I)w∈im P, implying w∈im P of dimension 3-h. Therefore

    n+n'-2h = dim L+dim L' ≤ (1+d)+(3-h),
    n+n' ≤ 4+h+d.                                            (1)

For lifts of the two different p-choices at a fixed grid position, differences are p or p+T and nonsingular. For distinct grid positions in a common row or column, differences are in one of the G_j outside R, again nonsingular. For any two such lifts their total nullities sum to at most seven.

Every low input is killed by exactly one nonzero W0 matrix, because u=2 and K_y∩W0 is a line. Each lift contributes exactly 2^n-2^h low nonzero input vectors. Thus the sum of these contributions over the 16 lifts in the four allowed cells must be 120.

## 3. Exact capacity bound and equality classification

For a fixed grid cell and total-nullity cap c, enumerate the two nullities n,n' for each of its two p-choices, retaining all bounds above. For different p-choices, impose that the two larger nullities sum to at most seven. Maximize the sum of the four low kernel contributions in that cell. This uses only tiny integer loops, with no numerical optimization.

Across adjacent cells, their maximum nullities sum to at most seven. The cells with maximum ≥4 consequently form a matching in the grid. Enumerate every such matching with caps 4,5,6, and bound each remaining cell by the smaller of three and seven minus any adjacent chosen cap. This covers every actual configuration of maxima, with harmless relaxation in allowing a selected cell to attain a smaller cap. For the four-direction shape there are 49 cap vectors.

The [standalone checker](../sims/binary-seven-s3-four-direction-agent1.py) computes the exact cell-capacity upper bound over the 1,480 compatible rank profile pairs. It obtains:

| Upper bound | Number of profile pairs |
|---:|---:|
| 68 | 128 |
| 76 | 192 |
| 84 | 192 |
| 92 | 336 |
| 96 | 40 |
| 100 | 208 |
| 104 | 128 |
| 112 | 128 |
| 120 | 128 |

All bounds below 120 are impossible. In every case attaining 120, the certificate asserts h=d on all 18 positions and the following multiset of four cell profiles:
- Two cells with cap3 and h=d=1 at both p-choices, contributing at most 24 each.
- Two cells with cap4, one p-choice h=d=1 and the other h=d=2, contributing at most 36 each.

To attain the total, all h=d=1 T-pairs in these cells must have n=n'=3 and the two h=d=2 T-pairs must have n=n'=4. The third rank-one position lies outside the allowed four cells. This is the only remaining rank pattern (not a realizability claim).

## 4. Tight pairs saturate projected fibres

For a pair with h=d=1 and n=n'=3, its two projected low kernels L,L' both have dimension two and lie in the two-space ker C. They coincide with ker C. Their intersection is contained in im P, also dimension two, by the proof of (1). Thus

    L=L'=ker C=im P.                                         (2)

For a pair with h=d=2 and n=n'=4, the two projected kernels each have dimension two in ker C of dimension three. Their intersection is at least one-dimensional and lies in the one-space im P, so

    L∩L'=im P.                                                (3)

At the nonzero point w spanning im P, each of the two matrices kills four input vectors (all choices in one affine coset of the high two-space ker P). The two cosets are disjoint because their difference is T, which is injective on the nonzero W coordinate w. They therefore exhaust the entire eight-point fibre above w. No other W0 matrix can kill any low input in that fibre.

## 5. Contradiction from the rank-one triple

Let A,B be the two rank-one P positions of the allowed cells, and C0 the third rank-one position outside them. We use A,B,C0 as vectors in W0/<T>; their P and C restrictions are well defined modulo T. Their projections to V0 and V1 are the three nonzero elements of each factor, so

    A+B+C0 is either zero or p modulo T.

The high kernels of the three rank-one maps P_A,P_B,P_C0 are distinct. Indeed if any two rank-one maps with the same kernel have rank-one sum, they have that same kernel; when A+B=C0 this would make the high evaluation kernel on W0/<T> the same two-space for the three nonzero high inputs in that plane, contrary to seven distinct kernels. In the case A+B+C0=p, distinctness follows more strongly from the rank-three sum below.

Case 1: A+B+C0=0. Then P_A+P_B=P_C0 has rank one. Since P_A,P_B have distinct kernels, their row functionals are independent and rank-one sum forces them to have the same one-dimensional image. By (3), the two T-pairs A and B both saturate all eight low inputs above that common nonzero W coordinate. This contradicts the unique W0 killer.

Case 2: A+B+C0=p. Here P_p has rank three. Since it is a sum of three rank-one maps, both their row functionals and their image vectors are linearly independent. In particular P_{A+p}=P_B+P_C0 has image containing the nonzero vector u spanning im P_B. The position A+p is the other p-choice in the cell of A. It has h=d=1 and its two lifts satisfy (2). Thus u belongs to their projected low kernels. But the B pair saturates the entire fibre above u by (3), again contradicting uniqueness.

Both cases are impossible, proving the four-direction obstruction.

## Reproduction

The Python checker enumerates a covering relaxation of high nullity profiles, computes exact integer capacity maxima and asserts the equality pattern. Its execution passed locally. The first-stage [projected census replay](../sims/binary-seven-s3-projection-agent1.py) also checks that all 108 four-direction configurations have the asserted canonical grid shape. No exhaustive assertion is made for actual tensor realizability of the 504 profiles; the use of a relaxation only enlarges the candidate set, so cannot invalidate an exclusion. The analytic final step rules out every relaxed equality profile.

Independent review pending. This is further partial progress within the common-line b=2,4 branch, not a complete solution of the original odd matching problem.
