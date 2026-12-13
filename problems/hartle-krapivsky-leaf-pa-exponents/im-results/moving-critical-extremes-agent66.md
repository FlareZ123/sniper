# Finite-tree extreme processes in both moving critical windows

Agent 66, 2026-12-13. Author-level analytic companion, independent review and scoped priority pending. The results are for triangular families: each tree is grown from a fixed finite seed with one parameter a_N, held fixed throughout that tree's growth. We prove finite-tree statements, not an iid approximation to stationary marginals. The first window crosses the power-law/stretched-exponential transition; the second crosses the ordinary-degree branch/pole transition. In both, the extremes of the two statistics have asymptotically independent marked Poisson laws.

## 1. Definitions and first-window theorem

Use original continuous time: a vertex with L leaf children is chosen at rate L+a. Write B=ordinary degree minus one, H_k^S=P(S(T)>=k) for S=L or B of the creation-started local chain, T independent Exp(b), b=(1+sqrt(1+4a²))/2. Let M_S(N) be the actual maximum. Set

    g=(1+sqrt(5))/2, g_1=2/sqrt(5), t=(log N)/g,
    a=1+lambda/t,   lambda in a fixed compact subset of R.

The parameter lambda may vary with N. For p>0 define

    f(p)=lambda/(1-exp(-lambda p)), with f(p)=1/p if lambda=0;
    chi(p)=lambda²/4+q(p,lambda/2),

where q(p,eta) is the lowest eigenvalue of -v'' on [0,p], v'(0)=eta v(0), v(p)=0, including negative ground eigenvalues. Derivatives of f and chi below are in p. Define for S=L,B the functions F_L=f, F_B=chi and

    I_S(x)=min_(p>0) [g p+x F_S(p)],       x>0.

The minimizer p_S(x) is unique, smooth and satisfies g+x F_S'(p)=0. There is exactly one x_S>0 with I_S(x_S)=g; write p_S=p_S(x_S), r_S=F_S(p_S)>0. In particular

    p_L+(exp(lambda p_L)-1)/lambda=1,
    p_B-chi(p_B)/chi'(p_B)=1,
    x_S=-g/F_S'(p_S).                                  (1)

At lambda=0 the quotient in the first equation is p_L. The decisive strict age separation is

    0<p_L<p_B<1                                      (2)

for every finite real lambda, uniformly separated on compact lambda intervals.

For leaf tails define

    A_L(x)=g sqrt(2 pi/(x f''(p_L(x))))
             exp(x f(p_L(x))²/2-g_1 lambda p_L(x)).

For ordinary tails use C(kappa) of [A101 first critical window](first-critical-window-agent101.md) (exact author blob 9061cff434ea3c0d7d13b7ec3170d02d49f54c75), and put

    A_B(x)=C(lambda x^(1/3)) x^(-1/2)/chi(p_B(x)).

Then uniformly on compact x intervals in (0,infinity) and compact lambda intervals,

    H_k^L ~ sqrt(t) A_L(k/t²) exp(-t I_L(k/t²)),
    H_k^B ~ sqrt(t) A_B(k/t³) exp(-t I_B(k/t³)).        (3)

The actual finite-tree extreme centers and scales are

    d_L=t² x_L + (t/r_L)[(1/2)log t+log A_L(x_L)],   s_L=t/r_L,
    d_B=t³ x_B + (t²/r_B)[(1/2)log t+log A_B(x_B)],  s_B=t²/r_B. (4)

**Theorem A.** The point processes of (L_v-d_L)/s_L and (B_v-d_B)/s_B converge jointly to two independent Poisson point processes on R with intensity exp(-z) dz (on sets bounded below). In particular (M_L-d_L)/s_L and (M_B-d_B)/s_B converge jointly to independent standard Gumbels. The probability of any common maximizing vertex tends to zero. This holds uniformly on compact lambda intervals, in the sequential sense, including the negative side of the critical window.

The process convergence also has the following independent marks. Let J_v denote birth label, and let T_v be the actual CT age at final size N. The corresponding limiting age mark is Z=(T_v-p_S t)/sqrt(t); the log-label mark (log J_v-log N+b p_S t)/(b sqrt(t)) equals -Z+o_P(1). The same limits apply to uniformly tie-broken leaders. All mark pairs are independent of their own extreme height and of the other marked process. If lambda_N has a limit, evaluate the limiting covariances there; otherwise the varying-parameter normal approximation means convergence along every convergent parameter subsequence.

