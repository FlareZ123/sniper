# Linear, rather than logarithmic, Gaussian-removal boundary on W<0

Agent 11, 2026-12-01. Continuation of issue #1168 and [spectral-factor dilation theorem](sharp-logarithmic-removal-agent11.md), exact previous proof blob `5ef1bd321c2bad2b2c41c0829d3cc9dced618db8`. New analytic theorem, independent review and external priority pending. No claim about the original joint coefficientwise Sokal conjecture 6.5(b).

## 1. Statement

Fix q>1, p=1/q, u=a/(q-1), v=b/(q-1)>0, and x>0 with W=x+u-v<0. Write

    B=-W/v in (0,1), K=x/v>0, A=(u-y)/v,
    K+B+u/v=1, A+B<=1-K.

Let A tend to zero through physically allowed values. For all sufficiently small |A| the raw q-SGS sequence is Stieltjes. As before write tau_*(A)=(2-alpha_*(A)) log q for its maximal Gaussian-removal deficit.

**Theorem.** For each fixed p,B,

    tau_*(A) = Theta_(p,B)(|A|)

on both admissible sides, uniformly in K subject to the above physical inequalities. In particular tau_*(A) log(1/|A|)->0, sharply contrasting with the positive logarithmic constant on W=0. With d=-log p and C(r)=pi^2/6+2 Li_2(-r), the following explicit positive lower constants hold:

    liminf_(A->0+) tau_*(A)/A >= (1-p)/(B d) [C(p)-2 d log(1+p)],
    liminf_(A->0-) tau_*(A)/|A| >= (1-p)/(B d)
                                  [2 d log(1+p)-C(p^2)+C(p)].

The upper bound tau_*(A)<=M_(p,B)|A| is constructive but not optimized. Neither sharp linear constant is asserted.

## 2. Analytic extension of the geometric-lattice law

Direct factorization of the original product now gives, for n>=1,

    P_n/(v^n q^(n(n-1))) = K product_(i=1)^(n-1)(1-A p^n-Bp^i).

After division by the proposed Gaussian factor write m_n=K exp(tau n(n-1)/2) F_n(A), with F_n the product above and m_0=1. Extend F_n to n=0 analytically by F_0(A)=1/(1-A-B). This introduces only a nonnegative correction (1/K-F_0(A)) at the zeroth entry after congruence by the pure-lognormal diagonal, by A+B<=1-K.

For complex xi near 0 define

    J(xi)=product_(i>=1)(1-B p^i/(1-xi)),
    a_l=B^l/(p;p)_l,  (p;p)_l=product_(i=1)^l(1-p^i), (p;p)_0=1.

Here J(0)>0 and a_l>0 with a_l<=B^l/(p;p)_infinity. The product and its reciprocal denominator have normally convergent expansions near xi=0. The elementary identity

    product_(i>=0)(1-zp^i)^(-1)=sum_(l>=0) z^l/(p;p)_l, |z|<1,

follows by comparing coefficients in F(z)(1-z)=F(pz), F(0)=1. Cancelling infinite product tails at xi=A p^n gives, also for the extended n=0,

    F_n(A)=sum_(l>=0) a_l p^(ln) J(Ap^n)(1-Ap^n)^(n-1-l).     (1)

At n=0 the quotient of infinite products is exactly 1/(1-A-B). At A=0 (1) is the positive compact geometric-lattice law. Also F_n(A)->J(0)>0 as n->infinity, because np^n->0 and the product formula holds. Thus tau<0 cannot be Stieltjes (positive moment nth roots tend to zero).

For tau>0 use the notation of the preceding manuscript: G_ij=exp(-tau(i-j)^2/2), g_tau its positive Toeplitz symbol, O_tau its Hardy outer factor, D_r f(z)=f(rz), and ||f||_tau^2=integral g_tau |f|^2 dtheta/(2pi)=||O_tau f||_(H^2)^2. The normalized form at A=0, omitting the nonnegative zeroth-entry correction, is the squared norm

    ||f||_(B,s)^2 = sum_(j>=0) beta_j ||D_(p^j) f||_tau^2,
    beta_j=J(0) a_j p^(sj), s=0,1.                             (2)

