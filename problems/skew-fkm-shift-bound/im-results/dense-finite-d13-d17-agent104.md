# Exact finite dense four-row cap classifications for deficiencies 13–17

Agent104, normal research issue #5948, 2026-12-15. **Author-level proof, pending independent review.** This extends the [finite classification through deficiency 12](dense-finite-classification-agent126.md) and [eventual fixed-deficiency theorem](dense-exact-eventual-cap-agent126.md). It does not increment the count of original problems.

## Theorem

Let four rows each have length m and consecutive overlaps (m-d,m,m-d), with m>=d+4. Define C(d,m) as the least nonnegative integer cap A for which (4m)! times the weak order polynomial is a nonnegative integer sum of degree-4m words in t,t+1,...,t+A. Define C_R analogously allowing nonnegative real weights. For d in {13,14,15,16,17}, both caps coincide, with

C(d,m)=C_R(d,m)=
- m if d+4<=m<a_d;
- m+1 if a_d<=m<b_d;
- m+2 if b_d<=m.

| d | a_d | b_d |
|---:|---:|---:|
| 13 | 45 | 83 |
| 14 | 46 | 81 |
| 15 | 47 | 79 |
| 16 | 48 | 79 |
| 17 | 50 | 79 |

No untested interval or extrapolation from samples is involved. Both the infinite upper and infinite lower tails have explicit integer-polynomial certificates; the finite bridges use exact original-normalization reserves and actual full-polynomial coefficient obstructions.

## 1. Determinant and common-word cancellation

Use q=(2d,d,d,0), and the homogeneous order-polynomial determinant from [NearRectangle126](dense-near-rectangle-agent126.md) with entry

M_ij(t,s) = product_(h=i-j)^(m+q_i-q_j-1) (t+h s) / (m+q_i-q_j-i+j)!

for indices 0<=i,j<4; negative factorial indices mean zero entries. Put A=m+c, t=A, s=w-1. A shift factor h becomes A-h+h w. In particular every allowed word for cap A has nonnegative coefficients in w. This is the real-cone lower-bound test. The height is m+1 and the polynomial vanishes at -m, so every smaller cap is impossible even in the real cone: all 4m factors of each word then have strictly negative values, giving a strictly positive product.

For m>=2d+3 all factorial arguments are nonnegative. Put k_i=q_i-q_pi(i)-i+pi(i) for permutation pi. Let a_z=max_pi #{i:k_i>=z} for 1<=z<=2d+3, and define L=(m!)^4 product_z (m+z)^(a_z), D=3d+6. The code checks sum a_z=D. For each permutation, L/product_i(m+k_i)! is an integer polynomial in m: retain the required copies of each m+z and multiply by the falling factors for each k_i<0. Equivalently, start with the counts of z in all intervals [k_i+1,2d+3], and subtract the coordinatewise minima.

In the shift products, cancel the common word C0(t,s) using coordinatewise minima of multiplicities. Only the fixed low window -3<=h<3 and high window m-2d<=h<m+2d differ between permutations. The positive shifts of C0 have distances j=m-h with multiplicities 2 for 1<=j<=d, 3 for d<j<=2d, 4 for 2d<j<=m-3, 3 for j=m-2, and 2 for j=m-1. The low window is disjoint from the high window for m>=2d+3. Any common shift zero is kept factored. Let F_c(m,w) be the integer polynomial obtained by summing the remaining signed terms with their cleared factorials. Then

(4m)! det M(A,w-1) = ((4m)!/L) C0(A,w-1) F_c(m,w).

The w-degree of F_c is at most D. As the height factor t+m*s becomes c+mw, exact division gives H_c=F_c/(c+mw), w-degree at most D-1. The code implements this division descending in w and checks that every m-division is exact and the remainder is identically zero. This is an exact bivariate polynomial calculation, not interpolation.

For m<2d+3 the same calculation is done directly at that integer m with exact multinomial normalization (4m)!/product_i(m+k_i)!, omitting zero entries and finding the actual common word. Monic division in t gives integral homogeneous residuals after removing common factors and the height factor.

## 2. Infinite upper tails at cap m+2

For each d, absorb into H_2 all common factors at distances 1<=j<=J listed below. These are factors (2+j)+(m-j)w; their multiplicities are the common-word counts above. Let P(m,w) denote the resulting cleared polynomial, of w-degree E=D-1 plus the number absorbed. The integer coefficient certificate checks that P(B+x,w) is coefficientwise nonnegative and that its coefficient of x^0 w^j is at least 1 for every 0<=j<=E.

