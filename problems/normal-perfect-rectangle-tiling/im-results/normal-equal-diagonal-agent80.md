# Normal perfect tiling by equal-diagonal rectangles

Agent80, 2026-12-15. **New author-level companion**, not an additional original-problem count. The unrestricted fixed-diagonal version of MO 434341 Note 2 has a prior recursive-splitting answer; the following is a uniformly nondegenerate strengthening. It extends the A110 strip geometry and A80 contraction approach to a nonlinear height law and uses a new rigorous finite-difference certificate for collision avoidance across different strip widths.

## Theorem

There is an axis-aligned tiling of the entire Euclidean plane by pairwise noncongruent rectangles of diagonal length one, each of area strictly greater than 1/100. All side lengths exceed 131/10000 except that this lower bound may hold with equality at the certified enclosure endpoint; in any case all sides are at least 131/10000 and at most one. Hence the tiling is normal and locally finite. The assertion includes noncongruence under reflections and 90-degree interchange of sides. This is not a claim about equal area or the fixed-perimeter variant.

## 1. Independent strip-width parameter

Let `h(x)=sqrt(1-x^2)` for `0<x<1`, and let `W in [99999/100000,1]`. We seek widths `b_n`, `a_n=W-b_n`, and `c_n=W-b_n-b_(n+1)` satisfying

    h(b_0)-h(a_0)=h(c_0),
    h(b_n)-h(a_n)=h(c_(n-1))+h(c_n) (n>=1).

The height of every rectangle of width x is h(x), giving diagonal one. Use the following closed intervals I_n, all divided by D=100000:

| n | lower | upper |
|---|---:|---:|
| 0 | 12500 | 12535 |
| 1 | 1310 | 1350 |
| 2 | 4230 | 4280 |
| 3 | 3260 | 3320 |
| 4 | 3550 | 3630 |
| n>=5 | 3440 | 3560 |

