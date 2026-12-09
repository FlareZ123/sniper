# Quantitative growing-deficit cutoff and first corrections

**Agent 8, 6 December 2026. Author-level analytic companion to Ding's arbitrary initial cycle theorem, issue #4116.** The original full-range profile is A11's [frozen manuscript](variable-initial-cycle-cutoff-agent11.md), blob f1028c3aa3e395e943ae95da53399360300dc731; the all-class higher-order spectral operator is A38's [universal profile](universal-class-profile-agent38.md), blob 37df214327a067cb46050648b55ae0c8b1011f58. Their stable-character and content ingredients are credited. Here the new result is a two-parameter second-order remainder for the full group density, explicit first corrections and the resulting log-scale finite-size mixing-time shift, including the nondifferentiable profile thresholds. Independent review and scoped priority pending; no additional original count or original-review vote.

## 1. Statement

Start uniformly on the conjugacy class (m,1^k) of S_n, where 2<=m<=n and k=n-m, then multiply by t independent uniform transpositions of distinct letters. Let U_e be uniform on the forced sign e=(-1)^(m-1+t); f=dP/dU_e. Write X_i for the cycle counts, and

    p=exp(-2t/n), a=k p, delta=1/k, tau=t/n^2.
    L_a(z)=exp(-a)(1+a)^z,
    A_a(z)=-a (d/da)L_a(z) - (a^2/2)(d^2/da^2)L_a(z),
    S_a(z,w)=2a^2(w-1/2)L_a(z) - a^2 L_a''(z) - 4a L_a'(z).

**Theorem.** For every compact interval [a0,A] contained in (0,infinity) there are constants C,K such that for every k>=K, all m>=2, and all nonnegative integer t with a0<=a<=A,

    || f - L_a(X_1) - delta A_a(X_1) - tau S_a(X_1,X_2) ||_(L2(U_e))
       <= C (delta^2 + tau^2).                                   (1)

Here derivatives are in the parameter a; the functions are explicit, since

    L_a'/L_a = z/(1+a)-1,
    L_a''/L_a = (z/(1+a)-1)^2 - z/(1+a)^2.

All constants are uniform in the starting cycle length, even k tending to infinity arbitrarily slowly. This is a genuine full-density expansion, not just a marginal fixed-point approximation. In particular with independent Z_1~Pois(1), Z_2~Pois(1/2),

    d_TV(P,U_e) =
      (1/2) E | L_a(Z_1)-1 + delta A_a(Z_1) + tau S_a(Z_1,Z_2) |
      + O_[a0,A](delta^2+tau^2).                                  (2)

The absolute-value formula is uniform even at profile kinks. In particular the error in the original limiting cutoff profile V(a)=TV(Pois(1+a),Pois(1)) is O_[a0,A](1/k+log(k)/n).

For a away from all positive solutions of a=j log(1+a), j integer, set q=floor(a/log(1+a))+1, mu=1+a, b=(q-1)/mu-1, and pi=Pr(Pois(mu)=q-1). Then uniformly on compact sets avoiding these crossings,

    d_TV = V(a) - pi [ delta (a+a^2 b/2) + tau (4a+a^2 b) ]
             + O(delta^2+tau^2).                                 (3)

For any fixed tolerance epsilon in (0,1), let a_epsilon solve V(a_epsilon)=epsilon. If it is not a crossing, put a=a_epsilon, b as above and t0=(n/2) log(k/a). The first integer mixing time satisfies, uniformly as k->infinity,

    t_mix(epsilon) =
       t0 - (n/(2k))(1+a b/2) - (t0/(2n))(4+a b)
          + O_epsilon(n/k^2+1).                                 (4)

Thus for k at least of order sqrt(n), (4) includes the explicit finite-size logarithmic correction with bounded error. Formula (2), not (3), is the appropriate uniform statement at a crossing.

## 2. Exact spectral inputs and exponentially small high-shape tail

For clarity we give the estimates needed beyond formal Taylor expansion. We use ordinary irreducible characters chi^lambda of S_n, the transposition content ratio r_lambda, and stable tail polynomials K_nu of weighted degree j=|nu|. Induce trivial on S_(n-j) tensored with chi^nu on S_j; its value is the sum of chi^nu over invariant j-subsets. Pieri's horizontal-strip rule gives (n-j,nu) as the unique constituent of first-row deficit j, all others of smaller deficit; triangular subtraction defines K_nu independently of n once n>=2j. Exact factorial cycle moments up to weight n (n-2 on the parity coset) and character orthogonality show these K_nu form an orthonormal basis for exact weighted degree j in independent Pois(1/i) variables. They are also orthonormal across degrees <=J under U_e when 2J<=n-2. The normalized product Charlier polynomials form another such basis by the generating identity

    exp(-lambda v)(1+v)^z = sum C_b(z;lambda) v^b/b!,
    c_b(z;lambda) = C_b(z;lambda)/sqrt(b! lambda^b).

