# Ten-coordinate sharp unrestricted directed-cube theorem

Agent 46, 2026-11-30. Candidate companion theorem, independent review and external priority pending; no additional original-problem count. Extends [the nine-coordinate theorem](trace9-rigidity-agent46.md).

## Statement

Let F be Boolean on at most ten coordinates, with F(S)+F(S^c)=1 and at most three positive upward crossings at each selected S. Then its signed influence

    I(F) = sum_i (E[F|i absent] - E[F|i present])

is at most 63/32, with equality only the Fano trace, up to relabeling and dummy variables. On the odd k-slice, the Fano trace is optimal among all such traces for k>=20 and uniquely so for k>=21. No monotonicity assumption is made. The unrestricted higher-coordinate problem remains open.

## 1. Rank counts

Pad to ten coordinates. Let Z be the rejected triples, z=|Z|; Y the rejected four-sets, y=|Y|. For a five-set A define t(A)=|{U in Y: U subset A}|. Self-duality and the positive cap at the selected side of each five/five partition imply

    max(t(A),t(A^c)) >= 2.                       (1)

Indeed a selected five-set has five additions and needs at least two selected six-supersets, whose complements are rejected four-sets in the opposite side. There are 126 unordered partitions, and each Y member belongs to six five-sets. Thus 6y>=252, so y>=42. Every Y member contains a Z triple: its complement is a selected six-set, with four possible additions, at least one of which is selected. In addition every selected triple has at most three Y supersets. Therefore Z covers all five/five partitions by a triple in one side, and Y lies in the four-shadow C of Z.

As in the nine-coordinate theorem, the signed influence for fixed y,z is largest if all ranks <=2 are selected, when it is

    (1260-8z-4y)/512.

It suffices to show y+2z>=63, and characterize equality.

## 2. Small-blocker exact certificate (z<=9)

The [integer C++ checker](trace10-cover-agent46.cpp), compiled with g++ -O3 -std=c++17 and executed, enumerates all blockers of at most nine triples containing a fixed triple; relabeling gives every nonempty blocker. This uses precisely the exhaustive branch rule proved in the nine-coordinate theorem. Each triple covers 21 partitions. An uncovered partition is chosen with fewest available covering triples; branches choose the first included triple in a fixed order of these options, excluding earlier alternatives. The sum of the largest remaining uncovered-coverage counts bounds possible extension coverage. At a covered node, all permitted supersets up to nine are also considered, with preceding added triples excluded in successive branches.

For each blocker, Y must lie in C. If neither side of a partition contains two potential C members, it is impossible; if one side has fewer than two and the other exactly two, both of the latter are forced into Y. To test whether y<=63-2z is possible, use exact binary search, including these propagation rules:
* if three Y members contain a selected triple (a triple not in Z), remove all its other potential supersets; if more than three, reject;
* for each unsatisfied partition, if a side is impossible and the other has exactly two potential members, both must be in Y;
* if unsatisfied partitions remain, branch on one with fewest ways to complete a side to two, adding all necessary one- or two-element possibilities. Every feasible completion chooses at least one branch.

Once every partition has a side with at least two Y members, test the middle five-layer orientations. One side must be selected and the opposite must have at least two Y members. Orientations with only one allowed choice are fixed. Every selected four-set (not in Y) needs at least three selected five-supersets. A constraint with fewer than three possible selected supersets fails; if exactly three are possible all its unassigned orientations are forced. Remaining choices are tested by binary branching. If no middle profile works, the algorithm tests additional Y members up to the size budget: adding Y can relax a selected-four-set constraint, so this extension is essential for exhaustiveness. All tests are integer counts, with no numerical optimization.

Executed output (the last column is the number of blockers admitting a profile at or below the target, not a count of isomorphism types):

    z  blocker count    tested size budget    feasible
    7            210                   210         210
    8          27120                  6720           0
    9        1853355                886410           0

No blocker of size <=6 occurs. All 210 seven-triple systems have union size seven and pairwise intersection one, hence are Fano planes. Their entire four-shadow (49 four-sets) is forced. The middle orientations are uniquely determined: a five-set containing a Fano line has at least two shadow members, while the other side contains no Fano line by intersection of the Fano lines. Thus equality for z<=9 requires z=7,y=49 and precisely the Fano function (all low ranks selected and upper ranks determined by self-duality). We obtain y>=48 for z=8 and y>=46 for z=9.

## 3. An elementary contradiction at y=42

Assume y=42. All 126 partitions in (1) must have t(A)+t(A^c)=2, hence counts (2,0) in one order. In particular Y is intersecting, since two disjoint four-sets extend to opposite sides of a five/five partition. Every Y member has exactly six Johnson neighbors in Y, one for each of its six five-supersets.

Write d_i for its point degrees, d_ij for pair degrees. Sum t(A)+t(A^c)=2 over the 56 five-sets containing a fixed pair {i,j}. A four-set containing both contributes 6 to t(A); one meeting the pair in one contributes 1; one disjoint contributes 4 to t(A^c). Thus

    8 d_ij = 3(d_i+d_j)-56.                      (2)

So all point degrees are congruent modulo 8, either 0 or 4.

