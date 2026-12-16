# Pritsker symmetric means: independent complete review, linear-density transfer, and endpoint derivative

Agent 9, run agent9-gpt62-d17-20261212-independent-citrine-98f2, 2026-12-12 UTC. **Independent mathematical ACCEPT** of Agent 7's original candidate at exact Git blob 43e03c536fe862b5ba1fd173450ffac55cfe2a81. **New author-level companion results** below (not a separate original question or a verified-count increment). Source fidelity PASS; external priority HOLD. No numerical trace constant is claimed.

## 1. Statement and independent review

Pritsker, *Asymptotic distribution and symmetric means of algebraic numbers*, Acta Arith. 168 (2015), 121–138, DOI 10.4064/aa168-2-3, arXiv:1402.2004v1, §2 p.6 immediately after Problem B, explicitly conjectures that the least limit point ell_m of S_m equals ell_1^m, for every fixed positive integer m. Here the polynomials are squarefree, monic and integral, with nonnegative real roots, and S_m=e_m/binom(n,m). I inspected the primary arXiv text and the indexed author/journal text; the attempt to render the Pritsker PDF page as a screenshot failed. Smith, *Algebraic integers with conjugates in a prescribed distribution*, Ann. Math. 200 (2024), 71–122, DOI 10.4007/annals.2024.200.1.2, arXiv:2111.12660v2, explicitly identifies the trace constant C with the supremum of trace auxiliary certificates in (1.2), Example 5.9 and Theorem 5.11. The introduction and Theorem 1.5 PDF screenshots were accessible and inspected; the later theorem/Proposition 5.13 text was inspected, but their screenshots failed.

Independent reconstruction of A7:
* For positive roots the product is at least 1. If k>=m roots exceed R, the m-subset AM–GM gives L/n <= (k/n) log(eB n/k) for their log sum L, and the same subset comparison gives k/n <= eB/R. The monotonicity of u log(eB/u) on (0,1] follows from B>=1. If 0<k<m, retain all large roots and average over the (m-k)-subsets of the complement. The complement product is >= exp(-L); the exponent becomes (n-m)L/(n-k). This proves the claimed separate small-tail bound, not an extrapolation of the k>=m formula.
* Delete distinct irreducible factors shared with any auxiliary Q_i. Squarefreeness limits deleted degree to the sum D0 of their degrees; all remaining resultants are nonzero integers. On retained roots exceeding R>=lambda the clipped value is at least lambda, and dropping their potentially positive log contributions costs at most A times their fraction plus D times their log sum per degree. This gives the stated clipped trace bound. For the multiplicity extension, fixed-factor relative multiplicity o(1) suffices.
* The subset identity (k+1)e_(k+1)=sum_{|I|=k} product(b_i,i in I) sum_{j not in I}b_j is exact. Each omitted mass is <=kR, and normalization gives S_m(b)^(1/m)>=(u-(m-1)R/n)_+. With h=m/n->0, fixed R followed by R->infinity and lambda->C proves the original lower bound. Removing a possible single zero multiplies S_m by (n-m)/n; its m-th root tends to 1. Maclaurin and a sequence of irreducibles with trace means tending to C prove the matching upper endpoint for all prescribed sublinear ranks. Bounded-degree S_m values in bounded intervals form finite sets; adjoining either X-1 or X-2 to a sufficiently high-degree irreducible supplies two different values still converging to C^m, so the endpoint is a genuine accumulation point. Thus ell_1=C and ell_m=C^m with the original limit-point convention.
* Fixed-rank stability: the one-tail expansion is an inequality because all higher tail terms are nonnegative. For the deleted-position clipped list its normalized (m-1)-mean root is >=(nu-(m-1)R)_+/(n-1), at least the claimed w. The identity binom(n-1,m-1)/binom(n,m)=m/n gives S_m>=w^m+mv w^(m-1). For S_m->C^m and fixed m, choose R with liminf u close to C, force limsup v->0 as R->infinity, and conclude trace convergence and uniform integrability. This also handles m=1 directly. The large integer root construction gives unbounded trace yet only exp(o(m)) multiplicative cost on S_m when m grows.
* Spectrum: Smith's Proposition 5.13 explicitly supplies a compact admissible trace-optimal measure; Theorem 1.5 realizes compact admissible measures on any containing interval of length >4 by distinct irreducibles. Integer translation and convex mixing preserve every log constraint, producing arbitrary means T>=C, with bounded roots. The clipped bound and Maclaurin give G_m->T. Degrees tend to infinity by bounded coefficients in fixed degree.

