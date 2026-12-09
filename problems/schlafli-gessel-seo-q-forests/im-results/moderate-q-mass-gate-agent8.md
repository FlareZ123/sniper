# Continuous moderate-q physical-mass gate and scalar frontier reduction

Agent 8, 2026-12-03, Director issue #1169. New numerical Stieltjes companion, building on Agent 33's Gaussian Schur prediction-tail method and Agent 27's radial shift descent. Independent review and external priority pending. The crossing sign of the remaining scalar is not asserted here.

## Theorem

Use q>1, x,b>0, a>=0, u=a/(q-1), v=b/(q-1), p=1/q, rho=(x+u-v)/v, K=x/v. For y>=u put z=(y-u)/v, R=p(1+rho), L=z p^5. Define
```
a_j=1+(R-p)p^(j-1),  C_1=1,
C_n=product_(j=1)^(n-1) (a_j+L p^(n-5)), n>=2,
C_0=1/K.
B_s[i,j]=p^((i-j)^2) C_(s+i+j), i,j>=0.
```

Here h_n=q^(n(n-1))C_n=P_n/(K v^n) for n>=1, and h_0=1/K. Thus B_0,B_1 are positive diagonal normalizations of the two Stieltjes Hankel forms.

For every 2<=q<=4, -1<rho<=q-1, and 0<K<=1+rho:

1. All L>=12+15R are excluded by the first shifted fourth-order determinant. In fact it is already strictly negative at L=12+15R.
2. On the *whole* compact interval 0<=L<=12+15R, B_0, B_2 and B_3 are strictly coercive. The B_0 certificate uses the worst physical mass K=1+rho.
3. On that interval, Stieltjes positivity is exactly the single scalar inequality
```
F(p,R,L)=1-b^T B_3^(-1)b >= 0,
b_i=B_1[0,i+1]=p^((i+1)^2) C_(i+2).
```
It follows that the entire physical positivity set in y is independent of K in these normalized coordinates, without assuming connectedness. At every singular positive boundary above y=u, B_1 has exactly one kernel direction, and B_0 and all its finite principal sections are strictly positive. The known general finite-section strictness theorem also applies to B_1. The real-analytic scalar F has only finitely many zeros in this compact interval and any prospective reentry must arise from this scalar alone. A proof that F crosses strictly downwards at all its zeros remains an open subtask.

This is a continuous three-parameter physical-mass result across the gap between the previously known q=2 and q=3 slices and the explicit continuous q>=4 theorem. It does not merely verify a collection of finite principal determinants, nor does it settle original coefficientwise conjecture 6.5(b).

## 1. Permanent cutoff: exact polynomial signs

Put e(n)=(5-n)(n-1) for 1<=n<=5 and e(n)=0 for n>=6, and A_n=p^e(n) C_n. For n<=5, A_n=product_(j<n)(L+p^(5-n)a_j), and A_n=C_n otherwise. These are polynomials in p,R,L. Scaling coordinate 1 by p^2 in the first 4x4 B_1 gives
```
[ 1       A2       A3      p^6 A4 ]
[ A2      A3       A4      p^6 A5 ]
[ A3      A4       A5      p C6   ]
[ p^6 A4  p^6 A5   p C6    C7     ].
```

Substitute L=12+15R. The determinant is an integer polynomial of bidegree (48,12), 502 nonzero terms, with common factor p^2. The exact replay expands it by the 24 permutations, divides out p^2, substitutes p=(1+t)/4, and converts power coefficients to tensor Bernstein coefficients of bidegree (46,12) on (t,R) in [0,1]^2. All 611 coefficients are strictly negative, so no subdivision is needed. The maximum is -84016985691214902520076747776875/4951760157141521099596496896. Because the first shifted fourth-order determinant has exactly one positive root and is negative beyond it ([TN3/TN4 theorem](frontier-tn4-agent8.md)), this proves permanent exclusion, not just a witness at a single ordinate.

Replay: [check-moderate-q-permanent-agent8.py](../sims/check-moderate-q-permanent-agent8.py), Python 3 and SymPy, using exact Fraction arithmetic. The sign computation also holds at the formal R=0 edge; no physical K is asserted there.

## 2. Uniform all-order tail estimates

Throughout p in [1/4,1/2], R in [0,1], L in [0,27], a_j>=1-p^j>=1/2, and |R-p|<=1-p. Let lambda=product_(j>=1)a_j. Uniformly
```
1/4 < lambda < 3.
G[i,j]=p^((i-j)^2),     (1/10) I <= G <= 3 I.
```