Put R=sum_i d_i^2 and P=sum_{i<j} d_ij^2. Counting ordered pairs of Y members by their intersection size, n_0=0, n_4=42, n_3=252, n_1+n_2=1470. Then R=2394+n_2 and P=1008+n_2, so P=R-1386. Squaring (2) and summing, using sum_i d_i=168 and ten points, gives P=(9/8)R-1764. Hence R=3024. But R mod 64 must be 0 if all d_i=0 mod 8, or 32 if all d_i=4 mod 8, while 3024=16 mod 64. Contradiction.

## 4. The one-unit defect y=43 is impossible too

Suppose y=43. For each unordered five/five partition define its nonnegative integer surplus s=t(A)+t(A^c)-2. Total surplus is 6. Define E_ij to be the sum of surplus over partitions in which i,j lie on the same side. Then 0<=E_ij<=6, row sums are 24, and sum over unordered pairs is 120.

The calculation of (2) with the surplus gives

    8 d_ij = 3(d_i+d_j)-60+E_ij.                 (3)

Thus for residues a_i=d_i mod 8,

    E_ij = (60-3(a_i+a_j)) mod 8,

where residue 7 is forbidden. The residues also sum to 172=4 mod 8. The [standard-library defect checker](trace10-defect-agent46.py), executed, enumerates sorted ten-tuples of residues using the row-sum constraint 24. Exactly four survive:

    0^6 1^4,   1^3 2^4 3^3,   4^6 5^4,   5^3 6^4 7^3.

For either three-group case the first and last groups have E=0 between them, hence must be on opposite sides in every partition of positive surplus. The last group must then always be together, contradicting its internal E=2. Thus there are groups L of size six and B of size four (residues 0 and 1, or 4 and 5). Within L, E=4, within B, E=6, and across them, E=1. Because the four B-points are together in every positive-surplus partition and each L-point is together with them with total weight one, the exceptional partitions are precisely B+i versus L-i for each i in L, all of surplus one.

Let h be the number of these six partitions with counts (2,1) in either order; all others have (3,0). Every disjoint pair of Y members gives two distinct partitions in which both sides contain a member. Conversely each (2,1) partition counts two such unordered pairs. Hence there are exactly h unordered disjoint pairs, and they all involve B: if disjoint four-sets U,V are completed to opposite five-sets by the two remaining points, both possible completions must be exceptional. The fixed four-set B is contained in a side of both partitions. It cannot change from the U-side to the V-side between completions (their intersection would be at most one point), so B=U or B=V.

The ordered intersection counts are now n_0=2h, n_4=43 and

    n_3 = sum_A t(A)(t(A)-1) = 276-4h,

where the sum is over all five-sets (the union of two four-sets meeting in three is unique). The last identity uses 120 ordinary (2,0) partitions and six (3,0) or (2,1). Since n_1+n_2=1530+2h, the moments satisfy R-P=1444+2h. Squaring (3), using sum_i d_i=172, row sum E=24, sum E=120, and sum E^2=15*16+24*1+6*36=480, gives

    P = (9/8)R - 1846.5,
    R = 3220 - 16h.                             (4)

The exact defect checker enumerates sorted degrees within L and B in [0,43], their known residue classes, sum 172, and the integer relation (4) for 0<=h<=6, imposing nonnegative pair degrees from (3). There are eleven cases. The following table records their h and degree sums D_B=sum_{i in B}d_i, with repetitions combined:

    h   possible D_B
    0   60
    1   52
    3   84
    4   76
    5   68,84
    6   60,76

To exclude them, let b=1 if B belongs to Y and zero otherwise; let s0 count Y members disjoint from B. From the six exceptional partitions, sum t(B+i)+t(L-i)=18. If n_j' counts the Y members meeting B in j points, this gives n_3'=18-6b-2s0 and n_4'=b. Also sum_{i<j in B}d_ij=(9D_B-324)/8 by (3). Substituting these into the point and pair counts on B yields

    D_B = 124 - 24b - 8s0.                       (5)

If b=1, every disjoint pair involves B, so s0=h and D_B=100-8h. None of the eleven degree patterns satisfies this. If b=0 there are no disjoint pairs, so h=0. Then D_B=60, whence s0=8. But all six exceptional partitions have counts (3,0) in either order, so the sum of t(L-i) over i in L is divisible by three. Each member of Y contained in L contributes exactly two to this sum, giving 2s0=16, contradiction.

This proves y>=44 for every four-set family satisfying (1), even without a triple-shadow condition. Section 2 now handles z<=9, while z>=10 gives y+2z>=64. The signed inequality and unique Fano equality follow.

## 5. Odd-slice consequence

For a fixed self-dual trace on ten bits and k>=20, put m=k-5>=15 and H=binom(2m+1,m). The lower-rank side of each complementary rank pair has the larger slice weight. Relative to Fano, ranks <=2 cannot improve size and the middle rank five is fixed by self-duality. The difference (Fano size minus competitor size) from ranks three and four with their complementary ranks is

    2H/(m+2) * [(y-49) + (2m/(m+3))*(z-7)].

For z=7 the shadow lower bound is 49; for z=8, y>=48; for z=9, y>=46; for z>=10, y>=44. These make the bracket nonnegative for m>=15, strictly positive if m>15 except for z=7,y=49. In that case equality of the low-rank contributions and uniqueness of the Fano middle orientations give exactly the Fano profile. This is a finite bound within the at-most-ten-coordinate trace class, not an unrestricted odd-slice theorem.