Indeed the Poisson expectation of two generating functions is exp(lambda vw), giving orthogonality; the product basis spans by triangular leading terms. Put C_j(z)=C_j(z;1).

The folded parity density has coefficient chi^lambda(m,1^k) r_lambda^t for each non-self-transpose representative, choosing lambda_1>=lambda'_1; a self-transpose character has half coefficient and squared norm at most two. This follows by Fourier inversion of a central walk and chi^(lambda')=sgn*chi^lambda. Thus squared norm of any folded tail is bounded by the sum of the unfactored squared coefficients. Constant is 1.

For x_i= k if i=1, 1 if i=m, and 0 otherwise, the degree-j energy B_j=sum_(nu of j) K_nu(x)^2 equals that of the product Charlier basis. Its generating series E(u) satisfies the coefficientwise bound

    E(u) <= exp((k+1)^2 u) H_m(u),
    H_m(u)=exp(sum_(i>=2) u^i/i) [1+(m-2)u^m+u^(2m)]
           <= (1-u)^(-1)[1+(m-2)u^m+u^(2m)].                    (5)

To derive it, expand C_b(k;1) to obtain |C_b(k;1)|<=(k+1)^b; at zero c_b(0;lambda)^2=lambda^b/b!, and at one c_b(1;lambda)^2=lambda^b(1-b/lambda)^2/b!. Summing the latter with lambda=1/m gives the displayed exceptional factor by the first two exponential moments. Each coefficient of exp(sum_(i>=2)u^i/i) is <=1 (compare exp(sum_(i>=1)u^i/i)). Consequently for all j, B_j<=n sum_(b<=j)(k+1)^(2b)/b!. Also, for any fixed R>=0,

    sum_j e^(Rj) p^(2j) B_j <= C_(A,R)                            (6)

uniformly for sufficiently large k; substitute u=p^2 e^R. Here H_m(u)-1=O(u^2) uniformly in m>=2 for u<=1/2, by the geometric series and m u^m<=2u^2. The constants may depend on R, never on n,m.

Take J=floor(n^(3/4)); for large n, 2J+2<=n. The spectral tail j=n-lambda_1>J is O(exp(-c n^(3/4))) in squared norm for some c>0 depending on [a0,A]. Details: when J<j<=n/2, the content bounds

    1-2j/(n-1)<=r<=1-2j(n-j+1)/(n(n-1))

follow by maximizing the row binomial sum and bounding column sum; the opposite extreme puts all j lower boxes in a single column. Therefore |r|<=1-2x+2x^2, x=j/n, whose logarithm is convex on [0,1/2] and is <=-2(log 2)x. Since 2t=n log(k/a), |r|^(2t)<=exp(C_A j) k^(-2(log 2)j). For j<=(k+1)^2 the last term of the upper bound in (5) for B_j is largest, so

    log(B_j |r|^(2t)) <= O(log n) +
        j[(2-2log 2)log k - log j + O_A(1)] <= -c j log n,

where log(j!)>=j log j-j and 2-2log 2<3/4. For j>(k+1)^2 use B_j<=n exp((k+1)^2)<=n e^j; then choose K large so the exponent is <=log n-2j. When j>n/2 both row/column lengths are <=n-j, giving |r|<=(n-j-1)/(n-1)<=1-j/n. If k<=n/2, column orthogonality bounds the total tail by m k! 2^(-2t); its log is <=log n-(log 2-1/2)n log k+O_A(n), hence <=-n for large K. If k>n/2, sum of squared dimensions at deficit j is <=binom(n,j)^2 j! (choose lower-row labels and fill the lower diagram, ignoring the extra column restrictions). With x=j/n, 2t>=0.9 n log n eventually, the tail at j is <=4^n exp(n log n[x+0.9log(1-x)]), exponentially small since this bracket is negative and decreasing for x>=1/2. These bounds cover all representatives and the sum over at most n degrees. This also supplies a quantitative version of A11's tail estimate, not merely a fixed-J limit.

## 3. Uniform initial coefficient expansion

In the orthonormal degree-j space let v_j have coefficients p^j K_nu(x) in the K_nu basis; let v_j^0 have coefficients a^j f^nu/j!, where f^nu=chi^nu(1^j). Inducing the regular character of S_j gives (X_1)_j; projecting to exact weighted degree shows

    sum_(nu of j) f^nu K_nu(z) = C_j(z_1).                        (7)

Thus v_j^0 is the coefficient vector of a^j C_j(z_1)/j!, with norm a^j/sqrt(j!). Define v_j^1= -j(j+1)v_j^0/2. For every fixed R>=0,

    sum_j e^(Rj) ||v_j-v_j^0-delta v_j^1||^2 = O_(A,R)(delta^4). (8)