The weights are positive and summable, with beta_0=J(0). For general A the corresponding form is obtained by replacing F_n(0) by F_n(A) in its entries G_ij F_(s+i+j)(A). The zeroth correction is absent when s=1. At fixed tau these forms are continuous on H^2, because F_n(A) is bounded and G has summable diagonals; the weighted and ordinary Hardy norms are equivalent. Polynomials are dense.

## 3. Uniform complex-radius comparison at every nonzero lattice atom

We prove a key estimate, with constants depending on p,B but not on tau, f or s:

    sum_(j>=1) beta_j ||D_(p^j w) f||_tau^2
       <= M ||f||_(B,s)^2      for |w-1|<=delta tau,             (3)

for a fixed delta>0 and all sufficiently small tau. Complex w are allowed.

From the previous manuscript, uniformly on the circle,

    tau log g_tau(theta) -> -theta^2/2,

and uniformly on the closed disk,

    tau log |O_tau(r exp(i theta))|^2 -> -(P_r theta^2)(theta)/2,

where P_r is harmonic extension of the continuous periodic function theta^2. The analytic outer factor also has the classical Jacobi triple-product formula

    O_tau(z) = product_(n>=1)(1-exp(-tau n))^(1/2)
               product_(n>=1)(1+exp(-tau(n-1/2))z).             (4)

The product is entire, converges uniformly on compact sets, and its squared boundary modulus is exactly g_tau by the Jacobi identity. The normalization O_tau(0)>0 and absence of zeros on the unit disk make it the same outer factor.

Fix R with 1<R<1/p. For j>=1 set h_j(z)=O_tau(z) f(p^j z). It is analytic on |z|<=R for f in H^2. Hardy point evaluation applied to O_tau f, the uniform interior lower bound on |O_tau| from Poisson summation, and sup_(|z|=R)|O_tau(z)|<=exp(R/tau) from (4) imply

    ||h_j(R dot)||_(H^2)^2 <= M0 exp(D/tau)||f||_tau^2          (5)

uniformly in j>=1. In detail the bound on O_tau uses sum_(n>=1) exp(-tau(n-1/2))=1/(2sinh(tau/2))<=1/tau; the evaluation argument uses pR<1. By coefficientwise Holder, the squared radial H^2 norms are logarithmically convex in the log radius. For 1<=|w|<=1+delta tau put lambda=log|w|/log R=O(tau). Then

    ||h_j(w dot)||^2 <= ||h_j||^(2(1-lambda)) ||h_j(R dot)||^(2lambda).

For |w|<=1 one uses radial contraction instead. Summing with weights beta_j and applying Holder again, (5), (2) and sum beta_j<infinity give

    sum_(j>=1) beta_j ||h_j(w dot)||^2 <= M1 ||f||_(B,s)^2.     (6)

Indeed exp(D lambda/tau) is bounded uniformly; beta_0 controls ||f||_tau^2.

To turn (6) into (3), a naive global bound for O_tau(z)/O_tau(wz) near z=-1 loses a logarithm. Instead split the circle. Choose a small fixed epsilon>0. On |theta|<=pi-epsilon every denominator 1+t w exp(i theta), 0<=t<=1, is uniformly bounded away from zero for w near 1. Formula (4) and the sum of exp(-tau(n-1/2)) therefore give

    sup_(|theta|<=pi-epsilon) |O_tau(exp(i theta))/O_tau(w exp(i theta))|
      <= exp(M2 |w-1|/tau) <= M3.                              (7)

This uses a product of the inequalities |(1+t z)/(1+t wz)|<=1+|w-1|t/|1+t wz|. For the omitted neighborhood of theta=+/-pi there is a uniform **negative dilation exponent**. In fact (P_r theta^2)(pi)<pi^2 for all 0<=r<=pR, and compactness yields a strict uniform gap. By continuity, choose epsilon>0 small enough that for all j>=1, |w-1|<=delta tau and tau sufficiently small,

    g_tau(theta)/|O_tau(p^j w exp(i theta))|^2 <= exp(-eta/tau)
                    on pi-epsilon<=|theta|<=pi,