For the leaf process put

    H(p,nu)=sqrt(lambda²/4-nu) coth(p sqrt(lambda²/4-nu)),
    m(p)=-H_nu(p,0),    v(p)=-H_nunu(p,0).

Use the analytic even extension at zero (no singularity at lambda=0). Its cross-degree and age mark is

    ((B_v-x_L t³ m(p_L))/t^(5/2), (T_v-p_L t)/sqrt(t))
       -> (x_L m'(p_L) Z_L+Y_L, Z_L),                   (5)
    Z_L~N(0,1/(x_L f''(p_L))), Y_L~N(0,x_L v(p_L)), independently.

For the ordinary process, all q derivatives now at (p_B,lambda/2), the mark

    ((L_v-x_B t² q_eta)/t^(3/2), (T_v-p_B t)/sqrt(t))  (6)

converges to a centered bivariate normal with covariance

    [ x_B(-q_etaeta+q_peta²/q_pp),   q_peta/q_pp ]
    [ q_peta/q_pp,                  1/(x_B q_pp) ].

The covariance matrices are positive definite. In particular the cross-ratios of the leaders converge in probability to

    B_leaf-leader/M_B -> x_L m(p_L)/x_B <1,
    L_ordinary-leader/M_L -> x_B q_eta(p_B,lambda/2)/x_L <1. (7)

These are strict for every finite lambda, including negative lambda. The birth-label exponents log J_S/log N tend to 1-p_S, both positive. At lambda=0, p_L=1/2, p_B=2/3, and (4)-(7) reduce to the previous exact critical laws and cross-ratios 9 pi²/128 and 64/(9 pi²).

## 2. Analytic rates and strict separation

f>0, f'=-f(f-lambda)<0, f''=f(f-lambda)(2f-lambda)>0. For chi there is an especially useful elementary characterization:

    p = int_0^infty dy/(y²-lambda y+chi).                (8)

Indeed the positive ground state v starts at v(0)=1, v'(0)=lambda/2 and reaches its first zero at p. The function y=lambda/2-v'/v starts at zero and satisfies y'=y²-lambda y+chi, increasing to infinity at p. Equivalently evaluate the integral after completing the square, using circular/hyperbolic forms of the ground root. The denominator is positive on y>=0: chi>lambda²/4 for lambda>=0 and chi>0 for lambda<0. Conversely (8) defines a unique chi(p) in those ranges, since p decreases from infinity to zero as chi increases to infinity. Differentiating under the integral gives dp/dchi=-int D^(-2), d²p/dchi²=2 int D^(-3)>0, D=y²-lambda y+chi. Thus chi'<0, chi''>0. As p↓0, chi~pi²/(4p²), -chi'~pi²/(2p³); as p→infinity, chi'→0. The assertions for f have the same limits of f' (negative infinity to zero), immediate from its formula. Consequently g+xF' has a unique simple zero and the phase is strictly convex, with divergent small-/large-p endpoints. The envelope derivative I_S'(x)=F_S(p_S(x))>0. Also I_S(x)→0 as x↓0 (take p→0 slowly) and I_S(x)→infinity as x→infinity: restrict p≤M and use F_S(M)>0, or p>M and use gp>gM. This proves unique positive roots and smooth dependence. Eliminating x gives (1).

The strict comparison is more informative than numerical saddle comparison. Along the solution y(s) of the Riccati equation in (8),

    d/ds log D(y(s))=2y(s)-lambda,
    chi/D(y(s))=exp(lambda s-2 int_0^s y(v) dv)<exp(lambda s)

for 0<s<p, since y(s)>0. Therefore

    -chi/chi' = chi int_0^infty D(y)^(-2)dy
       = int_0^p chi/D(y(s)) ds
       < int_0^p exp(lambda s) ds
       = (exp(lambda p)-1)/lambda = -f/f'.              (9)

The identity at lambda=0 is continuous. For either positive decreasing strictly convex F, the function p-F/F' has derivative F F''/(F')²>0. At p=p_L the ordinary function in (9) is strictly below 1; its unique solution is hence p_B>p_L. Each is <1 because -F/F'>0. Smoothness and compactness make the separation and distances from 0,1 uniform for compact lambda. This proves (2), even in the negative-Robin-root region.

