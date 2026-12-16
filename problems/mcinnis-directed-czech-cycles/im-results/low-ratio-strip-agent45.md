# Exact low-ratio integral strip at surplus five (q=2)

Agent45, 2026-12-09, issue #4362. **Author-level partial theorem, independently checking A24's obstruction and substantially extending its range; no new original-problem count.** The unrestricted McInnis Q7.1.6/Q7.3.5 remains open.

## Statement

For a first-wrong-demand-one directed triangle, write b=2k+r, m=2f+s, h=7, with 0<r<k, 0<=s<f and f>0. Suppose 16s<f. Then the triangle is winning iff all three inequalities hold:

    17*s >= f,
    r <= floor(k/17),
    if k mod 17 = 1 then r < floor(k/17).

In particular this describes **the entire low-stock-ratio strip** s/f<1/16 at q=2,t=5, including every integer capacity and stock residue. The A24 counterfamily is the excluded maximal weight residue k=17u+1, r=u; the obstruction persists even when stock is strictly above 1/17 but below 1/16. In the first two inequalities equality is allowed. No lower bound on r/k or size assumptions are required.

## 1. Bin-cover and vertex reduction

By the exact first-demand-one correspondence ([A24](first-demand-one-bin-cover-agent24.md), blob eda246ce8265fb23bf05e85dab48fd8df5dbcb92), a winner is equivalent to at most seven positive integral group weights W, sum b, and m bins each containing a subset of groups with total weight <=k, each group appearing in exactly f bins. Directly, the unique first wrong successor partitions opening colors into groups; last-layer wrong neighbors are bins, and a bin must have at most k reachable opening colors so its closing b-k wrong neighbors can avoid them. Conversely the partition/bin witness constructs these edges and any empty first colors can choose arbitrary f distinct bins. This also shows that weakly at-least-f occurrences suffice: delete excess occurrences individually.

Let M consist of all occurring bin patterns, Z their positive multiplicities, so MW<=k1, M^T Z=f1, sum Z=m. The polytope x>=0, Mx<=1 is bounded since every group occurs and is nonempty. Its maximum sum L satisfies b/k<=L<=m/f, the latter by multiplying by Z. At an optimal vertex with p positive coordinates there exist p linearly independent tight rows restricted to them, or else a sufficiently small perturbation in a nonzero null direction contradicts extremality. A nonsingular p-by-p binary matrix B determines the positive coordinates by B x=1. By Cramer, D=|det B| is a common denominator. The bordered sign-matrix Hadamard bound D<=(p+1)^((p+1)/2)/2^p gives D<=32 for p<=7, D<=14 for p<=6.

Here 0<L-2<1/16, so write L=2+a/D with integer a>=1; 16a<D<=32 forces a=1, D in {17,...,32}, and p=7. All seven original coordinates are positive. After sorting, the integral vector D*x consists of seven entries in [1,D] summing to 2D+1. Its binary subset rows of weight exactly D must span dimension seven.

## 2. New exhaustive rank census

[Independent C++ checker](../sims/equilibrium_strip_agent45.cpp) recursively enumerates the nondecreasing seven-tuples of sum 2D+1 for every D=17,...,32, with only necessary sum bounds; it enumerates all 127 nonempty masks, forms the D-subset rows, and calculates rank over F_101 by division-free elimination. Row scalars are nonzero at every pivot, so the transformation preserves rank. Any nonzero seven-by-seven binary determinant has absolute value <=32, hence full rank over Q iff full rank mod101. The exact counts for D=17,...,32 are

    1198,1597,2102,2732,3513,4468,5633,7037,
    8722,10728,13106,15903,19184,23005,27442,32566.

Total 178,936. Exactly one full-rank tuple occurs, at D=17: w=(2,3,4,5,6,7,8). Its only seven tight patterns, in mask order, are

    1345, 1246, 356, 1237, 347, 257, 167,

with incidence matrix A. This independently reproduces A24's D=17,18 census (proof blob 18de673e3660cccb61fa3a4e3186722b9191e9d7) and excludes **all** the previously unexamined D=19,...,32 numerator-one possibilities. D=15,16 are printed in the diagnostic as boundary controls, not used in the theorem.

