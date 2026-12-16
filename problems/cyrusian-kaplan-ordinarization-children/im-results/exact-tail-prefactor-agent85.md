# Exact multiplicative tail asymptotic and the rare-event boundary law

Agent 85, 2026-12-14. Author-level complete strengthening of the sharp full-tail companion theorem. Independent mathematical reviews and external priority assessment remain outstanding; no new original-question count. The original Cyrusian–Kaplan Q2.2 remains independently verified.

## Theorem

Use the verified [A129 full limiting child count D](../results/limiting-degree-law-agent129.md) (blob a3a36007ee406dbe49cdca5445590f6c36bc0b6d), the restricted count R and its minimizing profiles from the independently accepted [Critic theorem](negative-run-exact-rate-critic.md) (blob 6c99379a1fc1a3fe6ec1a5dd0d374a4fabb71f63), the [full exponent proof](full-exact-tail-agent85.md) (blob 31a1005e305529f18a2af98aeb1b667379086401), and the [constant-factor and conditional scales theorem](constant-factor-tail-agent85.md) (blob 2dbcd29dd88b6455d6302975718f2c488ef88900). Then there exist explicit constants 0<C_R<C_D<infinity such that

    P(R>=t) ~ C_R exp(-C* sqrt(t)),
    P(D>=t) ~ C_D exp(-C* sqrt(t))                                  (1)

as real t->infinity, where 0.618799<C*<0.618803. In particular the full count and the restricted count have strictly different multiplicative constants even though their exact logarithmic rate agrees.

The constants are specified below by a convergent Gaussian expectation and the exponential moment of an explicit independent boundary law. This also yields the limiting conditional distribution of the rescaled negative run length, its parity, and the overshoot. No finite-genus uniform-in-t assertion is made.

## 1. Notation and the explicit constants

Write p=(sqrt(5)-1)/2, q=1-p, a=-log p. Let u(x)=u*(x), v(x)=v*(x), b(x)=1 for x<=1/2 and v(x) for x>1/2 be the unique minimizing profiles in the Critic theorem. Use

    A(x)=int_x^1 b(y)dy, w(x)=1-x+int_0^x u(y)dy,
    F=F*, J=J*, lambda=(a+J)/(2F), c=lambda F, g=a-c=lambda F-J,
    C*=2 sqrt(lambda c).

The function v(1/2) below denotes the continuous right-hand extension from [1/2,1]. Define

    U=int_0^1 u(x)dx, Pplus=int_0^1 b(x)u(x)dx,
    sigma_Q^2=int_0^1 A(x)^2 u(x)(1-u(x))dx >0,
    h_T=1/2 + (1/2) int_0^1 b(x)(1+u(x))dx,
    gamma_0=-lambda h_T,
    gamma_1=gamma_0-(lambda/2)(1+v(1/2)) w(1/2)
                         +(1/2) H(v(1/2)||p),                    (2)

where H is the Bernoulli relative entropy used in the Critic theorem. Subscripts 0 and 1 designate even and odd l.

Let V(x), 0<=x<=1, be the centered continuous Gaussian process with covariance

    Cov(V(x),V(y))=int_(max(x,y,1/2))^1 v(z)(1-v(z))dz.

For example, V(x) is a standard Brownian motion evaluated at the decreasing deterministic time int_(max(x,1/2))^1 v(1-v). Write

    Z_G(V)=exp((lambda^2/2) int_0^1 u(x)(1-u(x)) V(x)^2 dx),
    H_G(V)=w(0)V(0)+int_0^1 w'(x)V(x)dx
                 +lambda int_0^1 A(x)u(x)(1-u(x))V(x)dx.
    phi_sigma(y)=exp(-y^2/(2 sigma^2))/(sqrt(2 pi) sigma),
    Xi(z)=E[Z_G(V) phi_(sigma_Q)(-2F z-H_G(V))],
    I=int_R exp(-c z^2) Xi(z)dz.                                 (3)

These are positive and finite. For instance, the last integral can equivalently be written

    I=E[ Z_G(V) exp(-c H_G(V)^2/(2c sigma_Q^2+4F^2))
                    /sqrt(2c sigma_Q^2+4F^2)].

The finiteness of E Z_G follows from the uniform maximal-Hoeffding estimate proved below.

