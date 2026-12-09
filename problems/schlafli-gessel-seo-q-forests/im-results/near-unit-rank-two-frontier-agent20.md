# Near-unit rank-two frontier: full connectedness in a strong joint large-rho region (Agent 20)

2026-12-02; issue #1169; analytic companion. Independent review and external priority pending. The unrestricted connectedness and original coefficientwise conjecture remain open.

## Statement

Let q=exp(s)>1, rho>0, 0<K<=1+rho, z=(y-u)/v>=0, m_0=1 and m_n=K h_n, h_n=prod_{i=1}^{n-1}(z+rho q^i+q^n), in the physical parameter notation of the other frontier manuscripts. Put R=log rho, B=R/s, H=sR.

**Theorem.** There are absolute A_0,s_0>0 such that for every 0<s<=s_0 and s^3 R>=A_0, uniformly over K, the full numerical Stieltjes set of physical y>=0 is one closed interval [0,u+v z_*]. Its endpoint is independent of K, the unshifted normalized operator is coercive through the endpoint, and the shifted operator has a simple transversal kernel with strictly negative crossing derivative at z_*. In the joint limit s->0, s^3 R->infinity,

    L_* = log_q(z_*/rho) = 2 sqrt(B)+5/2+O((s^3 R)^(-1/2)),
    log(z_*/rho) = 2 sqrt(H)+(5/2)s+O(H^(-1/2)).

More precisely, put p=q^(-1), t=q^(-L), and

    Lambda(L)=q(q-1) sqrt((1-p)(p;p)_infinity)/rho
              * sqrt(t prod_{j>=2}(1+p^j/t)).

Then Lambda(L_*)=1+O(exp(-c s L_*)) for an absolute c>0 in this region (after enlarging A_0), and the large root of Lambda=1 locates L_* to O(exp(-c s L_*)/(s L_*)). In particular the 5/2 offset has an o(1) remainder in L in the stated limit. No uniformity down to the weaker condition s log rho->infinity is claimed for connectedness; the [sharp additive window](near-unit-supercritical-lower-agent20.md) covers that whole weaker regime without proving the crossing sign.

This extends the [fixed-q rank-two theorem](fixed-q-rank-two-frontier-agent25.md) and its [uniform q>=q0>1 version](uniform-superpolynomial-frontier-agent25.md). We give the quantitative changes needed for q decreasing to one, including an exponentially small exponential weight for the actual tail inverse. In the derivative test the difference of true and baseline minimizers must be controlled globally in a polynomially weighted norm: a fixed-q argument using exponential decay past N with the tiny weight alone would not justify a near-unit estimate.

## 1. Window, notation and baseline

The [quantitative near-unit window](near-unit-supercritical-lower-agent20.md) confines the entire possible transition to

    |s L-2 sqrt(H)| <= D(s+H^(-1/2)),

where D is absolute; below it both normalized Hankels are coercive, above it the shifted test fails everywhere. In the present region sqrt(H)>=sqrt(A_0)/s, hence L=2 sqrt(B)+O(1) with an absolute window width (take A_0>=1). Throughout this window write ell=sL, delta=t/rho, so

    ell>=c sqrt(A_0)/s,    R=sL^2/4+O(ell),    t=exp(-ell).

All constants below are uniform for 0<s<=s_0, A_0>=1, this bounded L-window, and fixed cutoff ratios or derivative orders. Error bounds of the form exp(-c ell+C/s), with c>0 absolute, are bounded by exp(-c ell/2) after A_0 sufficiently large. Also powers of L and 1/s can be absorbed at the cost of decreasing c or increasing C; log(L+2)=o(ell) uniformly as s->0 in this region. Write eps_ell for such exponentially small errors, allowing a different absolute exponent c in each occurrence after the threshold choice. In contrast exp(-c sL^2+C ell+C/s) is negligible even before making that choice.

After geometric scaling the shifted moments and their baseline are

    s_n=prod_{i=1}^n(1+t q^i+delta q^(n+1)),    S_n=prod_{i=1}^n(1+t q^i).

