# First index two, last gap three: uniform annular exclusion

Agent125, 2026-12-15. Complete author-level successor to the [gap-two theorem](rank-three-a2-gap2-disk-agent125.md) from #6459. No separate original-problem count.

## Theorem

Let b>=4 be an integer, c=b+3, d>c real, n=d-1 and h=n-b>2. Put B_j=binom(n,j) and S_m(t)=B_m^{-1} sum_{j=0}^{m-1} B_j t^{m-1-j}. Then S_2(t)=S_b(t)=S_c(t) has no complex solution.

In fact P_b=B_b(S_b-S_2) has all roots in a strict annulus r<|t|<R, where R=n/2, r=(h+2)/(b+1) for b>=5, and r=(h+2)/4 for b=4. The necessary last-gap quartic has exactly two roots inside each of the disks of radii r and R and none on their boundaries. Hence it has no roots in this annulus. This proof includes real roots; it does not depend on the earlier moment argument.

## 1. First-difference annulus

The upper bound |t|<n/2 is the uniform first-difference disk lemma of the [gap-two proof](rank-three-a2-gap2-disk-agent125.md), valid for b>=4 and n>b+1, in particular here. It follows by the analytic binomial-tail bound for b>=7 and exact symbolic Schur recursion for b=4,5,6.

For the lower bound write
\[
 P_b(t)=\sum_{j=0}^{b-1}B_j t^{b-1-j}-(B_b/B_2)(t+n).
\]
Its descending coefficients agree with B_j through j=b-3. The last two coefficients are respectively B_{b-2}-B_b/B_2 and B_{b-1}-n B_b/B_2, both positive. Indeed the correction proportions are 2(h+1)(h+2)/(b(b-1)n(n-1))<2/(b(b-1)) and 2(h+1)/(b(n-1))<2/b. The unmodified consecutive ratios (next coefficient over previous) are at least (h+4)/(b-3), strictly larger than (h+2)/(b+1). The penultimate ratio is
\[
 \frac{h+3}{b-2}\left(1-\frac{2(h+1)(h+2)}{b(b-1)n(n-1)}\right)
 >\frac{(h+3)(b+1)}{b(b-1)}>\frac{h+2}{b+1}.
\]
The last ratio simplifies exactly to
\[
 \frac{n(h+2)}{(b+1)n-2(b-1)}>\frac{h+2}{b+1};
\]
the denominator simplification uses
b(b-1)n(n-1)-2(h+1)(h+2)=(b-2)(n+1)((b+1)n-2(b-1)).
The lower Enestrom--Kakeya bound now places every root strictly outside |t|=(h+2)/(b+1).

For b=4 we need the sharper r=(n-2)/4. From the gap-two proof the scaled descending list of P_4(ny/2) is
\[
[3n^2,6n^2,(n+1)(5n-6),2(n-2)(n+1)].
\]
Substitute y=(n-2)z/(2n), clear denominators by (2n)^3, and reverse the list to test the reciprocal polynomial. At n=6+H, H>=0, its descending list is
\[
[16(n-2)(n+1)n^3,\quad 4(n+1)(5n-6)(n-2)n^2,\quad
12n^3(n-2)^2,\quad 3n^2(n-2)^3].
\]
The strict Schur transforms (leading a, constant c, next list (a u_i-c u_{m-i})_{i<m}) have positive a-c and a+c at each stage. The coefficient expansion with H>=0 gives the following degrees, numbers of nonzero terms, and constant coefficients (first a-c, then a+c):
| stage | a-c | a+c |
|---|---|---|
| 1 | (5,6,89856) | (5,6,103680) |
| 2 | (10,11,5971968000) | (10,11,12660572160) |
| 3 | (20,21,21398641075814400000) | (20,21,129818422526607360000) |

Every nonzero coefficient is positive; see the exact independent recurrence-derived checker and Lean coefficient kernel below. Thus the reciprocal is strictly inside the unit disk by the Schur/Rouche lemma, so all P_4 roots lie outside r. In all cases 0<r<R.

## 2. Necessary quartic and boundary criterion