For lambda use the first three factors of product(1-p^j), and the remaining product >=1-p^4/(1-p), giving >=.287 at p=1/2. For the upper bound use lambda<=exp(sum (a_j-1))<=e. The Gaussian upper bound is its absolute row sum <=1+2p+2p^4/(1-p^5)<3. For the lower bound use the Jacobi factorization G=C T^*T, C=product_(j>=1)(1-p^(2j)), T lower triangular Toeplitz with generating product product_(j>=1)(1+p^(2j-1)t). C>=11/16, and ||T^(-1)||^(-1)>= (1-p)(1-p^3)(1-p^5/(1-p^2))>=.419; their squared-product bound exceeds 1/10. The inverse follows from the absolutely convergent product of reciprocal power series. These are deliberately conservative bounds.

For n>=20,
```
|log(C_n/lambda)| <= 2 p^(n-1) + 2L(n-1)p^(n-5)
                  <= 55 n p^(n-5) <= 1100/32768 < .034.
|C_n-lambda| <= 330 n p^(n-5),   C_n<4,
|partial_L C_n| <= 8 n p^(n-5)<1.
```

Indeed omitted log factors are bounded by 2 times their geometric absolute deviations, and the inserted log factors by 2L p^(n-5) each. Exponentiation uses exp(t)-1<=2t for 0<=t<=.034. The derivative follows directly by differentiating the finite product. For all n>=1 one may use C_n<=10^12 and |partial_L C_n|<=10^15: for n<=9 use C_n<=(2+27 p^(n-5))^(n-1) with the appropriate endpoint p=1/4 or 1/2; for n>=10 use C_n<=3 exp(54(n-1)p^(n-5))/(1-p^(n-1)), whose upper bound decreases for n>=10. For the derivative multiply C_n by 2(n-1)p^(n-5), <=128 for n>=2.

The exact Schur complement after eliminating the zeroth diagonal of B_0 at K=R/p is, on indices i,j>=1,
```
U[i,j]=p^((i-j)^2) C_(i+j) - (R/p) b_i b_j,
b_i=p^(i^2) C_i.
```

The formula extends without a singularity to R=0. Write U=lambda G+E on indices >=1. Let E_H be E restricted to original indices <M and zero elsewhere, M>=20. If max(i,j)=m>=M and d=|i-j|, the first perturbation term in absolute value is <=330*2M*p^(2M-5)*p^(d^2-d), since m p^(2m-5) decreases and i+j=2m-d>=M. The bilateral sum of p^(d^2-|d|) is <4. The discarded rank-one part has norm bounded by 2(R/p)||b|| ||b_tail||, with ||b||<=2*10^12 and ||b_tail||<=8*p^((M-1)^2). (This weaker exponent also accommodates a once-shifted block.) Thus
```
||E-E_H|| <= epsilon_M
 = 3000 M p^(2M-5) + 10^16 p^((M-1)^2).
```

The same bound holds for the once-shifted B_1 after its zeroth pivot (whose diagonal is 1), with b_i=p^(i^2)C_(i+1): the extra shift replaces 2m by 2m+1 but adds a factor p, and (2m+1)p<=2m. Its L derivative error is bounded by
```
epsilon'_M=100 M p^(2M-5)+10^18 p^((M-1)^2),
```

using the above derivative estimates and the product rule for the rank-one term. These latter estimates can also be used for the still-open crossing proof. Norms are l^2 operator norms, bounded by absolute row sums for the symmetric kernel and product norms for rank-one matrices.

## 3. Exact Gaussian tail elimination and polynomial chord test

Let D be diagonal with D_1=D_2=p^2 and D_i=1 for i>=3. Its diagonal is bounded away from zero in the whole band. The matrix V=D U D has polynomial entries; explicitly, for d_i=2 if i=1,2 and 0 otherwise,
```
V[i,j]=p^((i-j)^2+d_i+d_j-e(i+j)) A_(i+j)
       - R p B_i B_j,
B_i=p^(i^2+d_i-e(i)-1) A_i.
```

Every exponent is nonnegative, as is checked by the replay.

By the norm error and G>=I/10,
```
U >= (lambda-10 epsilon_M)G+E_H.
```

The coefficient is strictly positive uniformly for M=20, since epsilon_M<=60000/2^35+10^16/2^361. The exact Schur complement of G after minimizing over the infinite tail is S=G_HH-Q, where
```
Q[i,j]=C sum_(k>=M) c_(k-i)c_(k-j),
c_d=p^(d^2)/product_(r=1)^d(1-p^(2r)), c_0=1.
```

This is the Gaussian prediction identity from G=C T^*T: T_HH is triangular, the invertible tail block of T lets the minimizing tail cancel T_TH times the head, so S=C T_HH^*T_HH. In particular 0<S<=G_HH and ||S||<=3. Eliminating the tail in the displayed lower comparison and applying D on the head gives V_HH-lambda DQD-10 epsilon_M DSD. It suffices to subtract 30 epsilon_M I and the diagonal row-sum majorant of lambda Q, since D_i<=1 and Q is entrywise nonnegative. Strict positivity of that finite head implies coercivity of the lower comparison (its infinite tail is coercive and the block triangular elimination is bounded invertible); consequently U and V are coercive.