The baseline law nu_t has mass w_j=t^j p^(j(j-1)/2)/[(p;p)_j F(t)] on q^j, F(t)=prod_{i>=0}(1+t p^i). Its mean m_t and variance of J are <=t/(1-p), hence eps_ell. The unshifted scaled law at delta=0 is mu_0=(1-alpha) delta_0+alpha nu_(t/q), alpha=K/(z+rho)<=2t; the actual moments are M_0=1,M_n=(K/z)s_(n-1). We work in real polynomial norms.

The exact baseline orthonormal polynomials from the preceding fixed-q proof are

    pi_k(x)=(-1)^k A_k Q_(k,t)(x),
    Q_(k,t)(x)=sum_{i=0}^k (-1)^i p^(i(i-1)/2){k choose i}_p x^i/S_i,
    A_k=sqrt(S_k)t^(-k/2) q^(-(k^2+3k)/4)/sqrt((p;p)_k).

They follow from the monic orthogonal norm N_k=S_k t^k q^((3k^2+k)/2)(p;p)_k and the triangular q-binomial inversion. The exact q-binomial sum is

    A^2=sum_{k>=0} A_k^2=(-p^2/t;p)_infinity/(p;p)_infinity.             (1)

Indeed A_k^2=p^k(-p/t;p)_k/(p;p)_k; the generating recurrence (1-z)G(z)=(1-a z)G(pz) sums these coefficients at z=p,a=-p/t. Integral comparison gives (p;p)_infinity>=exp(-C/s); separating positive parts in log(1+q^(i-L)) gives, uniformly in n,L>=0,

    S_n=exp(O(1/s)) q^(((n-L)_+^2+(n-L)_+)/2).

The same split applied to (1) yields

    log A^2=s(L^2/2-3L/2)+O(1/s),
    sum_{k>=N} A_k^2/A^2 <= exp(C/s) q^(L-N),  N>=ceil(L),
    sum_{k<=L/2} A_k^2/A^2 <= exp(-c sL^2+C ell+C/s).

For the second bound use A_k^2=exp(O(1/s)) q^((L^2-L)/2-k) when k>=L and sum the geometric tail. For the third, at k<=L/2 the exponent in A_k^2 is at most 3L^2/8+O(L). Thus fixed-degree coefficient mass is negligible.

## 2. Uniform finite-energy rank-two estimates

Take N between 3L and a fixed multiple of L (rounding to integers harmless). Define a_N as the baseline unit polynomial whose orthonormal coefficients are proportional to (-1)^k A_k for 2<=k<N and zero for k=0,1. Put b=pi_1. They are exactly orthogonal unit vectors. Write D=x partial_x and E=t partial_t, with polynomial coefficients frozen. Define d_0=(q-1)(p;p)_infinity, B_1=sqrt(1-p)/sqrt(t).

For degree <N the following linear functional estimates hold uniformly:

    Df(q)=d_0 A [<a_N,f>_t+O(eps_ell)||f||_t],
    f(q)=B_1 [<b,f>_t+O(eps_ell)||f||_t].                            (2)

To prove the first, the infinite coefficient series Q(x)=(x;p)_infinity has DQ(q)=d_0>=exp(-C/s). For k>=L/2 the error between DQ_(k,t)(q) and DQ(q) is <=exp(C/s)(p^k+t): compare each coefficient with p^(i(i-1)/2)/(p;p)_i, using

    1-prod_{r=k-i+1}^k(1-p^r) <= p^(k-i+1)/(1-p),
    1-1/S_i <= min(1,t q^(i+1)/(q-1)).

Sum the resulting Gaussian coefficient bounds, with the factor i from D; each such Gaussian sum costs exp(C/s). The omitted i>k terms obey the same bound. The lower k and discarded k>=N portions are negligible by section 1 and Cauchy-Schwarz, with the low-k derivative bounded by exp(C/s). Dividing by d_0 costs only exp(C/s), dominated by ell in this region. For the second estimate, evaluation at q has squared norm at most 1/w_1, w_1 B_1^2=1/F(t)=1+O(t/(1-p)), and direct evaluation of pi_1 gives b(q)/B_1=1+O(t q/(q-1)+tq). Orthogonal projection onto b leaves an error in relative norm at most the square root of those errors. This proves (2).

