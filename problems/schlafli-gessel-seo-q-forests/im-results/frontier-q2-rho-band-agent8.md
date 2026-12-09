# Connected moderate-q y-frontier on an entire mixed-parameter band

Agent 8, 2026-12-01, Director issue #1169. Extends the [fixed critical-slice proof](frontier-q2-agent8.md); all-order computer-assisted theorem, independent review and external priority pending. Not the original joint coefficientwise Sokal conjecture.

## Statement

Use u=a/(q-1), v=b/(q-1)>0, rho=(x+u-v)/v>-1, K=x/v in (0,1+rho], z=(y-u)/v for y>=u. The normalized product h_n=product_{j=1}^{n-1}(z+rho q^j+q^n), n>=1, gives P_n/v^n=K h_n, P_0=1. The known positive-law theorem covers 0<=y<=u.

**Theorem.** For q=2 and every -1<rho<=1, uniformly in physical K, the numerical Stieltjes set of y is exactly [0,u+v z_*(rho)]. The unique endpoint is independent of K, is locally real analytic in rho, and satisfies
```
|z_*(rho) - (307+128 rho+9 rho^2)| < 1/3.
```
At the endpoint the once-shifted Hankel operator has a simple one-dimensional kernel, all finite sections remain strictly positive, and the unshifted operator is coercive. The same connectedness, simple crossing, bound, and K-independence hold for every q in some open interval about 2 uniformly on -1<rho<=1. No explicit radius in q is claimed. The endpoint is locally real analytic in (q,rho).

This is a nontrivial continuous band containing negative, zero and positive W, not a collection of pointwise tests. The proof uses a rigorous parameter-uniform infinite tail, bivariate chord positivity, exact polynomial Schur trial vectors and Bernstein enclosures; all decisive computations use integer/rational arithmetic. Replay: [checker](../sims/check-frontier-q2-rho-band-agent8.py).

## 1. Uniform infinite operator and tail certificate

For q=2 write Z(r)=307+128r+9r^2, r=rho. On -1<=r<=1, Z increases from 188 to 444. Set L_n=product_{j=1}^{n-1}(1+r 2^(-j)+z 2^(-n)), n>=1, L_0=1/K. For s=0,1,3, define B_s[i,j]=2^(-(i-j)^2)L_(s+i+j). For s=0 the zeroth diagonal is 1/K; for s>=1 no K occurs. These are diagonal congruences of raw moment Hankels. They are bounded self-adjoint operators since the L_n are bounded for fixed parameters and their Gaussian envelope has summable rows. The tail of B_1 after deleting index zero is B_3.

Let lambda(r)=product_{j>=1}(1+r 2^(-j)). Uniformly on the closed band,
(1/2)(3/4)(7/8)(7/8)<=lambda(r)<=product_{j=1}^4(1+2^(-j))/(1-2^(-4)).
For 0<=z<=448 and n>=20,
```
1-2^(1-n) <= L_n/lambda(r)
 <= 1/[(1-2^(1-n))(1-448(n+1)2^(-n))].
```
Indeed the missing tail product is between 1-2^(1-n) and its reciprocal, by geometric summation and product bounds. For the perturbed factors, sum_{j=1}^{n-1}(1+r2^-j)^(-1)<=n+1 because (1-2^-j)^(-1)<=1+2*2^-j. Use product(1+t_j)<=1/(1-sum t_j) for t_j>=0, sum<1. The bounds give |L_n/lambda-1|<.01 for n>=20 and <10^-6 for n>=40. Also L_n<5/2, L'_n<1 for n>=20, where derivative is with respect to z.

The [fixed-slice proof](frontier-q2-agent8.md) shows that the Gaussian G[i,j]=2^(-(i-j)^2) has G>=gI with g=3/25, ||G||<T=213/100. Split B_s at N=20. For its tail D and 0<=delta<=3/1000, the displayed bounds imply D-delta I>=.9 lambda G, since (delta/lambda+T*10^-6)/g<.1. The same prediction-norm argument as the fixed-slice proof, dividing cross rows by lambda first, applies to the relative error .01. It gives the PSD upper bound lambda P on the Schur correction, where P is diagonal with P[i,i]=25/48 when d=N-i=1 and (125/48)2^(-d^2) for d>=2. Thus positive definiteness of the finite head minus lambda P minus delta I proves B_s>=delta I; for delta=0 strict head positivity proves coercivity via block factorization.

For any parameter rectangle with r<=b, replace lambda by the exact upper bound product_{j=1}^{16}(1+b2^-j)/(1-2^-16). For B_0 replace L_0 by the smaller 1/(1+b) on each rectangle. This controls every physical K, even arbitrarily near the nonphysical r=-1 endpoint. The artificial first diagonal is constant on each box. The resulting positivity implies actual positivity by a nonnegative addition to that diagonal.