For epsilon in {0,1}, define an independent boundary law as follows:
* X_0=V_0'=1. For i>=1, X_i are independent with P(X_i=0)=u(0).
* For j>=1, V_j' are independent with P(V_j'=0)=v(1/2) when j is of parity epsilon+1 modulo 2, and P(V_j'=0)=p otherwise.
* Independently of these two arrays, J_h', h>=1, are iid Bernoulli(p).

Let mathcal M be the positive missing sums of X+X, mathcal N the positive missing sums of X+V', both defined exactly as in the full exponent theorem, and let M=|mathcal M|. Put

    Delta=Pplus M+U sum_(h in mathcal N) J_h',
    L_epsilon=E_epsilon exp(lambda Delta).                       (4)

The joint fingerprint bound gives a finite exponential moment for M+|mathcal N| at every parameter below 0.315 (in particular at 0.19803). Indeed u(0)<0.483, v(1/2)<0.710, p<0.6181, and the hypotheses of that bound hold at the dominating product probabilities 0.483 and 0.710. Since Pplus<=U<=0.483 and lambda<0.410, L_epsilon is finite. It is strictly larger than one: X_1=0 gives the positive missing sum 1 with positive probability, and Pplus>0.

With Z the stressed-word mixture normalizer, the constants in (1) are

    C_R=(q I/(2 Z lambda)) (exp(gamma_0)+exp(gamma_1)),
    C_D=(q I/(2 Z lambda)) (exp(gamma_0)L_0+exp(gamma_1)L_1).       (5)

In particular C_D/C_R is the weighted mean of L_0,L_1 with weights exp(gamma_epsilon), and is strictly larger than one.

## 2. First-order correction to the discrete variational value

Conditional on empty,L=l, use the exact discrete product fixed point u_i,b_d and its expected T_l value mu_l, entropy J_l, and G_l=lambda mu_l/l-J_l from Sections 1–2 of the constant-factor theorem. Here B_d is fixed at 1 for 2d<=l, fixed at 0 for 2d=l+1, and free otherwise; a_d=l-d-1{2d<=l}. Include the dummy Q_l. We already have

    mu_l=l^2 F+O(l), G_l=g l+O(1).

We prove the more precise relation

    G_l=g l+gamma_epsilon+o(1)    along l congruent to epsilon mod 2.   (6)

Let x_i=(i-1/2)/l and evaluate u_i^0=u(x_i), b_d^0=v(x_d) at free d and the correct deterministic gate means at fixed d. By the same quadrature and contraction argument as in the constant-factor theorem, these midpoint samples are O(1/l) away in maximum norm from the exact discrete fixed point. The objective

    G_l(u_vec,b_vec)
      =(lambda/l) sum_d b_d(a_d+sum_(i<d)u_i)
                -sum_i H(u_i||q)-sum_(free d) H(b_d||p)

has zero gradient in all random coordinates at the fixed point. On the compact probability ranges of the two vectors, its second-order remainder between the vectors is O(1/l): the entropy terms have bounded second derivatives and the bilinear term has total remainder bounded by (lambda/l) sum_(i<d)|delta u_i||delta b_d|. Both estimates are O(1/l) because each coordinate difference is O(1/l). Thus it suffices to evaluate the objective at the midpoint samples.

The profiles u,w,v are continuously differentiable with Lipschitz derivatives on each side of the midpoint where needed: A'= -b on each side and w'=u-1, and the logistic equations preserve this regularity. Across the midpoint u,w are continuous and Lipschitz; b can jump. Midpoint quadrature for a function with Lipschitz derivative on each side has total error O(l^(-2)) in the integral, uniformly for partial sums ending at cell boundaries; one cell crossing the midpoint contributes O(l^(-2)) if the function is continuous, by Lipschitz continuity. For the discontinuous b*w treat the central cell separately.

In particular, uniformly in d,

    (a_d+sum_(i<d)u_i^0)/l
       =w(x_d)-((1+u(x_d))/2+1{2d<=l})/l+O(l^(-2)).

For even l, all first-half and second-half cells are complete. For odd l there is a central cell of length 1/l with midpoint 1/2, whose gate mean is exactly zero instead of the left half-cell b=1 and right half-cell b=v. Consequently at the midpoint samples,

    mu_l^0/l=l F-h_T
                -1{l odd}(1+v(1/2))w(1/2)/2+o(1),
    J_l^0=l J-1{l odd} H(v(1/2)||p)/2+o(1).

The first correction h_T includes both the exact finite subtraction 1{2d<=l} in T_l and the half-cell correction of its triangular Q sum. For the entropy, the odd central cell omits exactly the right half-cell's free-gate entropy to first order. Substitute the two expressions in G_l^0 and use the O(1/l) objective error. This proves (6) and precisely the constants (2).

## 3. Gaussian limit of the tilted gate process

Under the exact discrete product law P_0, put eta_d=B_d-b_d, xi_i=Q_i-u_i, and

    S_i=sum_(d>i) eta_d,
    H_l=(lambda/l) sum_i xi_i S_i.

All unused X and V bits outside these finitely many coordinates retain their original independent distributions. The exact density identity is

    exp(lambda T_l/l) dP_base/dP_0=exp(G_l+H_l).                  (7)

This remains valid on the enlarged space including any unused bits. Let V_l(x)=l^(-1/2) S_floor(lx), with linear interpolation between grid points. Then V_l converges in distribution in C[0,1] to V in Section 1. For completeness, finite-dimensional convergence follows from the Lindeberg theorem for triangular arrays of centered independent bounded bits, since the free-gate means approximate v(d/l) and covariance Riemann sums converge to the displayed covariance. For tightness, any interpolated increment over an interval of length d>=1/l involves at most ld+2 bounded independent summands; its fourth moment after scaling is O(d^2). For d<1/l at most two fractional increments appear, whose fourth moment is O(l^2 d^4)<=O(d^2). The fourth-moment continuity criterion gives tightness. This proves the continuous Gaussian process limit, not just pointwise CLTs.

Conditional on B, reweight Q under P_0 by exp(H_l). The new independent probabilities are

    u_i^B=logistic(logit(u_i)+(lambda/l)S_i)
         =logistic(logit(q)+(lambda/l) sum_(d>i) B_d).

Let Z_Q(B)=E_0[exp(H_l)|B], and let m_l(B), sigma_l(B)^2 be the mean and variance of T_l under this reweighted conditional Q law. Then jointly,

    (Z_Q(B), (m_l(B)-mu_l)/l^(3/2), sigma_l(B)^2/l^3)
          => (Z_G(V), H_G(V), sigma_Q^2).                        (8)

To check the first coordinate, expand the logarithm of each factor of Z_Q(B) about zero:

    log Z_Q(B)=sum_i [log(1-u_i+u_i exp(lambda S_i/l))
                                -u_i lambda S_i/l]
             =(lambda^2/(2l^2)) sum_i u_i(1-u_i)S_i^2+o_P(1).

The error is O(sum_i |S_i/l|^3)=o_P(1) because max |S_i|/sqrt(l) is tight. The Riemann sum converges by the continuous process limit.

For the conditional mean before this reweighting, subtract mu_l to obtain sum_d eta_d(a_d+sum_(i<d)u_i). The coefficient divided by l uniformly approximates w(d/l) to O(1/l). After scaling by l^(3/2), summation by parts gives w(0)V_l(0)+int w' V_l+o_P(1). Reweighting shifts the i-th Q probability by u_i(1-u_i)lambda S_i/l+O((S_i/l)^2). Its T_l coefficient is C_i=sum_(d>i) B_d, with C_i/l=A(i/l)+o_P(1) uniformly. Summing and scaling the mean shift yields lambda int A u(1-u)V_l+o_P(1). The quadratic remainder is O_P(l)/l^(3/2)=o_P(1). This proves the second coordinate. The conditional variance is sum_i C_i^2 u_i^B(1-u_i^B), whose normalized Riemann sum converges to sigma_Q^2.

There is also uniform integrability of Z_Q(B), even in some L^r, r>1. Conditional Hoeffding bounds its logarithm by (lambda^2/(8l))max_i S_i^2, and the maximal Hoeffding tail for the reverse partial sums is at most 2 exp(-2y^2/l). Integrating gives bounded r-th moments whenever r lambda^2/8<2, so e.g. r=2 works. Thus E Z_G(V)<infinity as asserted.

## 4. A uniform lattice local limit lemma

We will need a local, not only distribution-function, approximation. Here is a direct proof adapted to the deterministic first-half gates.

Suppose S is an integer-valued sum of independent Bernoulli bits times nonnegative integer coefficients, plus a fixed integer. Assume the probabilities are in a fixed compact subinterval of (0,1), at most O(l) coefficients are nonzero, every coefficient is O(l), and among the coefficients there is a consecutive block of integers of length at least kappa l, with kappa>0 fixed. These hypotheses ensure variance sigma_l^2 is between two positive multiples of l^3. If m_l is the mean, then uniformly over all such arrays with the fixed bounds and all integers n,

    l^(3/2) P(S=n)
       =phi_(sigma_l/l^(3/2))((n-m_l)/l^(3/2))+o(1).             (9)

Indeed the modulus of the characteristic function of a Bernoulli bit of coefficient j is bounded by exp(-c_0 sin^2(j theta/2)), with c_0>0 uniform in the probabilities (square the modulus and use 1-x<=exp(-x)). For |theta|<=delta/l with sufficiently small fixed delta, the sum of these sine squares is at least c_1 l^3 theta^2 using the variance-scale coefficient squares and |j theta|<=1. For delta/l<=|theta|<=A_0/l, with A_0 fixed, the consecutive block gives a sum at least c_2 l: divide the coefficients by l, use the uniform Riemann sum for sin^2(x y/2), x=l|theta| in [delta,A_0], on an interval of length >=kappa in a fixed compact nonnegative domain. The minimum of the integrals is strictly positive by compactness, since a sine is not zero throughout a nondegenerate interval when x>=delta. For A_0/l<=|theta|<=pi, use

    sum_(j=J)^(J+m-1) sin^2(j theta/2)
       >= m/2-1/(2|sin(theta/2)|)
       >= m/2-pi/(2|theta|),

with m>=kappa l and A_0 sufficiently large. This is again >=c_3 l.

For fixed real y, expand the centered characteristic function at theta=y/l^(3/2). Its logarithm equals -sigma_l^2 y^2/(2l^3)+O(|y|^3/sqrt(l)), uniformly in the arrays, because the sum of coefficient cubes is O(l^4). In Fourier inversion, rescale by l^(3/2). The preceding small-frequency bound is an integrable Gaussian bound in y, and the rest of the frequency integral is exponentially small. Comparing with Fourier inversion of the normal density gives (9), uniformly in n and all arrays. A bounded number of extra coefficients or removal of a fixed number of initial coefficients does not affect the argument as long as the stated hypotheses persist.

An immediate consequence for fixed lambda>0, uniformly also in real t, is

    sqrt(l) E[exp(-lambda(S-t)/l)1{S>=t}]
       =(1/lambda) phi_(sigma_l/l^(3/2))((t-m_l)/l^(3/2))+o(1).  (10)

To see this, substitute (9) in the lattice sum over n>=ceil(t). The geometric weights have total l/lambda+O(1). The normal densities at (n-m_l)/l^(3/2) differ from the value at (t-m_l)/l^(3/2) by at most C(n-t)/l^(3/2), because the normalized variances stay in a compact positive range and the derivative of their normal density is uniformly bounded. The geometrically weighted error after division by l is O(l^(-1/2)). This proves (10).

## 5. Exact boundary decomposition and fixed-index truncations

Conditional on empty,L=l, let V_0'=1 and V_j'=1-Y_(-l-1-j) for j>=1. Let mathcal M be the positive missing X-X offsets and mathcal N the positive missing X-V' offsets. For h>=1 put

    J_(h,l)=Y_(-2l-2-2h)=1-V_(l+1+2h)'.

For escaping d=l+1+h, the A129 gate is exactly the missing X-V' test at h together with J_(h,l)=1: for i=0,...,h the implications are the missing-sum test, and for h<i<=d the Y bits are in the initial run or at zero. The d=l+1 case is impossible. The gate for d<=l is B_d.

Consequently, by enumerating the four possibilities of the signs of e and whether d<=l, the exact identity is

    D=T_l
       +sum_(e in mathcal M) sum_(d=1)^l B_d Q_(e+d)
       +sum_(h in mathcal N) J_(h,l) sum_(i=h+1)^(h+l) Q_i
       +sum_(e in mathcal M,h in mathcal N) J_(h,l) Q_(e+l+1+h). (11)

The e=0 gate always fails. For negative e and escaping d the range e+d=h+1,...,h+l has no negative indices, and e=-2d is impossible; for positive e that exclusion is also automatic. Thus no extra condition is missing in (11).

For a fixed nonnegative integer H, define D_H by restricting mathcal M,mathcal N in (11) to positive indices <=H; set D_H=0 outside the empty component. In particular D_0=R. Let E_(H,l)=D_H-T_l in the empty component. It is nonnegative, bounded by 2Hl+H^2, and after conditioning on all V' and the first H Q bits it is linear in the remaining Q bits, with coefficients bounded by a constant depending only on H. These conditioned variables determine the two truncated missing sets and the J_(h,l), h<=H.

Under P_0 the finite boundary law converges along parity epsilon of l to that in Section 1 restricted to indices <=H. To check the V' probabilities, observe that each free B_d equals 1-V_(2d-l-1)' for a distinct positive index of parity l+1. For fixed such j, d/l=(j+l+1)/(2l)->1/2, so its zero probability for V_j' tends to v(1/2). All other V' bits retain zero probability p. The J_(h,l), h<=H, use indices l+1+2h beyond the free-gate indices, distinct from each other and from the fixed low indices for large l; they remain independent Bernoulli(p). Also u_i->u(0) for each fixed i. These finite boundary variables are asymptotically independent of the process V_l: remove from V_l the at most H free-gate increments belonging to the fixed low V' bits, changing its supremum norm by O_H(1/sqrt(l)); the remaining process is independent of every boundary variable under P_0. Joint convergence follows.

Denote by Delta_H the expression in (4) restricted to missing indices <=H. Under the limiting boundary law, L_(H,epsilon)=E_epsilon exp(lambda Delta_H), with L_(0,epsilon)=1.

## 6. Conditional local asymptotics for D_H

Fix H throughout this section. Condition under P_0 on all V' and Q_i for i<=H, denoting the resulting conditioning by mathcal B. Reweight the remaining independent Q bits by exp(H_l+lambda E_(H,l)/l). They stay independent because both exponent terms are linear in these bits given mathcal B. Let Z_H(mathcal B) be the conditional normalizer, and m_H(mathcal B), sigma_H(mathcal B)^2 the conditional mean and variance of D_H under this reweighting.

We claim the following joint limits along parity epsilon:

    Z_H(mathcal B) => Z_G(V) exp(lambda Delta_H),
    (m_H(mathcal B)-mu_l)/l^(3/2) => H_G(V),
    sigma_H(mathcal B)^2/l^3 -> sigma_Q^2 in probability.          (12)

The Gaussian process in these joint limits is independent of the limiting finite boundary variables. Also Z_H(mathcal B) is uniformly integrable.

Here are the details. First reweight only by exp(H_l). Fixing the first H Q bits changes the log normalizer Z_Q(B) by a term tending to zero in probability, since each corresponding exponent coefficient has size <=lambda max|S_i|/l=O_P(l^(-1/2)). The remaining Q bits have probabilities u_i^B (and q beyond l). These differ from u(i/l) uniformly by o_P(1) for i<=l. For each fixed e<=H,

    l^(-1) sum_(d=1)^l B_d Q_(e+d) -> Pplus

in conditional mean in probability, because its conditional expectation is the Riemann sum of B_d u(d/l) up to o_P(1); this latter sum tends to int b u by the independent B law and its variance O(1/l). Fixing the finite initial Q bits, shifting the Q index by e, and the at most H indices beyond l contribute only o(1). The conditional variance of the displayed average is O(1/l) since each d uses a distinct Q bit. Likewise l^(-1) sum_(i=h+1)^(h+l) Q_i -> U in conditional mean with conditional variance O(1/l), uniformly in fixed h<=H. The last double sum in (11) divided by l vanishes deterministically. Combining these finitely many estimates proves that, under the intermediate conditional Q law, E_(H,l)/l converges to Pplus |mathcal M_(<=H)|+U sum_(h in mathcal N_(<=H)) J_(h,l), with conditional variance/mean errors going to zero in probability. The quantity is uniformly bounded for fixed H, so its exponential conditional normalizer converges to exp(lambda Delta_H) jointly with the boundary variables.

This and (8) prove the first limit in (12). For uniform integrability, the normalization after fixing the low Q bits is bounded by a constant depending on H times exp((lambda^2/(8l))max S_i^2), by conditional Hoeffding on the remaining Q bits and the bound exp(lambda H) for fixed-bit factors. The extra reweight exp(lambda E_(H,l)/l) is also bounded by a constant depending on H. The uniform L^2 bound from Section 3 applies.

For the last two limits, relative to the conditional Q law of Section 3, fixing H initial Q bits changes T_l's mean by O_H(l) and variance by O_H(l^2). Reweighting by the extra linear term lambda E_(H,l)/l shifts each remaining Q probability by O_H(1/l), hence again changes T_l's mean by O_H(l) and variance by O_H(l^2). Finally the coefficients of D_H differ from T_l by O_H(1), with only O_H(1) additional indices beyond l, so the corresponding changes in mean and variance are O_H(l) and O_H(l^2). These estimates are uniform in conditioned patterns. They are negligible at the normalizations in (12). Apply (8).

Conditional on mathcal B, D_H under the final reweighted law satisfies the uniform local limit lemma (9)–(10). Indeed all remaining Q probabilities are bounded away from zero and one (all changes in log odds are uniformly bounded). The coefficients are O_H(l), with O_H(l) nonzero. Moreover, for H<i<=floor(l/2) the coefficient of Q_i is

    C_i+|mathcal M_(<=H)|+sum_(h in mathcal N_(<=H))J_(h,l),
    C_i=sum_(d>i) B_d.

For every e<=H, the gate B_(i-e) in the first extra sum is then deterministic 1, and every escaping negative window includes i; no escaping positive term has such an index. The C_i on this interval form consecutive integers with step -1, by the deterministic first-half B gates. Thus the required block has length floor(l/2)-H, a positive fraction of l for large l. This verifies the lattice span condition directly, including both parities.

By (7), the exact tail identity is

    P_base(D_H>=t)
     =exp(G_l-lambda t/l)
        E_0[exp(H_l+lambda E_(H,l)/l)
                exp(-lambda(D_H-t)/l)1{D_H>=t}].

Apply (10) after conditioning and reweighting, followed by (12) and uniform integrability. Let s_0=sqrt(t/F) and z=(l-s_0)/sqrt(s_0). Along any sequence l->infinity of fixed parity epsilon with bounded z converging to z_0, (4) of the constant-factor theorem gives (t-mu_l)/l^(3/2)->-2F z_0. It follows that

    sqrt(l) exp(-G_l+lambda t/l) P_base(D_H>=t)
          -> (1/lambda) L_(H,epsilon) Xi(z_0).                    (13)

The factorization uses the asymptotic independence of the finite boundary and the gate Gaussian process established in Section 5. The conditional local-limit error is uniform and multiplied by normalizers with bounded expectation. The bounded normal density and uniform integrability justify passage to the expectation. Since Xi is continuous by dominated convergence, the sequential formulation of (13) is uniform on each compact z interval (otherwise extract a convergent subsequence of counterexamples).

## 7. Saddle sum for the truncated tail

The exact mixture mass of empty,L=l is q exp(-a l)/Z. For fixed H, insert (6) and (13) in the sum over l in |l-s_0|<=A sqrt(s_0), for any fixed A>0. The exact saddle identity is

    c l+lambda t/l-C* sqrt(t)=c(l-s_0)^2/l.

On this interval the right side tends uniformly to c z^2, and sqrt(l)/sqrt(s_0)->1 uniformly. Each parity separately gives a Riemann sum with mesh 2/sqrt(s_0) for z. Hence

    lim_(t->infinity) exp(C* sqrt(t))
       P(D_H>=t, |L-s_0|<=A sqrt(s_0), empty)
      =(q/(2 Z lambda)) sum_(epsilon=0)^1 exp(gamma_epsilon)L_(H,epsilon)
                       * int_(-A)^A exp(-c z^2)Xi(z)dz.

The constant-factor theorem gives P(D>=t)<=B exp(-C* sqrt(t)) and conditional tightness of (L-s_0)/sqrt(s_0) given D>=t in the empty component. Since D_H<=D, the omitted part outside the saddle interval is uniformly negligible on the rescaled tail as A->infinity. Therefore

    P(D_H>=t) ~ C_H exp(-C* sqrt(t)),
    C_H=(q I/(2 Z lambda)) sum_(epsilon=0)^1 exp(gamma_epsilon)L_(H,epsilon).   (14)

For H=0 this proves the restricted asymptotic. The integrals are finite positive since Xi(z)<=E Z_G/(sqrt(2 pi) sigma_Q) and Xi(z)>0. Completing the square in the ordinary one-dimensional z Gaussian integral gives the equivalent formula for I in Section 1.

## 8. Uniform removal of the boundary truncation

We prove the slightly stronger missing-index tightness needed to pass from (14) to the full D:

    lim_(H->infinity) limsup_(t->infinity)
      exp(C* sqrt(t)) P(D>=t,empty,max(mathcal M union mathcal N)>H)=0.      (15)

The proof reuses the quantitative conditional interval bound in the constant-factor theorem rather than an unjustified exchange of limits. There, with h=floor(l/8), all cases of max missing>h, K>=2l, or nonempty prefix were exponentially faster. In the remaining range, k=K<=2l and all missing<=h, the probability for a given l,k was bounded by

    C(k+1) l^(-1/2) exp(-lambda t/(l+k)-c(l+k)-delta k),

with delta=0.00599>0. The same saddle summation therefore makes k>m negligible uniformly on the rescaled tail as m->infinity.

Fix m and restrict 1<=k<=m. In the interval proof of that theorem, add the event that there is a missing index in (H,h] to each E_r={K_(<=h)>=k, r missing}, r<=h. This extra event is still increasing in zero indicators and measurable given V' and Q_(<=h), so both the stochastic-domination reweight bound and conditional interval estimate apply unchanged. Under the dominating independent law, the probability of the strengthened E_r is at most each of C exp(-gamma r) and C exp(-gamma H), by the disjoint-pair missing-index estimates. Their minimum is at most C exp(-gamma(r+H)/2), whose sum over r is O(exp(-gamma H/2)). The prefactors from the window and scale adjustment after the mixture weighting are bounded by a constant depending on m (since k<=m); the other exponential factor is exp(-lambda t/(l+k)-c(l+k)). Thus the total strengthened near contribution with k<=m is O_m(exp(-gamma H/2)exp(-C* sqrt(t))) by the same l^(-1/2) saddle sum. First send H to infinity for fixed m, then m to infinity, proving (15).

On the empty component D_H=D if all missing indices are <=H. The nonempty contribution has a strictly faster upper rate by the marked-mixture positive-tail theorem. Hence (15) gives

    lim_(H->infinity) limsup_(t->infinity)
         exp(C* sqrt(t)) |P(D>=t)-P(D_H>=t)|=0.

Meanwhile L_(H,epsilon) increases to the finite L_epsilon of (4), by the joint fingerprint moment bound and monotone convergence. Passing to the limit in (14) proves (1) and the full constant C_D in (5).

## 9. Conditional laws

Several consequences follow without further limit theorems.

* Given D>=t, nonempty prefixes vanish exponentially and the maximum missing index in the empty component is tight, by (15). This strengthens tightness of the number of missing indices.
* Write z_t=(L-s_0)/sqrt(s_0) and let epsilon_t=L mod 2. The same parity-separated saddle Riemann sum on bounded intervals, followed by (15), gives convergence of z_t to the density

      f(z)=exp(-c z^2) Xi(z)/I,

  and convergence of epsilon_t to probabilities proportional to exp(gamma_epsilon)L_epsilon. These two limits are independent, because the boundary factor in (13) is independent of z. The corresponding restricted-tail conditional parity weights have L_epsilon replaced by 1. The density is even, since V and -V have the same Gaussian law, Z_G is even and H_G is odd. It is not necessary to simplify the Gaussian quadratic tilt to state the result.
* More generally any bounded function of a fixed finite set of boundary coordinates X_i,V_j',J_(h,l) can be retained in the conditional expectation in Section 6. For fixed H larger than these indices, the same proof replaces L_(H,epsilon) by its expectation weighted by that function. The uniform truncation estimate and dominated convergence then show, conditional on parity epsilon in the large-D event, convergence of every finite boundary marginal to the product boundary law of Section 1 tilted by exp(lambda Delta)/L_epsilon. The limiting rescaled run length is independent of these marginals. This is a genuine boundary-law correction, not just a count bound.
* For every x>=0,

      P((D-t)/sqrt(t)>=x | D>=t) -> exp(-C* x/2),

  by taking the ratio of the two asymptotics (1) at t+x sqrt(t) and t. Thus the overshoot converges to an exponential distribution of rate C*/2.

All constants are explicit in the accepted variational profiles and ordinary independent probability laws. The only probabilistic inputs beyond the previous exact combinatorial and Gibbs estimates are the Lindeberg CLT and the standard fourth-moment tightness criterion, with a direct proof of the required uniform lattice local limit in Section 4. The proof does not claim full Lean formalization. Independent reviewers should reconstruct in particular the parity correction (6), the exact four-term identity (11), the conditional normalization and uniform lattice inversion, and the boundary truncation interchange (15).