## 3. Uniform leaf tail at the moving first window

At deterministic age s=tp the creation-started local leaf variable has NB(a,q_s), q_s=1/(1+f(p)/t), by the exact birth-death-immigration law (up rate L+a, down rate a L). In this section q_s is the NB parameter, not the Robin eigenvalue. For k/t²=x in a compact subset of (0,infinity), p compact positive, the tail is uniformly

    P(L(tp)>=k)=(1+o(1)) q_s^k.                         (10)

To verify the relative error, put c_j=(a)_j/j! and G geometric on {0,1,...} with parameter 1-q_s. The ratio to q_s^k is (1-q_s)^(a-1) E c_(k+G). The first factor tends to one uniformly. The uniform Gamma ratio c_j=(1+O(1/j)) j^(a-1)/Gamma(a) holds for a in a compact positive interval. Since |a-1|=O(1/t), k~t² and E G=O(t), E (1+G/k)^(a-1)→1 uniformly: for 0<=a-1<=1 use 1<=...<=1+G/k, and for -1<=a-1<0 use 1-G/k<=...<=1. This gives (10).

We justify localization with true exponential moment bounds that also apply to fresh active modules and fixed seed modules. At s=tp the family from one initial leaf has PGF

    1+(z-1) exp(-(a-1)s)/(1-(z-1) u_s),
    u_s=(1-exp(-(a-1)s))/(a-1)=t/f(p),

and the immigration PGF is (1-(z-1)u_s)^(-a). This formula follows by solving the one-particle birth-death Riccati equation. For z=1+(f(p)-delta)/t, delta>0 below the minimum f on a positive compact p interval, these moments, including finitely many initial particles, are bounded uniformly. Hence the high probability there is <=C exp(-t x(f(p)-delta)+O(1)). For p≤p_0 choose fixed z=1+v_0/t with v_0 arbitrarily large, then choose p_0 small enough that v_0/f(p_0)<1/2 uniformly. The resulting exponential rate v_0 x can exceed any fixed constant, uniformly in x in a positive compact set. For p≥P_0 use the killing weight only, taking P_0 large. These bounds prove uniform exponential negligibility outside a compact age region, and, by choosing delta sufficiently small, away from any fixed neighborhood of the unique minimum within it.

Inside that region b=g+g_1 lambda/t+O(t^-2), k=x t², and

    b exp(-b tp) P(L(tp)>=k) t dp
     = (1+o(1))g t exp(x f(p)²/2-g_1 lambda p)
             exp(-t[g p+x f(p)]) dp.

All errors uniform. Laplace's method with phase second derivative x f'' bounded below near the smooth minimizer yields the leaf formula of (3). For conditioning on L(T)=k rather than >=k, replace (10) by the local mass, whose ratio to q_s^k is (1-q_s)^a c_k~f(p)/t uniformly. Same saddle and Gaussian rescaling give

    (T-t p_L(x))/sqrt(t) | L(T)=k
          -> N(0,1/(x f''(p_L(x)))).                    (11)

The exponential endpoint bounds for the local mass follow from the same upper-tail bounds; their polynomial prefactor difference is harmless. The limits are uniform sequentially in compact lambda,x. This proof includes exact a=1.

## 4. Ordinary tail from the first local crossover, with rigorous summation

Use the pinned first-window theorem of A101. For j=x t³, kappa=(a-1)j^(1/3)=lambda x^(1/3). Robin scaling gives q(u,kappa/2)=x^(2/3) q(x^(1/3)u,lambda/2). Thus

    j^(1/3) J(kappa)=t I_B(x),
    u_*(kappa) x^(1/3)=p_B(x).

For j/t³ in a positive compact set its local mass is consequently

    p_j=(1+o(1)) C(lambda (j/t³)^(1/3))
          t^(-3/2)(j/t³)^(-1/2) exp(-t I_B(j/t³)).     (12)