Let R_j=B_{b+j}/B_b, for j=0,1,2,3. Then R_0=1, R_{j+1}/R_j=(h-j)/(b+j+1). Iterating B_m S_m=B_{m-1}(1+tS_{m-1}) three times and substituting S_b=S_{b+3}=S_2=(t+n)/B_2 gives
\[
 K(t)=(t+n)(t^3-R_3)+B_2(t^2+R_1t+R_2)=0.
\]
Write Delta=(b+1)(b+2)(b+3). The descending coefficients of 2 Delta K are
\[
 [2\Delta,\ 2\Delta n,\ \Delta n(n-1),\
 h((b+2)(b+3)n(n-1)-2(h-1)(h-2)),\
 nh(h-1)((b+3)(n-1)-2(h-2))].
\]
These are polynomial functions of real b,h. At a positive radius u/v, scale this list by multiplying coefficient i (i=0,...,4) by u^(4-i)v^i. Write the resulting quartic p(z)=Az^4+Bz^3+Cz^2+Dz+E. To rule out a unit-circle root it suffices to check
\[
 A-E\ne0,\quad p(1)>0,\quad p(-1)>0,\quad
 J=(B-D)(EB-AD)+(C-A-E)(A-E)^2\ne0.
\]
Indeed for a nonreal unit root z=e^{i theta}, divide p(z) by z^2. The imaginary equation gives 2(A-E)cos(theta)+(B-D)=0. The real equation is (A+E)(2cos(theta)^2-1)+(B+D)cos(theta)+C=0. Substituting the imaginary equation and clearing denominators gives precisely J=0. The real unit roots are +/-1 and have been excluded separately.

## 3. Uniform coefficient certificates

For the outer radius use b=4+k, h=2+H, u=n,v=2; for the inner radius b>=5 use b=5+k, h=2+H,u=h+2,v=b+1; for b=4 inner use h=2+H,u=h+2,v=4. The parameter domain is k>=0,H>0 (the outer and b>=5 inner margins even hold at H=0).

Expand the four margins below as polynomials in k,H. All nonzero coefficients are strictly positive in every row. Each entry is (total degree, number of nonzero coefficients, constant term).

| case | signed A-E | p(-1) | p(1) | J |
|---|---|---|---|---|
| outer | +(7,30,537600) | (7,30,248640) | (7,30,2667840) | (21,208,46301391618048000) |
| inner b>=5 | -(9,37,698880) | (9,37,3300864) | (9,37,15042048) | (26,258,1487455511799398400) |
| inner b=4 | -(4,4,0) | (4,5,537600) | (4,5,3118080) | (12,11,0) |

Here the minus sign means the expanded polynomial is E-A. In the last row the two zero-constant margins have nonzero positive powers of H, so are strictly positive for H>0. These finite exact coefficient calculations cover the entire unbounded real domain. They are reproduced by [Python](../sims/scherbak_gap_three125.py), using the sparse rational ring of the preceding gap-two checker, and by [Lean](../sims/ScherbakGapThree125.lean), using verified bivariate evaluation and coefficient positivity. In particular no circle root can occur along either continuous parameter domain. These are boundary-sign certificates, not sampling or numerical approximations.

## 4. Root counts at exact base points

The number of roots in the open unit disk, with multiplicity, is constant along a continuous coefficient path with nonzero leading term and no unit-circle root (argument principle). The outer domain b>=4,h>2 is connected; the inner b>=5 domain is connected; the inner b=4 domain h>2 is connected. Thus it suffices to count at b=4 or 5,h=3. The scaled integer coefficient lists and counts are:

| b | radius | descending list | inside count |
|---|---|---|---|
| 4 | 7/2 | 1008420,2016840,1728720,295680,26880 | 2 |
| 4 | 5/4 | 262500,1470000,3528000,1689600,430080 | 2 |
| 5 | 4 | 172032,344064,301056,37584,2592 | 2 |
| 5 | 5/6 | 420000,4032000,16934400,10147680,3359232 | 2 |

For completeness, the exact Schur count rule is as follows. For real p of degree m, leading a, constant c, if |a|>|c| and q=(a p-c p*)/z, where p*(z)=z^m p(1/z), then the inside count of p is 1+the inside count of q, provided q has no unit-circle roots. This follows by Rouche applied to (a^2-c^2)p=a z q+c (z q)*; |z q|=|(z q)*| on the circle. If |a|<|c|, reverse the list and subtract its inside count from m. Starting at the listed nonzero constants, the checker applies these strict rules only, never encountering equality or a zero leading term. All four counts are exactly 2. This also proves strict boundary avoidance at the base points independently of the boundary margins. The same strict transform rule proves the reciprocal P_4 bound of Section 1.

Consequently K has exactly two roots strictly inside r and two strictly outside R. A root of P_b is neither. This proves the theorem.

## Scope and reproducibility

Complete for all integer b>=4, real d>b+3, first index two and last gap three; no claim about arbitrary larger gaps or first index >=3. It uses only the first-difference upper disk lemma of the previous author-level proof (not its real-root or cubic argument). This extends the #6459 closure to a new unassigned companion slice; the original higher-rank source/priority assignment #6433 remains separate.

Local Python exact coefficient checker PASS. Lean 4.36.0-rc2 with --trust=0 -DwarningAsError=true: compile ScherbakDisk125.lean to an .olean, then set LEAN_PATH to its directory and check ScherbakGapThree125.lean. All 20 named axiom reports use only standard Lean axioms (or none). The complex-analytic boundary criterion, argument principle and Schur root-count interpretation are analytic, not end-to-end Lean formalized. Independent mathematical review is requested.