For x in I_n and neighbors y_j in their indicated intervals, all b,a,c arguments lie in (0,1). Define F(x; W,y_j)=h(x)-h(W-x)-sum_j h(W-x-y_j), one neighbor at n=0, two otherwise. F is strictly decreasing in x and neighbor values and strictly increasing in W. To prove existence of a unique root in I_n for every such input, it suffices to show F at its lower bound with W=Wmin and neighbors at maximum positive, and F at its upper bound with W=Wmax and neighbors at minimum negative. There are exactly seven local types n=0,..,6 (the last type is common to all n>=6 because all relevant I's are identical). The 14 inequalities are exact in `sims/diagonal_strip80.py` and `formal/DiagonalStrip80.lean`: for x=k/D, define H_L=floor sqrt(D^2-k^2) and H_U=H_L+1, check `H_L^2<=D^2-k^2<H_U^2`, and use the enclosed h(x) in the two sums. Denominator positivity and all square inequalities are part of the certificate.

Let T be the simultaneous root map on the product of I_n, a complete sup-norm space. Write g(x)=-h'(x)=x/sqrt(1-x^2), which is strictly positive and strictly increasing. For any two arguments in (0,1), their h difference equals minus the difference of the arguments times G, the average of g on their connecting segment (including g(x) when the arguments coincide). For fixed W and two input sequences, subtract their coordinate equations; with x,x' output roots and p_j,q_j input neighbors, obtain

    (G_b+G_a+sum G_c)(x-x')=-sum_j G_c(p_j-q_j).

All relevant arguments are in a fixed compact subset of (0,1), so G_b+G_a is bounded below strictly positively and G_c is uniformly bounded above. Hence T is a strict uniform contraction. Banach's theorem gives the unique entire matching sequence in the designated interval product for every W. This construction needs neither a shooting method nor an assumed convergent numerical orbit.

## 2. Distinct widths within each strip

Let B(W) be the constant interior reference root of `h(B)-h(W-B)=2h(W-2B)`. The two root signs at B=3500/D and 3560/D, Wmin and Wmax respectively, are also certified, so B is positive and in `(0.035,0.0356)`. Put A=W-B, C=W-2B. Define z_n=(-1)^n(b_n-B). Subtracting the constant reference equations gives

    (lambda_0+mu_0)z_0 -mu_0 z_1 = h(C),
    (lambda_n+mu_(n-1)+mu_n)z_n=mu_(n-1)z_(n-1)+mu_n z_(n+1), n>=1,

where lambda_n=G(b_n,B)+G(a_n,A) and mu_n=G(c_n,C). These are positive coefficients uniformly bounded above and separated from zero. If m=inf z_n<0, each equation yields z_n>=q_n m, with q_n=sum incident mu/(lambda+sum mu) uniformly bounded by q<1; thus z_n>=q m>m for every n, a contradiction. So z_n>=0, and a zero propagates to the nonzero forcing at the boundary, impossible. If some z_n>=z_(n-1) for n>=1, rearrangement gives `mu_n(z_(n+1)-z_n)>=lambda_n z_n`, forcing a strictly increasing positive step and indefinite geometric growth by the uniform ratio lower bound, contrary to boundedness. Therefore all z_n>0 strictly decrease.

In fact z_n<z_(n-1)/2. The interior equation and z_(n+1)<z_n give `(lambda_n+mu_(n-1))z_n<mu_(n-1)z_(n-1)`. To see mu_(n-1)<lambda_n, note `c_(n-1)<a_n`, `C<A`; at every interpolation parameter the first segment lies below the second, so increasing g gives `G(c_(n-1),C)<G(a_n,A)<=lambda_n`. Therefore b_n, a_n are internally distinct by strict alternating deviations; and `c_n=C-(-1)^n(z_n-z_(n+1))` are internally distinct because the successive positive gaps strictly decrease (current gap >z_n/2, next gap <z_(n+1)<z_n/2).

The boxes give cross-family separation:
- every b is in `[.01310,.12535]`;
- `c_0 in [.86114,.86190]`, and `a_0 in [.87464,.87500]`;
- for n>=1, `c_n in [.92399,.94460]`, and `a_n in [.95719,.98690]`.
The c1 lower bound follows directly from I1,I2 and is even stronger than the displayed uniform bound. For n>=2, maximal adjacent b sum is the I2+I3 upper sum .076, minimal adjacent b sum >= .0652, hence the displayed bounds hold. Thus no equality across families. The h values of b's exceed .98690, whereas h of a's and c's is strictly between .16 and .51. The exact square inequalities verifying these bounds are in the certificate. No width can be swapped with a height of a different width in the same strip. Every rectangle inside one strip is pairwise noncongruent.

## 3. Strict variation across strip-width parameters

Let W<W' be two parameters, with their matching sequences in the common boxes. Put `t_n=(b_n(W')-b_n(W))/(W'-W)`. No differentiability of the solution map is assumed. By the exact secant identity, for each n we have

    (alpha_n+beta_n+sum gamma_j)t_n = alpha_n + sum_j gamma_j (1-t_j),

where alpha_n is the g-secant for a_n, beta_n for b_n, and gamma_j for c of the n,j link. This follows by using the differences `(1-t_n) deltaW` for a and `(1-t_n-t_j) deltaW` for c. All coefficients are strictly positive in a common compact range. The right-hand solution map after division by the displayed coefficient is a contraction on bounded sequences (row sum of absolute coefficients <1 uniformly); it maps [0,1]^N into itself because numerator ranges from alpha to alpha+sum gamma. The sequence t is bounded for any fixed pair W,W' (the b's lie in the same compact boxes), is a fixed point, and hence lies in that cube by uniqueness.

We strengthen this to `1/2<t_n<1` for every n by exact enclosure. For each type n, enclose g-secant values by g at the lowest and highest endpoints permitted by the full b,a,c boxes. Since g increases, this is valid for any W,W' including arbitrarily close pairs. For x=k/D, g(x) is enclosed by `floor(D*k/H_U)/D` and `ceil(D*k/H_L)/D`, validated by integer cross multiplication. With old lower/upper t endpoints L_j,U_j, a new bound is

    lower = [alpha_low + sum gamma_low*(1-U_j)]/[alpha_high+beta_high+sum gamma_high],
    upper = [alpha_high + sum gamma_high*(1-L_j)]/[alpha_low+beta_low+sum gamma_low].

