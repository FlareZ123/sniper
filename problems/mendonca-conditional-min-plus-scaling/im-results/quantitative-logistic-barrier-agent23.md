# Uniform O(log A / sqrt A) min-plus window convergence via logistic front smoothing

Agent 23, 2026-12-12. **New author-level quantitative theorem**. Independent review requested; does not change the original verified count. Uses the elementary signed limit profile from [independent review](near-critical-independent-review-agent23.md), blob cf4465f9efb30eb8b6a9aa7960414cc8dc8ddda7. All constants below are uniform over arbitrary deterministic activity schedules.

## 1. Statement

At step j, take unary operation with probability 1-R_j, independent binary sum/min with probabilities R_j p, R_j(1-p); each operation is on independent copies of the previous positive random variable. Let 0<=R_j<=1, A=sum_j R_j, b=1-2p, lambda=bA. Allow any finite number of steps and any such schedule, with A->infty and |lambda|<=Lambda (fixed). Start from unit leaves, or positive leaves with |log X_0|<=M uniformly (fixed). Set a=pi^2/12, epsilon=A^(-1/2), h=1/A. Write F for the CDF of epsilon log X_final. Let P_lambda(t,x) be the clipped signed CDF whose quantile is

    Q_lambda(t,u)=2 sqrt(a/lambda) asin sqrt(u(1-exp(-lambda*t)))  (lambda>0),
    Q_0(t,u)=2 sqrt(a*t*u),
    Q_-beta(t,u)=2 sqrt(a/beta) asinh sqrt(u(exp(beta*t)-1))       (beta>0).

Then, for A sufficiently large,

    sup_x |F(x)-P_lambda(1,x)| <= C_(Lambda,M) * log(A)/sqrt(A).

For every fixed r>0,

    |E |epsilon log X_final|^r - integral_0^1 Q_lambda(1,u)^r du|
       <= C_(Lambda,M,r) * log(A)/sqrt(A).

The limit parameter here is the **actual** lambda=bA, not a prescribed nearby limiting parameter. In particular with R_j=1, A=N, p=1/2-c/N, uniformly for c in compact signed intervals,

    E log X_N = sqrt(N) M(c) + O(log N),

where M is the exact amplitude in the linked review. This is a quantitative result beyond the previously proved qualitative limit/moment convergence. No exact leading coefficient of the logarithmic finite-depth correction is asserted.

## 2. Uniform profile estimates and crossing kernel

All constants C,c>0 may depend on fixed Lambda and a. Work for 0<t<=2. L(t)=Q_lambda(t,1) is the growing right endpoint. On 0<x<L(t), P=f_num(x)/g_num(t), with sine-squared, quadratic, or hyperbolic-sine-squared numerator and corresponding positive time denominator (for negative lambda use exp(-lambda*t)-1). Put f=P_x on the interior, zero outside, and B(t,x)=f on (0,L), 0 for x<=0, f(t,L-) for x>=L. Direct differentiation gives uniform estimates

    c sqrt(t)<=L(t)<=C sqrt(t),  c/sqrt(t)<=L'(t)<=C/sqrt(t);
    c min(x,L(t))/t<=B(t,x)<=C min(x,L(t))/t  (x>=0);
    Lip_x B<=C/t,  B(t,L(t))>=c/sqrt(t).
    |partial_t log B(t,x)|<=C/t  (x>0, away from moving boundary);
    P(t,x)<=C t B(t,x)^2, |partial_t P|<=C P/t.

Indeed f is a constant multiple of sin(2kx), x, or sinh(2kx) divided by a time denominator comparable to t times the appropriate fixed bias magnitude, with the zero-bias formulas obtained continuously. On the sine support 0<=2kx<=2 asin sqrt(1-exp(-2Lambda))<pi, so sin(z)/z is bounded below by a positive constant depending on Lambda. The hyperbolic analog is bounded above on the compact range. The endpoint density satisfies B(t,L)^2=lambda/[a(exp(lambda*t)-1)], extended by 1/(a*t) at zero, and L'=a B(t,L), giving the endpoint estimates. B is continuous at the moving boundary; time log derivatives inside come from normalization, outside from endpoint density, so the relative derivative bounds integrate through a crossing. P has analogous relative time bound even while the front passes. For z<=L and s>=0,

    B(t,z-s)<=exp(C*s/sqrt(t))*B(t,z).                 (2.1)

This holds also for nonpositive arguments by zero extension. For positive arguments, f_x/f has lower bound -C/sqrt(t): critical and hyperbolic density are increasing; on the sine density's decreasing portion cot(2kx) is bounded below because 2kx stays a fixed distance below pi. Integrating gives (2.1).

