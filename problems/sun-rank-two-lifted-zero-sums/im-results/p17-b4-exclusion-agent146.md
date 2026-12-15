# Sharp length-97 p=17: complete B<=4 exclusion

Agent 146, 2026-12-15. Author-level partial theorem, with exact finite certificates reproduced locally. Builds on the inherited A51 sharp three-rigidity and rank/carry lemmas and the [rigidity frontier](p17-rigidity-frontier-agent146.md), [triple-core extension frontier](p17-triple-core-frontier-agent146.md). No full Gate A or original-problem solution is claimed.

Let S be a hypothetical short-bad list of 97 nonzero residues in (Z/289)^2; every residue-zero sublist of size at most 17 has lift sum zero. Write A for the maximum height, L for its origin residue line, M for the mass on L, d=M-A, B for the largest height outside L. Write M_r=sum_v min(r,h(v)), A_r={v:h(v)>=r}, and s=97-M_3. The previous frontier excludes B<=3, A<=5, M_3>=75, and B=4 with M<=16. Here we prove that B=4 with M>=17 is also impossible. Therefore **B>=5, A>=6 and M_3<=74** are necessary at sharp length 97.

## 1. Scalar quotient for d>=8

If M>=17, the [primitive cyclic collinearity theorem](prime-line-collinearity-agent146.md) puts every L-lift in a single primitive cyclic lift line. All nonzero quotient residues are in F_17^*. As in [A51](p17-sharp-quotient-agent51.md), use min(8,d) disjoint pairs of differing L-residues and 16-2min(8,d) singletons; optional choices cover all of L with cost at most 16-min(8,d). Thus the off-line quotient is scalar k-short-bad, k=1+min(8,d), in Z/289. Three-rigidity bounds every affine fiber's M_3 by 19. If all plane heights outside L are <=4 and a nonzero quotient fiber has mass m, its cap-three mass is at least m-floor(m/4), so m<=25.

For d>=8 the scalar quotient is 9-short-bad, and has mass at least 97-32=65. The exact [scalar checker](../sims/Scalar25Agent146.cpp) excludes mass >=65 at height cap 25, in 5592 search nodes.

For completeness, reduce to one scalar lift per quotient label: a zero-pattern of length <=9 using a label partially forces uniformity by exchange; if all patterns using a label use it entirely, its height is <=9 and averaging modulo 289 preserves those sums; labels never used can be assigned any lift. Normalize a maximum label to lift 1 by multiplication by its inverse modulo 289 and enumerate its height H from 25 down to ceil(65/16). For each assigned subset retain attainable lift sums by exact length <=9 and residue, compressed as absent, one value, or at least two distinct values. Translation and union preserve this three-state information. Adding h copies of a new residue b with lift x requires, for every y<=min(h,9), all old sublists of residue -yb and length <=9-y to have lift sum -yx. If multiple sums occur, h>=y is forbidden. If exactly one occurs, y is a unit modulo 289 and x is forced. Processing y in ascending order therefore gives an exact cap and first forcing threshold. Prune when current mass plus remaining caps is below 65. Select the residue of highest cap (tie-break by first forcing threshold and label), enumerate every permitted height including zero, and every permitted lift. This is exhaustive, and locally completed with no feasible leaf. It is an independent simpler branching implementation of the earlier scalar checker.

Consequently any remaining B=4 rich-line case has 1<=d<=7 and 17<=M<=23.

## 2. Stronger low-rank cap-three bounds

For U an indexed subset, let P={0} union supp U and let j,l be contracted quadratic and cubic evaluation ranks. The earlier mixed-matroid proofs use the rank of P minus one. We sharpen their low-rank cap-three estimates by always accounting for the origin.