The global derivative bound ||partial_z B_1||<4000 on this domain follows from T times the maximum L'_n; for n<20 the product recurrence at r=1,z=448 gives L'_n<500 (exact check), for later n use L_n<5/2 and sum reciprocal bound (n+1)2^-n. All numerical constants are checked by rational inequalities in the script.

## 2. Bivariate chord certificate for B_0 and B_3

Use coordinates r in [-1,1], w in [0,1], z=(Z(r)+4)w. The checker adaptively bisects rectangles and tests the four corners after subtracting the finite diagonal penalty above, delta I, and an interpolation-error diagonal. For each matrix entry A_ij the bilinear interpolation error is at most
```
e_ij = ((b-a)^2/8) sup |partial_rr A_ij|
     + ((d-c)^2/8) sup |partial_ww A_ij|
```
on a rectangle [a,b]x[c,d]. This follows by successively interpolating in the two coordinates, with each interpolation a convex combination. Product factors have nonnegative first and second partial derivatives in these coordinates, increasing on the physical box, since Z,Z',Z''>0. Hence derivative maxima are bounded at the upper corner using the product-rule recurrence. For positive dyadic weights w_i, |t^T error t|<=sum_i t_i^2 sum_j e_ij w_j/w_i. Subtract this diagonal from each of the four corner matrices and prove positive pivots by outward-rounded 80-bit dyadic symmetric elimination. No interior point or infinite row is omitted.

Accepted cover: 2819 boxes (depth at most 10) for B_0 with delta=0; 3037 boxes (depth at most 11) for B_3 with delta=3/1000. Together with Section 1 this proves uniform coercivity of B_0 (for the finite cover and hence each physical K) and B_3>=3/1000 I throughout z in [0,Z(r)+4]. All four-corner tests are exact interval tests, not floating eigenvalues.

## 3. Polynomial trial Schur certificates with rigorous residual control

Write B_1=[1,b^T;b,D], D=B_3>=delta I, delta=3/1000 on the relevant region. Its scalar Schur complement F=1-b^T D^(-1)b determines positivity. For any finite vector polynomial U=(1,U_tail) (extended by zero), let E=U^T B_1 U, R=(B_1 U)_tail. Exact completion of the square gives
```
F=E-R^T D^(-1)R.
```
Consequently E-||R||^2/delta<=F<=E. The upper bound E remains a valid negative witness even outside the coercive region.

Here is the constructive certificate on a whole rectangle. Use centered normalized variables X,Y in [-1,1], r=r0+hr X and either z=Z(r)+t0+ht Y, z=(Z(r)-4)(w0+hw Y), or z=Z(r)+4+(Z(r)/2)(w0+hw Y). Every factor 1+r2^-j+z2^-n has nonnegative coefficients in X,Y (constant positive); the checker verifies this. Form finite principal block polynomial coefficient matrices B_ab through total degree R_B=R_U+2 by truncated product recursion, with outward rounding. All omitted coefficients are nonnegative, so an entrywise absolute bound on the remainder on the full square is obtained by subtracting the sum of retained lower coefficient bounds from the upper bound on the exact value at (1,1). The same procedure for the derivative in z is valid in additive t coordinates, using the derivative product recurrence and the retained derivative lower bounds.

Select a dyadic vector polynomial U of degree R_U by approximate coefficient-by-coefficient solving with the central tail block, with U_0 identically 1. This is only witness selection; no claim that the approximate inverse is exact is needed. The replay uses deterministic rounded integer LDL and triangular solves. Exact integer convolutions of coefficient arrays (NumPy object arrays of Python integers) bound BU and U^T BU, with coefficient uncertainty tracked by |U| times absolute entrywise uncertainty. The units are 2^-80 for matrix and vector coefficients, 2^-160 for BU, 2^-240 for E; no machine floating point enters a sign decision. Absolute values of a polynomial on the square are bounded by the sum of absolute coefficients. The exact tensor Bernstein conversion instead gives tighter lower and upper scalar energy bounds: for degree d the coefficient of (2u-1)^k in Bernstein position i is sum_{j<=min(i,k)} binom(k,j)2^j(-1)^(k-j)binom(i,j)/binom(d,j). The tensor basis is nonnegative and sums to one; use coefficient extrema and propagate rounding uncertainties through absolute values of this rational conversion matrix. The scalar remainder is bounded by A^T rem A where A_i bounds |U_i|. The finite residual bound sums absolute residual coefficient entries (excluding row zero) plus sum rem A. For omitted infinite indices j>=N, add
```
sum_{i<N} A_i (5/2) 2^(-(N-i)^2)/(1-2^(-(2(N-i)+1))).
```
This is an l1 bound and hence an l2 bound, by Section 1. It is valid for N>=20 on the positive region. Thus exact rational comparison of the energy lower bound minus residual-square/delta proves F>0; an energy upper bound <0 directly excludes PSD.