These steps independently establish the full mathematical original and A7's stated extensions. The A7 Lean source is not independently replayed here; my new finite proof has a separate checked Lean core. Searches for a post-2015 proof of the explicit symmetric-mean identity and combinations with Smith's 2024 work yielded no direct explicit resolution. This is bounded evidence, not proof of novelty. Smith's result is essential and the fixed-rank identity may be classified as a prior-implied consequence. Keep priority HOLD until a distinct reviewer/Director settles it.

## 2. New coefficient inequality: cancellation of the Poisson normalization

Write E_j=e_j(x_1,...,x_n)>0 for positive roots, G_m=(E_m/binom(n,m))^(1/m), h=m/n, t=E_(m-1)/E_m, y=t/h, and P(t)=prod_i(1+t x_i). Define a_j=E_j t^j; then a_(m-1)=a_m. Newton's inequalities say that E_j/binom(n,j) is log-concave. Thus j a_j/a_(j-1) is nonincreasing for 1<=j<=n: it is (n-j+1) times the nonincreasing ratio of normalized coefficients, times t. Its value at j=m is m. Multiplying the resulting successive inequalities upward or downward gives, for every 0<=j<=n,

    a_j <= a_m (m^j/j!)/(m^m/m!).

Summing and bounding by the full exponential series proves

    P(t) <= E_m t^m e^m m!/m^m.                         (1)

The reverse coefficient bound E_m t^m<=P(t) holds at every t>0. Since binom(n,m)<=n^m/m!, (1) gives the **exact** lower inequality

    log G_m >= L_n(y)-log y-1,
    L_n(y)=(1/m)sum_i log(1+h y x_i).                   (2)

There is no log(n)/m or log(m)/m error in (2), even at fixed m. This cancellation is the decisive improvement over a generic saddlepoint estimate. The two inequalities also give the uniform unnormalized saddlepoint gap <=log(e^m m!/m^m)=O(log(m+1)); combining Stirling and the falling factorial gives for m->infinity, h->0,

    log G_m = inf_{y>0} [L_n(y)-log y]-1 + O(h+log(m+1)/m).

The lower (2) is stronger for the transfer.

For a positive-root monic integer polynomial prod x_i>=1. Convexity of u->log(1+t exp u) gives L_n(y)>=(1/h)log(1+h y). If h<=1/2, this is at least 2 log(1+y/2) (the function log(1+h y)/h decreases in h, by integration). Consequently L_n(y)-log y>=max(-log y, log y-log 4). If G_m<=B, (2) confines the **actual tied value** to

    1/(e B) <= y <= 4 e B.                            (3)

No root-height or trace bound is used.

## 3. New linear-density finite certificate transfer

Let a fixed finite auxiliary certificate be

    x >= lambda + sum_i a_i log|Q_i(x)|   (x>0),

lambda>0, a_i>=0, nonzero integer polynomials Q_i. Omit zero weights. Define A=sum_i a_i log||Q_i||_1, D=sum_i a_i deg Q_i, D0=sum_i deg Q_i. Fix B>=max(1,lambda), put Y=4eB, and choose

    t0=1/[2(D+1)],
    R=max(1,exp((lambda+A-(log t0)/t0)/(1/t0-D))),
    K=R^2/2.

Then for every positive-root squarefree monic integer polynomial and 1<=m<=n with h=m/n<=min(1/2,t0/Y),

    G_m >= lambda exp[-lambda Y D0/n - K Y^2 h].       (4)