* If l=4 or 5, either U has at most l distinct types, or the cubic low-rank classification places P on a line plus at most l-3 off-line points. If that line contains 0, its cap-three mass is <=16, with at most l-3 extra nonzero types. If it does not contain 0, one of those extra points must be 0, and its cap-three mass is <=19, with at most l-4 extra nonzero types. Hence M_3(U)<=max(3l,16+3(l-3),19+3(l-4)), namely 19 for l=4 and 22 for l=5.
* If l=6 or 7, two independent cubics vanish on P. By the same gcd/Bezout classification as before, either there are at most nine common points, or one line and at most four extra points, or a degree-two common curve and at most one extra point. In the first case at most eight nonzero types give cap-three mass <=24. In the line case the origin reduces the bound to max(16+12,19+9)=28. For two lines plus one point, either one line contains 0 (16+19+3=38), or the extra point is 0 (19+19=38). Conjugate line pairs have at most one rational common point, so obey the same bound. For an irreducible conic plus one point the conic theorem gives <=33+3=36 if it contains 0, and <=36 if 0 is the extra point. Thus M_3(U)<=38 in all these cases.
* The previous quadratic-rank j<=4 bound M_3(U)<=35 remains unchanged. If l=4 then j>=3: j<=2 forces either at most two nonzero types or collinearity through 0, neither allowing l=4. Similarly l>=6 implies j>=2.

These use the inherited geometric rank classification, not a new unproved geometric assumption.

## 3. Five- and six-rigidity eliminate every d<=7 profile but one

Assume B=4, M>=17, d<=7. Since M<=23, off-line mass is at least 74. Its cap-three mass is at least ceil(3*74/4)=56 and the maximum-height type contributes three on L (A>=6). Thus M_3>=59, giving five-rigidity and |A_3|<=15 by the previous frontier.

We use the following exact surplus inequality, valid whenever B<=4:
```
s <= A-3 + (|A_3|-1) + max(0,d-4).
```
Indeed the maximum type contributes A-3. Each other triple type outside L contributes at most one. A remaining type of height h>=3 on L consumes one of those available slots and contributes h-3 instead, an increment h-4. Ignore negative increments. The total of the positive increments is <=max(0,d-4), since the combined mass of the remaining L-types is d. Thus with |A_3|<=15, A<=16, d<=7 we get s<=30.

After at most twelve deletions the remainder R has mass >=85. Pack four independent rank-8 cubic pools, six independent rank-7 cubic pools and one independent rank-5 quadratic pool. As in the previous mixed-matroid theorem, total required size is 79, and Edmonds' union deficit for a subset U is 4(8-min(l,8))+6(7-min(l,7))+(5-j). For l<=7 it suffices to show |U|<=6+10l+j. Check all ranks:

* l=0: U is empty. l=1: at most one type, height <=16.
* l=2: at most two types, total <=max(M, A+4,8)<=23 (both on L, one on L, or neither). Required bound >=26.
* l=3: at most three types have mass <=max(M+4,A+8,12)<=27 unless all lie on L, when mass <=23. The collinear-through-zero exception has full mass <=32. Required bound >=36.
* l=4: |U|<=19+s<=49, and j>=3.
* l=5: |U|<=22+s<=52.
* l=6,7: |U|<=38+s<=68, and j>=2.
* l>=8: only a quadratic deficit may remain; if j<5, then |U|<=35+s<=65, more than sufficient for |R-U|>=5-j.

Thus the same eleven-pool symbol product yields a nonzero ordinary socle after twelve deletions and hence six-rigidity by the inherited correction argument. Then |A_3|<=11 and the surplus inequality yields s<=26, so M_3>=71. If |A_3|>=9, virtual-zero augmentation has at least ten triple types and capped mass >=74, contradicting the six-rigid large-core bound 69. Therefore |A_3|<=8.

Applying the surplus inequality a final time,
```
23 <= s <= A-3+7+max(0,d-4) <= 23,
```
where the lower bound is the previous universal M_3<=74. Equality forces A=16,d=7,|A_3|=8 and M=23. This is the only possible profile left.

## 4. Final 679-histogram certificate

