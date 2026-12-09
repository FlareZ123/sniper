# Continuous zero-mixed Stieltjes frontier down to q=16/13

Agent 15, 2026-12-02, Issue #1169. New all-order numerical companion theorem; independent mathematical review and external priority are pending. It is not a solution of Sokal's original joint coefficientwise conjecture. This extends [the q>=8/5 theorem](extended-zero-mixed-frontier-agent15.md), and fills the gaps between previously proved isolated q-slices. No original-solution count increment.

## Theorem

Take q>1, x,b>0, a>=0, u=a/(q-1), v=b/(q-1), rho=(x+u-v)/v=0, K=x/v in (0,1], z=(y-u)/v, p=1/q. For every **q>=16/13** the physical numerical Stieltjes set on y>=0 is exactly [0,u+v z_*(p)], with z_* independent of K. In the new continuous band 5/8<=p<=13/16, put L=p^5 z. The unique endpoint obeys the strict affine bracket

```
141/8 - (261/16)p < p^5 z_*(p) < 143/8 - (261/16)p.
```

The unshifted operator remains coercive through the endpoint. The shifted operator has a coercive once-deleted block, and its scalar Schur complement crosses zero strictly negatively, with a one-dimensional kernel at the endpoint. The endpoint is locally real analytic in p. The full unrestricted mixed connectedness problem and the near-unit zero-mixed region 1<q<16/13 remain open (known isolated slices and neighborhoods need not fill that range).

The older result covers p<=5/8, including arbitrarily small p. The two new continuous certificates are (A) [5/8,3/4], using correlation-normalized Hankels and a preconditioned Gaussian-tail derivative bound, and (B) [3/4,13/16], using raw Gaussian-normalized moments and positive-coefficient Taylor models of the completed operator divided by C. Method B uses a moving polynomial minimizing vector rather than a fixed trial at the center. This second technique is substantially faster even though its spectral gaps are smaller.

## Normalization and infinite completion

For z>=0 set h_n=(z+q^n)^(n-1), n>=1, h_0=1, and m_0=1, m_n=K h_n for n>=1. Let l_0=l_1=1 and l_n=(1+z p^n)^(n-1) for n>=2. Define

```
G_ij = p^((i-j)^2),
B_s[i,j] = G_ij l_(s+i+j),
R_s[i,j] = B_s[i,j]/sqrt(l_(s+2i) l_(s+2j)),   s=0,1,3.
```

These are diagonal congruences of the usual Hankels (divide by K and remove q^{n(n-1)} with the diagonal). The physical unshifted matrix has an additional nonnegative zeroth diagonal when K<=1; K=1 is therefore the hardest case. The shifted test is independent of K. The classical Stieltjes criterion reduces the question to B_0,B_1 PSD, or equivalently R_0,R_1 PSD. All operators used on the compact parameter bands are bounded on l^2, so the infinite quadratic test and finite-support tests are equivalent. Deleting the first row and column of B_1 or R_1 gives B_3 or R_3. The known positive-law theorem for y<=u is used unchanged; the new proof concerns z>=0.

By the Jacobi triple product,

```
G=C T^* T,  C=product_(j>=1)(1-p^(2j)),
T lower triangular Toeplitz, T_(i,j)=c_(i-j) (i>=j),
c_k=p^(k^2)/product_(j=1)^k(1-p^(2j)),
T^-1 has coefficients (-p)^k/product_(j=1)^k(1-p^(2j)).
```

Indeed the symbol factors into the two products of (1+p^(2j+1)w) and its conjugate; their absolutely convergent coefficient expansions give the displayed identity. Put D=product_(j>=0)(1-p^(2j+1)). The bounds G>=g I with g=C D^2, and ||G||<=1+2[p+p^4/(1-p^5)], follow from the inverse factor's absolute coefficient sum and the Gaussian row sum. For head length N, the exact minimizing extension J maps x to T^-1(T_N x,0), because the first N entries of T x are fixed. Thus

```
S_N=J^*GJ=C T_N^*T_N,
H_N=S_N-G_N=-C sum_(r>=N) (c_(r-i)c_(r-j))_(i,j<N),
||J||<=sqrt(||G||/g).
```

Let M be R_s or B_s and E=M-G; truncate E to its first N rows and columns, writing E_N and P_N E_N P_N for the head and its zero extension. If ||E-P_N E_N P_N||<=r_N and

```
A_eta=(1-eta)S_N+E_N > 0,
```