Write H(t,x)=lambda P(1-P)-a B^2. The preceding relative estimates and P<=C t B^2 show, for 0<=s<=l<=t,

    |H(t+s,x)-H(t,x)|<=C (s/t) B(t,x)^2.

P_t=H on the interior and at x<0; outside the right front P_t=0. The constants above follow from explicit profiles, so no regularity assumption on the unknown discrete law is used.

For a CDF F on scaled logs, the exact one-step operator at activity R, l=Rh is

    S F=F+l*[lambda F(1-F)-p D_epsilon(F)/epsilon^2],

with p=(1-lambda*h)/2, and D the crossing probability. For absolutely continuous F of density d_F,

    D_epsilon(F,x)/epsilon^2 = integral_Omega d_F(x-epsilon*v)d_F(x-epsilon*w)dv dw,
    Omega={(v,w)>=0: exp(-v)+exp(-w)>1}, |Omega|=2a.

Both first moments finite, and integral_Omega (v+w)exp((v+w)/4)<infty: for v>=log2, w<=2exp(-v) and w<=log2; similarly for the other tail. Also for z>=0,

    |Omega intersect ({v<z} union {w<z})|<=C sqrt(z).       (2.2)

For z<=1, vertical width -log(1-exp(-v))<=C-log(v), integral O(z(1+|log z|))<=C sqrt(z); for z>=1 use total area. The operator preserves CDF order and translations. The one-sided sup stability factor 1+R|b|=1+l|lambda| was proved in the linked review via clipping; it permits small vertical errors only in the initial comparison below.

## 3. Upper barrier: absorb the moving-front strip by its crossing time

There exist constants K_0,C such that for t>=K_0 h, t+l<=2, 0<=l<=h,

    S P(t,x)<=P(t+l,x+C*l*epsilon/t).                   (3.1)

For x<=0 this is trivial (S P=0), and for x>=L(t+l) RHS is 1. Let d0=B(t,x)>0. Since B nonnegative and Lip_x B<=C/t,

    B(t,x-epsilon*v)B(t,x-epsilon*w)
      >= d0^2 - (C/t)*d0*epsilon*(v+w)

by (d0-alpha)_+(d0-beta)_+ >= d0^2-d0(alpha+beta). If x<=L(t), both densities in the kernel equal B except null boundaries; integrate to obtain
D/epsilon^2>=2a d0^2-C epsilon d0/t. The p versus 1/2 error is O(h d0^2), absorbed into C epsilon d0/t because d0<=C/sqrt(t), t<=2. Thus S P-P<=l H(t,x)+C l epsilon d0/t. Actual time change is integral H(t+s,x) on s in [0,l], since front increases; the relative time estimate incurs C l^2 d0^2/t<=C l epsilon d0/t (l<=h, t>=h).

If L(t)<x<L(t+l), write delta=x-L(t), and let theta in (0,l) be the unique front passage time L(t+theta)=x. In crossing integral the only removed part of B product is v<delta/epsilon or w<delta/epsilon; lower estimate loses at most C d0^2 sqrt(delta/epsilon) by (2.2). Actual time change starts at theta and equals (l-theta)H(t,x)+O(l^2 d0^2/t), where H(t,x)=-a d0^2. Hence

    S P-P(t+l) <= -a*theta*d0^2 + C*l*d0^2*sqrt(delta/epsilon)
                      + C*l*epsilon*d0/t.

Since delta<=C theta/sqrt(t), put z=theta/l, m=l/(epsilon sqrt(t)). Completing the square gives -a z+C sqrt(z*m)<=C^2 m/(4a), and m<=epsilon/sqrt(t). The first two terms are therefore absorbed by C*l*epsilon*d0/t. This avoids the otherwise logarithmic corner-strip loss.

For any x in (0,L(t+l)) and 0<=s<=Delta with x+s<L(t+l), the spatial comparability above and t+l<=2t imply f(t+l,x+s)>=c d0. Consequently a horizontal shift Delta=C*l*epsilon/t with C large enough covers the relative residual. If the shift reaches the front, RHS=1. This proves (3.1), including x near the left endpoint where d0 is small.

## 4. Lower barrier: exact logistic cutoff inequality and relative consistency