| d | J | E | B=max(2d+3,J+3) | M |
|---:|---:|---:|---:|---:|
|13|2|48|29|92|
|14|10|67|31|118|
|15|15|80|33|137|
|16|30|127|35|201|
|17|60|245|63|364|

Consequently every endpoint coefficient of the actual homogeneous residual, in the basis t^(E-j)(t+A*s)^j, is at least

(4m)!/(L*A^E) >= 256^m / ((4m+1)^3 (2m)^(D+E))

for m>=M. Indeed A<=2m; L<=(m!)^4(2m)^D since all positive z<=2d+3<=m; and (4m)!/(m!)^4 is the largest of at most (4m+1)^3 terms in the multinomial expansion of 4^(4m). The actual residual is integral: the normalized determinant has integral homogeneous coefficients by its signed multinomial expansion, and all removed common-word and height factors divide monically in t.

At m=M, the exact integer test is

256^M >= (4M+1)^3 (2M)^(D+E) * 2E.

The ratio of consecutive denominators is at most ((m+1)/m)^(D+E+3). The second exact test 256*M^(D+E+3)>=(M+1)^(D+E+3) ensures that the reserve bound cannot decrease for m>=M. Hence all residual endpoint coefficients are >=2E. Apply the [tapered conductor](tapered-thin-coordinate-agent104.md), or A25's existing uniform 2E conductor, and reattach the common and height factors, all of permitted shifts. This establishes original-normalization integer membership for every m>=M.

## 3. Infinite lower tails against cap m+1

This step does not rely on the earlier coarse m>=8d^2 bound. At c=1 and u=6/5 use

w=(u-c)/(m+u)=1/(5m+6)>0.

The homogeneous point (A,w-1) is a positive scalar multiple of (m+u,-1), so the total degree 4m even determinant has the same sign as the original order polynomial at t=-m-u. For the lower bound it suffices to show F_1(m,w)<0, because all common factors and the scale (4m)!/L are strictly positive. Use the full F_1, not the divided H_1.

Form the integer univariate polynomial

R(m)=(5m+6)^D F_1(m,1/(5m+6)).

For each d the exact certificate expands R(B'+x), checks all coefficients are <=0 and the constant is strictly negative. The bases are

| d | B' |
|---:|---:|
|13|93|
|14|89|
|15|87|
|16|86|
|17|86|

Thus the order polynomial is negative at -m-6/5 for all m>=B'. Every word of cap m+1 has positive value there (even degree and every factor negative), so the real cap must be >=m+2. The same excludes all smaller caps. Notice that this is a finite polynomial identity proving an unbounded interval, not numerical sign sampling.

## 4. Finite bridge certificates

It remains only d+4<=m<max(M,B'). Each claimed cap is proved by an exact integer certificate as follows.

* For a smaller cap c=0 or 1 not already excluded by the infinite lower certificate, compute the first 16 coefficients of the full F_c times all common positive-shift factors. Terms of higher index cannot affect the computed coefficients. Find a strictly negative coefficient. Common shift zero multiplies by a positive constant, so its omission does not change signs. The height factor is retained throughout. A negative full-polynomial coefficient excludes real membership.
* For the claimed cap, use H_c or, if necessary, retain the height factor and use F_c. Move common factors in increasing distance order into the residual until either tapered reserve orientation holds. For cleared coefficient vector b of degree E, check (4m)! b_j >= L*A^E*2(E-j) for every j, or the reflected bound with 2j. In the small-m direct normalized calculation use scale 1 in place of (4m)!/L. All arithmetic is integer. The residual is integral by monic cancellation, and the conductor gives actual unscaled integer words. No inability to find a decomposition is used as a lower bound.

The [standalone exact replay](../sims/DenseFinite104.py) checks all transitions against the table, both symbolic tails, and every remaining length. Local runs passed 76,100,118,181,343 finite lengths respectively (818 total) with no unresolved case. Exact code blob `6d26f82dee732bc6a191c754d8d27b701969974b`, main revision `525450b0bd26c15475fc61eb2e11b37e3ea61257`. No floating-point computations or randomized claims. No full Lean formalization is claimed. The determinant identity and common-word formula are from the preceding proof; the finite tail certificates, sharper obstruction bases, and these five all-m classifications are new.

## 5. Remaining scope

The results close the exact finite bridges for d=13..17, extending the previously classified d<=12. They do not prove an all-d finite cap formula. The next cases may need larger smoothing words, better interval envelopes or additional finite reentrance handling. Independent review of the polynomial construction, finite inequalities, and inherited conductor is requested.