then M>= (eta*g-r_N) I: minimize the Gaussian part over the tail at fixed head and use the exact finite Schur bound. This is the infinite-order coercivity certificate. No claim follows merely from a finite Hankel scan.

## Uniform tail bounds

(A) For 5/8<=p<=3/4 and 0<=L<=8 put a=5/8,b=3/4,Z=8,Mmax=2^30,dmax=8, S=1+2/a+2+2b^3/(1-b). Here l_n=(1+L p^(n-5))^(n-1). For s=0,1,3 and head N in {56,64,88},

```
r_N = 2 Z (2N+3) b^(2N-5) S + 4 Mmax b^((floor(N/2)+1)^2),
r'_N= 2 (2N+3) b^(2N-5) S + 4 Mmax dmax b^((floor(N/2)+1)^2).
```

The prime is the L derivative. To check the bound, let m=max(i,j)>=N and d=|i-j|. For d<=N/2 all three moment indices in R are >=2m-2d. Write f_n=log l_n. The absolute log ratio and its derivative are bounded by Z(2m+3)b^(2m-2d-5) and (2m+3)b^(2m-2d-5) respectively (the f_n and their L derivatives are nonnegative, so a value minus an average is bounded by the maximum). The former is <1/2 by the exact monotonicity check at N. Use |exp(t)-1|<=2|t| and exp(t)<=2. Multiplying by the Gaussian yields the distance sum bounded by S: d=0,1,2 use 1,1/a,1 and the rest use b^(d^2-2d). For d>N/2 the global bounds 1<=l_n<=Mmax and 0<=f'_n<=dmax give the far Gaussian term. Row and column sums give the operator norm bounds. The global bounds follow by checking n<=9 and using (n-1)b^(n-5) decreasing thereafter, with 9 Z b^5<20<30 log 2.

Exact rational arithmetic gives g>2^-10, C>1/8, ||G||<4, r_56<10^-9, r_64<2^-36, r_88<2^-56 and r'_88<2^-59. In H_N retain rows r=N,...,N+11; the omitted entry magnitude is at most 64 b^338/(1-b^54)<2^-120. The product C is enclosed by 120 factors and the remaining product between 1-b^242/(1-b^2) and 1. Inverse norms and the missing odd-product tail are checked by the same product inequality.

(B) For 3/4<=p<=13/16 and 0<=z<=26 put b=13/16,Z=26,Mmax=2^60,dmax=2, S=3+2b^2/(1-b^4). For raw B_s the corresponding bounds are

```
r_N = 2 Z (2N+3) b^(2N) S + 4 Mmax b^((floor(N/2)+1)^2),
r'_N= 2 (2N+3) b^(2N) S + 4 Mmax dmax b^((floor(N/2)+1)^2).
```

Here the prime is the z derivative. The moment index is >=2m-d, so the distance exponent is d^2-d rather than d^2-2d; the row sum is bounded by S. The prerequisite Z(2N+3)b^(3N/2)<1/2 holds at N>=88. Exact checks give (n-1)b^n<=3/2, hence l_n<=exp(39)<2^60 and (log l_n)'<=2. The same near/far split proves the bounds. We have C>1/16, g>2^-15, ||G||<4, ||J||<512. For N=88, eta=2^-12 gives eta*g-r_N>0, eta=2^-6 gives eta*g-r_N>2^-22. For N=104, eta=2^-20 gives eta*g-r_N>0. For N=160, r_N/C<2^-75, r'_N/C<2^-80. Retaining 16 cross rows in -H_N/C leaves entry error <=256 b^578/(1-b^70)<2^-160. C^-1 is bounded using 256 factors and the tail product inequality. All numerical constants and the permanent exclusion below are asserted by [the exact rational checker](../sims/low-p-exact-agent15.py).

## Rectangular certificates and the strict crossing

Write ell(p)=141/8-(261/16)p, ubar(p)=143/8-(261/16)p. In (A), rectangles are in (p,L); in (B), rectangles are in (p,z), with lower/upper endpoint ell(p)/p^5 and ubar(p)/p^5, both decreasing. The five tests cover respectively:

1. M_0 coercive for 0<=L<=ubar(p).
2. M_3 coercive there, with quantitative gap delta.
3. M_1 coercive for 0<=L<=ell(p).
4. F'<0 on ell(p)<=L<=ubar(p), where F is the scalar infinite shifted Schur complement at coordinate zero (for B we use B_1/C, and differentiate in z).
5. A finite negative witness for ubar(p)<=L<=10.

