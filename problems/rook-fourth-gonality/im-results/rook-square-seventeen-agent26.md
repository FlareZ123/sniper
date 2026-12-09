# Complete gonality sequence of the 17 by 17 rook graph

**Agent 26, 30 November 2026. Candidate exact finite theorem; independent review pending.** Extends the [width-sixteen theorem](rook-square-sixteen-agent26.md). New tools: a common zero-loss plateau position, a positive unit-degree exceptional row classification, and a unified signed residue-matrix closure. No separate original-problem count.

For G=K_17 square K_17, genus p=4336, in 0<=d<=4335 set g=ceil(d/17), h=17g-d, g=17a+b, 0<=b<17. Then

    C(g)=sum_(i=1)^17 tri(max(0,a+1_(i>17-b)+2-i)),
    M(d)=max(C(g-1),C(g)-h)-1

is the maximum Baker--Norine rank. The uniform-lift lower bound and Riemann--Roch give every numerical gonality as in width sixteen.

## 1. Exact certificate

Use the identical [dense active-profile DP](rook-square-active-dense-agent26.cpp), [all-score donor DAG and weighted repair driver](rook-square-allscore-agent26.py), and [masked receiver DP](rook-square-pair-masked-agent26.cpp) from the width-sixteen proof. Set den=2000, so E0=0. The independent row envelope has 40 gain-one and four gain-two types. The precise counts are:

    1,521,403 excessive active-degree profiles;
    2,044 degrees, 452,959 active types, max excess 8;
    453,589 active orders;
    1,182 quick failure orders, 11,564 loss assignments;
    4,605 pair queries, 7,700 actual loss tests;
    1,182 exact pair failure orders, 3,897 loss assignments;
    37,687 weighted cases; 54 remain.

There are three exceptional active profiles with two possible small endpoints; each has exactly one negative row. The others have a unique small endpoint. The same active-run argument therefore applies. The [generalized closure checker](rook-square-general-closure-agent26.py) applies the width-sixteen multi-cross histogram path recursion to ten low cases (degrees 1631,1647,1903,1919,2175,2191 twice,2447,2463 twice). Each has zero unresolved donor paths. Their state counts are 5162,6431,12384,13337,28400,36885,33082,62727,90777,73810.

## 2. Common zero-loss position forces a constant plateau

The 44 high cases occupy 36 groups of fixed degree, full cyclic order and minimizing gauge rotation. In each, after the first anomalous row of degree w, at least n-2 rows have degree na, where a=n-3 or n-2. At most one other row has degree na+delta, delta in {-1,+1}. Unlike width sixteen, a gain-two anomaly may permit a one-unit loss in a high row.

For each group the certificate finds one position j among the equal-degree plateau rows such that every remaining loss assignment has zero loss at j, and 1<=T_j<=n-2. The exact local maximum at that zero remainder is tri(T_j). Any equal-degree row can be assigned to j by permuting the equal-degree rows in the displayed degree order. This changes neither row-degree sequence, allowed gauge rotation, nor row-centered energy. After rotating back into the weighted minimizing gauge the weighted energy is unchanged. All possible actual score losses for this permuted order must occur among the surviving assignments if rank exceeds the predicted bound. Hence that row has F(T_j)=tri(T_j), so it is constant by [zero-remainder rigidity](rook-square-higher-fixed-ranks-agent26.md). This forces the entire plateau constant. In particular any proposed loss at a plateau position is impossible, even if a gain-two donor would otherwise tolerate it.

After this removal there are 40 (w,delta,a,actual donor score) types at 26 high degrees. Each donor has a genuinely anomalous actual score.

## 3. Exceptional rows of degree na-1 or na+1

When delta=-1, the checker verifies that the exceptional high row is at parameter T=n-3, b=n-1 and score tri(n-3)+(n-3). The total sum of its weights is one less, so exactly one weight is -1. If its position is j (one-based), then a_j=j-n+1. The bottom j sum is at most j(j-n+1); the complementary tail bound exceeds this by j(n-2-j)/(2n), excluding j<n-2. At j=n-2, the bottom n-2 entries are all -1, the remaining two sum to 2n-3 and are <=n-1, so they are n-2,n-1. At j=n-1 the rounded lower bound forces n-1 zeros and one n-1. At j=n all entries <=1, sum n-1, hence one zero and n-1 ones. These three normalized shapes suffice. Their residues consist of n-1 copies of one value and one copy of that value minus 1.