The uniform weighted derivative/evaluation estimates needed at other atoms can be made without relying on fixed-q implicit constants. Cauchy-Schwarz in the exact coefficient formula gives

    |f_i| <= exp(C/s) ||f||_t A q^(-i(i-1)/2)/S_i,
    |D^r f(q^j)| <= exp(C/s)||f||_t A U_r(j,L),
    U_r(j,L)=sum_{i<N}(1+i)^r q^(ji-i(i-1)/2)/S_i.

For fixed r, maximizing the concave quadratic in i and summing its Gaussian envelope yields

    U_r(j,L)<=exp(C/s)(1+j)^r q^F(j,L),
    F(j,L)=(j+1/2)^2/2 if j+1/2<=L,
           (j+1/2+L)^2/4-L^2/2 otherwise.

Indeed the exponent to maximize is (j+1/2)i-i^2/2-(i-L)_+^2/2; its maximizer is <=j+1/2 and the curvature is at least one. Gaussian sums and their fixed moments cost exp(C/s); for large j also use U_r<=(N+1)^(r+1) q^(jN). It follows for fixed nonnegative r,M and h=1,2 that

    sum_{j>=1}(1+j)^M [w_j/sqrt(w_(j+1))] U_r(j+1,L)
         <= t^(-1/2) exp(-c ell+C/s),
    sum_{j>=0}(1+j)^M w_j U_r(j+h,L)^2 <= exp(C/s).                 (3)

Here are the exponent checks. The weight ratio is bounded by exp(C/s)t^((j-1)/2) q^(-j^2/4+3j/4). After removing t^(-1/2), the exponent for j+3/2<=L is -Lj/2+j^2/4+O(j+1)<=-Lj/4+O(j+1); sum the resulting geometric series starting at j=1. For j+3/2>L up to a fixed multiple of L it is -L^2/4+O(L). For still larger j the truncated degree bound gives <=-j^2/8 by choosing the multiple large enough relative to N/L. The second sum uses w_j<=exp(C/s)t^j q^(-j(j-1)/2); the corresponding exponents are -Lj+j^2/2+O(j+1) and -L^2/2+O(L), and j=0 has bounded exponent. Polynomial weights in the geometric/Gaussian sums cost at most exp(C/s), or a fixed power of L absorbed by decreasing c. All bounds hold also for parameter qt, replacing L by L-1.

Evaluation-only sums obey

    sum_j (1+j)^M w_j f(q^h q^j)^2 <= exp(C/s+C ell)||f||_t^2

for fixed h,M. Indeed w_j/w_(j+h)<=t^(-h)q^(hj+C) and (1+j)^M<=exp(C/s)q^j. The positive multiplication compression on degree <=N+1 has trace (1+t q^(N+2))[N+2]_q, by the subleading coefficient -(1+tq^k)[k]_q of the monic polynomial; its operator norm is at most the trace. Iterating multiplication by x gives the desired bound for fixed powers.

The exact raw moment expansion is

    s_n=sum_{r=0}^n (delta q^(n+1))^r binom(n-E,r) S_n.               (4)

This counts the remaining factors after selecting a monomial of the baseline polynomial in t. Under the baseline law E w_j=(j-m_t)w_j, E^2 w_j=((j-m_t)^2-V_t)w_j. The first-order quadratic is therefore

    delta q sum_j w_j [2f(q q^j) Df(q q^j) -(j-m_t) f(q q^j)^2].