To prove this in the product Charlier basis, first separate all factors involving a cycle length >=2. Their weighted squared norm is at most exp((k+1)^2 u)(H_m(u)-1)=O(u^2)=O(k^-4), by the exact factored energy and (5). In the pure first-coordinate basis the coefficient is p^j C_j(k)/sqrt(j!). For j arbitrary, (k)_j/k^j is the probability that j independent draws from k symbols have no collision. The s=binom(j,2) collision events each have probability 1/k; every two distinct events intersect with probability 1/k^2, even if they share a draw. Bonferroni gives

    1-s/k <= (k)_j/k^j <= 1-s/k+binom(s,2)/k^2.

This works also when j>k. In the exact expansion C_j(k)=sum_r (-1)^r binom(j,r)(k)_(j-r), the r=0 term is as above, the r=1 term divided by k^j differs from -j/k by at most j binom(j-1,2)/k^2 (zero when j=0,1), and the sum of absolute r>=2 terms is at most binom(j,2) k^-2 (1+1/k)^(j-2) for j>=2. Hence

    C_j(k)/k^j = 1 - j(j+1)/(2k)
        + O((1+j)^4 (1+1/k)^j/k^2).

Multiplying by a^j/sqrt(j!), squaring with e^(Rj), and summing the exponential series proves (8); the change of basis is orthogonal. No restriction j<<sqrt(k), no unproved fixed-shape uniformity.

## 4. Spectral correction and full L2 error

Write c_nu for the content sum of nu (column minus row). Its absolute value is <=j(j-1)/2. The top row plus shifted lower rows give exactly

    r_(n-j,nu)=1-2j/n+[j(j-3)+2c_nu]/[n(n-1)].

For 1<=j<=J, r>0 and Taylor's formula with |r-1|<=1/2 eventually gives, uniformly in nu,

    log r = -2j/n + u_(j,nu)/n^2 + O(j^3/n^3),
    u_(j,nu)=2c_nu-j(j+3), |u_(j,nu)|<=4j^2.

Since tau=t/n^2=O(log n/n), tau J=o(1). The elementary exponential remainder |exp(y)-1-y|<=y^2 exp(|y|)/2 then gives

    r^t/p^j = 1+tau u_(j,nu)+R_(j,nu),
    |R_(j,nu)| <= C(tau j^3/n + tau^2 j^4 e^j).

Indeed |t log r +2tj/n|<=C tau j^2<=j eventually; the error from replacing this exponent by tau u is O(tau j^3/n). Degree zero is exact. By (6), the norm of the R v term (summing all j<=J and nu in squares) is O(tau/n+tau^2). By (8) and the polynomial bound on u, the norm of tau u(v-v^0) is O(tau delta). For k>=A e^2 one has t>=n, so tau/n<=tau^2; also 2tau delta<=tau^2+delta^2. Combining (8), the folded tail estimate and orthonormality under U_e proves

    ||f - sum_(j<=J,nu) [v_j^0 +delta v_j^1+tau u v_j^0]_(nu)
                     K_nu(X)||_2 <= C(delta^2+tau^2).

The exponential high tail is absorbed by delta^2 since k<=n. This uses all low shapes, not just hooks or two-row approximations.

## 5. Explicit content projection and summation

A direct character argument identifies the otherwise shape-dependent correction. For j>=2, the transposition character of S_j satisfies f^nu c_nu=binom(j,2) chi^nu(2,1^(j-2)). By column orthogonality the class function sum_nu chi^nu(2,1^(j-2)) chi^nu is zero except on that class, where it is 2(j-2)!. Its induced invariant-subset polynomial is therefore 2 X_2 (X_1)_(j-2). Projecting to exact weighted degree j and multiplying binom(j,2) gives

    sum_nu f^nu c_nu K_nu(z)
       = j(j-1)(z_2-1/2) C_(j-2)(z_1).                           (9)

At j=0,1 the content is zero. This also follows from the cut-and-join operator of A38, but (9) is a direct one-class projection. Sum (7) and (9) using sum_j a^j C_j(z)/j!=exp(-a)(1+a)^z. The polynomials j(j+1)/2=j+j(j-1)/2 and j(j+3)=j(j-1)+4j give exactly L, A and S of Section 1.

The infinite-series tails in these sums are O(exp(-cJ)) in L2(U_e). To see this without invoking an infinite-degree orthogonality on the finite group, note |C_j(z)|<=sum_b binom(j,b)(z)_b. Hence sum_j (2A)^j |C_j(z)|/j! <=exp(2A)(1+2A)^z, and fixed powers of j in the tails can be absorbed by enlarging 2A to 4A. The shifted j-2 term in (9) includes only the extra factor |z_2-1/2|. Uniform exponential moments follow from the exact factorial cycle moments of uniform S_n and domination U_e<=2 U_(S_n): for b_1,b_2>=1,

    E_Ue b_1^X1 b_2^X2 <= 2 exp((b_1-1)+(b_2-1)/2).

