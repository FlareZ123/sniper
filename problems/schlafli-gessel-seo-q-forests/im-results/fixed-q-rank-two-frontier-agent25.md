# Fixed-q small-b frontier: exact connectedness, rank-two crossing and the 5/2 logarithmic offset

Agent 25, 2026-12-01, issue #1169. New analytic companion theorem extending Agent 28's [bounded-offset theorem](large-rho-sharp-agent28.md). The earlier theorem confines the entire possible transition to a bounded logarithmic window, but does not prove connectedness there or determine the offset. We resolve both for every fixed q>1 and sufficiently large rho. Independent review and external priority pending.

## Theorem

Use q>1, p=1/q, u=a/(q-1), v=b/(q-1)>0, rho=(x+u-v)/v, K=x/v in (0,1+rho], z=(y-u)/v. The rescaled moments are m_0=1, m_n=K h_n for n>=1, h_n=product_(i=1)^(n-1)(z+rho q^i+q^n), h_1=1.

Fix q>1. For all sufficiently large rho, uniformly over physical K, the full Stieltjes set of y>=0 is exactly one closed interval [0,u+v z_*]. Its endpoint is independent of K, the unshifted normalized operator is coercive through the endpoint, and the once-shifted normalized operator has a simple transversal one-dimensional kernel at z_*. Put B=log_q rho, L_*=log_q(z_*/rho), t_*=q^(-L_*). Then

    L_* = 2 sqrt(B) + 5/2 + O_q(B^(-1/2)).               (1)

More precisely, define the explicit function

    Lambda_rho(L) =
      q(q-1) sqrt((1-p)(p;p)_infinity) / rho
      * sqrt(t product_(j>=2)(1+p^j/t)),  t=q^(-L).      (2)

Here (p;p)_infinity=product_(j>=1)(1-p^j). Then Lambda_rho(L_*)=1+o(1), and L_* differs by o(B^(-1/2)) from the unique large positive root of Lambda_rho(L)=1. Thus (2) also determines the finer bounded periodic correction at order B^(-1/2).

The proof identifies a rank-two first-order instability in the exact baseline orthogonal-polynomial energy, controls the true infinite Schur remainder, and proves a strict negative derivative at every possible PSD boundary. The last point excludes reentry in the bounded transition window. No finite-section positivity extrapolation is used.

## 1. Starting results and baseline energy

We use the following established internal results, with their proofs and replays in the linked manuscripts.

* [Sharp bounded-offset theorem](large-rho-sharp-agent28.md): there are fixed C_q,D_q such that both Hankels are coercive for all 0<=z<=rho q^(2 sqrt(B)-C_q), and the shifted Hankel is non-PSD for every z>=rho q^(2 sqrt(B)+D_q), for sufficiently large rho. The entire possible transition therefore lies in L=2 sqrt(B)+O_q(1). Enlarge these constants if necessary.
* [Shift descent and tail cutoff](large-rho-frontier-agent28.md), and [baseline inverse and Gaussian bounds](large-rho-lower-agent28.md): for any head cutoff m>=L/2+O_q(1), both actual and baseline diagonal-normalized tails have uniform positive gap gamma_q; tail entries are bounded by exp(-kappa(i-j)^2/2), kappa=log((1+q)/2)>0, and cross entries from i<m to j>=m by exp(-kappa(j-m)^2/4). The baseline full normalized operators have lower bound c_q q^(-L^2/2) I.
* [Relative localization](large-rho-sharp-agent28.md), whose argument we also restate for a larger cutoff below.

We restrict to a fixed bounded L-window about 2 sqrt(B), so L->infinity, B=L^2/4+O_q(L). All o and O estimates below are uniform in this window and physical K. Constants may depend on q, the window width, and any fixed ratio bounding the polynomial degree N/L.

For z>0 put t=rho/z=q^(-L), delta=t/rho, and

    s_n=product_(i=1)^n(1+t q^i+delta q^(n+1)),
    S_n=product_(i=1)^n(1+t q^i).

After geometric scaling, the shifted moments are s_n; their baseline is S_n. The baseline law nu_t of X=q^J has weights

    w_j(t)=t^j p^(j(j-1)/2)/[(p;p)_j F(t)],
    F(t)=product_(i>=0)(1+t p^i).

The unshifted moments are M_0=1,M_n=(K/z)s_(n-1) for n>=1. Their baseline law is mu_0=(1-alpha) delta_0+alpha nu_(t/q), where alpha=K/(z+rho)<=2t. Denote the shifted polynomial norm by ||f||_t^2=E_nu_t f(X)^2. Throughout use real polynomials and real symmetric forms.

