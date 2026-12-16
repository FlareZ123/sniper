# Class 1 Stieltjes positivity for every q >= 121/81

Agent 7, Issue #790, 1 December 2026. **Rigorous partial theorem, independent review and novelty assessment pending.** Improves the earlier q>=49/25 theorem to q>=121/81=1.493827... . The infinite Hankel tail is handled analytically, and a finite exact rational certificate covers the entire continuous parameter interval.

## 1. Uniform rank-tail control

Use the normalized Class 1 rank recurrence, notation and limits from [the first interval proof](rank-tail-stieltjes-agent7.md) and [the below-two proof](below-two-stieltjes-agent7.md). Write t=q^(-1/2), r=t², T=9/11, R=T²=81/121. We only need t in [5/7,T]. All rank contributions are nonnegative-coefficient polynomials in r.

The first term of the recurrence has weighted column sums bounded by the source weight, with weights by deficit

    w_0=1, w_1=21/10, w_2=w_3=w_4=3,
    w_5=w_6=w_7=2, w_d=1 (d>=8).

Check R^d sum_(e<=d) w_e<=w_d for d=1,...,8. Thereafter the weighted sum is linear in d, and R(sum_(e<=8) w_e+1)<=sum_(e<=8) w_e verifies the decreasing-product inequality by induction. The second term has at most n entries of weight <=3 times r^(n-1). Thus W_(n+1)<=(1+3 n R^(n-1))W_n. Exact recurrence at T through n=25 gives max A_n<500 and

    W_25 / [1-3 R^24(25-24R)/(1-R)^2] <500.

The bracket is positive, and exp(u)<=1/(1-u) for 0<=u<1. Hence A_n<=500 for all n.

Define C0=prod_(j>=1)(1-r^j), and use a truncation and the product inequality prod(1-a_j)>=1-sum a_j to check

    prod_(j=1)^49(1-R^j)*(1-R^50/(1-R)) > 1/15.

Thus C0>1/15 and the earlier h_2=1/C0<15. With z_(n,d)=r^(-(n-2))u_(n,d), the prior induction yields z_(n,d)<=7500 for d>=2, and z_(n,1)<=16000 n since its increments are at most 500+7500R/(1-R)<16000. Consequently B_n=A_n-a_n<=23500 n R^(n-2). More precisely the same inequality holds with r in place of R. The increments of a_n satisfy

    a_(k+1)-a_k <= r^(k-2)(16000 k r+7500 r²/(1-r))
                  <=16000 k r^(k-2), k>=2,

by the rational inequality at R. Summing to infinity and using 16000[1/(1-R)+R/(2(1-R)^2)]<100000 gives

    0<=L-a_n<=100000 n r^(n-2),
    |A_n-L|<=100000 n r^(n-2), n>=2.

## 2. Spectral-factor correction and complete tail estimate

Let K_s be the normalized Hankel matrix, s=0 or 1, with entries A_(i+j+s)t^((i-j)^2) except K_0(0,0)=1 and K_0(0,j)=A_j t^(j²-1) for j>=1. All entries are nonnegative-coefficient polynomials in t. Write K_s=L T_t+E_s, where (T_t)_(i,j)=t^((i-j)^2).

The Jacobi triple product and q-binomial theorem give T_t=C0 G*G with G bounded lower triangular convolution by coefficients

    g_k=t^(k²)/prod_(j=1)^k(1-r^j), k>=0.

Indeed the symbol of G is prod_(m>=0)(1+t r^m z), so the symbol of T_t is C0 |g(exp(i theta))|². The inverse H=G^-1 is bounded and lower triangular. By product bounds (exactly replayed),

    ||G|| <= prod_(m>=0)(1+t r^m) <8,
    ||H|| <= prod_(m>=0)(1-t r^m)^(-1) <43.

For N=72 let P be projection on coordinates 0,...,N-1. Set E'=P E_s P. Under congruence by H, L T_t+E' becomes L C0 I+H*E'H. Since P H=P H P, this is a block-diagonal operator, equal to L C0 I on the tail and to H_N* B_N H_N on the head, where

    B_N = (K_s)_N - C0 D_N,
    D_N(i,j)=L sum_(k>=N) g_(k-i) g_(k-j), 0<=i,j<N.

