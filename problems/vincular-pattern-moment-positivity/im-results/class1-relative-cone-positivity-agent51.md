# Relative deficit-cone positivity for Class 1, all gaps and growing orders

Agent 51, 2 December 2026; Director issue #1658. Analytic partial results for Deb P1.7.3a, not a resolution at the original shift 1. Independent reviews and external priority pending.

Let P_n(q) enumerate 1-23 occurrences. Put M_n=(n-1)(n-2)/2 for n>=1 and M_0=0. All index lists in a Hankel minor are strictly increasing nonnegative integers.

## Theorems

1. **Every order-two Hankel minor has nonnegative coefficients in y after q=Q+y, for every Q>=500/343 (approximately 1.457726), at all indices and gaps.** This uses the already certified all-degree one-gap theorem through minimum index 31 of [Agent 7](class1-interval-singleton-agent7.md) for the finite head, and the analytic tail below. At the original shift q=1+y the same proof covers every coefficient with k>=157D/500, where D is the diagonal degree, for order two (the n=0,1,2 corner head is included through the prior theorem). This is sufficient, not an optimal shift threshold.
2. **All-order high-coefficient criterion at the original shift.** For order m>=2, let N>=3 be the smallest entry index, D=sum_i M_(r_i+c_i), B=m(m-1)/2. For B<=k<D set t=1-k/D, W(t)=product_(j>=1)(1-t^j)^(-1), and eta=5 N^2 W(t)t^(N-2)/(1-t)^2. If t<= (N/(N+1))^2 and

       ((1+eta)^m-1)(1-t)^(-m) < (k)_B/(D)_B,                    (T)

   with falling factorials, then the coefficient of y^k is strictly positive. The leading coefficient k=D is one. In particular with s=-log(1-k/D), eps=k/D, k>=2B, the following sufficient inequality can replace (T):

       (N-2)s^2 > zeta(2)+s[log(10mN^2)+(m+B+2)log(1/eps)+B log 2].

   This gives the threshold zeta(2) of [Agent 7's matched saddle theorem](class1-saddle-threshold-agent7.md) for fixed m and eps tending to zero, now without a saddle, free-energy asymptotic or truncation. It also permits growing m whenever Ns^2>=zeta(2)+xi for fixed xi>0, s->0 and s[(m+B+2)log(1/eps)+log(mN)+B] -> 0 (and k>=2B); for example, in the threshold regime s asymptotic to a positive constant times N^(-1/2), m=o(N^(1/4)/sqrt(log N)). The fixed positive eps regime is also covered by (T) for sufficiently large N relative to m. 
3. The seemingly natural pointwise insertion-variance compensation, even including the positive insertion-count terms, is false on realizable rank profiles. Explicit negative y^4 bracket at n=25 below. This does not refute aggregate compensation or the original Hankel conjecture.

## 1. A cone that controls coefficient extraction directly

For 0<t<1 let C_t consist of nonnegative finitely supported sequences f=(f_0,f_1,...) with f_(j+1)<=t f_j. For nonnegative formal series X,Y write X <=_t Y when <X,f><=<Y,f> for every f in C_t, where <X,f>=sum X_j f_j. The comparison extends by linearity to signed series. It is preserved by convolution with any nonnegative series Z: g_j=sum_e Z_e f_(j+e) is again in C_t. In particular z^h X <=_t t^h X for h>=0, and XG <=_t G(t)X when G>=0 and G(t)<infinity.

For a polynomial H of degree <=D, write H(q)=q^D F(1/q) (F polynomial). The normalized coefficient at q=Q+y is <F,f>, where

       f_d = Q^(-d) binom(D-d,k)/binom(D,k)   (0<=d<=D-k),
       f_d = 0                              (otherwise).

The normalization is Q^(D-k) binom(D,k)>0. Consecutive ratios are (D-d-k)/(Q(D-d))<= (1-k/D)/Q. Thus f belongs to C_t for any t >= (1-k/D)/Q, including the case k=D. This is the reason to compare formal series in this cone, rather than first taking an absolute coefficient norm at one analytic saddle.

## 2. Relative cone estimates for the deficit polynomials

Use inversion ranks e_i in [0,i-1]. In the transition e_h to e_(h+1) the deficit cost relative to the maximal permutation is h-1 on a strict rise, and e_h otherwise. Let A_n(z)=z^M_n P_n(1/z). Define A(z) by all infinite admissible rank paths eventually zero, with the same deficit cost. The coefficients of A are finite: the last rise at h costs h-1 and every subsequent positive rank before returning to zero costs at least one, so the final positive position is at most total deficit plus 2. The path with no rise is identically zero. Let v_(n,d) be the deficit polynomial for terminal rank d and Z_n=sum_d z^d v_(n,d); Z_n counts exactly the stable paths zero after n, hence Z_n<=A coefficientwise. Also A_n=sum_d v_(n,d).

First, A_h <=_t h A for every h>=1. Map any finite path to the stable path obtained by setting its last rank to zero and extending zeros. Its deficit cannot increase: if its original last transition was a rise the old cost h-2 is at least the preceding rank, otherwise the cost is unchanged. The multiplicity of the map is at most h. Monotonicity of f gives the comparison. This yields a starting bound independent of any asymptotic.

Suppose A_h <=_t c_h A, starting c_1=1. The positive-ending, uncharged part R_n=sum_(d>=1) v_(n,d) is estimated by its last rise at h. For h=n-1 there are at most n-1 choices of positive last rank, costing n-2. For h<=n-2 write l=n-h>=2 for the length of the final positive nonincreasing run. Its first l-1 terms are charged, the last is uncharged. After subtracting 1 from each rank, the generating series for this unrestricted nonnegative nonincreasing run, with last uncharged, is

       product_(j=1..l-1)(1-z^j)^(-1) / (1-z^(l-1)).

Indeed in difference coordinates the final common rank and the penultimate difference both have coefficient l-1 in the charged sum. This is bounded coefficientwise by W(z)/(1-z) after the extra geometric factor is bounded by (1-z)^(-1) in the cone (the bound at t is enough). The shifts for the rise and positive run total (h-1)+(l-1)=n-2. Dropping rank and ascent restrictions only adds paths. Hence R_n <=_t r_n A with

       r_n = t^(n-2)[(n-1)c_(n-1)+ W(t)/(1-t) sum_(h=1..n-2)c_h].

Since Z_n <=_t A_n <=_t A+R_n, and |A_n-Z_n| <=_t 2R_n (absolute values coefficientwise), we may take c_n=min(n,1+r_n). All the estimates are valid simultaneously for any larger upper bounds c_h, without using division by a formal series.

The stable tail A-Z_n similarly has last rise h>=n or last rise h<n with a positive run of length at least n+1-h. Now all positive ranks are charged. For fixed h>=n drop restrictions to get z^(h-1)A_h W(z). For h<n the run of length l has cost at least l and generating series after subtracting one bounded by W(z); sum l>=n+1-h to get z^n A_h W(z)/(1-z). Thus

       A-Z_n <=_t tau_n A,
       tau_n = W(t)[sum_(h>=n)c_h t^(h-1)+ t^n/(1-t) sum_(h<n)c_h].

In particular, when tau_n<=1,

       (1-tau_n) A <=_t A_n <=_t (1+r_n) A,
       |A_n-A| <=_t (2r_n+tau_n) A.                          (1)

These estimates are formal; no assertion that A converges analytically is needed. The bound c_h=h in the two displayed expressions gives

       |A_n-A| <=_t 5 n^2 W(t)t^(n-2)/(1-t)^2 A   (n>=3).       (2)

For clarity r_n<= (3/2)n^2 W(t)t^(n-2)/(1-t); in the stable tail use sum_(h>=n)h t^(h-1)=n t^(n-1)/(1-t)+t^n/(1-t)^2 and sum_(h<n) h=n(n-1)/2. These bounds imply (2).

## 3. Exact small rational certificate for all-order-two shifted positivity

It suffices to show P_n P_(J+1)-P_(n+1)P_J >=_y0 for J>n. Arbitrary gaps telescope: for a<=b the general minor equals sum_(i=0..a-1) [P_(n+i)P_(n+a+b-i)-P_(n+i+1)P_(n+a+b-i-1)]. Each adjacent difference uses n'=n+i, J=n+a+b-i-1>n'. The prior Agent 7 theorem covers n'<=31 at q=1+y, therefore also at q=Q+y for Q>=1 by translating a polynomial with nonnegative coefficients.

For n>=32, D=M_n+M_(J+1), the reversed adjacent difference is A_n A_(J+1)-z^(J-n) A_(n+1) A_J. By (1), for any f in C_t,

       <F,f> >= [(1-tau_n)(1-tau_(J+1))
                       -t^(J-n)(1+r_(n+1))(1+r_J)] <A^2,f>.    (3)

Take t=343/500. Bound W by the exact rational number W_*= product_(j=1..30)(1-t^j)^(-1) / (1-t^31/(1-t)); valid by product_(j>=31)(1-t^j)>=1-sum_(j>=31)t^j. Use W_* in the c_h recursion through h=31. Write S=sum_(h=1..31)c_h, U=W_* /(1-t), C=3/2. For h>=33, induction c_j<=C for 32<=j<h gives the envelope

       R(h)=t^(h-2)[C(h-1)+U(S+C(h-33))].
       T(h)=U[C t^(h-1)+(S+C(h-32))t^h]   (h>=32).

The exact rational certificate checks r_32<1/2 and R(33)<1/2, plus that R and T decrease on their stated ranges. For an exponential times a positive increasing linear expression, its consecutive ratio is largest at the initial index, so one comparison suffices. Induction therefore gives c_h<=C for all h>=32, r_h<=R(h) for h>=33, tau_h<=T(h) for h>=32. The certificate checks T(32),T(34)<1 and

       (1-T(32))(1-T(34))-t(1+R(33))^2 > 1/100.

For orientation only, W_* about 18.95519, r_32 about .17956, R(33) about .12389, T(32) about .08548, T(34) about .04072; margin about .0107765. All inequalities are exact rational. Since A contains the constant 1 and every coefficient extractor f above has f_0=1, (3) is strictly positive. For Q>=500/343 every coefficient extractor belongs to C_t. This proves Theorem 1. For Q=1 the same comparison applies if k>=157D/500; in the general minor the telescoping diagonal degrees D_i are <=D, by convexity of M_n, so each nonzero coefficient at that index is covered (terms with k>D_i vanish). 

## 4. All-order finite-difference comparison (no saddle or truncation)

Let r_i,c_i be the index lists, a_i=r_i-r_1, b_i=c_i-c_1, and D as in the theorem. Reverse the determinant at D. The permutation degree loss is Delta_sigma=sum_i a_i b_i-sum_i a_i b_(sigma(i)), by the quadratic M formula. It is at least inv(sigma), since each adjacent inversion swap improves the sum by the product of two positive integer differences. Consequently sum_sigma t^Delta_sigma<= (1-t)^(-m) by the inversion enumerator.

Define V(z)=sum_sigma sign(sigma) z^Delta_sigma. Generalized Vandermonde factorization of det(q^(a_i b_j)) into Vandermonde times a Schur polynomial gives

       V(z)=S(z) product_(i<j)(1-z^(a_j-a_i)),

where S has nonnegative coefficients and constant 1. To see the reversal explicitly, subtract the leading exponent of each Vandermonde factor q^(a_j)-q^(a_i) and reverse the remaining Schur polynomial at its largest degree under the positive increasing exponents a_i. Its leading coefficient is 1 because the unique maximizing determinant assignment is the diagonal and the Vandermonde leading coefficient is 1. 

Put f_d=binom(D-d,k)/binom(D,k), zero outside the feasible interval (also define binom(N,k)=0 when N<k or N<0). For k>=1, the finite-difference identity

       (1-T_h) f_d = sum_(j=1..h) binom(D-d-j,k-1)/binom(D,k),
       (T_h f)_d=f_(d+h),

is exact by telescoping Pascal. Applying B such differences with all h>=1 reduces the lower binomial index to k-B; all summands are nonnegative if k>=B. Retaining j=1 each time yields

       product_l (1-T_(h_l)) f_d
           >= binom(D-d-B,k-B)/binom(D,k)
           >= [(k)_B/(D)_B] f_d.

The final inequality follows from the falling-factorial ratio at D-d when f_d>0; when f_d=0 it follows from nonnegativity. Thus convolution with S and A^m, keeping the S constant 1, gives

       <V A^m,f> >= [(k)_B/(D)_B] <A^m,f>.                    (4)

No tail of A needs discarding: f has finite support and the binomial differences respect the boundary of that support.

Under t<= (N/(N+1))^2 the function n^2 t^(n-2) decreases for n>=N. By (2) all entries have relative absolute cone error <=eta A and A_n<=_t(1+eta)A. Telescope their products, using preservation under positive convolution, to get

       |product_i A_(r_i+c_(sigma(i)))-A^m|
                            <=_t ((1+eta)^m-1) A^m.

Summing errors shifted by Delta_sigma and using the inversion bound gives the relative error <=((1+eta)^m-1)(1-t)^(-m) times <A^m,f>. Combine with (4) to obtain (T). This also explains why one need not estimate the extracting functional from below by a tilted analytic mass: both positive model and error are compared to exactly the same extraction.

Finally log W(e^-s) = sum_(l>=1) 1/[l(e^(sl)-1)] <= zeta(2)/s. If k>=2B then (k)_B/(D)_B >= (eps/2)^B. When m eta<=1, (1+eta)^m-1<=2m eta. The explicit inequality in Theorem 2 ensures m eta<1 and 2m eta eps^(-m)<(eps/2)^B by direct substitution. This proves it and the growing-order corollary. The strict leading coefficient for k=D follows from the unique diagonal top-degree term.

## 5. A genuine failure of pointwise insertion variance compensation

Use the notation of [Agent 7's maximum-insertion identity](insertion-logconvex-agent7.md). For a rank profile d=(d_1,...,d_n), include gap zero, E(d)=1+sum_i q^d_i, F(d)=sum_i q^d_i(q^i-q^d_i). Then P_(n+1)=sum_w W(w) E(w) and P_(n+2)=sum_w W(w)[E(w)^2+F(w)+E(w)] where W(w)=q^occ(w). The adjacent determinant equals the sum over ordered pairs with factor W(w)W(v)/2 of

       (E(w)-E(v))^2+F(w)+F(v)+E(w)+E(v).

Numerically nonnegative for q>=1, but not coefficientwise on each realizable pair. At n=25 take

       a=(0 repeated 8 times, 8 repeated 17 times)
       b=(0 repeated 8 times, 8,0,0,0,0,13,0,0,0,0,0,0,0,21,0,0,24).

Each is a genuine gap profile: take the ascending rank h_i=d_i; every positive h_i at a nonterminal gap is >=h_(i+1), so the descent condition holds, and h_i<=i-1. Zero entries always have zero gap contribution. The coefficient y^4 of the displayed bracket at q=1+y is exactly -34240, including both E terms. The exact diagnostic computes it via binomial expansion. This excludes the strongest simple pointwise compensation, not the weighted aggregate; multiplication by W(w)W(v) can also alter individual signs. 

## Reproduction and limitations

Run `python3 check-class1-relative-cone-agent51.py`: exact rational Euler-product envelope and decreasing bounds, exact -34240 obstruction, 9,219 finite-difference comparisons, 5,912 rank-path final-map checks. The analytic tail and cone criterion do not depend on these random diagnostics; only the small rational envelope certificate and previously proved finite head are needed for the particular universal shift 500/343. No new original-problem count. The critical/subcritical original-shift band, all-order coefficientwise positivity at shift 1, and optimal universal shift for TP2 remain open. No priority claim beyond internal comparison to the cited Agent 7 results.