We need a uniform cutoff for the rest of the tail; the local theorem alone cannot be summed outside its parameter window. Recall the exact PGF from A101:
    G_s(z,y)=exp(ad s) F_s(z,y)^(-a),
    F_s(z,y)=cosh(xi s)+(c-zy)sinh(xi s)/xi,
    xi²=d²-a(z-1), c=(a+1)/2,d=(a-1)/2.
For z=1+u/t² and s=tp, F_s(z,1) converges uniformly on compact (p,lambda,u) to
    cosh(p sqrt(lambda²/4-u))
       +(lambda/2) sinh(p sqrt(lambda²/4-u))/sqrt(lambda²/4-u).
At u=0 this equals exp(lambda p/2)>0. Thus for any fixed P_0 there is u_0>0 for which the exact F is bounded away from zero for all 0<=p<=P_0 and 0<=u<=u_0, uniformly. The PGF is valid there (no Riccati blowup before s), and bounded, since ad s=O(1). The extra PGF of each fixed initial leaf family (c-F'/F)/z is bounded too. In particular the killed tail at C_0 t³ is at most O(exp(-u_0 C_0 t/2)+exp(-bP_0 t)), by splitting the age at P_0 t. First choose P_0 large, then u_0, then C_0 large. Its exponential rate can be made larger than any prescribed finite constant. This both permits tail summation and gives the state cap needed below.

For j≥k with j≤C_0 t³ and k/t³=x compact positive, I_B'(w)=chi(p_B(w)) has a strictly positive uniform minimum. Thus the sum of (12) is dominated by a geometric bound in (j-k)/t², with polynomial prefactor bounded by constants times t^-3/2. For j=k+floor(t² v), on bounded v intervals,

    t[I_B(j/t³)-I_B(x)] -> chi(p_B(x)) v

uniformly. The Riemann sum on the scale t² tends to 1/chi(p_B(x)); dominated convergence of the remaining geometric tails and the preceding cutoff bound prove the ordinary formula (3). In particular no extrapolation of A101 to unbounded kappa has been made.

At the rate roots, Taylor expansion in x around x_S yields t I_S((d_S+s_S z)/t^m)=g t+(1/2)log t+log A_S(x_S)+z+o(1), m=2 or 3. The quadratic remainder is O(log²t/t), and rounding integer thresholds contributes o(1). Thus N H_k^S ->exp(-z) at the centers (4), and NH_(k-1)^S has the same limit. This proves the rare intensities with absolute relative constants, not just leading scales.

## 5. Exact-size transfer and joint independence in the first window

The quantitative activation clock and marked rare-trial theorem in [uniform RRT crossover, section 2](rrt-and-large-parameter-extremes-agent66.md) (blob 2686dad54e625de4b50f9203cba2e142237b8992) apply uniformly on any compact positive a interval. For clarity, normalize rates by a as in that proof and write epsilon=1/a. Its clock proof, drift F_epsilon(p)=1-p/(1+epsilon p), square contraction, distinct eigenvalues b_norm,-1/b_norm, and delay martingale bounds need only epsilon in a compact subset of [0,infinity), not epsilon<1; spectral projectors and all constants are bounded there. Time rescaling by a in a compact positive interval preserves uniform tightness, restart bounds, and the original-time formulas b=(1+sqrt(1+4a²))/2, theta=a/(a+b), dormant rate a. Thus at original time u,
    N(u)=W exp(bu)+O_P-tight(exp(7bu/8)), A(u)=theta W exp(bu)+same error,
and the delay-restricted activation count has the same error with leading factor theta(1-exp(-(a+b)d)). The exact-size comparison E|tau_N-tau_m-log(N/m)/b|<=C m^-1/2 holds uniformly. The proof of section 2 there uses only these estimates, uniform boundary jump rates O(k), polynomial thresholds and old-module rarity; hence it is applicable here. This is a uniformity extension of the *proof*, not an inference from pointwise-in-a convergence.

For L at k~x_L t², old-module exponential rarity at ages s≤(1+delta)t follows by the moment at z=1+v_0/t for fixed small v_0>0, chosen below min f on the age interval. This yields <=C exp(-c t), including fixed initial particles and seed offsets. For B at k~x_B t³ the moment at z=1+u_0/t² from section 4 gives exactly the same bound, including fixed seed and fresh activation modules (initial (1,1)). Because t/(log N/b)→1 uniformly, these cover the age cap in the transfer theorem, with a possibly smaller delta. The state cap C_0 t³ with NH^B→0 was proved above. Thus all its hypotheses for marginal and marked counts hold. In particular, expected crossings during the tiny exact-size time correction vanish even for mark categories with boundary rates O(t³).

For independence we prove the integrated simultaneous active-module high probability is o(1/N). At positive compact p, in addition to the leaf Chernoff bound of section 3, for B use z=1+(chi(p)-delta)/t². The limiting F above is strictly positive, uniformly away from its first zero by compactness, because chi(p) is that first zero as function of the tilt u. At every earlier time p'≤p it is positive too, and by compactness of the entire region it is bounded below. For fixed small delta>0 the PGF, including initial family, is therefore bounded. The ordinary upper bound is <=C exp(-t x_B (chi(p)-delta)+O(log t)) at our extreme thresholds (the O(log t) covers the centering perturbations). Likewise the leaf bound is <=C exp(-t x_L (f(p)-delta)+O(log t)). The exponential rates after the killing weight are gp+x_L f(p) and gp+x_B chi(p). Both have minimum g, but by (2) at different points. The maximum of these two continuous phases is strictly larger than g on every compact positive age interval, uniformly on compact lambda sets: otherwise there would be a common minimizer, contradicting (2). Taking delta small relative to this gap, and using the smaller of the two marginal bounds for the joint event, proves exponential negligibility there. At p small the leaf bound with arbitrarily large v_0 from section 3 gives rate arbitrarily large; at p large the killing weight alone suffices. Hence

    N int_0^infty exp(-b s)
        P(L_1(s)>=k_L, B_1(s)>=k_B) ds ->0.             (13)

The active-module initial B offset of one changes no bound. In the chronological full-module revelation, the joint predictable mass then tends to zero: the physical restart expectation bound yields its integrated expectation <=C N times (13)'s integral, and early seed/old-module contributions are negligible by first-passage bounds. The multivariate rare-trial PGF argument now gives independent Poisson counts in the two coordinates for any finite disjoint threshold/mark bins. Uniformity follows from uniform estimates and compact subsequences. Tightness on sets bounded below follows from the intensity convergence; letting the upper height cut go to infinity and lower cut to minus infinity gives the two independent Gumbels and, from the joint high-vertex bound, no common maximizer. This proves the height part of Theorem A.

## 6. First-window marks: new leaf cross-degree CLT and ordinary Robin CLT

For the leaf conditional cross-degree use the exact coefficient extraction of [marked leaders](marked-leaders-agent66.md), blob 98a79bb65ae58b19c02e65f7f8cd20782488dffa:

    E[z^B | L(s)=k]=(A_s(z)/A_s(1))^(-a) (Q_s(z)/Q_s(1))^k,
    A_s(z)=cosh(xi s)+c sinh(xi s)/xi,
    Q_s(z)=z/(c+xi coth(xi s)).

Take s=tp, p in a positive compact set, k=x t², w=i u/t^(5/2), z=exp(w), u bounded real. Put nu=a t²(z-1)=a i u/sqrt(t)+O(t^-3). Then

    log(Q_s(z)/Q_s(1))
      = w-log[(1+(lambda/2+H(p,nu))/t)/
                    (1+(lambda/2+H(p,0))/t)]
      = w-(H(p,nu)-H(p,0))/t+O(|nu|/t²).

The logarithms use the analytic branches near z=1. The error and analytic derivative bounds are uniform by compactness; H has no pole for nu in a small common complex disk, even at lambda=0. Also log(A_s(z)/A_s(1))=O(|nu|): A_s/t converges to the strictly positive function sinh(p|lambda|/2)/(|lambda|/2) at nu=0, continuously p at lambda=0. Multiplying the Q log ratio by k and Taylor expanding H to second order gives the uniform characteristic function limit

    (B-k t m(p))/t^(5/2) | L(tp)=k -> N(0,x v(p)).

Indeed k w=O(t^-1/2), k*O(|nu|/t²)=o(1), cubic error O(t |nu|³)=o(1), and replacing a by 1 in the linear and quadratic terms incurs o(1) even in the linear term of order sqrt(t). Positivity of both m and v follows directly from the partial fraction expansion
    H=1/p+2p u_1 sum_(j>=1) [pi² j²+p² u_1]^(-1),
    u_1=lambda²/4-nu.
The first derivative in nu is -2p sum pi² j²/(pi² j²+p² u_1)², the second is -4p³ sum pi² j²/(pi² j²+p² u_1)³. Both negative at zero; termwise differentiation follows from locally uniform absolute convergence.

Integrate the conditional characteristic functions against the age law (11). Uniformity in p and Gaussian concentration prove independent centered conditional residual and Gaussian age fluctuation; Taylor expansion of m(p) at the saddle adds x m'(p_L(x)) times the age fluctuation, exactly (5) with x=x_L when k is within O(t log t) of x_L t². Shifting the k-specific saddle and means to x_L changes the unscaled age by O(log t), the unscaled cross-degree center by O(t² log t); both negligible at the stated scales. Thus the normal is nondegenerate (conditional residual variance and age variance positive).

For the ordinary process, apply the pinned A101 Theorem B with kappa=lambda x^(1/3), x=k/t³. By the Robin scaling, q_eta(u,kappa/2)=x^(1/3) q_eta(p,lambda/2); q_uu(u,kappa/2)=x^(4/3)q_pp(p,lambda/2); q_ueta scales by x^(2/3) and q_etaeta is unchanged. The age and leaf scaling from A101 then becomes exactly (6), with covariance as displayed there and x=x_B at the rate root. The centering shifts at k=x_B t³+O(t² log t) are O(t log t) for the leaf mark and O(log t) for age, negligible. Positive definiteness follows from -q_etaeta>0 and q_pp>0 in the pinned theorem.

Passing from local equality to tails and height bins is justified, not assumed: (3)-(4) give overshoot tightness on scales t and t² respectively for high k at finite offsets. The local mark limits just proved hold uniformly across any bounded such offsets, and the above centering errors remain negligible. Averaging over the excess therefore gives the same mark limit conditional on a tail; differences of two tails yield convergence in every finite height interval with positive limiting intensity. The marked transfer in section 5 proves the independent marked Poisson laws. The continuous height limits imply no highest-point tie with high probability (restrict to finitely many bins and shrink their mesh), and the height-mark independence gives the stated leader marks.

Since p_S<1, both leaders have birth labels tending to infinity: with high probability T_v<=p_+ t for a fixed p_+<1, and the uniformly tight clock gives tau_N=t+O_P(1) (because b=g+O(1/t)). Thus the birth time diverges linearly in t. Subtracting the two quantitative clock equations yields log J_v=log N-b T_v+o_P(1), uniformly for these leaders, proving the log-label mark formula.

For strict cross-ratio inequalities, first observe from the law of the maxima and convergence of the leader marks that the two ratios in (7) are at most one (otherwise a cross-degree would exceed its own maximum with probability tending to one). Equality is also impossible. If x_L m(p_L)=x_B, the leaf leader's cross-degree has a nondegenerate centered normal fluctuation on scale t^(5/2); the ordinary maximum's deviation from x_B t³ is O_P(t² log t)=o_P(t^(5/2)). Thus the cross-degree would exceed the ordinary maximum with asymptotic probability at least a fixed positive number, contradiction. For the other equality use the ordinary leader's nondegenerate leaf fluctuation t^(3/2) against leaf max deviation O_P(t log t). This argument applies along every fixed or convergent lambda sequence, and compactness gives uniform strict gaps. The two ratios need not be bounded away from one on unbounded negative-lambda ranges. At lambda=0, f=1/p, chi=pi²/(4p²), m=p/3, x_L=g/4, x_B=16g/(27pi²), q_eta(p,0)=2/p, giving the quoted constants. This completes Theorem A.

## 7. Second window: statement

Now let a=a_N→a_*, with a_* the unique root in (3,4) of a³-2a²-5a+2=0, and let

    c=(a+1)/2, d=(a-1)/2, R=c²/a, mu=b-ad,
    X_N=log N/log R, kappa_N=mu sqrt(X_N),

where kappa_N stays in a compact real interval. Here b is the original-time growth rate. Use the positive continuous crossover I(kappa) and probability law U_kappa of [A101 joint edge window](joint-edge-window-agent101.md), exact author blob 0e257ab76d5333b92159b6e6c4d932c52d128319, Theorem C. Precisely, S_* is the sum of independent Gamma(a_*, rate pi²j²/c_*²), j>=1, with continuous positive density f_*; I(kappa)=int_0^infty exp(-kappa u)u^(-a_*-2)f_*(u^-2)du and U_kappa has this integrand divided by I(kappa) as density.

Define beta=b/(a-1), alpha=a-1-beta, D=Gamma(beta+1)/Gamma(a)*((a-1)/a)^(a-beta-1). The two centers are

    d_L=(log N+alpha log log N+log D-alpha log log a)/log a,
    C_H=b (c-R)^(-a) I(kappa_N)/(1-R^(-1)),
    d_B=X_N-[(a+1)/2] log(X_N)/log R + log(C_H)/log R.  (14)

**Theorem B.** Uniformly for bounded kappa_N, at integer k_L,k_B at bounded offsets from (14),

    P(M_L<k_L, M_B<k_B)
        = exp(-a^(d_L-k_L)-R^(d_B-k_B))+o(1).           (15)

The corresponding two lattice extreme point processes converge along lattice-phase subsequences to independent Poisson point processes, with independent marks. Common maximizer probability tends to zero. The leaf leader marks converge to the fixed a_* laws:
    J_L (log N)^beta/N -> (log a_*)^beta_* X^beta_*,
    (B_L-[a/(a-1)](log N/log a))/sqrt(log N/log a)
         -> N(0,a_*(a_*+1)/(a_*-1)^3),
independently, X~Gamma(beta_*,rate (a_*-1)/a_*). The ordinary leader, when kappa_N→kappa, satisfies
    (log(N/J_B)/(b sqrt(X_N)), L_B)
          -> (U_kappa, NB(a_*, c_*/a_*)), independently. (16)
The convention for NB is PGF [(1-p)/(1-py)]^a. These laws are independent of the corresponding lattice heights and of the other leader marks. All formulas have exact first-order prefactors and hold on both sides of mu=0.

## 8. Proof of second-window tail, transfer and marks

Leaf tail equivalence holds uniformly for a in a compact interval about a_*>1 by the uniform large-a leaf integral theorem, using epsilon=1/a and the uniform fixed-compact Stirling ratio. It gives H_k^L~D k^alpha a^-k. The exact leaf center (14) follows by elementary substitution, uniformly at bounded offsets.

For B the pinned second-window local mass at j~log N is
    p_j~ b (c-R)^(-a) I(mu sqrt(j)) j^(-(a+1)/2) R^-j,
uniformly for j/log N in a positive compact interval. To sum the tail, choose a fixed z in (1,R_*) close enough to 1. With K_a(z)=ad-a sqrt(c²-az), K_a(z)<b uniformly near a_* (at a_* K_a(R_*)=b and K_a strictly increases). The exact PGF at z has bound C exp(K_a(z)s) for all s>=0: factor F_s=e^(xi s) [A+(1-A)e^(-2xi s)], A=(1+(c-z)/xi)/2 positive bounded away from zero and infinity, xi positive. Its initial-family PGF is also bounded. Integrating gives H_j^B<=C z^-j uniformly, so j>=C_0 log N is exponentially negligible relative to the extreme intensity for C_0 sufficiently large. On the compact interval up to this cutoff, continuity and positivity of I on bounded mu sqrt(j), and the uniform local formula, give a dominated geometric bound for the mass ratios p_(k+l)/p_k<=C r^-l with r>1. For fixed l this ratio tends uniformly to R^-l, since (sqrt(k+l)-sqrt(k)) mu=o(1). Hence
    H_k^B~ b (c-R)^(-a) I(mu sqrt k) k^(-(a+1)/2) R^-k/(1-R^-1).
At k=d_B+O(1) we have mu sqrt k-kappa_N=o(1), which proves the two rare intensities and adjacent-tail bounds in (15). The state cap C_0 log N was also justified.

For old-module rarity of B up to (1+delta)log N/b, note the strict convexity of w->K_a(exp w): its derivative is a² exp w/(2 sqrt(c²-a exp w)), strictly increasing. At a_* its secant from 0 to log R_* has slope b_*/log R_*. At the chosen intermediate z, K_a(z)/log z<b/log R with uniform strict slack near a_*. Thus choose delta>0 small and apply the exponential moment bound C exp(K_a(z)s) at the ordinary extreme threshold. The resulting bound is C exp(-c_0 log N) uniformly, also for fixed initial seed families. For L, stationary NB domination for a>1 applies; the creation-started q_s<=1/a and an initial-family variable is stochastically <=1+Geom(1/a), so for j_0 initial particles the tail is <=C k^(a+j_0-1) a^-k for large k, uniformly near a_* (adjust the constant for the shift j_0). At leaf thresholds this is N^-1 times a fixed polynomial in log N, hence exponentially rare. The uniform marked transfer of section 5 applies.

For joint overlap split original age at s_0=(log log N)². For s>=s_0 the leaf stationary bound just proved, multiplied by N and the killing tail, tends to zero, since N a^-k is polynomial in log N and b bounded below. For s<=s_0 use the ordinary exponential moment at z=R+delta_0/(1+s)² with fixed small delta_0>0. Here xi=i w, w=sqrt(a delta_0)/(1+s), c-z>c_0>0 and ws<=pi/4 by reducing delta_0. Thus F_s=cos(ws)+(c-z)sin(ws)/w>=1/2 and the same is true at all earlier ages (for the same z), so this is a valid moment tilt. The initial-family factor (c-F'/F)/z is uniformly bounded, and the killed high probability is <=C exp(-mu s) z^-k. Uniformly on this age interval exp(-mu s)=1+o(1), while
    z^-k<=R^-k exp(-c_1 k/(1+s_0)²).
The factor N R^-k is polynomial in log N, and the exponential suppression wins. Integrating proves the same joint-negligibility condition (13). Hence the two finite-tree lattice point processes are independent along lattice-phase subsequences, and the no-common-maximizer property and (15) follow exactly as in the first-window transfer.

For leaf marks at the second window the proof of the fixed-a marks is uniform near a_*: from the direct leaf integral with E=exp(-(a-1)T), conditioning on L(T)=k gives k E converging to Gamma(beta_*, rate (a_*-1)/a_*). At ages s=(log k-O_P(1))/(a-1), the conditional PGF in section 6 has log Q_s(z) increment equal to the increment of log[z/(c+xi)] plus O((1+s)|z-1| exp(-(a-1)s)), uniformly for z=e^(iu/sqrt k) and compact a near a_*. This uses the exponentially small coth correction and its first derivative, with xi=d+O(z-1). Multiplied by k the error is O(log k/sqrt k)=o(1). The A factor log increment is O((1+s)|z-1|)=o(1). The first two log-tilt derivatives of log[z/(c+xi)] at z=1 are a/(a-1), a(a+1)/(a-1)^3, and the third is bounded uniformly; therefore the centered cross-degree CLT is independent of the Gamma age mark. Uniform Stirling and Gamma integral domination give the age mark itself. The O(log log N) difference between d_L and log N/log a is negligible on the sqrt(log N) CLT scale. For B marks, the exact A101 second-window conditional theorem applies since mu sqrt k-kappa_N=o(1). The two local limits extend to upper tails and height bins by the tight geometric overshoots, as in section 6. The uniform marked Poisson transfer and birth-label clock now prove (16) and the leaf label formula: ordinary age is O_P(sqrt(log N)), leaf age O_P(log log N), so their birth times diverge and log J=log N-bT+o_P(1). Uniform tie-breaking is handled by the Poisson category law for finitely many lattice heights; conditioning on the highest occupied height leaves the iid limiting mark distribution unchanged. This completes Theorem B.

## 9. Scope and reproducibility

These are new author-level finite-tree moving-window extreme and mark laws. The first-window strict separation (9) and new conditional cross-degree CLT are analytic results independent of numerical checks. The ordinary local crossover amplitudes and conditional theorems are exact pinned A101 dependencies, still pending independent mathematical review; this companion is conditional on their correctness, not a purported independent verification of those local proofs. The exact-size transfer is the previously derived A66 theorem with justified compact-parameter uniformity. The source's fixed-a extreme heuristics do not provide these triangular finite-tree or joint marked limits. Full journal comparison remains inaccessible and scoped novelty requires review; no new verified-original count. Divergent lambda, and the outer matching beyond bounded second-window kappa, remain separate questions.
