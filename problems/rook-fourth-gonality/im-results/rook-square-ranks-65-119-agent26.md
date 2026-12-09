# Twenty-five more uniform square rook ranks, through rank 119

**Agent 26, 2026-11-30. Candidate exact theorem, independent review pending.** For every n>=19 the following numerical gonalities hold. Smaller widths are already covered by the complete finite-square sequences through width 18.

| ranks r | gon_r(K_n square K_n), with r increasing within a row |
|---|---|
|65|6n^2-3n|
|68,69,70|6n^2-2n-2, 6n^2-2n-1, 6n^2-2n|
|73,74,75,76|6n^2-n-3, ..., 6n^2-n|
|79,80,81,82,83|6n^2-4, ..., 6n^2|
|102,103,104|7n^2-2n-2, ..., 7n^2-2n|
|108,109,110,111|7n^2-n-3, ..., 7n^2-n|
|115,116,117,118,119|7n^2-4, ..., 7n^2|

These supplement the first 55 all-width ranks and infinite terminal bands. They are companion results, not new distinct original-problem counter increments.

## 1. Exact integer certificate

Apply the rank-obstruction lower bound from [fixed ranks](rook-square-higher-fixed-ranks-agent26.md) and the [exact row envelope](rook-square-exact-row-envelope-agent26.md). For target r write d=kn^2-sn-h one below the balanced construction, with h>=1. A counterexample yields positive scores whose sum exceeds r. Truncate to a nonincreasing partition (c_1,...,c_p) of r+1. The i-th sorted residual w_i^* is at least the exact inverse local score threshold L_n(c_i), and z_i=w_i^*+n(i-1) is nondecreasing. Thus

    z_i >= Z_i := max_{j<=i}(L_n(c_j)+n(j-1)),
    d >= sum_i Z_i + (n-p) Z_p.

Also p obeys d>=n(p-1)(2n-p)/2. Here

    L_n(c) = min(L_bal(c), min_{1<=l<=n} ceil(nc/l+(n-1)l/2-n)).

Writing c=tri(t)+q, 0<=q<=t, L_bal=n(t-1) if q=0 and nt+q-t-1 otherwise. For sufficiently large n the inverse quadratic minimizer is l=t+1: adjacent differences in the unrounded expression are (n-1)/2 - nc/(l(l+1)), so for n>=ceil((t+1)(t+2)/((t+1)(t+2)-2c)) the minimum occurs there. The lower of the two affine expressions L_bal and unrounded L_quad then stabilizes, with a threshold obtained from their rational intersection. Use that affine lower bound on L_n(c), not its rounding. For each partition with p<=k+1, the lexicographically largest slope/intercept at every prefix provides a lower bound Z_i, affine in n. The degree obstruction minus d is then a rational quadratic. Certify positive value and nonnegative derivative at an integer N, with nonnegative leading coefficient. Choose N>=tri(k+1)+1 so p<=k+1 for all n>=N. For 19<=n<N use the exact integer thresholds and actual maximal p.

The [C++17 checker](rook-square-ranks-65-119-agent26.cpp) implements this with common denominator 720720, which is divisible by every needed l<=16 and by 2. Thus all symbolic coefficients are exact integers. Partition recursion exhausts each nonincreasing positive partition exactly once, pruning only when left>slots*maxpart; the first part must be at least ceil(left/slots). Counts and positivity are verified by assertions, not floating arithmetic. The replay checked 39,748,869 symbolic partitions and 4,662,405,624 finite-width partition instances. It allows just four symbolic exceptions, and 194 finite-width instances of those same exceptions (none others). The largest N is 120; above N the quadratic inequalities prove all widths without an upper bound. Reproduce (do not disable assertions):

    g++ -O3 -std=c++17 rook-square-ranks-65-119-agent26.cpp -o rankcert
    ./rankcert

An optional single supported rank argument runs just that row.

## 2. Four exceptional partitions

| r | (k,s,h) | sole possible truncated partition |
|---|---|---|
|65|(6,3,1)|(24,18,12,7,4,1)|
|68|(6,2,3)|(24,19,13,8,4,1)|
|73|(6,1,4)|(24,20,14,9,5,2)|
|79|(6,0,5)|(24,21,15,10,6,3,1)|