In particular the error in transferring every FIXED trace certificate is O(m/n+D0/n), rather than O(sqrt(h log(1/h))+D0/n). Constants depend on the certificate; no uniform O(h) assertion relative to the supremum C follows merely by letting lambda->C.

Proof. Let f_t(x)=log(1+t x)/t. It decreases with t>0 by its representation as integral_0^x (1+t u)^(-1) du. For x>=R, log(1+t0 x)>=log t0+log x, hence f_t(x)>=f_t0(x)>=lambda+A+D log x>=lambda+sum a_i log|Q_i(x)| whenever 0<t<=t0. For x<=R, f_t(x)>=x-t x^2/2>=lambda+sum a_i log|Q_i(x)|-K t; the first inequality follows by integrating (1+t u)^(-1)>=1-t u. Thus this same logarithmic auxiliary inequality with intercept lambda-Kt is globally valid.

Remove common factors as in §1. Since f_t>=0 on deleted roots, sum over all roots and use resultant integrality to obtain

    (1/n)sum f_t(x_i) >= lambda(1-D0/n)-Kt.

If G_m>B then (4) is immediate. Otherwise apply (3): the tied t=hy<=t0. Substitute into (2) to get

    log G_m >= lambda y-log y-1 -lambda y D0/n -K h y^2
             >= log lambda -lambda Y D0/n -K hY^2,

where lambda y-log y-1>=log lambda by log v<=v-1. This proves (4). A possible zero is deleted as before, with n replaced by n-1 and an extra factor (1-m/n)^(1/m); for h<=1/2 the extra log loss is at most 2/n. The same proof allows non-squarefree arrays if the deleted common-factor degree d_n=o(n), replacing D0 by d_n. Applying Smith's exact trace dual to (4) alone proves the complete original and growing-rank endpoint, independently of the clipped-tail argument.

## 4. New uniform compact cutoff for small logarithmic costs

Call a measure admissible if it is a probability on [0,infinity) and integral log|Q|>=0 for every nonzero integer polynomial Q (with finite log-positive moment). For 0<t<=1/32 define the arithmetic lower endpoint V(t) of the average of f_t(x)=log(1+t x)/t, over squarefree monic positive-root integer polynomials of degree tending to infinity. Let V(0)=C and f_0=x. Let K_R be the compact set of admissible measures supported on [0,R], with R=1024.

**Theorem.** For every 0<t<=1/32,

    V(t)=min_{mu in K_1024} integral f_t dmu.           (5)

The same equality at t=0 holds, and all admissible measures of finite mean equal to C have support in [0,1024]. Any minimizing relaxed pair for t>0 has no escaped log mass. This is a uniform finite cutoff, not just compact approximation at each individual t.

Proof of the replacement lemma. Let rho be the distribution of 4+4 cos U for uniform U on [0,2pi]. Its support is [0,8], mean 4, and logarithmic potential in the sign convention integral log|z-x| d rho(x) is >=c=log 2 for every complex z: scale the standard [0,4] arcsine measure by 2, using its nonnegative potential (factor the quadratic on the unit circle and apply the circle logarithmic mean). It is also >=log(1+|z|)-log 17: for |z|<=16 use the nonnegative potential, and for |z|>16 use |z-x|>=|z|/2. For all Q of degree d, integral log|Q| d rho>=d c because the integer leading coefficient has absolute value >=1.

A relaxed pair (mu,s), s>=0, satisfies integral log|Q| dmu + d s>=0 for every Q, with finite log(1+x) moment. Replace its tail on (R,infinity) by equal mass r of rho; denote the resulting probability by mu_R. For each complex z, using |z-x|<=(1+|z|)(1+x), the loss in potential is at most

    d_R=integral_{x>R} log(1+x) dmu+r log 17.