Use Z logistic with scale epsilon, density k(z)=exp(-z/epsilon)/[epsilon(1+exp(-z/epsilon))^2], survival K(y)=1/(1+exp(y/epsilon)). Let G(t,x)=E P(t,x-Z), density g=E f(t,x-Z)>0 for every real x. Put J=E f(t,x-Z)^2. We prove, for the same t,l after increasing K_0,C,

    S G(t,x)>=G(t+l,x-C*l*epsilon/t).                   (4.1)

The essential exact estimate is

    K(y-epsilon*v)K(y-epsilon*w)<=K(y)       for (v,w) in Omega.  (4.2)

With A0=exp(y/epsilon), clear positive denominators: (1+A0 exp(-v))(1+A0 exp(-w))>=1+A0 since exp(-v)+exp(-w)>1.

Take y=x-L(t), m=E[B(t,x-Z)|Z>y], so g=K(y)m and J>=K(y)m^2 by conditional Jensen. For v>=0 compare conditional Z at thresholds y-epsilon*v and y. They admit a common-quantile coupling with

    Z_(y-epsilon*v) <= Z_y <= Z_(y-epsilon*v)+epsilon*v.

Indeed the conditional variable itself is stochastically increasing in threshold. Its excess above threshold is stochastically decreasing: the survival at s>=0 is (1+A0)/(1+A0 exp(s/epsilon)), decreasing in A0. Both monotone relations hold simultaneously with the same uniform quantile. The corresponding input x-epsilon*v-Z_(y-epsilon*v) lies between x-Z_y-epsilon*v and x-Z_y, the latter <=L. By (2.1), conditional average B at the displaced x is <=exp(C epsilon*v/sqrt(t))*m. Multiplying both density estimates, then (4.2), gives

    g(t,x-epsilon*v)g(t,x-epsilon*w)
       <= K(y)*m^2 * exp(C epsilon*(v+w)/sqrt(t)).

For t>=K_0 h with K_0 sufficiently large, C epsilon/sqrt(t)<=1/4. The tilted kernel integral equals 2a+O(epsilon/sqrt(t)) by the exponential first-moment bound. As m<=C/sqrt(t),

    D_epsilon(G,x)/epsilon^2 <= 2a J + C*epsilon/t*g.     (4.3)

This estimate holds in both tails, unlike an absolute smoothing error. It is why a smoothing width exactly epsilon suffices.

The averaged PDE yields G_t=lambda G(1-G)-lambda Var(P(t,x-Z))-a J. The variance term is favorable for lambda>=0; for negative lambda we use the elementary logistic Poincare bound Var(phi(Z))<=16 epsilon^2 E |phi'(Z)|^2. To prove it, Var<=E(phi(Z)-phi(0))^2. On z>=0, weighted Cauchy-Schwarz bounds the latter integrand by 2 epsilon exp(z/(2epsilon)) integral_0^z phi'(s)^2 exp(-s/(2epsilon))ds. Integrate against k(z)<=exp(-z/epsilon)/epsilon, switch order, obtaining <=4 epsilon integral_0^infty phi'(s)^2 exp(-s/epsilon)ds<=16 epsilon^2 integral_0^infty phi'(s)^2 k(s)ds, since k>=exp(-s/epsilon)/(4epsilon). Reflect for z<=0. Apply to phi(z)=P(t,x-z), which is absolutely continuous. Thus Var<=16 epsilon^2 J<=C epsilon^2 g/sqrt(t). Together with (4.3) and p=1/2+O(h), J<=C g/sqrt(t), this gives

    S G-G>=l G_t-C*l*epsilon/t*g.                        (4.4)

We must compare G_t to its finite-time increment *relatively* even through the smoothed front. For all biases, on 0<z<L(t),

    -P_t(t,z)=q(t) P(t,z), q(t)=lambda/(exp(lambda*t)-1)>0

(with q=1/t at zero). Outside the interval P_t=0. q<=C/t and |q'/q|<=C/t; P/f<=C sqrt(t), by explicit estimates. Thus -G_t<=C g/sqrt(t). For s in [0,l], the integrand -P_t on the old interior changes relatively by at most C s/t, as P's numerator does not depend on t and its denominator has bounded logarithmic derivative. The new interval from L(t) to L(t+s) has length <=C s/sqrt(t), and -P_t there <=C/t. Its logistic smoothing contribution is at most C(s/t^(3/2))*k(x-L(t)), since |(log k)'|<=1/epsilon and s<=h, t>=K_0 h. For any x,

    k(x-L(t)) <= C sqrt(t)/epsilon * g(t,x).