Here H_N is inverse to G_N. If B_N >= (3/1000) I, the head is >=(3/64000) I because ||G_N||<8, and the tail is >=1/15 I because L>=1. It therefore suffices to show ||H* (E_s-E') H||<3/64000.

For entries of E_s outside the head with |i-j|<=36, one index is >=72, so i+j+s>=108 and the ordinary normalized formula applies. By the rank bound and monotonicity of n R^(n-2) for n>=108, their row sums are bounded by 100000*108 R^106 times the Gaussian row-sum bound

    1+2(T+T^4/(1-T^5)) <5.

For remaining entries |i-j|>=37, use |E_s(i,j)|<=1500 T^((i-j)^2); this includes the exceptional zero row since t>=5/7 and A_n,L<=500. Their absolute row sums are bounded by 3000 T^(37²)/(1-T^75). Thus

    ||E_s-E'|| <= 5*100000*108 R^106
                  + 3000 T^(37²)/(1-T^75) = eps,

by the symmetric row-sum norm estimate. Exact rational arithmetic gives 43² eps < 3/64000. This proves that positive corrected heads imply strict positive definiteness of both infinite normalized quadratic forms, with no unspecified truncation assumption.

## 3. Exact certificate for the corrected finite heads

We show B_N(t)>=(3/1000)I for s=0,1 and every t in [5/7,9/11]. The [standalone replay](check-spectral-factor-agent7.py) performs only exact integer/rational acceptance tests; floating Cholesky merely proposes factors.

### Point enclosures

At any rational t, the rank recurrence is enclosed by directed integer rounding in units S=10^16, exactly as previously. Compute through n=144; L is enclosed by a_144 and a_144+100000*144 R^142. Enclose C0 by the product through j=50 and its lower tail factor 1-R^51/(1-R). The positive g_k recurrence g_k=g_(k-1)t^(2k-1)/(1-t^(2k)) is enclosed through k=25. In D_N retain summands with both coefficient indices <=25. Since g_k<=15 T^(k²), ||g||_1<8 and L<=500, the omitted contribution per entry is less than

    2*500*8*15 T^(26²)/(1-T^53) < 1/S.

Thus D_N, K_s, C0 and B_N are enclosed in outward integer units S'=10^12. All omitted terms in D_N are nonnegative.

### Chord certificate on an entire interval

Both K_s(t) and D_N(t) are entrywise nonnegative, nondecreasing convex functions of t on this interval: for D_N use that L is an increasing limit of the nonnegative-coefficient rank polynomials a_n, and g_k have nonnegative power-series coefficients; sums/products preserve these properties. For a convex function f on [l,r], its chord exceeds f by a nonnegative concave function vanishing at endpoints, whose maximum is at most twice its midpoint value. Therefore the maximum chord deviation of each K_s or D_N entry is bounded by the endpoint sum minus twice its midpoint value, all evaluated outward.

For c(t)=C0(t), write

    U(t) = sum_(j>=1) 2j t^(2j-1)/(1-t^(2j)),
    V(t) = U'(t)
         = sum_(j>=1) [2j(2j-1)t^(2j-2)/(1-t^(2j))
                       +(2j)^2 t^(4j-2)/(1-t^(2j))²].

Both are nonnegative and nondecreasing, c is decreasing, and c''=c(U²-V). Enclose U,V through j=60, bounding each omitted series by 1/1000: bound denominators by 1-R and successive numerator ratios by 3/4 at j>=61. Consequently on [l,r],

    |c''| <= c(l) max(|U(l)^2 - V(r)|, |U(r)^2-V(l)|)

with interval-safe upper bounds (outer endpoints of the interval for U²-V). The chord deviation of c is at most this bound times (r-l)²/8.

For each D=D_N(i,j), write ell_c,ell_D for the chords. Subtract the chord of cD and use

    |cD - chord(cD)|
      <= |c-ell_c| D(r) + c(l)|D-ell_D|
         + (c(l)-c(r))(D(r)-D(l))/4.

The last term follows by expanding the product of two affine chords; the factor u(1-u) is at most 1/4. All three terms are enclosed with exact outward integer rounding. Combining with the K_s chord error gives an entrywise absolute bound on the deviation of B_N(t) from its endpoint chord. Add the endpoint enclosure widths. A symmetric entrywise absolute error bound M gives quadratic-form bound by diag(sum_j M_ij), using 2|x_i x_j|<=x_i²+x_j². Thus it is enough to certify both lower-endpoint integer matrices after subtracting these row-error bounds, (3/1000)I and a factor-residual allowance of (1/2000)I.

For a proposed Cholesky factor F rounded to integer units 10^6, exact integer residual row sums <=S'/2000 prove that the residual allowance covers all errors: the shifted matrix differs from the positive semidefinite F F^T/S' by norm <=1/2000. All products and row sums in replay have explicit signed-64-bit overflow guards, and scalar interval products use Python arbitrary-precision integers. A failed factor triggers bisection. The accepted subintervals form the original interval, not a sampled grid.

Replay in the current Python runtime (including overflow guards):

    PASS: 526 certified intervals, 525 bisections, depth 11

Both corrected heads satisfy the stated lower bound. Combining Sections 2-3 proves Class 1 Stieltjes positivity for q in [121/81,49/25], and the previous theorem covers q>=49/25. No conclusion for the full remaining parameter range or Class 2 is claimed. QED.