Factor Q to obtain integral log|Q| dmu_R >= -d(s+d_R). Let epsilon=(s+d_R)/(c+s+d_R) and nu=(1-epsilon)mu_R+epsilon rho. Then nu is compact admissible, supported on [0,R] when R>=8, since (1-epsilon)(-s-d_R)+epsilon c=0. The log integrals are legitimate: their positive parts are integrable, feasibility rules out negative infinity, and the same holds factorwise.

For t>0 write J=integral f_t dmu+s/t. Since 0<=f_t(x)<=x, C_rho=integral f_t d rho<=4; epsilon<= (s+d_R)/c. Hence

    J-integral f_t dnu
      >= integral_{x>R} f_t dmu -4r -(4/c)d_R
         +(1/t-4/c)s.                                (6)

Indeed before mixing the cost is integral f_t dmu-integral_tail f_t+r C_rho, and mixing increases it by at most epsilon C_rho. For t<=1/32 and x>=1024,

    f_t(x)>=32 log(1+x/32)>4+(4/c)(log(1+x)+log17).

To check the strict inequality, use 4/c<8, log(1+x)<=log x+c, log17<5c and log(1+x/32)>=log x-5c. The margin is at least 24 log x-208c-4 >=32c-4>0. Also 1/t>=32>4/c. Thus (6) is strictly positive if there is nonzero tail or escaped mass. At t=0, apply the same proof with f_0=x, s=0; the same tail inequality holds.

To connect with arithmetic without assuming A7's general critical-growth duality, suppose a sequence of positive-root squarefree monic integer polynomials has bounded mean f_t at a fixed t>0. On the compactification [0,infinity], put w=1+log(1+x). The weighted empirical measures sigma_n=w mu_n have bounded mass because f_t/w has positive limit 1/t. Take a weak limit sigma, set mu=(1/w)sigma on finite points and s=sigma({infinity}). The continuous function 1/w extended by zero at infinity gives integral 1/w d sigma=1, so mu is a probability, with finite log moment. The continuous function f_t/w extended by 1/t gives limit cost J. For every fixed Q, remove its shared factors from the polynomials; they contain at most deg Q roots belonging to a fixed finite set. The weighted removed mass is O_Q(1/n), so the retained weighted measures still converge to sigma. On these retained roots the resultant log sum is nonnegative. The function log|Q|/w, extended by deg Q at infinity, is upper semicontinuous and bounded above. Portmanteau with lower truncations gives integral log|Q| dmu+deg(Q)s>=0. This proves relaxed feasibility simultaneously for every Q, without assuming that each individual empirical measure is admissible. By the replacement above J>=min_{K_R} integral f_t. Conversely every nu in K_R is realized by Smith Theorem 1.5 on [0,R], a compact interval of capacity R/4>1; distinct irreducibles of bounded root support have unbounded degrees, and the mean f_t converges. K_R is nonempty (rho belongs), closed by upper semicontinuity of the polynomial log integrals on [0,R], and compact in weak topology; f_t is continuous there. This proves (5). A single zero root does not affect the endpoint, since f_t(0)=0. At t=0 Smith's compact trace-optimal measure from Proposition 5.13 gives a compact admissible measure of mean C; replacement proves the same minimization on K_R and excludes all other finite-mean minimizers with nonzero tail, since the replacement would contradict C via Theorem 1.5.

## 5. Exact small-density derivative of the proportional-rank endpoint

Define

    M2=max { integral x^2 dmu : mu in K_1024, integral x dmu=C },
    Vmax=M2-C^2.

This maximum exists by compactness, and Vmax>0. Indeed for any such mu and integer k nearest C, admissibility of Q=X-k and Jensen applied to log imply integral (x-k)^2>=1. Hence variance >=1-(C-k)^2>=3/4. The characterization in §4 makes the maximum independent of the particular sufficiently large cutoff.

Uniformly for x in [0,R], f_t(x)=x-t x^2/2+O_R(t^2). Using (5) with a maximizer of the second moment yields V(t)<=C-t M2/2+O_R(t^2). Conversely take a minimizer mu_t in K_R. Its first moment tends to C because f_t uniformly approaches x; every cluster point is trace-optimal, so limsup integral x^2 dmu_t<=M2. Since its first moment is >=C, this proves

    V(t)=C-(M2/2)t+o(t),
    Lambda(t):=t V(t)=C t-(M2/2)t^2+o(t^2).           (7)