The checker covers 0<=z<=(Z(r)-4) with 75 accepted adaptive boxes (N=32, vector degree 6, max depth 5). It covers Z(r)+4<=z<=(3/2)Z(r)+4 with eight boxes (N=16, degree 5) by strict negative energy, not by using a tail gap outside its proved range.

## 4. Strict derivative on the narrow transition and tighter bracket

In the additive t boxes use Y for the normalized second coordinate and differentiate the exact Schur identity:
```
F_Y = E_Y - 2 R_Y^T D^(-1)R + R^T D^(-1)D_Y D^(-1)R.
```
If r0,r1 bound ||R||,||R_Y||, then
```
F_Y <= upper(E_Y)+2 r0 r1/delta + ht*4000*(r0/delta)^2.
```
This quadratic residual-error estimate is stronger than bounding the derivative by the error in the minimizer linearly. For E_Y differentiate the exact energy coefficient convolution; bound derivative of the omitted matrix remainder by
2 A_Y^T rem A + ht A^T rem_der A,
where A_Y bounds |U_Y|. For R_Y differentiate the residual coefficient convolution and add the corresponding finite errors rem A_Y+ht rem_der A. The omitted infinite residual derivative is bounded by the same Gaussian sum with (5/2) A_Y+ht A, since L'_n<1 for n>=20. These are direct uniform bounds, independent of the quality of the chosen U.

On each of eight boxes r centered at (-7+2j)/8, hr=1/8, t centered at 0, ht=4, j=0,...,7, N=40, vector degree 8, all rational comparisons give F_Y<0. Since ht>0 this proves F_z<0 on the entire transition strip. The lower and upper sign certificates at Z(r)-4 and Z(r)+4 now imply a unique simple root F=0.

For the sharper endpoint bracket, use the same eight r boxes with t centers -1/3 and +1/3, ht=1/64, N=40, degree 8; the 16 tests give respectively F>0 and E<0. In particular |z_*(r)-Z(r)|<1/3. At r=-1 no physical K is needed; shifted estimates extend continuously to it.

## 5. Permanent exclusion

Let p_4(r,z)=det[h_(1+i+j)]_(0<=i,j<4) (no scaling by K or v). Expand exactly by 24 permutations and substitute z=(3/2)Z(r)+4+t. The resulting polynomial has degree 8 in t. For each t coefficient, convert r=2u-1 to the ordinary Bernstein basis on 0<=u<=1. All nine Bernstein coefficient vectors are strictly negative (exact SymPy integer/rational expansion and comparisons in the replay). Hence p_4<0 for every t>=0 on the entire closed band. This and the finite negative energy boxes exclude all z>=Z(r)+4.

Together with the initial region and simple crossing, this proves the entire Stieltjes interval at q=2. At the endpoint the block D is invertible, so the kernel has dimension one. B_0 is coercive. The previous all-order growth argument excludes a singular finite Hankel at a Stieltjes point.

## 6. Robust uniform open interval in q

All finite accepted certificates above use strict inequalities. For q near 2, replace 2 by q in L_n and the Gaussian q^(-(i-j)^2). The L_n approach their positive infinite product uniformly in n and rho on compact parameter sets, with error O(n q^-n), also for one z derivative. A summable Gaussian majorant gives operator-norm continuity of B_s and B_1' uniformly on these compact sets. For B_0 use the finite set of artificial first-diagonal constants from Section 2; no singularity as K tends to zero enters the continuity argument. Hence the strict positive gaps, strict derivative margin, endpoint signs, and intermediate compact negative witnesses persist uniformly. The shifted 3x3 determinant has leading z coefficient -q^4(q-1)^4 at degree 4, as derived in the fixed-slice proof; this is uniformly bounded away from zero near q=2 independently of rho. Its remaining coefficients are bounded on the compact band, so it excludes all sufficiently large z with one common bound. On the compact interval up to that bound the strict p_4 exclusion at q=2 persists. This proves an unspecified but uniform open interval of q around 2. Analytic operator dependence locally (summable majorants for complex q near 2) and the simple root give local real analyticity by the implicit function theorem.

## 7. Replay and limitations

Run python3 ../sims/check-frontier-q2-rho-band-agent8.py from this directory, or pass part names pd0 pd3 lower upper der bracket poly for independent parallel replay. Required Python packages NumPy and SymPy; the companion fixed-slice checker supplies 80-bit outward rounding and exact Gaussian-tail constants. Local replay verified 5856 chord boxes, 75 positive Schur boxes, 8 negative Schur boxes, 8 derivative boxes, 16 tighter bracket boxes, and 9 negative Bernstein coefficient vectors. Approximate exploratory fitting selected Z; only the rigorous inequalities prove the enclosure. The exact proof uses rounded dyadic trial construction checked by independent residual bounds. No finite grid extrapolation or floating spectral claim. The proof is computer-assisted, not a Lean formalization; independent mathematical review and broader external priority remain pending. General q and unbounded rho connectedness, and the original coefficientwise conjecture, remain open. No original verified-problem count increment.