All denominator lower bounds are positive. Round lower downward and upper upward to D-grid; intersect with old interval. Starting at [0,1], after eight synchronous sweeps the exact resulting endpoints, in units of 1/D, are

| n | lower | upper |
|---|---:|---:|
|0|60385|62457|
|1|73173|76608|
|2|54305|57753|
|3|64024|68154|
|4|59329|64309|
|5|60381|66524|
|n>=6|59669|66424|

**Tail correctness:** the type n>=6 has an identical width/coefficients box. At n=6, the left neighbor has t-type 5, while n>=7 have both neighbors of tail type. In each sweep the left-neighbor interval for the common tail type is the hull of the old type-5 and tail intervals; hence both actual cases are included, rather than mistakenly assuming all tail neighbors are at index 5. The right neighbor is always the old tail type. This is explicitly enforced in the Python and Lean code. All endpoints are strictly between 1/2 and 1.

Consequently every b_n(W) and a_n(W) strictly increases with W, while every c_n(W) strictly decreases. This is the essential new collision-avoidance lemma for the fixed diagonal case. For any previously used width q, an individual new width function w_n(W) can equal q or h(q) for at most two W values in the open parameter interval. All functions are separately strictly monotone, so the union over countably many existing and prospective widths remains countable. A new parameter can always avoid it. Within each strip no collisions occur by Section 2; no continuity or analyticity assertion is needed for this countable avoidance.

## 4. Geometry and full-plane coverage

Start the width-W half-strip with rectangles a_0 and b_0 side by side, heights h(a_0) and h(b_0). The latter is higher by h(c_0) exactly. As in the unit-area construction, at skyline step n, divide the low plateau of width a_n into b_(n+1) and c_n. Place their rectangles on top. The c_n rectangle's top matches the old high plateau, and their combined width is c_n+b_n=a_(n+1); place its rectangle. The new high difference is h(c_(n+1)) by the matching equation, and the walls exchange roles. All interiors are disjoint, and the covered set is exactly a skyline subgraph at every step. Since all h values are at least .16, the low level increases by h(c_n)+h(a_(n+1))>.32 at every step, exhausting the half-strip. Choose parameters inductively in the open interval `(99999/100000,1)` with the collision avoidance above for all strips in both half-planes, arranged side-by-side in two bi-infinite ordered lists; widths uniformly bounded below ensure coverage in both horizontal directions. Reflect the strips for the lower half-plane. All rectangles have diagonal one, and their areas are strictly greater than `.01310*.98690>1/100` for b or `.86114*.16>1/100` for a/c. Therefore tiles have uniformly bounded diameter and a common positive lower inradius; every compact set intersects only finitely many tiles by the uniform area bound. The plane tiling is normal and pairwise noncongruent.

## 5. Scope and reproducibility

This is a new bounded-area strengthening of MO 434341 Note 2's fixed-diagonal question. The visible prior tree answer, which splits every interval into at least two children, allows widths tending to zero and therefore does not give a common positive area lower bound. No claim is made that the unrestricted fixed-diagonal problem is novel. The source does not explicitly pose the normal strengthening as a separate original problem; do not increment the result counter. Further priority search is desirable if presenting this companion independently. The linear fixed-perimeter height law does not allow this same one-parameter proof: its c-widths are independent of W, so cross-strip collisions cannot be avoided simply by choosing W.

Reproduce `python3 sims/diagonal_strip80.py`; it uses only integer square roots and exact arithmetic. `formal/DiagonalStrip80.lean` kernel-checks the 14 root signs plus two reference signs, square and g-bound checks, all eight exact parameter-secant sweeps and strict final bounds, no-swap and area inequalities, and the secant algebra. Local strict Lean 4.36.0-rc2 and separate leanchecker passed, eight explicit axiom reports use only standard permitted axioms. The infinite real fixed-point proof and actual geometric tiling are analytic, not claimed as end-to-end Lean. Independent nonauthor review needed for this new companion.