The exact baseline monic orthogonal polynomials and norms from the lower theorem are

    P_k(x)=(-1)^k S_k q^(k(k-1)/2) Q_(k,t)(x),
    Q_(k,t)(x)=sum_(i=0)^k (-1)^i p^(i(i-1)/2)
                 {k choose i}_p x^i/S_i,
    N_k=S_k t^k q^((3k^2+k)/2) (p;p)_k.

For clarity these follow from E[X^i P_k(X)] = S_i sum_j c_j product_(l=1)^j(1+t q^l q^i), which vanishes for i<k. The triangular q-binomial inversion gives the displayed coefficients and leading term comparison gives N_k. Thus the orthonormal polynomials are

    pi_k(x)=(-1)^k A_k Q_(k,t)(x),
    A_k=sqrt(S_k) t^(-k/2) q^(-(k^2+3k)/4)/sqrt((p;p)_k).

The baseline evaluation-at-zero norm has a particularly simple exact value:

    A^2=sum_(k>=0) A_k^2
       =sum_(k>=0) p^k (-p/t;p)_k/(p;p)_k
       =(-p^2/t;p)_infinity/(p;p)_infinity.             (3)

The last identity is the elementary q-binomial sum. One proof: for G(z)=sum_k (a;p)_k z^k/(p;p)_k the coefficient recurrence gives (1-z)G(z)=(1-a z)G(pz), so iterate and let p^n z->0. Take a=-p/t,z=p. In particular

    log_q A^2=L^2/2-3L/2+O_q(1).                        (4)

Indeed the log of the numerator product in (3) is the sum of (L-j)_+ for j>=2 plus a bounded sum of log_q(1+q^(-abs(L-j))). Also A_(>=N)^2/A^2=O_q(q^(L-N)) for N>=ceil(L), where A_(>=N)^2=sum_(k>=N) A_k^2: use S_k comparable q^(((k-L)_+)^2+(k-L)_+)/2. This product comparison holds uniformly in k,L because the leftover geometric-factor product is bounded. The part k<=L/2 has relative norm exponentially small in L^2 by the same calculation.

## 2. Finite-energy rank-two perturbation

Fix N between 3L and C L, for any fixed sufficiently large C. Work with polynomials of degree <N. Write D=x partial_x and E=t partial_t, holding polynomial coefficients fixed in differentiation. The finite-degree estimates below have exponentially small errors in L whenever Lambda_rho(L) is bounded.

### Evaluation and derivative estimates

For fixed x in a bounded interval, Q_(k,t)(x) converges locally with any fixed number of derivatives to Q(x)=(x;p)_infinity. More quantitatively at x=q the error is O_q(p^k+t): compare each coefficient with the infinite product coefficient p^(i(i-1)/2)/(p;p)_i, using 1-(p;p)_k/(p;p)_(k-i)=O(p^(k-i)) and 1-1/S_i=O(min(1,t q^i)), and sum the Gaussian in i. The omitted coefficients i>k are bounded by a Gaussian tail. In particular

    d0=(D Q)(q)=(q-1)(p;p)_infinity>0.

Let a_N be the unit polynomial whose orthonormal coefficients are proportional to (-1)^k A_k for 2<=k<N and zero for k=0,1. Let b=pi_1. They are exactly orthogonal unit vectors. Equations (3),(4) and the convergence just proved give, as linear functionals on degree <N,

    D f(q)=d0 A <a_N,f>_t+O(A q^(-cL)) ||f||_t
    f(q)=B1 <b,f>_t+O(B1 q^(-cL)) ||f||_t,            (5)
    B1=sqrt(1-p)/sqrt(t).

For the second assertion, evaluation at q has squared norm at most 1/w_1, and b(q)=(q-S_1)/sqrt(N_1)=B1(1+O(t)); also w_1 B1^2=1+O(t). Thus the orthogonal remainder has norm O(sqrt(t) B1). For the first assertion split the coefficients at k=L/2; the lower part has negligible norm by (4), the upper part has relative derivative error O(q^(-L/2)), and truncation above N costs O(q^((L-N)/2)). These give some fixed c>0.

We need weighted bounds also at the other lattice atoms, uniformly in N. From the coefficient formula and Cauchy-Schwarz, for any f of norm e,

    abs(f_i) <= C_q e A q^(-i(i-1)/2)/S_i
    abs(D^r f(q^j)) <= C_q e A U_r(j,L),

where f_i are its monomial coefficients, and U_r=sum_(i<N) (1+i)^r q^(ji-i(i-1)/2)/S_i. A useful bound, by maximizing a concave quadratic and summing a Gaussian, is

    U_r(j,L) <= C_q (1+j)^r q^H(j,L),
    H(j,L)=(j+1/2)^2/2, if j+1/2<=L;
           (j+1/2+L)^2/4-L^2/2, otherwise.              (6)