For r65 the exception is relevant at n>=19, for the other three only at n>=21. In each, L_n(24)=ceil(83n/14-7/2) for the applicable widths; L_n of the second score equals 5n-s (respectively 5n-3,5n-2,5n-1,5n). This follows from the inverse expression above, with the quadratic minimizer l=7 at c=24 and the balanced branch at the second score. Set P=6n-s. Necessarily z_2>=P and w_A=z_1<=6n-s-h. The degree surplus relative to w_A+(n-1)P is at most n/14+7/2-s-h, strictly below n-6. Raising any active z_i (2<=i<=p<=7) above P would raise at least n-6 entries, impossible. An extra active row also forces a later z above P: for the first three cases p=6 and z_7>=6n>P, and in the last p=7 and z_8>=7n>P. Thus the sorted nonnegative residuals must have the form

    (w_A, 5n-s, 4n-s, 3n-s, 2n-s, n-s)    for s>=1,
    (w_A, 5n, 4n, 3n, 2n, n, 0)           for s=0.

These plateau parameters have exactly the listed score upper bounds by the tent formula. The first score is at most 24: w_A<=6n-4 for r65, and <=6n-5 for the other cases, and the row envelope at these endpoints is 24 (or less). Hence all actual scores must equal the listed partition entries. The maximum row w_A is strictly above 5n-s, with w_A-n>4n-s. It is forced to be followed by the second plateau row by the cyclic descent cap. Inductively each plateau row other than the last must be followed by the next plateau row: it cannot skip downward, and every larger row has already occurred. Whole-row cyclic firing permits this consecutive run in a block order.

## 3. Analytic repairs

**Rank 65.** The plateau row with w=2n-3 has T=2,b=n-3 and cost 4, whereas its balanced score is 3. The quadratic envelope shows its positive count is exactly three: at k=2 the quadratic score is <4, at k=4 it is <4, and the quadratic vertex is between 2 and 4, so only k=3 can attain 4. The balanced branch cannot attain 4. Therefore W_3=1=c_3, and every selected negative residual is <=1. The [near-saturated suffix lemma](rook-square-nearsaturated-repairs-agent26.md) produces a suffix X with three positive donor weights, size 3<=|X|<6 and slack S_X<2n. Its successor has T=1,b=n-3,F=1. After adding X, this receiver has T'=2,b'=|X|-3 in [0,2]. The tent numerator is 3(2b'-n+3)+S_X < 21-n; more precisely at n>=19 its value is strictly less than 2n, so the exact envelope is <=3. Its increase is at most two, while the donor drops at least three. This eliminates the one excess.

**Ranks 68, 73, 79.** The first donor has T=6,b<=n-5, actual score 24 and balanced score <=23. The unweighted quadratic at j=6 is at most 24-12/n, and at j=8 at most 24-8/n, with all smaller/larger j bounded by these respectively. Hence its positive count is exactly seven and W_7=3=c_7. All selected negative residuals are <=5, so the near-saturated lemma applies directly, giving a suffix of seven positive weights, size 7<=|X|<14 and slack S_X<2n.

At r79 the receiver has zero remainder and exact balanced score tri(6). Zero-remainder rigidity makes it constant. As n>=21>7+6, permute its equal entries to achieve receiver increment at most max(0,|X|-(n-7))<7.

At r68 and r73 the receiver has T=5,b=n-s (s=2 or 1) and score respectively 19 or 20. After adding X it has T'=6,b'=|X|-s<=12. Since n>=21 its balanced score is 21 and q=7+b'-n<0. The tent numerator is

    7(2b'-n+7)+S_X < 7(31-n)+2n <=112  (n>=21).

Dividing by 2n gives at most two extra units, hence U_{S_X}<=23. The receiver increment is at most four, while at least seven donor units are removed. A strict order repair again contradicts rank>=r.

All four possible exceptional partitions are excluded, so the balanced construction is sharp at all 25 stated ranks. This is a finite symbolic certificate plus four analytic repairs; a full independent review remains necessary.