The j=0 derivative term is 2delta q f(q)Df(q) up to relative eps_ell; j>=1 terms are bounded in magnitude by delta A t^(-1/2) exp(-c ell+C/s)||f||^2 using (3) and evaluation <=||f||/sqrt(w_(j+1)). Evaluation-only terms cost delta exp(C/s+C ell)||f||^2. The second-order quadratic is bounded by delta^2 A^2 exp(C/s)||f||^2 using (3), the product rule and Cauchy-Schwarz. The remainder is bounded by

    delta^3 A^2 exp(C/s+C ell)||f||^2.

For this last estimate, n<=2N implies n delta q^(n+1)=exp(-R+O(ell+1/s))=o(1), so the raw product remainder is at most S_n(n delta q^(n+1))^3 exp(n delta q^(n+1)). In the absolute coefficient estimate for f^2, the exponent in S_(i+j) q^(-i(i-1)/2-j(j-1)/2)/(S_i S_j) is O(N): for the quadratic part g(x)=(x-L)_+^2, g(i+j)-g(i)-g(j)<=2ij<=i^2+j^2 since 0<=g''<=2. The linear part is O(N). Sum at most N^2 terms. These estimates also bound the frozen-polynomial derivative of the remainder divided by s, since each positive omitted monomial in t,delta has total degree <=2N. Differentiating the first/second orders adds only fixed polynomial weights in j and m_t,V_t and a bounded number of factors; these were included in (3) and the evaluation-only estimate.

Now Lambda=delta q d_0 A B_1 is exactly the amplitude in the statement by (1). For bounded Lambda, delta^2 A^2<=Lambda^2 t exp(C/s), delta^3 A^2 exp(C/s+C ell)<=exp(-R+C ell+C/s), and delta times any exp(C/s+C ell) has the latter small size. Substitution of (2) gives the finite raw quadratic and frozen derivative identities

    L_(t,delta)(f^2)=||f||_t^2+2 Lambda <a_N,f>_t <b,f>_t
                         +O(eps_ell)||f||_t^2,                     (5)
    partial_L L_(t,delta)(f^2)/s
      =-sum_j(j-m_t)w_j f(q^j)^2 -2delta q f(q)Df(q)
                         +O(eps_ell)||f||_t^2.                     (6)

The latter uses delta'=-s delta and w_0=1+eps_ell, E w_0=-m_t w_0. There is no differentiation of the moving orthonormal basis.

For an unbounded Lambda>=1, the trial polynomial f=b-Lambda^(-1)a_N has norm squared 1+Lambda^(-2), and the same estimates yield

    L_(t,delta)(f^2)=Lambda^(-2)-1+O(eps_ell).                       (7)

For clarity the errors remain uniform even when Lambda is very large. In (2) split the derivative into the a_N part scaled by Lambda^(-1) and the degree-one b part. The former gives exactly -2+eps_ell in the main quadratic interaction, while the b-only derivative costs delta/t times exp(C/s+C ell), which is negligible versus one because R is quadratic in L. The j>=1 estimate for the a_N derivative also gains Lambda^(-1); for b, apply the evaluation-only estimate and its degree-one derivative bound exp(C/s)t^(-1/2) times x. The second-order a_N term is delta^2 A^2 Lambda^(-2) exp(C/s)<=t exp(C/s), the b term is delta^2 exp(C/s+C ell), and the cubic remainder is still exp(-R+C ell+C/s) from R=sL^2/4+O(ell). This proves (7) throughout the bounded L-window, not just at a single trial value.

## 3. Unshifted energy and diagonal normalization

For an unshifted polynomial f=a+xg write gtilde=sqrt(alpha C_t)g, C_t=(1+t)(1+tq). The exact size bias identity X^2 nu_(t/q)=C_t nu_(qt) gives

    ||f||_(mu_0)^2 >= (1-sqrt(alpha))(a^2+||gtilde||_(qt)^2).