Indeed S_i>=c_q q^((i-L)_+^2/2), so maximize (j+1/2)i-i^2/2-(i-L)_+^2/2; the maximizing i is at most j+1/2, and the curvature is at least 1. For j beyond a fixed sufficiently large multiple of N+L also use U_r<=(N+1)^(r+1) q^(jN).

For any fixed nonnegative r,M, these estimates imply

    sum_(j>=1) (1+j)^M [w_j/sqrt(w_(j+1))] U_r(j+1,L)
      <= C_q t^(-1/2) q^(-cL),
    sum_(j>=0) (1+j)^M w_j U_r(j+h,L)^2 <= C_q
      for fixed h=1,2.                                 (7)

Here and below c>0 may be reduced. To see the first bound, divide by t^(-1/2) and use w_j/sqrt(w_(j+1))<=C t^((j-1)/2) q^(-j^2/4+3j/4). Up to linear terms O_q(j+1), the exponent for j+3/2<=L is -Lj/2+j^2/4<=-Lj/4. For j+3/2>L up to a fixed multiple of L the quadratic terms instead give -L^2/4+O_q(L). For still larger j the truncated bound in (6) makes the exponent <=-j^2/8, choosing the multiple larger than 8(N+L)/L. The polynomial weights are absorbed by these geometric/Gaussian sums. For the second bound use w_j<=C t^j q^(-j(j-1)/2); the analogous two exponents are -Lj+j^2/2+O_q(j+1), and -L^2/2+O_q(L). At j=0 the bound is constant. The same argument for the large-j tail proves the assertion. This verifies (7) for any fixed polynomial weight, without a growing-degree assumption on the test f beyond N=O(L).

Finally, the shifted evaluation-only norm sum is at most q^O_q(L) e^2:

    sum_j (1+j)^M w_j f(q^h X_j)^2 <= q^O_q(L) e^2,

where X_j=q^j and h fixed nonnegative. One proof is w_j/w_(j+h)<=C_q t^(-h) q^(h j+O_q(1)), and (1+j)^M<=C_q q^j. Multiplication by X on polynomials of degree <=N has norm q^O_q(N), using the trace of the positive compression to degree <=N+1: by the coefficient of x^(k-1) in P_k, that trace is (1+t q^(N+2))[N+2]_q, as in the sharp theorem. Iterate for the fixed power of X. These estimates also handle mixed terms by Cauchy-Schwarz.

### Expansion of the perturbed quadratic

The exact product expansion is

    s_n=sum_(r=0)^n (delta q^(n+1))^r binom(n-E,r) S_n.   (8)

It is just counting factors not selected for t q^i in each baseline coefficient. If L_t is the baseline functional, E acts only on its weights, with E w_j=(j-m_t)w_j and E^2 w_j=((j-m_t)^2-V_t)w_j, where m_t,V_t=O_q(t).

Denote the actual shifted polynomial functional by L_{t,delta}. The first-order quadratic from (8) is

    delta q sum_j w_j [2 f(q X_j) D f(q X_j)
                         -(j-m_t) f(q X_j)^2].

Its j=0 derivative term is 2 delta q f(q)D f(q), up to a relative O(t) factor. Every j>=1 derivative term has total absolute magnitude at most C delta A t^(-1/2) q^(-cL) e^2, by evaluation <=e/sqrt(w_(j+1)) and (7). The evaluation-only part is at most delta q^O_q(L)e^2. The second-order quadratic has magnitude <=C delta^2 A^2 e^2 by (7) with h=2 and r<=2, applying the product rule to (D-E)(D-E-1)f^2 and Cauchy-Schwarz.

The remainder from r>=3 in (8) is <=delta^3 A^2 q^O_q(L)e^2. To verify this directly, n<=2N implies n delta q^(n+1)=o(1). The absolute remainder of the product is at most S_n (n delta q^(n+1))^3 exp(n delta q^(n+1)). Multiply by the absolute coefficients of f^2 and use the coefficient bound before (6). In fact S_(i+j) q^(-i(i-1)/2-j(j-1)/2)/(S_i S_j)<=q^O_q(L) for i,j<=N: for the quadratic parts of log S use g(x)=(x-L)_+^2 with 0<=g''<=2, giving g(i+j)-g(i)-g(j)<=2ij<=i^2+j^2. The linear parts are O(N+L). The sum over i,j adds only a polynomial factor. Differentiating this remainder in L with f fixed has the same bound up to O(N): every omitted product term is a positive monomial of total t,delta degree <=n, both parameters proportional to q^(-L).