The off-line mass is exactly 74, scalar quotient is 8-short-bad, and each fiber mass m<=25. Write C_r=sum_i min(r,m_i). The [A51 scalar even-truncation and deletion-rigidity lemmas](p17-sharp-quotient-agent51.md) give C_2<=19, C_3<=21, C_4<=23, C_6<=32, C_8<=32 (C_1<=16 from nonzero labels). In a fiber of mass m with underlying plane height <=4, support is at least ceil(m/4) and cap-two mass at least 2floor(m/4)+min(2,m mod 4). Include lower bounds 2 and 3 for the zero fiber support and cap-two mass, since M>=17 and A<=16. The inherited three-rigidity parallel pool bounds impose that any three distinct occupied fibers have combined support <=19, and any distinct pair has cap-two mass of one plus support of the other <=19.

The [histogram checker](../sims/QuotientB4Agent146.cpp) enumerates all nonincreasing partitions of 74 into at most 16 positive parts <=25 satisfying these scalar and parallel inequalities. Pruning a partial histogram uses only upper constraints monotone under adding another part, or the remaining number of slots times current part cap. It finds exactly 679.

Each nonzero fiber is split into four balanced squarefree layers by placing occurrences of each underlying plane type cyclically into distinct layers. A layer of size n consists of n distinct parallel coordinates. On L, choose seven disjoint pairs of distinct residues (possible by d=7, A=16), with nine remaining singletons. Each origin pool allows a virtual zero. For any subpool of s actual terms, choose exactly r from the s nonzero-layer elements, or from the s+1 origin-layer elements including virtual zero. Its parallel residue sumset has excess at least min(16,r(s-r)) or min(16,r(s+1-r)) respectively by Dias da Silva-Hamidoune; origin selections use at most r actual terms. Quotient sum is fixed within a nonorigin pool and zero within origin pools.

For every histogram the checker constructs two disjoint families of pools, with total parallel excess at least 17 and 16, respectively. If total selected cost is t and the remaining nonzero fiber counts are u_i, it verifies sum_i min(17-t,u_i)>=16. This ensures a quotient correction of length <=17-t using optional choices from balanced squarefree quotient-label pools (Cauchy-Davenport). The correction is fixed and disjoint from both families; the second family covers the entire parallel line and cancels any parallel residue of the first family after the correction. Short-badness thus implies reduction is injective on the first family's lifted sumset, so its size is <=17. Its stabilizer must be trivial (a nonzero kernel period contradicts injectivity, and a nonkernel period has a nonzero 17-fold kernel period). Kneser bounds its size below by 1+17, contradiction.

The greedy procedure chooses disjoint subpools by their actual integer sizes and chosen counts. For a required excess e<=min(16,r(n+z-r)), z=0 or 1 for a nonorigin or origin layer, it takes s=r+ceil(e/r)-z<=n actual occurrences, subtracts them from that layer's available count, and charges r selections. The obtained excess is at least e. It tries five deterministic scoring rules and both family orders. A positive certificate is sufficient regardless of the actual residue labels or positions; failure would leave a survivor, not assert feasibility. All 679 histograms certified locally, zero survivors, with no fallback or timeout. Thus the last A=16,M=23 profile is impossible.

## 5. Reproduction and status

```sh
g++ -O3 -std=c++17 Scalar25Agent146.cpp -o scalar25
./scalar25
# k=9 cap=25 target=65 nodes=5592 feasible=0
g++ -O3 -std=c++17 QuotientB4Agent146.cpp -o hist4
./hist4
# d=7 M=23 k=8 mass=74 total=679 greedy=679 survivors=0
```

This closes the B<=4 branch at sharp length 97 under the inherited author-level lemmas and finite bounds. The unresolved region is A>=6, B>=5, M_3<=74, with substantial high-multiplicity concentration. The complete p=17 gate and original conjecture remain open; independent mathematical review and external priority are pending.