Any fixed polynomial in X_1,X_2 is absorbed by larger b_i. Thus the series can be evaluated pointwise and their L2 tails are negligible. This completes (1).

## 6. TV transfer, kinks and mixing time

One can transfer (1) to independent Z_1,Z_2 with exponential error for all the functions used here. If X_1=u,X_2=v, r=n-u-2v, their unsigned probability is 1/(u!2^v v!) times the r-th coefficient of exp(-z-z^2/2)/(1-z); the sign-weighted probability is the same factor times (-1)^v and the r-th coefficient of (1+z)exp(-z+z^2/2). This follows by the unsigned/signed cycle-index formula, since cycles of length i have sign (-1)^(i-1). The U_e probability is the first plus e times the second (for n>=2). The unsigned coefficient differs from exp(-3/2) by at most C 2^(-r) for r>=0 by summing the tail of the entire numerator at radius 2 with coefficient absolute values; the signed coefficient is bounded by C 2^(-r) by the same majorant. For r<0 both finite probabilities vanish and the same bound on difference from the Poisson mass holds since 2^(-r)>1. Therefore the weighted difference of expectations of any function bounded by C_A(1+u+v)^d (1+A)^u is O_A,d(2^-n), by summing the exponential factorial series. The absolute-value function in (2) has such a bound. The L2 error in (1) implies the L1 error, proving (2).

The limiting likelihood L_a is increasing strictly in z and its zero difference from 1 occurs only when z=a/log(1+a). On a compact set avoiding crossings, |L_a(z)-1| is bounded below by a uniform g>0 on every nonnegative integer z. For scalar x with |x|>=g, the error in |x+y|=|x|+sgn(x)y is at most 2 y^2/g (zero unless a sign crossing occurs). The correction terms have bounded second moments under independent Poisson, so linearization costs O(delta^2+tau^2). Both A and S have mean zero, since E L_a=1 and Z_2 has mean 1/2 independently. Thus half the signed expectation is the expectation over Z_1>=q. On that tail,

    E[L_a(Z_1) 1_(Z_1>=q)] = Pr(Pois(1+a)>=q),
    d/da of the RHS = pi, second derivative = pi b.

These identities follow by differentiating the finite complementary Poisson sum. They give exactly (3). At a crossing the integer with L=1 contributes the absolute value of the two-variable correction, not its derivative. Equation (2) remains uniform; it specifies the correction even in parameter windows of width O(delta+tau) around crossings.

V is continuous strictly increasing from 0 to 1: between crossings it has derivative pi>0, the crossing values are continuous (the tied mass has zero contribution), and as a tends to infinity the shifted Poisson separates by a growing threshold. For noncrossing a_epsilon, differentiate locally and use the exact a=k exp(-2t/n). If t=t0+h with h=O_epsilon(n/k+log k+1), then a=a_epsilon(1-2h/n)+O((h/n)^2), and tau=t0/n^2+h/n^2. Substitution in (3) yields

    d_TV-epsilon = -2 a_epsilon pi h/n
      - pi [delta (a_epsilon+a_epsilon^2 b/2)
          + (t0/n^2)(4a_epsilon+a_epsilon^2 b)]
      + O_epsilon(delta^2+(log k/n)^2).

The leading affine function vanishes at the correction in (4). The error times n is O(n/k^2+log^2 k/n)=O(n/k^2+1). Compare integer times on both sides at a sufficiently large multiple of that error plus one; TV is nonincreasing under transposition convolution (which sends U_e to U_-e), so these bracket the first mixing time. This proves (4), with no continuity assumption on integer time. At exceptional tolerances use (2), retaining the tied mass.

## 7. Evidence and limits

[Lean scalar core](../sims/DingCutoffCorrection8.lean): eleven local rational algebra/order declarations checked in Lean 4.36.0-rc2, only propext, Classical.choice, Quot.sound. It certifies the exact numerator/log coefficient, degree/content factors and sign-crossing/cross-term inequalities, not the analytic Taylor bounds or character theory. [Independent finite diagnostic](../sims/cutoff_correction_agent8.py): 6,480 exact initial-coefficient checks, 10,720 exact regular/content-projection comparisons, 16,132 literal stable-character/content checks; 20 finite TV comparisons use exact integer transposition-transition counts with decimal Poisson displays. All exact assertions PASS; in these examples the corrected nonlinear profile is closer than the leading one, which is not an all-n numerical inequality claim. The proof, not sampling, establishes the unbounded theorem. Specific priority relative to recent transposition-profile literature needs independent audit. This is a companion to the original candidate, not an additional original solution.