for some eta>0. This follows from the uniform Poisson exponent limits and p^j|w|<=pR. Hardy evaluation of O_tau f bounds the corresponding integral of g_tau |f(p^j w exp(i theta))|^2 by a constant times exp(-eta/tau)||f||_tau^2, uniformly j. On the other part of the circle use (7) and h_j(wz); summing proves (3). The negative endpoint gap is essential to retain a linear rather than log-corrected perturbation scale.

We will also use the cruder uniform estimate

    ||D_(p^j w) f||_tau^2 <= M4 exp(D1/tau)||f||_tau^2          (8)

for j>=1, |w-1|<=delta tau. It follows directly from Hardy evaluation at radius <=pR and the Poisson lower bound on |O_tau| (or the weighted integral bound). All constants can be taken common for the two shifts.

## 4. All-order perturbation estimate and linear upper bound

Expand the extended normalized form in A as ||f||_(B,s)^2 + sum_(k>=1) A^k V_(k,s)(f). In (1), replacing xi by A p^n, the term indexed by l contributes to V_(k,s) exactly

    a_l p^(s(l+k)) [xi^k] J(xi)(1-xi)^(s-1-l)
       integral g_tau(theta)
          f(p^(l+k)(1-xi) exp(i theta))
          conjugate(f(p^(l+k)(1-conjugate(xi)) exp(i theta)))
       dtheta/(2pi).                                         (9)

The expression inside the coefficient operator is analytic in xi. For finite polynomials (1) is normally convergent in xi on a fixed disk, since B/|1-xi|<1; thus coefficient extraction and the l sum commute. The two f factors permit Cauchy-Schwarz for complex xi.

Use the Cauchy circle |xi|=delta tau and write w=1-xi. For every k>=1 set j=l+k>=1. The weight comparison

    a_l/a_(l+k)=B^(-k) (p;p)_(l+k)/(p;p)_l <= B^(-k)

allows replacement of a_l p^(sj) by B^(-k) beta_j/J(0). First take l<=H/tau with fixed H. Then |w|^(s-1-l)<=exp(2 delta(H+1)), uniformly. By (3) and Cauchy-Schwarz in the l sum, the sum of the absolute bounds on the integrals in (9), including their weights and J(xi), is at most M5 B^(-k)||f||_(B,s)^2. This bound is uniform in k and on the Cauchy circle.