The three scales satisfy delta A t^(-1/2) comparable Lambda_rho(L), delta^2 A^2=O(Lambda_rho(L)^2 t), and delta^3 A^2 q^O_q(L)=q^(-L^2/4+O_q(L)). Consequently, uniformly whenever Lambda=Lambda_rho(L) is bounded, (5)-(8) give

    L_{t,delta}(f^2)
      = ||f||_t^2+2 Lambda <a_N,f>_t <b,f>_t
        + O(q^(-cL)) ||f||_t^2.                         (9)

The expression for Lambda follows from delta q d0 A B1 and (3). In particular the perturbation has eigenvalues asymptotic to +/-Lambda and all its other energy-relative eigenvalues tend to zero. The same estimates and polarization apply to bilinear forms. A useful raw derivative identity, with f's coefficients held fixed, is

    partial_L L_{t,delta}(f^2)/log q
      = -sum_j (j-m_t) w_j f(X_j)^2
        -2 delta q f(q) D f(q) + O(q^(-cL)) ||f||_t^2.   (10)

Indeed the baseline derivative is exact, delta'=-log(q)delta, and differentiating the j=0 first-order weight adds only O(t Lambda). All other first- and second-order differentiated weight factors are bounded by an additional fixed polynomial in j in (7), or by the evaluation-only bound. The differentiated remainder was just estimated. This proof of (10) does not differentiate the moving orthonormal basis.

### A permanent upper witness throughout the bounded window

Even if Lambda grows exponentially in L, when Lambda>=1+epsilon use f=b-Lambda^(-1) a_N. Its baseline norm squared is 1+Lambda^(-2), and its principal first-order contribution is -2+o(1), uniformly. This follows from b(q)~B1, D a_N(q)~d0 A, a_N(q)=O(sqrt(t) B1), and D b(q)=O(t^(-1/2)); terms involving only b's derivative are O(delta/t)=O(1/rho).

The errors remain o(1) even for unbounded Lambda. For j>=1 in the first-order derivative estimate separate the derivative of f into the a_N part scaled by Lambda^(-1) and the degree-one b part. The former bound from (7) is O(q^(-cL)), the latter is O(delta/t) by abs(D b(q X_j))<=C t^(-1/2) q^(j+1) and the weight ratio w_j/sqrt(w_(j+1)). The evaluation-only term is delta q^O(L). For the second-order term the weighted squared derivative/evaluation bounds for a_N are multiplied by Lambda^(-2); for b they are at most q^O(L) since it has degree one. Thus it is O(delta^2 Lambda^(-2) A^2)+delta^2 q^O(L)=O(t)+o(1). The higher remainder bound holds because ||f||<=sqrt(2). We obtain L_{t,delta}(f^2)=Lambda^(-2)-1+o(1)<0. This supplies a negative witness for EVERY point above Lambda>=1+epsilon in the whole bounded window, not merely a local finite determinant crossing. The previous upper theorem excludes all larger L outside the window.

## 3. The unshifted perturbation is smaller

Write an unshifted polynomial f=a+xg, and set gtilde=sqrt(alpha C_t) g with C_t=E_nu_(t/q) X^2=(1+t)(1+tq). The exact size bias identity X^2 nu_(t/q)=C_t nu_(qt) gives

    ||f||_(mu_0)^2 >= (1-sqrt(alpha))(a^2+||gtilde||_(qt)^2).

This follows from Cauchy-Schwarz on the positive part of mu_0 of mass alpha, because xg vanishes at zero. Since alpha<=2t, both norms on the right are controlled by the baseline energy uniformly in K.

For n>=1 the order-r perturbation of M_n is (K/z)(delta q^n)^r binom(n-1-E,r) S_(n-1). Equivalently apply delta^r binom(D-1-E,r) to f(q^r X)^2-f(0)^2 with integration against alpha nu_(t/q), where E on the original nu_t weights gives the factors j-m_t etc. (Use X^(-1) nu_t=nu_(t/q)/(1+t).) Expand f^2-a^2=2a xg+x^2 g^2. The x^2 g^2 terms convert by the size bias identity to gtilde terms in nu_(qt), with fixed factors q^(2r); the xg terms carry an extra sqrt(alpha) and are bounded by Cauchy-Schwarz against the same size-biased law. For r=1,2 the estimates (7) and the evaluation-only estimates apply with qt instead of t. Explicitly the derivative interaction in the squared-g linear term has norm at most C delta A(qt)(qt)^(-1/2) e^2, and the cross linear term at most C delta sqrt(alpha) A(qt) e^2; all evaluation-only terms are delta q^O(L)e^2. The second-order squared-g bound is C delta^2 A(qt)^2 e^2, and the cross bound is no larger up to q-dependent constants. For the higher remainder use the absolute-coefficient norm estimate with gtilde and the positive-degree block S_n(qt); cross terms with a use Cauchy-Schwarz on mu_0's positive part. This gives delta^3 A(qt)^2 q^O(L)e^2 (enlarge the constant for the degree-zero contribution). These inequalities hold even for arbitrarily small physical K.