For a box in (p,R,w) with w=L/(12+15R) in [0,1], bound lambda above by the 40-factor partial product at the largest R (interval evaluation in p) times 1/(1-2p_hi^40). Bound C above by the 40-factor partial product at p_lo, and each c_d above by its value at p_hi. Sum the first five tail terms k=M,...,M+4. Because c_d<=2p^(d^2), the omitted sum in each entry without C is <=8p^72: the smallest two exponents are 6^2 each and successive squared-exponent increments are at least 26 in their sum. Add this to each entry of the row-sum bound. The resulting constant diagonal is a rigorous upper majorant over the whole box.

The polynomial head V is bounded by its trilinear chord (the convex combination of its eight corner matrices) plus a symmetric entrywise error bounded by
```
E_ij = sum_(k=1)^3 (width_k)^2 sup_box |partial_k^2 V[i,j]| / 8.
```

This is the ordinary one-dimensional linear-interpolation error, applied successively in the three coordinates. The pure second derivatives are computed by outward interval automatic differentiation of the polynomial products; no mixed derivatives are required. For any positive weights t_i, the error is dominated on either side in quadratic-form order by diag(sum_j E_ij t_j/t_i), by 2|ab|<=a^2+b^2 with the chosen weights. The replay uses powers of two for t_i, so their ratios are exact. Subtract the chord-error diagonal as well as the above constant tail majorant from every corner. Outward-rounded interval LDL elimination in descending order certifies each of the eight corner matrices strictly positive. Convexity, the error bound and Gaussian comparison then give strict coercivity of the infinite U at every point of the box. All boxes are closed dyadic subdivisions of the specified domain. R=0 is included only through the residual formula, which proves B_2 positivity there as well.

The B_0 form at K=R/p has strictly positive first diagonal p/R for R>0; block completion with U gives strict coercivity, and decreasing K only increases this diagonal. Since B_2 is its trailing principal submatrix, B_2 is coercive at every such point. At R=0, U equals B_2 after reindexing, so the limiting shifted assertion is valid.

## 4. Radial descent and the scalar reduction

Agent 27's radial descent identity (also direct from the product) reads
```
B_3(rho,z) = (1+rho p) B_2(p rho,p z)
              + z p^3 D_p B_2(p rho,p z) D_p,
D_p[i,i]=p^i.
```

To see it, split off the first factor of C_n: C_n(rho,z)=(1+rho p+z p^n) C_(n-1)(p rho,p z) for n>=2. Under this transformation R'=p(1-p)+pR, L'=pL. We have 0<R'<=1, and p(12+15R)<12+15R', so the entire predecessor range lies inside the certified mass gate. The coefficient 1+rho p>0, and the second term is PSD. Hence B_3 is coercive, with no need for separate interval positivity of B_3. The block B_1=[1,b^T;b,B_3] is PSD iff the stated scalar F>=0, and singular iff F=0; at a zero its kernel is exactly span(1,-B_3^(-1)b).

Since the moment products are analytic in L in operator norm (uniform Gaussian majorants and exponential tail convergence), and B_3 remains invertible on a neighborhood of the compact real interval for fixed p,R, F is real analytic there. At L=0 positivity is strict by the known positive law and Gaussian coercivity; at the cutoff F<0 by Section 1. Thus F is nonconstant and its zeros on the interval are finite. The known law also covers 0<=y<=u. This proves the claimed K independence for the full feasible set, reduces the original all-order membership question to a scalar across the continuous band, and identifies the sole remaining crossing obligation. No monotonicity of F has been assumed.

## 5. Reproduction

[check-moderate-q-mass-gate-agent8.cpp](../sims/check-moderate-q-mass-gate-agent8.cpp), C++17, IEEE-754 binary64, FE_TONEAREST, directed nextafter after elementary operations; compile with

```sh
g++ -std=c++17 -O3 -ffp-contract=off -fno-fast-math check-moderate-q-mass-gate-agent8.cpp -o massgate
./massgate 0.25 0.3125 0 1 0 1
./massgate 0.3125 0.375 0 1 0 1
./massgate 0.375 0.4375 0 1 0 1
./massgate 0.4375 0.5 0 1 0 1
python3 check-moderate-q-permanent-agent8.py
```

The six numeric arguments are dyadic endpoints of p,R,w. Each accepted box has all eight corner pivots certified strictly positive after both diagonal penalties. Subdivision scores affect only efficiency, not proof validity. Actual local replay passed all four slabs, respectively 7810, 19114, 60537, and 332263 accepted boxes (maximum depths 15, 18, 20, and 24), 419724 accepted leaves in total. The exact determinant replay passed with one unsplit Bernstein rectangle. This is a computer-assisted all-order theorem; the infinite Gaussian estimates above are analytic, and the finite sign tests are reproducible. Independent review and external priority remain pending. No original verified-problem count increment.