The raw order-r unshifted perturbation on f^2 is delta^r binom(D-1-E,r) applied to f(q^r X)^2-f(0)^2 against alpha nu_(t/q); the weight factors in E are those of the original nu_t, by X^(-1)nu_t=nu_(t/q)/(1+t). In the first two orders split f^2-a^2=2a xg+x^2 g^2. The squared-g part becomes gtilde^2 integrated in nu_(qt) with fixed powers of q and the indicated Euler derivatives. The derivative/evaluation interactions at order one are bounded by exp(C/s) delta A(qt)(qt)^(-1/2) times full baseline energy, using (3) and the j=0 evaluation bound 1/sqrt(w_1(qt)); the evaluation-only terms cost delta exp(C/s+C ell). The cross linear term with a has derivative bound exp(C/s) delta sqrt(alpha) A(qt) by Cauchy-Schwarz and the second sum in (3), and its evaluation terms have the same evaluation-only bound. At order two the squared-g term costs delta^2 A(qt)^2 exp(C/s), and the cross term no more, using size bias and (3). For the higher remainder use the coefficient estimate on gtilde with parameter qt as above. For two positive monomial degrees i,j>=1, M_(i+j)^0=alpha C_t S_(i+j-2)(qt) exactly. Cross terms with a are bounded using |M_i^0|<=sqrt(M_(2i)^0) and the same coefficient estimate (the exponent in sqrt(S_(2j)(qt)) q^(-j(j-1)/2)/S_j(qt) is at most O(N), by the quadratic comparison used above). Thus the remainder costs delta^3 A(qt)^2 exp(C/s+C ell), with all constants uniform even when K is arbitrarily small. The exact product identity

    A(qt)^2/A(t)^2=1/(1+p^2/t)<=q^2 t

then shows that the entire finite unshifted raw perturbation is O(eps_ell) relative to baseline energy at bounded Lambda.

Let R_a^0,R_a be the baseline and actual diagonal-normalized operators, a=0,1, and E_0=R_a-R_a^0. For the finite block the actual normalized matrix is (I+J) Rhat (I+J), where Rhat uses baseline diagonals on actual raw moments and J has entries sqrt(M_(a+2i)^0/M_(a+2i))-1. On i<N, |J_i|<=C(1+i)delta q^(2i+C) by the exact product ratio. If u is a polynomial's baseline-normalized coefficient vector of baseline energy norm e, then

    ||J u|| <= exp(C/s) delta A e                         (a=1),
    ||J u|| <= exp(C/s) delta A(qt) e                     (a=0).       (8)

Indeed the coefficient bound and product estimates reduce the squared shifted bound to the sum
sum_(i<N) (1+i)^2 q^(4i-i(i-1)) S_(2i)/S_i^2 <=exp(C/s).
For i<=L/2 its exponent is -i^2+O(i), for L/2<=i<=L at most -L^2/4+O(L), and for L<=i<N at most -L^2/2+O(N). Sum the Gaussian first region and the exponentially small other regions. The unshifted positive-degree coefficients use gtilde and the same sum with parameter qt and shifted index; J_0=0. Since delta A<=sqrt(t) exp(C/s) at bounded Lambda, (8) is eps_ell e. The baseline operator norm is at most exp(C/s)(L+1)^C by the Gaussian head/tail bounds of the quantitative lower theorem. Thus the finite normalized perturbation has quadratic at least -(Lambda+O(eps_ell))e^2 in the shifted case and absolute O(eps_ell)e^2 in the unshifted case, by (5), (8) and the bounded relative raw forms. Polarization gives the corresponding bilinear bounds.

## 4. Infinite Schur reduction and true-minimizer localization

Choose m=ceil(3L), N0=m+ceil(L)+3, N=N0+ceil(C_* L), with fixed sufficiently large C_*. These integers may be fixed locally in L. The exact shift-descent cutoff and log-curvature estimates in the quantitative lower theorem give actual tail D>=exp(-C/s)I on i>=m, baseline tail inverse with geometric entry decay, and envelopes q^(-(i-j)^2/4) for tail-tail, q^(-(j-m)^2/8) for head-to-tail. The cutoff is valid since L>=c sqrt(A_0)/s^2, so m exceeds L/2+C/s^2 for A_0 large. Both operators have norm <=exp(C/s)(L+1)^C.