By the exact product (3),

    A(qt)^2/A(t)^2=1/(1+p^2/t)=O_q(t).

It follows that for bounded Lambda, the entire finite unshifted raw perturbation has energy-relative norm O(q^(-cL)), rather than a rank-two term of order one. No unshifted derivative estimate is needed.

## 4. Infinite-tail control in relative energy

We give details to ensure that the finite perturbation in (9) is not mistaken for an infinite PSD certificate.

For either shift write R0 for the baseline diagonal-normalized operator on l^2 and R for the actual one, E0=R-R0. These are bounded by O_q(L+1), by the Gaussian bounds and the finite head, and their tails have a fixed positive lower bound. Choose integer cutoffs m>=3L, N0>=m+ceil(L)+2, N=N0+ceil(C_* L), where m,N0,N=O(L). They may be fixed over the bounded window by using its upper L value, with C_* sufficiently large. Split at m, and write S0 for the baseline head Schur complement. For head vector h define v0=(h,-D0^(-1) C0 h), its minimizing baseline extension (D0 is the tail, C0 the tail/head block), and e^2=h^T S0 h. The earlier baseline gap gives ||v0||_2<=C q^(L^2/4)e.

Two stronger relative bounds will be used:

    ||(v0)_(>=m)||_2 <= C_q e,
    abs((v0)_j) <= C_q q^(-(j-N0)/2) e for j>=N0.       (11)

For the shifted baseline, its exact inverse is U^T U, with U_ki=pi_k's coefficient of x^i times sqrt(S_(2i)). For k>=i>=ceil(L) the formula in the lower theorem gives abs(U_ki)<=C q^(-(k-i)/2). Since v0=U^T w with w=U R0 v0 and ||w||=e, convolution gives the first bound. In the minimizing extension R0 v0 has support in the first m coordinates, and the separated formula

    U_ki=(-1)^(k-i) A_k B_i product_(r=0)^(i-1)(1-p^(k-r))

holds for fixed B_i independent of k (also zero for k<i). Thus w_k=(-1)^k A_k Q0(p^k) with Q0 a polynomial of degree <m. For k>=ceil(L), A_k comparable A_* q^(-k/2), A_*=q^((L^2-L)/4). Interpolate Q0 at the m nodes p^(ceil(L)+j), 0<=j<m. For x between 0 and the smallest node the sum of absolute Lagrange weights is bounded uniformly in m by (p;p)_infinity^(-2) sum_(d>=0) p^(d(d+1)/2), since the individual weight for node j is bounded by the term d=m-1-j. Node values are bounded by C e A_*^(-1) q^((ceil(L)+m-1)/2) using ||w||=e. Hence abs(w_k)<=C q^(-(k-N0)/2)e for k>=N0; summing U_ki w_k gives the second bound in (11). This is the localization proof of the sharp theorem, valid for the larger head m used here.

For the unshifted baseline, remove index zero. The remaining block is the normalized Hankel of S_n(qt), and the energy decomposition in section 3 bounds its energy and the absolute constant coefficient by C e. Apply the preceding inverse convolution bound for the first estimate in (11). For the second, its minimizing extension with index zero omitted has energy <=C e (minimization can only reduce the block energy). It obeys the interpolation bound just proved, with L replaced by L-1 and index shifted by one. The contribution from the constant coefficient to the tail minimizer is bounded by C e q^(-(j-m)/2): use the explicit baseline tail inverse's decay C q^(-abs(i-j)/2), and Gaussian decay of the cross column from index zero. This proves (11) also for the unshifted operator.

### Finite normalization and the tail output

Let v0^N be the truncation to indices <N. By (11) and ||R0||=O(L), its baseline energy norm is (1+O(q^(-cL)))e. On these indices let Rhat be the actual raw matrix divided by baseline square-root diagonals, and J=diag(d_i-1), d_i=sqrt(b_(2i)/a_(2i)), where a_n,b_n are the actual and baseline moments in the chosen shift. Thus R_N=(I+J) Rhat (I+J). The product ratio implies abs(d_i-1)<=C(1+i)delta q^(2i) on this finite range (delta q^(2N) is exponentially small in L^2).

The following coefficient estimate removes the seemingly huge normalization error. For any degree <N shifted polynomial of energy e', its baseline diagonal-normalized coefficient vector v obeys

    ||J v||_2 <= C delta A e'.                           (12)

Indeed square the coefficient bound before (6), and use

    sum_(i<N) (1+i)^2 q^(4i) q^(-i(i-1)) S_(2i)/S_i^2 <= C.