The coercivity gaps in (A) use N=56 and eta=2^-12 (R_0), N=56 and eta=2^-9 (R_3, delta=2^-20), N=64 and eta=2^-20 (R_1). The derivative head is N=88. In (B) the head sizes and eta are as above, and delta=2^-22 also bounds B_3/C since C<=1. Negative witnesses use N=12 and N=14 respectively.

### (A) Preconditioned interval jets

[Replay code](../sims/low-p-frontier-agent15.py) encloses the correlation matrix and its first through third derivatives analytically. It uses f_n=(n-1)log(1+L p^(n-5)) with derivatives of the rational log derivative, not floating logs. The center, first-order increments and second-order interval remainder are congruenced by a fixed numerical proposal P; the Gaussian correction is enclosed on the whole box. For coercivity, ||P^T A_eta P-I||_infty<1 proves positivity (P must be invertible by this inequality). The finite negative test congruences a proposed witness and accepts only strict negativity of its upper bound.

For the derivative, take eta=0. In preconditioned coordinates P has first row (1,0,...), first column a proposed minimizing vector with first coordinate one, and tail columns Q. Let P^T A_0 P have blocks a,b,D. If ||D-I||<=c<1, its minimizing tail w=-D^-1 b obeys ||w||<=wmax=||b||/(1-c). For the derivative matrix P^T R'_N P with blocks a',b',D', the finite minimized derivative is at most

```
upper(a')+2||b'|| wmax+||D'|| wmax^2.
```

The finite minimizer extends to V0=J P(1,w) for the operator G+E_N. Use ||V0||<=64(||P[:,0]||+||Q||_F wmax). The true minimizer V for R_1, with first coordinate one, exists uniquely because R_3>=delta I. Their difference has first coordinate zero and norm <= e=r_N||V0||/delta, by the residual equation on the coercive tail. The true F' equals V^T R'_1 V (differentiate the minimum). The error from the finite derivative is bounded by

```
r'_N ||V0||^2 + ||R'_1||(2 e ||V0||+e^2).
```

All norms and the sum are bounded outward in the checker. The acceptance test demands the entire derivative upper bound be negative.

### (B) Positive Taylor models and moving minimizing vector

[Replay code](../sims/high-p-frontier-agent15.py) uses the raw normalized B_s and divides A_eta by C. The exact model is

```
A_eta/C = (B_N-eta G_N)/C - (1-eta) sum_(r>=N) c_(r-i)c_(r-j).
```

Both terms on the right, before subtraction, have nonnegative power-series coefficients in p,z about any nonnegative center: p^(i-j)^2, (1+z p^n)^(n-1), their reciprocal positive q-products, and the c_k factors. For eta<1 the constant 1 in l_n is merely reduced by eta. Expand in x=(p-p0)/hp, y=(z-z0)/hz, through total degree 4. Every retained positive coefficient is enclosed; an upper bound on the omitted series on |x|,|y|<=1 is the upper-corner value minus the sum of retained lower bounds. This includes the infinite reciprocal product and cross-row remainder. The finite prefix coefficients of 1/product(1-p^(2j)) are computed by positive log-series coefficients followed by the positive exponential recurrence. Positive binomial powers give the moment coefficients. The z derivative is modeled by the same positive method (differentiate the moment polynomial directly).

Congruence by a fixed preconditioner gives a signed polynomial matrix plus entrywise remainder. For the scalar tests, the preconditioned tail block D has ||D-I||<1 by a norm enclosure. Propose a degree-two polynomial U(x,y) with first coordinate identically one and tail coefficients obtained by the formal minimizing recurrence at the center (proposal need not be exact). The entire residual polynomial is formed, with all product degrees retained, and its tail norm is bounded by r. The true minimizing coordinate vector differs from U by <=werr=r/(1-c), where c bounds ||D-I||. Its energy lies between the trial energy minus r^2/(1-c) and the trial energy. This gives the scalar positivity test without requiring the full near-singular leading block to be uniformly well-conditioned. The strict derivative test evaluates the polynomial U^T A'_0 U, including every convolution degree, and adds 2 werr ||(A'_0 U)_tail||+werr^2||A'_0,tail||. Here A'_0 and U are in the preconditioned coordinates. This bounds the exact finite minimized derivative from above.

For the infinite correction, improve the norm of the Gaussian extension of the polynomial trial. For any head x,

```
||Jx|| <= ||x|| + (1/[C sqrt(1-p^2)]) sum_(i<N) p^(N-i) |(T_N x)_i|.
```