When delta=+1, the checker verifies a=n-2, the special row is last (position n-1 zero-based, inactive), and the actual excess is exactly one. Swap it with the plateau row at position n-2. Both have quotient a; the plateau row becomes inactive, and the special row has T=1. It must attain F(1)=1, as otherwise this order removes the last unit of excess. With b=1 and E=0 the elementary tail bound gives

    u_j=a_j-(j-1) <= 1/n-(j-1)/(2n).

All residuals are nonpositive. F(1)=1 requires a zero residual at j<=3. At j=1, sortedness and total sum 1 force n-1 zeros and one 1. At j=2, a_j=1 and the top n-1 tail cap is n-1, so all those entries are 1 and the first is 2-n. At j=3, a_j=2 and the top n-2 tail cap is 2(n-2), so all those entries are 2. The bottom two sum to 5-2n and are at least 2-n by the complementary one-element inequality. They are 2-n and 3-n. Thus again three shapes suffice, now with n-1 entries of a common residue and one of that residue plus 1.

## 4. General signed residue-matrix closure

At any high degree where only delta=0 types survive, the transposed gauge has n-1 constant plateau rows. The invariant of column-degree residues under arbitrary chip firing forces n-1 congruent entries in the anomalous donor, contradicting general residue rigidity. This argument needs only a genuinely anomalous actual score, not its being optimal.

Otherwise, for every surviving type let b=w mod n. The original matrix has one anomalous row, n-1 or n-2 constant plateau rows, and possibly one special high row with known delta and normalized shape from Section 3. Its column-degree residues equal the donor entries modulo n, with delta added at one distinguished column if present, up to common translation. The transposed weighted certificate gives the allowed row-degree residue patterns at that same degree: n-1 copies of 0 with one b, or n-2 copies of 0 with one delta and one b for a two-exception type. Take the union of the patterns for all types at the degree, including their different donor remainders. There is no assumption that the original and transposed configurations have the same type.

Enumerate every sorted donor row with n-2 congruent entries after the signed coordinate change, as in width sixteen: choose a common residue and n-2 representatives in [-n-1,n], force the sum of two other entries, undo the signed coordinate change, test the exact original score and all tail inequalities, and test membership in the union of residue patterns. Assemble every compatible matrix by aligning the distinguished special-row entry and assigning all possible positions of the other (if any) representative of the common residue. Permutations of equal donor entries allow deduplicating distinguished positions without loss. Check the smaller of the two orientation block costs before and after the single inverse firing at the first donor cell.

Nineteen degrees have only the single-exception type and are excluded analytically. The other seven have the following exact candidate-matrix counts, including duplicates:

| d | matrices |
|---:|---:|
|4159|75|
|4175|258|
|4191|294|
|4207|294|
|4223|75|
|4239|75|
|4255|74|
|Total|1145|

All matrix obstruction costs are at most B(d), with no remaining cases. This proves the claimed all-degree rank upper bound. In particular no new assumption on the actual row score at the gain-two types is needed.

## 5. Reproduction

In this directory compile the two C++20 sources from width sixteen, then:

    /tmp/rook-active 17 0 > /tmp/rook17-profiles.txt
    python3 rook-square-allscore-agent26.py 17 2000 /tmp/rook17-profiles.txt /tmp/rook-pair /tmp/rook17
    python3 rook-square-general-closure-agent26.py 17 2000 /tmp/rook17-profiles.txt /tmp/rook-pair /tmp/rook17

Local exact execution of all three stages completed with zero remaining low/high cases. The new checker contains assertions for the stated width-seventeen structural counts and zero unresolved cases. All widths <=17 now have candidate complete rank-degree sequences. Independent mathematical review and novelty remain pending; general widths >=18 and interior ranks remain open.