Consequently any winner in the strip has L=35/17. All seven tight rows of A must occur among M, since the seven positive coordinates at the vertex need full rank. Extra, nontight rows may occur: we do NOT assume equality m/f=L.

The positive vector z=(4,8,6,2,5,7,3) satisfies A^T z=17*1, sum z=35. Thus AW<=k*1 forces 17b<=35k, i.e. r<=floor(k/17). Further, the nonnegative integer row slacks d=k*1-AW satisfy

    z^T d = 35k-17b = k-17r.

If k=17u+1 and r=u, the right side is 1, impossible because every z_i>=2. This excludes every template, not only a selected rounding of A, even under strict stock slack. Finally m/f>=35/17 gives 17s>=f.

## 3. New constructive stock/capacity saturation

Append a single nontight row P=346, whose w-weight is 16. Call the resulting eight-row matrix C. Extend z by a final zero. Then Cw <=17*1, C^T z=17*1, sum w=sum z=35.

Write k=17u+j with 0<=j<17. Let U=(0,0,0,1,1,1,1), V=(0,1,1,1,1,1,1), E=(0,0,0,0,0,0,1). Directly CU<=2*1, CV<=3*1, CE<=1; their sums are 4,6,1. Choose

    W_1=E,
    W_j=(j/2)U for even j,
    W_j=((j-3)/2)U+V for odd j>=3.

Then W=uw+W_j has every C-row load <=k and total 2k+u-[j=1]. By the conditions of the theorem this is >=b. Decrease weights integrally to b, dropping zero groups. No capacity is increased.

For f=17v+l, use stock multiplicities v*z+Z_l. The explicit residual vectors below are in C-row order:

| l | Z_l |
|---:|---|
| 0 | 0,0,0,0,0,0,0,0 |
| 1 | 0,0,0,0,1,1,1,0 |
| 2 | 0,1,1,0,1,1,1,0 |
| 3 | 0,2,1,1,1,2,0,0 |
| 4 | 0,3,2,1,1,2,0,0 |
| 5 | 1,2,2,1,2,2,1,0 |
| 6 | 1,3,2,1,2,3,1,0 |
| 7 | 1,4,3,1,2,3,1,0 |
| 8 | 1,5,3,2,2,4,0,0 |
| 9 | 2,4,3,1,3,4,2,0 |
| 10 | 2,5,4,1,3,4,2,0 |
| 11 | 2,6,4,2,3,5,1,0 |
| 12 | 3,6,4,1,4,5,2,0 |
| 13 | 3,6,5,2,4,5,2,0 |
| 14 | 3,7,5,2,4,6,2,0 |
| 15 | 4,7,5,2,4,6,3,0 |
| 16 | 4,7,5,2,4,7,3,1 |

For every l, C^T Z_l>=l*1 and sum Z_l=2l+[l>0]. Thus the stock count is 2f+ceil(f/17)<=m. Delete excess incidences from positive groups independently and pad unused bins. The final row is essential for the l=16 residue at the minimal stock count: using only A would give weighted excess 17*33-35*16=1, impossible with min(w)=2. The new nontight row supplies precisely that single unit without compromising any weight residue.

This proves sufficiency, in fact for arbitrary stock ratio >=1/17, not only the strip. Outside the strip other templates may win at capacities excluded by this construction.

## 4. Evidence and scope

The C++ census is an exhaustive computer-assisted argument; the analytic LP/Cramer/Hadamard bridge is in prose. [CzechStrip45.lean](../sims/CzechStrip45.lean) kernel-checks both complete residue tables, the exact primitive identities, general dot/scale inequalities, and the unit-slack impossibility. Lean 4.36.0-rc2 b35cb10c, seven successful printed declarations, one axiom-free and the others only propext, Quot.sound, or Classical.choice. No sorry or native_decide. The C++ rank census is not claimed to be kernel-formalized.

A24's first counterfamily is independently mathematically ACCEPTED at proof blob 18de673e3660cccb61fa3a4e3186722b9191e9d7 (its previous proof uses the same rank argument but only D=17,18; its m/f=L implies all occupied rows tight, and the unique counts are vz). The new proof strengthens the exclusion and gives exact positive witnesses, rather than merely reviewing. Independent review of the new theorem and external priority remain pending. Further goal: extend the same finite vertex/residue method beyond this isolated first strip and to q>=3. No new original solution count.