For i<=L/2 the exponent is -i^2+O(i); for L/2<=i<=L, the quadratic exponent after taking square roots is -i^2/2+(2i-L)^2/4<=-L^2/8; and for i>=L it is -L^2/4. The remaining linear terms are O(N+L), and N=O(L). This proves the sum bound. For unshifted polynomials the exact positive-degree coefficient normalization is that of gtilde in S_n(qt): the baseline M_(2i)^0=(K/z)S_1(t) S_(2i-2)(qt) and alpha C_t=(K/z)S_1(t). Thus (12) holds with A(qt), the index-zero J is zero, and constants uniform in K. For bounded Lambda, delta A=O(sqrt(t)), hence the energy norm of J v0^N is O(q^(-cL))e.

The finite raw perturbation has bounded relative norm by (9) or section 3. Equations (11),(12) therefore show that the finite normalized perturbation has quadratic on v0^N at least -(Lambda+O(q^(-cL)))e^2 in the shifted case, and O(q^(-cL))e^2 in absolute value in the unshifted case. We also obtain the stronger tail output estimate

    ||(E0_N v0^N)_(m<=j<N)||_2 <= C q^(-cL)e.            (13)

To prove it take any unit l^2 test vector supported on m<=j<N. Its baseline energy norm is bounded by C_q by the tail Gaussian bound; in the shifted case its polynomial g and Dg evaluated at q have norms at most C q^(-c' L^2), since the squared monomial denominators S_(2i) are comparable q^(((2i-L)_+)^2+(2i-L)_+)/2 and i>=3L. Thus the raw rank-two bilinear term from (5),(9) is negligible against v0^N; its remainder is O(q^(-cL))e. In the unshifted case the whole raw bilinear perturbation is small. Normalization changes of both arguments are small by (12) for v0^N, and by the diagonal sup bound for the unit test vector, together with the bounded finite relative raw norm. Taking the supremum gives (13).

### Beyond N, with exponential weight

For bounded Lambda, strengthen (13) to the complete infinite estimate

    ||W (E0 v0)_(>=m)||_2 <= C q^(-c' L)e,             (14)
    W_j=q^(beta (j-N0)_+),

for a sufficiently small fixed beta>0. Here are all far-tail details. For i,j>=N0 use the normalized entry difference estimate from the product ratio:

    abs(E0_ij) <= exp(-kappa(i-j)^2/2)
          min(1,C(1+max(i,j))delta q^(2 max(i,j)+1)).

Choose beta1 in (0,1/2), and theta>0 so beta+2theta<beta1. Applying min(1,x)<=x^theta, the doubly weighted operator from high input to high output has norm

    || W_high E0_high,high W_(beta1)^(-1) ||
          <= q^(-theta B+O_q(L)).

Indeed put i=N0+r,j=N0+k,I=max(r,k), and factor out delta^theta q^(2theta N0). The remaining exponential weight is q^(beta r-beta1 k+2theta I)<=q^(-(beta1-beta-2theta)k+(beta+2theta)abs(r-k)); the polynomial in N0+I is absorbed by the strictly negative k exponent and the Gaussian in r-k. Row and column sums give the bound. By (11) the weighted high input norm is <=C e.

For low input i<N0 and output j>=N, the cross Gaussian envelope is <=C exp(-kappa(j-N0)^2/4), whether i<m or i>=m. The weighted block norm is bounded by C sqrt(N0) times a Gaussian tail beginning at N-N0 with its exponential weight. Multiply by ||v0||<=C q^(L^2/4)e; choose C_* large enough to make this exponentially small in L^2. For output m<=j<N, use (13), plus the omitted far input v0_(>=N), whose unweighted tail norm is O(q^(-(N-N0)/2))e. Both its input and output indices are in the bounded tail operator, so this is negligible. The extra weight for the near output is at most q^(beta(N-N0)); after choosing C_* fix beta small enough to preserve a positive exponential rate in (13). This proves (14).

The full quadratic v0^T E0 v0 differs from the finite one by O(q^(-c'L))e^2: pairs with one discarded index and both indices >=m use (11) and bounded tail norm; pairs with the other index <m use the same far Gaussian bound times q^(L^2/4)e. Thus no omitted coordinates change the finite energy estimates.

### True Schur positivity and actual minimizing extensions

Let Dact be the actual tail, and Sact its head Schur complement. The exact completing-square identity is

    h^T Sact h=e^2+v0^T E0 v0
       -[(E0 v0)_tail]^T Dact^(-1)[(E0 v0)_tail].        (15)

The tail inverse has fixed norm bound. Hence in the shifted case Sact >= (1-Lambda-O(q^(-c'L))) S0, and in the unshifted case Sact >= (1-O(q^(-c'L))) S0. This proves strict positivity of both full operators for Lambda<=1-epsilon, and strict unshifted positivity throughout any bounded Lambda range, with all estimates uniform in K.

We will also need relative localization of the true minimizing extension vact at bounded Lambda. Its difference from v0 is exactly -Dact^(-1)(E0 v0)_tail in the tail. The weighted inverse is uniformly bounded for sufficiently small beta. In fact for the clipped finite weights W^(M)_j=q^(beta min((j-N0)_+,M)), conjugation W^(M) Dact (W^(M))^(-1) differs from Dact by norm at most the sum of (q^(beta abs(i-j))-1) exp(-kappa(i-j)^2/2) over a row, tending to zero as beta->0. Choose it below half the fixed tail gap. The inverse of the conjugate is then bounded independently of M, and pass M->infinity by monotone convergence of the squared norms. Equation (14) now gives

    ||W (vact-v0)_tail||_2 <= C q^(-c'L)e,
    ||(vact)_tail||_2 <= C e,
    ||W (vact)_tail||_2 <= C e.                          (16)

This is the relative localization necessary for a derivative test at an actual infinite zero, not just at a trial vector.

## 5. Strict crossing at every possible PSD boundary

The prior upper/lower bounds and sections 2,4 imply, for each fixed epsilon>0 and sufficiently large rho, positivity for all points below Lambda<=1-epsilon in the bounded window and negativity for all points above Lambda>=1+epsilon there. Function (2) is strictly increasing on this window since

    partial_L log Lambda=(log q)/2 *
          [-1+sum_(j>=2) q^(L-j)/(1+q^(L-j))]
        = (log q)/2 * (L+O_q(1)) >0.

The unshifted operator is coercive wherever Lambda stays bounded. Thus every possible boundary of the full PSD set within the window is a shifted singularity with Lambda=1+o(1) (uniformly over all such boundaries as rho->infinity). We now prove every such boundary is crossed in the same direction.

Let v=vact be any nonzero vector in the kernel of the actual shifted normalized operator R at a PSD boundary. Its head h is nonzero because the tail is coercive. Use e^2=h^T S0 h. Let f be the polynomial of degree <N with coefficients v_i/sqrt(s_(2i)) for i<N. By (11),(12),(16), its baseline norm is (1+o(1))e: truncating v0 loses negligible energy, changing v0 to v costs negligible l^2 tail norm, and multiplying by sqrt(S_(2i)/s_(2i)) changes its normalized coefficient vector by a term of norm O(delta A e)+o(e). Also L_{t,delta}(f^2)=o(e^2), since Rv=0 implies the truncated quadratic equals the discarded tail quadratic, and (16) bounds that by C ||v_(>=N)||^2=o(e^2).

By (9) and Lambda->1, f/e approaches, up to sign, the unit polynomial (b-a_N)/sqrt(2) in the baseline norm: the form I+Lambda(a_N tensor b+b tensor a_N) has eigenvalue 1-Lambda only on that line, eigenvalue 1+Lambda on the opposite line, and 1 on the orthogonal complement. This also proves that the true kernel is one-dimensional. If two independent head kernel vectors existed, choose a nonzero combination whose truncated polynomial is orthogonal to this line; (9) would give strictly positive energy, a contradiction. All estimates are uniform over normalized kernel vectors.

The energy of a_N at every fixed lattice atom tends to zero. Indeed for any fixed j, the polynomial prod_(i<j)(x-q^i), normalized to equal 1 at q^j, vanishes at all earlier atoms and has baseline norm squared w_j(1+O_q(t)). The later atoms contribute O_q(t^(j+1)) since this is a fixed-degree polynomial. Thus the evaluation functional at q^j, normalized by sqrt(w_j), is within O(sqrt(t)) of the space of the first j+1 orthonormal polynomials. But a_N's coefficients in every fixed set of indices tend to zero by (3),(4). In contrast b=pi_1 has energy tending to one at atom q, by (5), and negligible total energy at all other atoms. Hence for any fixed j,

    w_j f(q^j)^2/e^2 -> 1/2 if j=1, and 0 otherwise.

In particular at least 1/2-o(1) of the energy lies on j>=4, so sum_j j w_j f(q^j)^2 >= (2-o(1))e^2. From L_{t,delta}(f^2)=o(e^2) and (9) we also know 2 delta q f(q)Df(q)=-(1+o(1))e^2. Substitution in (10), with m_t=O(t), proves

    partial_L L_{t,delta}(f^2)/log q <= -(1-o(1))e^2.    (17)

Here f's raw coefficients are frozen at the boundary point.

To pass (17) to the actual infinite derivative, put Braw_ij=(partial_L s_(i+j))/sqrt(s_(2i)s_(2j)). Its entries are bounded by log(q)(i+j) R_ij in absolute value, since each factor of s_n is 1 plus a positive multiple of t, and delta=t/rho. By (16) the tail has relative exponential localization; thus pairs with one index >=N and both >=m contribute o(e^2) to this raw derivative quadratic, using the bounded Gaussian convolution and ||(1+j) v_tail||<=C (N0+1)e, ||(1+j) v_(>=N)||<=C (N+1) q^(-beta(N-N0)/2)e. Pairs with the other index <m use the far Gaussian bound and ||h||<=C q^(L^2/4)e, absorbed by the chosen C_*. Therefore v^T Braw v equals the finite derivative in (17) plus o(e^2). At a kernel vector it equals v^T R' v: the diagonal-normalization terms are -(Jlog R+R Jlog)/2, with Jlog_i=partial_L log s_(2i), and vanish because Rv=0; Jlog v is square summable by (16).

For fixed rho,t the normalized R is C^1 in operator norm locally in L. Indeed partial_L log s_n=-n log q+O_q(n/(delta q^n)), uniformly locally; second derivatives have the same decaying error bound. Linear n terms cancel on normalization, and the Gaussian envelopes and finite head give operator-norm differentiability. Thus the finite head Schur complement is C^1. Differentiating its exact minimizing quadratic gives h^T Sact' h=v^T R' v at the kernel (the minimizing-extension derivative has zero head and Rv has zero tail). By (17) this is strictly negative. The kernel is simple and the other head eigenvalues at a PSD boundary are positive. Therefore the full operator is strictly positive immediately to the left of every PSD boundary, and non-PSD immediately to the right. All estimates, including the strict sign, hold for sufficiently large rho uniformly over possible boundary points.

This excludes reentry: the PSD set is closed, is initially positive, and is absent on a terminal interval; the first point of any later PSD component would have to be a PSD boundary without a positive left neighborhood, contradicting the preceding local result. Equivalently the compact transition window has only right endpoints, and hence at most one. Since the shifted test depends on no K and the unshifted test is coercive all the way through that unique endpoint, the endpoint is independent of K. The known positive region y<=u completes the interval in y>=0. As in the previous theorems, moment growth precludes finite support; the infinite singularity does not imply a finite principal Hankel singularity.

## 6. Offset and evidence

At the unique crossing Lambda_rho(L_*)=1+o(1). By (3),(4),

    log_q Lambda_rho(L)=L^2/4-5L/4-B+O_q(1),

hence (1) follows by solving the quadratic using the bounded initial L-window. Since its log derivative is of order L, the explicit equation Lambda=1 locates L_* to o(1/L)=o(B^(-1/2)). This also determines the periodic correction without fitting any empirical constants: write L=n+theta, 0<=theta<1, and expand the product log as L^2/2-3L/2+1+theta(1-theta)/2 plus the bounded periodic residual sum

    sum_(k>=0) log_q(1+q^(-k-theta))
    +sum_(k>=1) log_q(1+q^(-k+theta))+o(1).

The [diagnostic script](../sims/diagnose-fixed-q-rank-two-agent25.py) calculates the finite perturbed Gram in the exact baseline orthonormal coordinates using high-precision moments. At q=2,B=100 and 400 the explicit root is L=22.470471689 and 42.485243997. At Lambda=1 the extreme shifted perturbation eigenvalues are approximately (-1.00000039,+1.00000349) and (-0.99999466,+0.99999466) for degrees <39 and <59 respectively; the next negative eigenvalue is about -5.9e-9 and -5.4e-18. The raw derivative on the predicted lower direction divided by log q is -9.98524 and -19.99262; the unshifted perturbation magnitudes at maximal physical K are about 0.0011733 and 1.14e-6. Earlier shorter-cutoff runs at q=1.5 and q=3 also agree. These are diagnostic finite numerical observations, NOT proof premises or interval certificates. The analytic weighted estimates (11)-(17) are the all-order justification.

This resolves the fixed-q large-rho transition-window connectedness and finer offset left open by the sharp bounded-offset theorem. It does not assert a uniform rho cutoff for q approaching 1 or infinity, nor resolve the remaining intermediate compact parameter region or original coefficientwise Sokal 6.5(b). Independent review and external priority pending; no original verified-problem count increment.

## Uniform extension

The [uniform superpolynomial-rho theorem](uniform-superpolynomial-frontier-agent25.md) makes the whole argument uniform for q>=q0>1 as B=log_q rho->infinity. It replaces both ends of the fixed-q transition window with uniform analytic estimates; in particular this covers joint q->infinity, rho faster than any power of q.