For a head vector h let v0 be its baseline minimizing extension, e^2=h^T S0 h its baseline Schur energy. The inverse factor and interpolation estimates in the quantitative lower theorem yield

    ||v0||<=exp(C/s)q^(L^2/4)e,
    ||(v0)_(>=m)||<=exp(C/s)e,
    |(v0)_j|<=exp(C/s) q^(-(j-N0)/2)e,  j>=N0.                      (9)

The second follows directly from v0=U^T w, ||w||=e, and |U_ki|<=exp(C/s)q^(-(k-i)/2) when k>=i>=L, by row/column convolution; the unshifted positive-degree block and the constant term are treated as in that theorem. The third is the geometric-node interpolation with weight sum <=(p;p)_infinity^(-2) sum_d p^(d(d+1)/2)<=exp(C/s). Thus v0^N has energy norm (1+O(eps_ell))e.

At bounded Lambda the finite tail output is small:

    ||(E_0,N v0^N)_(m<=j<N)|| <= eps_ell e.                          (10)

To see this, take a unit l^2 vector supported on m<=j<N. Its baseline energy norm is <=exp(C/s). In the shifted case its polynomial g and Dg evaluated at q have norms <=exp(-c sL^2+C ell+C/s), because for i>=3L the monomial denominators sqrt(S_(2i)) dominate q^i and i q^i by this amount. The raw rank-two bilinear main term delta q[f(q)Dg(q)+g(q)Df(q)] is negligible using (2) and bounded Lambda; its relative error is eps_ell. In the unshifted case the entire raw perturbation is small. Normalization errors on v0^N obey (8), and on the unit tail vector the finite sup bound on J is exp(-R+C ell+C/s), so the same bilinear estimate holds for the normalized matrices. Taking the supremum proves (10).

For omitted indices use the exact entry difference estimate

    |E_0,ij|<=G_ij min(1,C(1+I)delta q^(2I+C)), I=max(i,j),

with G_ij the above common Gaussian envelopes. On high indices >=N0 choose beta1=1/4 and theta=1/16. For any 0<=beta<=1/16 the weighted high/high operator from input weight q^(beta1(j-N0)) to output weight q^(beta(i-N0)) has norm <=exp(-theta R+C ell+C/s). Indeed raise the minimum to theta, put r=i-N0,k=j-N0 and factor delta^theta q^(2theta N0); the remaining linear exponent is beta r-beta1 k+2theta max(r,k)<=-(beta1-beta-2theta)k+(beta+2theta)|r-k|, dominated by the negative linear part and Gaussian in r-k. Polynomial factors cost exp(C/s)(N0+1)^C. The high weighted input from (9) is bounded by exp(C/s)e. For low i<N0 and output j>=N the (even weighted) cross block costs exp(C/s)(N0+1)^C exp(-s(N-N0)^2/16), negligible after multiplication by ||v0|| if C_* large enough. Near-tail output m<=j<N uses (10) plus omitted baseline input of norm <=exp(C/s) q^(-(N-N0)/2)e; both its input and output lie in a bounded tail. The near output extra weight is <=q^(beta(N-N0)); decrease beta if needed (or take the much smaller beta below). It follows, writing W_j=q^(beta(j-N0)_+),

    ||W(E_0 v0)_tail|| <= eps_ell e.                               (11)

The full quadratic differs from the finite one by O(eps_ell)e^2: discarded index paired with i>=m is controlled by the bounded tail operator and (9), paired with i<m by the same far Gaussian times ||v0||. Hence the exact Schur identity

    h^T Sact h=e^2+v0^T E_0 v0-[(E_0 v0)_tail]^T D^(-1)[(E_0 v0)_tail]

gives Sact >=(1-Lambda-O(eps_ell))S0 for the shifted operator and Sact >=(1-O(eps_ell))S0 for the unshifted one. The inverse cost exp(C/s) is absorbed by enlarging A_0. This proves positivity below Lambda<=1-O(eps_ell) and unshifted coercivity throughout bounded Lambda.