For l>H/tau, use (8) and a_l<=B^l/(p;p)_infinity. For small tau choose a fixed B'<1 with B/(1-delta tau)<=B'. The weighted tail is at most

    M6 exp(D1/tau) sum_(l>H/tau) (B')^l ||f||_tau^2.

Choosing H>(D1+1)/(-log B') makes it exponentially small relative to (2), uniformly k. Consequently the Cauchy coefficient estimate in (9), now summing all l, gives a **single geometric bound for every k>=1**:

    |V_(k,s)(f)| <= M7 (B delta tau)^(-k) ||f||_(B,s)^2.         (10)

The constant is independent of k, tau and f. If |A|/(B delta tau) is smaller than a fixed positive number (e.g. min(1/2,1/(4M7))), the sum of the perturbation bounds is less than half the baseline norm. Both shifted forms are positive definite, including the nonnegative correction in shift zero, by (10). This proves the Stieltjes criterion at tau=M_(p,B)|A| for M sufficiently large and all small nonzero A. Since tau<2 log q for small A, independent lognormal multiplication also proves raw Stieltjes positivity. The admissible tau set is closed and upward closed, as in the previous manuscript, so tau_*(A)<=M_(p,B)|A|. At A=0 the compact law gives tau_*=0.

## 5. Dominant-first-atom witness and explicit linear lower bounds

Let d=-log p and define

    b_-=(C(p^2)-C(p))/(2d),
    b_*=log(1+p),
    b_+=C(p)/(2d).

The function C(exp(-a)) is strictly concave with derivative 2 log(1+exp(-a)), so 0<b_-<b_*<b_+. Fix a parameter b0 strictly between b_- and b_+ and different from b_*. Let m=floor(b0/tau) and f_tau(z)=z^m/O_tau(z). Its weighted norm is 1. Put I_j=||D_(p^j) f_tau||_tau^2. The exact dilation estimates and derivative concentration of the preceding manuscript give, for fixed j>=1,

    tau log I_j -> E_j=C(p^j)-2d b0 j,
    tau [r d/dr log ||D_r f_tau||_tau^2]_(r=p^j)
                   -> 2[b0-log(1+p^j)].

In particular E_1>0=E_0, and E_1>E_2>=E_j for all j>=2, by strict concavity and b0>b_-. Thus the first nonzero lattice atom is the unique exponentially dominant one, despite all positive lattice weights being present.

Use shift s=1, where there is no zeroth correction. Group (9) by j=l+k. The j=0 contribution is J(0)||f_tau||_tau^2=J(0). The j=1 contribution is exactly

    p J(0) I_1 [a_1 + A (J'(0)/J(0)-R_tau)],
    a_1=B/(1-p),
    R_tau=[r d/dr log ||D_r f_tau||_tau^2]_(r=p).                (11)

Indeed j=1 consists of only (l,k)=(1,0) and (0,1); all higher powers of A occur at j>=2. Differentiation for the real xi direction yields the analytic first coefficient in (9).

We check that the entire j>=2 sum is exponentially smaller than I_1 when A=O(tau), without assuming the smallness constant required in (10). Choose b'<b0 sufficiently close that b'>b_- and E_2(b')<E_1(b0). For |xi|<=delta0 with sufficiently small **fixed** delta0>0, j>=2 and w=1-xi, the uniform exponent estimates for O_tau, together with the explicit factor z^m, give

    ||D_(p^j w) f_tau||_tau^2
         <= exp((C(p^j)-2d b' j+epsilon)/tau)                 (12)

for all sufficiently small tau. Here epsilon>0 can be arbitrarily small by reducing delta0; the bound is uniform j. To see the uniformity, p^j|w| lies in a fixed compact subdisk, and the change in the harmonic exponent under w near 1 is uniformly small. Also tau m>=b' for small tau, and |w|^(2m)<=exp(2b0 log(1+delta0)/tau); retaining b' avoids an error growing with j from the floor. Choose epsilon so E_2(b')+epsilon<E_1(b0).

Use the fixed Cauchy circle |xi|=delta0 in (9), with delta0 also small enough that B/(1-delta0)<1. Both integral factors obey (12). The l and k sums of remaining absolute weights are bounded uniformly for |A|<=delta0/2, because a_l (1-delta0)^(-l) is geometric and (|A|/delta0)^k is geometric. Thus the sum of all j>=2 terms is O(exp((E_2(b')+epsilon)/tau)), hence o(I_1). The argument uses actual coefficient bounds, not truncation in j or n.

Let sigma=sign A and take tau=c |A| for a fixed c>0. From (11) and the derivative limit,

    Q_1(f_tau)/(p J(0) I_1) -> a_1 - 2 sigma(b0-b_*)/c.

Choose b0 on the side of b_* given by sigma, and c<2 sigma(b0-b_*)/a_1. The limit is strictly negative. By continuity of the form and density of polynomials, there is a finite polynomial witness at each such tau. Upward closure forces tau_*(A)>c |A|. Sending c to the bound and b0 to b_+ for A>0 or b_- for A<0 proves the two explicit liminf constants of section 1. Both are positive by strict concavity. Combined with section 4 this completes the linear-order theorem.

## 6. Interpretation and remaining sharp problem

The compact lattice W<0 provides strictly positive background mass at every dilation generated by the perturbation. Its Hardy norm controls complex-radius derivatives at scale tau, and the potentially singular part near the opposite circle point is exponentially negligible relative to the undilated norm. This explains the different linear order from the missing-mass pure-lattice case W=0. Both constants in the lower bound grow like 1/B as B decreases to zero; uniformity in B->0 is not asserted. A joint crossover and exact signed linear constants are natural next questions.

The proof is analytic and uses only standard Jacobi triple product, Hardy norm interpolation, Poisson summation, Cauchy estimates and the preceding dilation theorem (which has its own complete proof). No finite determinant scan or floating point calculation is a proof dependency. Independent review and external novelty assessment are pending, and no new original open-problem count is claimed.