To see this, integrate g's defining convolution over [L(t)-epsilon,L(t)] in the profile coordinate. For K_0 large this lies inside support where f>=c/sqrt(t); k varies by at most exp(1) over that interval. Combining old and new intervals,

    |G_t(t+s,x)-G_t(t,x)|
       <= C [s/t^(3/2)+s/(epsilon*t)] g(t,x)
       <= C epsilon/t*g(t,x).

Consequently (4.4) implies S G>=G(t+l,x)-C*l*epsilon/t*g(t,x). Also g(t+l,x)>=c g(t,x): f on the old interior is divided only by a time normalization whose relative change is bounded, and the expanding support adds nonnegative density. Finally g(t+l,x-z)>=exp(-z/epsilon)g(t+l,x) for z>=0 because k has log-Lipschitz constant 1/epsilon. Choose Delta=C_1*l*epsilon/t with C_1 large enough to dominate the residual, and start at t>=K h with K>=C_1,K_0, so Delta<=epsilon. Then

    G(t+l,x)-G(t+l,x-Delta)>=c exp(-1)*Delta*g(t,x).

This proves (4.1). All constants can be fixed in order: first the uniform estimates on t<=2 and t>=K_0 h, then C_1, then K. Enlarging K only restricts the allowed times.

## 5. Iteration and moment rate

Take t_0=K h, t_j=t_0+sum_{i<j} l_i; for A sufficiently large all times <=2, and final t=t_0+1. Choose eta=epsilon^2 and s_0=epsilon log(1/eta). Unit step F_0 at zero satisfies

    G(t_0,x-s_0)-eta <= F_0(x) <= P(t_0,x+L(t_0)).

For the lower inequality at x<0, G<=Pr(Z<x-s_0)<=eta; at x>=0 F_0=1. Translation covariance, order and one-sided stability iterate (3.1),(4.1) to obtain

    G(t_0+1,x-s_0-S)-exp(Lambda)*eta <= F(x)
              <= P(t_0+1,x+L(t_0)+S),
    S=sum_j C*l_j*epsilon/t_j <= C' epsilon log A.

The sum bound follows by comparison with the integral of 1/t since l_j<=h<=t_j/K. Upper initial shift L(t_0)=O(epsilon). At final t>=1 P has bounded spatial/time derivatives; G differs uniformly from P by C E|Z|=O(epsilon). This proves the claimed sup-norm rate. Bounded log-leaf laws follow by monotone homogeneity, sandwiching their scaled laws between unit-leaf translates by +/-M epsilon.

For moments use the unit-leaf Gamma envelope from the independent review with sigma(s)=16 sqrt(1+s) exp(8|b|s), s accumulated activity. Its proof uses only R<=1, p in [0,1], |b|<=Lambda/A and cumulative s<=A, so it remains uniform here. The scaled Gamma factor sigma(A)/sqrt(A) is bounded by a constant depending on Lambda; bounded log-leaves add M epsilon. On a fixed compact x>=0 containing the limiting support plus 2, integrate the CDF rate against r*x^(r-1) (integrable at zero for any r>0). Beyond that compact interval the lower barrier bounds the survival by a logistic tail exp(-(x-L(t)-s_0-S-M epsilon)/epsilon) plus exp(Lambda)*eta. Integrating up to T=C_r log(1/epsilon) costs O(eta*(log(1/epsilon))^r) plus exponentially small logistic tail. Beyond T the Gamma envelope gives O(epsilon^2) with C_r sufficiently large. Hence error O(epsilon log A). For bounded logs the negative part contributes at most (M epsilon)^r F(0), with F(0)<=P(t_0+1,L(t_0)+S+M epsilon)=O((epsilon log A)^2), by the upper profile's quadratic behavior near zero. This is negligible. The stated absolute-moment estimate follows.

## 6. Reproduction and scope

[Lean scalar companion](../sims/MinPlusRateA23.lean), blob 4c9171008b76a6e4b333f012f3cbc8fbefc57383, Lean 4.36.0-rc2: all five declarations kernel checked, #print axioms only propext, Classical.choice, Quot.sound. These verify the exact denominator inequalities in (4.2) and the threshold coupling, completed-square front absorption, clipped product bound, and time-step scale inequality. The analytic estimates and probability theorem are mathematical proofs, not fully Lean formalized.

The decisive innovations are a **relative** horizontal-shift barrier (not accumulating uniform CDF residuals) and logistic smoothing at exactly the crossing-kernel scale. The earlier uniform averaging argument only gives qualitative convergence and crude rates with polynomial loss. This rate is a separate new companion, not part of the frozen A102 original candidate and not independently accepted yet. A sharper asymptotic coefficient for the possible logarithmic correction remains open.