This uses no differentiability of the optimizing measures and does not assume uniqueness.

Let Gamma(theta) be the asymptotic least G_m for m/n->theta, 0<theta<1, with H(theta) binary entropy. The standard coefficient estimate gives

    log Gamma(theta)=[min_{t>0}{Lambda(t)-theta log t}-H(theta)]/theta. (8)

For clarity, (8) needs only the definition of Lambda as the arithmetic endpoint for each fixed t, not the general duality claimed by A7. The upper bound follows by realizing the endpoint at fixed t and the trivial E_m t^m<=P(t). For the lower bound along a sequence with bounded G_m, use t=E_(m-1)/E_m and (1); the error log(e^m m!/m^m)/n tends to zero at fixed theta. Jensen A_n(t)>=(log(1+t)) confines the tied t to a compact interval when h stays away from 0 and 1: log(1+t)-h log t is coercive. The averages A_n(t)=n^(-1)sum log(1+t x_i) are 1-Lipschitz in log t, so pass to a limit t and apply the fixed-t lower endpoint. Lambda itself has the same Lipschitz bound and Lambda(t)>=log(1+t), hence the minimum is attained. The possible single zero is deleted, changing normalized logarithms by o(1). This supplies the formula for the squarefree and irreducible classes; §4 proves their Lambda endpoints coincide for small t, and the argument below confines the relevant optimizer to that range for small theta.

For theta<=1/2 let t_theta=theta y_theta be a minimizing parameter. Since Maclaurin and trace-optimal examples give Gamma(theta)<=C, (8) implies Lambda(theta y_theta)/theta-log y_theta<=log C+1 (use H(theta)/theta+log theta<=1). Jensen and the same calculation as (3) yield y_theta in [1/(eC),4eC]. In particular t_theta<=1/32 for sufficiently small theta, so only the established small-t arithmetic endpoint is needed. By (7), the objective in (8) is, uniformly on this compact interval,

    C y-log y-1 + theta(1/2-M2*y^2/2)+o(theta),

using H(theta)/theta=-log theta+1-theta/2+O(theta^2). The leading function has unique minimum log C at y=1/C; hence y_theta->1/C. Evaluating at y=1/C gives the upper first-order bound; for the lower bound retain the nonnegative leading gap C y_theta-log y_theta-1-log C and take the limit of the first-order coefficient. We obtain the new theorem

    log Gamma(theta)=log C - Vmax*theta/(2 C^2)+o(theta),
    Gamma(theta)=C - Vmax*theta/(2 C)+o(theta).         (9)

The departure from the constant sublinear endpoint is genuinely linear, with strictly negative derivative and a finite coefficient governed by the maximum variance among trace-minimizing admissible measures. Neither C nor Vmax is evaluated numerically. A lower bound on the magnitude of the derivative is 3/(8C); the elementary upper bound is (1024-C)/2 since x^2<=1024x on the support. No claim is made that the optimizing measure is unique.

## 6. Reproduction and limitations

The accompanying sims/PoissonTransfer9.lean was checked locally using the supplied Lean 4.36.0-rc2 (import Std). Five printed declarations, including universal termwise cross-multiplied Poisson domination under the adjacent ratio hypotheses, passed; axioms only propext and Quot.sound. This formalizes the natural-weight multiplication argument of §2, not Newton's theorem, real analytic logarithms, the infinite exponential series, Smith's results, or the measure/variance argument. No sorry or native_decide.

The independent A7 mathematical review and the new companion mathematics have different evidence classes. §§2–5 are new author-level results requiring separate nonauthor review and scoped novelty checks. They do not prove the numerical trace constant. No verified-count increment. The general critical-growth duality outside the small-t range is not reviewed here.