For the derivative test we require a localization bound for the actual minimizer v. Take specifically beta=exp(-C_2/s), C_2 sufficiently large. For clipped weights W^(M)_j=q^(beta min((j-N0)_+,M)), conjugation of the actual tail D differs in norm by at most

    sum_{d in Z}(q^(beta |d|)-1)q^(-d^2/4) <= C beta.

The inequality follows from exp(beta s|d|)-1<=beta s|d| exp(beta s|d|) and the integral Gaussian bound s sum |d| exp(-s d^2/4+beta s|d|)<=C. Choose C_2 so this is below half the gap exp(-C/s). The clipped inverse norm is then <=2 exp(C/s); monotone convergence of the squared norms passes to the full weight. Since v-v0 is zero on the head and equals -D^(-1)(E_0 v0)_tail there, (11) gives

    ||W(v-v0)_tail||<=eps_ell e.

In particular

    ||(1+j)(v-v0)_tail|| <= eps_ell e,                              (12)

after possibly reducing the absolute exponent: the sup of (1+j)/W_j is at most N0+1+C/(s beta), whose logarithm is O(1/s+log(L+2)), absorbed in the error. This is the important extra step for q->1. Merely bounding W v and claiming that q^(-beta(N-N0)) is tiny would fail because beta may be exponentially small. Instead use the fast baseline decay (9) and the globally small difference (12) separately. Thus ||(1+j)v_(>=m)||<=exp(C/s)(L+1)^C e and ||(1+j)v_(>=N)||<=eps_ell e, after the threshold choice.

## 5. All PSD boundaries are strictly negative crossings

The sharp additive window plus (5)-(7) and the Schur comparison imply that every possible PSD boundary of the shifted operator has Lambda=1+O(eps_ell), and the unshifted operator is coercive there. In fact (7) excludes Lambda>=1+C eps_ell and the positive Schur estimate covers Lambda<=1-C eps_ell; constants can be enlarged uniformly on the fixed bounded window, including all Lambda>=1. The function Lambda is strictly increasing there, since

    partial_L log Lambda=(s/2)[-1+sum_(j>=2) q^(L-j)/(1+q^(L-j))]
                         =(s/2)(L+O(1+1/s))>0.

Compare each sigmoid term with the step at j=L; the total error is <=C/(1-p). This derivative is comparable to ell.

Let v be a nonzero shifted kernel vector at a PSD boundary, with head h and baseline Schur norm e>0 (the tail is coercive). Truncate at N and use the polynomial f with coefficients v_i/sqrt(s_(2i)), i<N. By (8),(9),(12), its baseline norm is (1+O(eps_ell))e: the truncation of v0 loses negligible energy, replacing v0 by v changes a small l^2 tail, and the diagonal conversion changes the normalized baseline coefficient vector by the small quantity in (8) plus a finite sup bound times v-v0. The actual truncated quadratic is O(eps_ell)e^2, since Rv=0 gives equality to the discarded tail quadratic, with small tail norm. The rank-two form (5) now implies that f/e is within o(1), up to sign, of (b-a_N)/sqrt(2) in baseline norm; the other eigenspaces of that form have eigenvalues 1+Lambda and 1. It also proves simplicity of the true kernel: two independent head kernel vectors would have a nonzero linear combination whose truncated polynomial is orthogonal to this line, contradicting (5) and the nonzero baseline norm. Estimates are uniform over normalized kernel vectors.