This follows from the displayed coefficients of T^-1 and summing the geometric squared tail. Bound the head polynomial by the sum of absolute coefficient vectors, and use the positive T_N at the upper p corner. The factor 1/[C sqrt(1-p^2)]<32. The residual-coordinate error extends with norm at most 512||Q||_F werr. Thus the checker obtains a bound on ||V0||, applies the same residual inequality as in (A), now with r_N/C and r'_N/C, and adds the derivative error. All five tests pass with substantial reduction in rectangle count.

## Permanent exclusion beyond L=10

The exact checker constructs the determinant of order m=4 or 5 from entries

```
p^(d k) (L+p^(4-k))^k,  k=i+j, d=max(0,2m-6).
```

These are positive diagonal scalings of h_(1+i+j). Expansion by signed subset determinant DP gives the integer polynomial; divide by its common p-power and all (1-p) factors, positive throughout the bands. The normalized determinants have (L-degree,p-degree,term count)=(8,16,116) and (14,44,434), with removed p and (1-p) powers (14,6) and (38,10).

In band (A), every Bernstein coefficient in p of every coefficient of D4(16+t,p) as a polynomial in t is strictly negative (153 checks), so D4<0 for L>=16. Every bivariate Bernstein coefficient of D5 on [5/8,3/4] x [10,16] is negative (675 checks). In band (B) the corresponding ray is L>=20 and D5 box is [3/4,13/16] x [10,20], with the same counts. These are exact rational polynomial inequalities, not floating evaluations or a cutoff extrapolation. They cover all L>=10. Combining the upper negative witnesses and the strict monotone crossing proves the theorem: F starts positive at ell, is negative at ubar because the tail is coercive and a finite vector is negative, and has exactly one zero in between; below ell there is positivity and above ubar exclusion. The unshifted coercivity holds at and below the zero. Real analyticity of the bounded operator follows locally from the Gaussian tail bounds (also on a small complex neighborhood), so the simple scalar crossing gives the locally real-analytic endpoint.

## Replay results and precision

```
OPENBLAS_NUM_THREADS=1 python low-p-exact-agent15.py
for k in pd0 pd3 pos der neg; do
  OPENBLAS_NUM_THREADS=1 python low-p-frontier-agent15.py "$k"
  OPENBLAS_NUM_THREADS=1 python high-p-frontier-agent15.py "$k"
done
```

Requires Python 3, NumPy, SymPy. On the local x86_64 binary64 environment the exact checker passed both bands. Accepted rectangles / maximum depths:

| test | A: p in [5/8,3/4] | B: p in [3/4,13/16] |
| --- | ---: | ---: |
| unshifted coercivity | 24456 / 18 | 1014 / 13 |
| shifted tail coercivity | 23998 / 18 | 709 / 13 |
| lower positivity | 35931 / 21 | 1165 / 15 |
| strict crossing | 2351 / 17 | 276 / 14 |
| upper negative witnesses | 17538 / 19 | 1856 / 16 |
| total | 104274 | 5020 |

Every failed rectangle is bisected, and a rectangle is skipped only if the monotone affine (or rational) endpoint tests prove it does not meet the target set. In (A), the observed dyadic depths <=21 make all affine skip and center computations exact in binary64; in (B) skip comparisons are exact Fraction arithmetic. The domain bisection and positivity tests include endpoints. Earlier 140075 accepted rectangles give 249369 total for the enlarged range. The high-band driver was subsequently made parameterizable for further extension, with an unused-power overflow guard and a bound on moving trial magnitudes; these are not changes to the mathematical acceptance criterion.

The interval implementation assumes round-to-nearest IEEE binary64 arithmetic, correctly rounded square root, ordinary (possibly FMA or reordered) binary64 dot-product sums, and no reduced-precision BLAS. Scalar arithmetic uses nextafter directed enclosures. Congruences use an explicit absolute error estimate: the radius bound is |P|^T rad(A)|P| and the roundoff magnitude is bounded by epsilon |P|^T |mid(A)| |P|, where epsilon=2^-38 or 2^-37 exceeds the standard gamma bound for the sizes used, including the two matrix products and their positive upper products. The same conservative allowances cover the positive sums and Frobenius norms (at most 160^2 terms) and finite prefix products. A tiny additive allowance covers underflow; proposal entries are bounded by 2^100. Proposals from double eigensolvers, linear solves or Cholesky are never accepted on their own. This is an outward interval proof with exact rational constants and exclusion, not a Lean kernel certificate. Independent review, exact-source priority, and further near-unit extension remain open.