The energy of a_N at every fixed lattice atom j=0,1,2,3 tends to zero uniformly. Indeed the fixed-degree cardinal polynomial P_j(x)=prod_(i<j)(x-q^i)/(q^j-q^i) vanishes at earlier atoms and equals 1 at q^j. Its later-atom energy is at most w_j t exp(C_j/s): use |P_j(q^r)|<=s^(-j)q^(jr) up to a fixed factor for r>j, and w_r/w_j<=exp(C/s)t^(r-j)q^(-r(r-1)/2+C_j). This is o(w_j) in the strong regime, with A_0 enlarged for these four fixed j. Thus the normalized evaluation functional sqrt(w_j) f(q^j) is within o(1) in operator norm of the span of the first j+1 orthonormal polynomials: its norm is at most one, and its inner product with the unit P_j is 1-o(1). The coefficients of a_N in any fixed such span have vanishing norm by (1) and the low-index bound. Meanwhile b's energy at q tends to one by (2). Therefore for these fixed j,

    w_j f(q^j)^2/e^2 -> 1/2 for j=1 and 0 otherwise.

At least 1/2-o(1) of the energy lies at j>=4, giving sum j w_j f(q^j)^2 >=(2-o(1))e^2. The main raw interaction satisfies 2delta q f(q)Df(q)=-(1+o(1))e^2 from (5) or its first-order derivation, and m_t=o(1). The frozen derivative (6) thus gives

    partial_L L_(t,delta)(f^2)/s <= -(1-o(1))e^2.                   (13)

To pass to the true infinite derivative, the raw derivative matrix divided by s has entries bounded by (i+j)R_ij in magnitude, since each factor of s_n is 1 plus a positive multiple of t. Pairs with one discarded index >=N and both >=m are bounded by the Gaussian convolution times ||(1+j)v_tail|| ||(1+j)v_(>=N)||, which is o(e^2) using (9),(12) and enlarging A_0 once more. Pairs with the other index <m use the far Gaussian block with its extra linear factor times ||v0||, negligible by the chosen C_*. Thus (13) passes to v^T Braw v/s. At the kernel normalization terms vanish, since Rv=0 and the diagonal log-derivative times v is square summable by (12); hence v^T R' v/s<0.

For fixed q,rho and L in a local compact interval the normalized R is C^1 in operator norm: partial_L log s_n=-sn+O(sn/(delta q^n)), and second derivatives have the same decaying error bound up to fixed constants. The linear terms cancel in normalized entries; together with the common Gaussian envelopes and finite head these locally uniform derivative bounds justify norm differentiability by the second derivative remainder. The finite head Schur complement is then C^1 as well, and its derivative quadratic at a kernel head equals v^T R' v (differentiate the minimizing quadratic, whose tail derivative term vanishes). The simple zero eigenvalue therefore crosses strictly negatively. The remaining Schur eigenvalues and tail gap are positive. Every PSD boundary has a strictly positive left neighborhood and non-PSD right neighborhood. The shifted PSD set is closed, initially positive and permanently excluded above the window, so a later component would have a first point without a positive left neighborhood, contradiction. Thus exactly one endpoint exists. Since the shifted test is independent of K and the unshifted test is coercive through its unique endpoint, the full endpoint is independent of K. The known positive region y<=u completes the interval.

## 6. Offset and scope

The amplitude formula gives log Lambda=s(L^2/4-5L/4-B)+O(1/s). At the unique crossing Lambda=1+O(eps_ell), and L=2 sqrt(B)+O(1). Solving the quadratic yields

    L_*=2 sqrt(B)+5/2+O(1/(s^2 sqrt(B)))
       =2 sqrt(B)+5/2+O((s^3 R)^(-1/2)).

The large root of Lambda=1 differs by O(eps_ell/ell) by the derivative lower bound. All constants were chosen from fixed window and cutoff ratios before enlarging A_0; choosing s_0 sufficiently small and A_0 sufficiently large therefore gives an actual uniform region s^3 R>=A_0, not merely pointwise asymptotics along selected sequences.

This proves full connectedness in a previously uncovered near-unit joint subregion and retains the exact fixed-q rank-two amplitude. It does not resolve the intermediate near-unit strip where H is large but s^3 R is not large, or the finite-H crossover, or arbitrary compact parameters. The obstacle there is the failure of the first-atom approximation in (2), already addressed for the permanent upper witness by cardinal correction but not yet for the complete rank-two crossing. Analytic companion, independent review and external priority pending; no new original-problem count.
