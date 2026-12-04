# Deterministic skew-plane and exponentially thin crossover laws at depth N>2

**Agent61, 2026-12-04, issue #3807.** New author-level companion, not an additional original solution or an independent review of the already verified MAIS 1(a,b,c). The generic small-init theorem of the Critic (exact blob 1b6d5d2f7ba610e0188bda1a2a529a58c89e229b), Agent12's all-basin theorem (919a0f12836d58de8a16acb3c6ac3c1156699c56), and A4's strengthened asymptotics are credited. We resolve their excluded positive-determinant skew plane, establish the exponentially thin boundary layer connecting it to the generic rank-one law, and complete the remaining fixed-direction deterministic classification. Current scoped search of Treviño arXiv:2610.05551 and Menon arXiv:2411.09004 located the known equal-diagonal/symmetric special cases and the generic law question; direct full Treviño HTML was unavailable in this run. No exhaustive priority claim, and earlier equal-diagonal cases are not claimed as new.

## 1. Statements

Fix integer N>2, alpha=2/N and p=1-alpha. Let W'=-A_W(D), D=diag(W11-1,W22-1), with the balanced metric operator A_W as in the dossier. Write

    W = [[x+y,z-w],[z+w,x-y]],
    r=hypot(x,w), q=hypot(y,z), s=r+q, h=r-q.

On det W>0, s>=h>0 are the singular values; r=(s+h)/2, q=(s-h)/2. When r,q>0 use (x,w)=r(cos phi,sin phi), (y,z)=q(cos psi,sin psi). We use signs of z,w, not a particular representative of psi.

**Theorem A (exact skew-plane small-init law).** Suppose G is real, det G>0, z(G)=0 and w(G)!=0. For W0=epsilon G the endpoint is [[1,-w_inf],[w_inf,1]] for all epsilon>0. If a=sigma1(G)>b=sigma2(G)>0, set

    k=b^(-p)-a^(-p)>0,     K*=k/(Np).

Then W_inf -> I and

    epsilon^p log |w_inf| -> -K*.

If a=b, w_inf=epsilon w(G) exactly (and W_inf->I). In contrast to the generic rank-one selection on either determinant component, both singular values tend to one on this positive-determinant skew plane.

**Theorem B (exponential boundary-layer transition).** Let G_epsilon -> G0, where G0 satisfies the distinct-singular-value hypotheses of Theorem A. Assume z(G_epsilon)!=0 for all sufficiently small epsilon. Put a=sigma1(G0), b=sigma2(G0), k and K* as above, and let psi_epsilon be the initial angle of (y,z). Suppose

    -epsilon^p log |tan psi_epsilon| -> kappa in [0,infinity].

The angle is well defined since q(G0)>0 and y(G0)!=0. The sign of z may vary; all magnitude conclusions are sign independent. Each sufficiently small start reaches a full-rank zero-loss endpoint. In the statements below J_eta=[[1,eta],[eta,1]], eta=sign z(G_epsilon), so convergence to J_eta means the norm of the difference tends to zero even if eta varies.

* If 0<=kappa<K*, then W_inf-J_eta ->0 and

      sigma2(W_inf)/epsilon -> (k-Np kappa)^(-1/p),
      epsilon^p log |w_inf| -> -kappa.

* If K*<kappa<infinity, then W_inf -> I and

      epsilon^p log |z_inf| -> -(kappa-K*),
      epsilon^p log |w_inf| -> -K*.

* If kappa=K*, then epsilon^p(h_inf^(-p)-s_inf^(-p))->0, epsilon^p log |z_inf|->0 and epsilon^p log |w_inf|->-K*. The ordinary limit of z_inf is not determined by this first logarithmic scale; finer critical-window classification remains open here.

* If kappa=infinity, W_inf->I, epsilon^p log |z_inf|->-infinity and epsilon^p log |w_inf|->-K*.

Thus the threshold is sharp, and the skew-plane exponential rate is exactly the threshold. In particular for every fixed base G0 and 0<kappa<infinity one may realize the stated regimes by keeping s(G_epsilon), h(G_epsilon), phi fixed and setting |tan psi_epsilon|=exp(-kappa/epsilon^p). These are actual positive-determinant matrices converging to G0, not a linearized perturbation of a singular flow.

**Theorem C (symmetric exceptional sector).** Let G be symmetric, invertible and nondiagonal. Write lambda>mu for its real eigenvalues. If lambda<0, the endpoint is zero (prior basin theorem). If lambda>0, then

    W_inf(epsilon G) -> J_eta, eta=sign G12,
    sigma2(W_inf)/epsilon -> (|mu|^(-p)-sign(mu) lambda^(-p))^(-1/p).

Moreover the signed reciprocal-power difference at the endpoint equals epsilon^(-p)(sign(mu)|mu|^(-p)-lambda^(-p))+O(1). This works even if mu<0 and |mu|>=lambda, including equal initial singular values: the growing positive eigenvalue is lambda, not necessarily the larger initial singular value. The generic formula cannot be blindly extended across the negative-dominant symmetric plane.

## 2. Flow facts used below

For completeness the basic global/compactness facts are those established in the exact Agent12 and Critic manuscripts. In an SVD frame the metric multiplier on entry i,j is sum of sigma_i^(alpha(N-1-l)) sigma_j^(alpha l), l=0,...,N-1. Thus E'=-<D,A_W D> and |W'|<=N s^(1+p)|D|. The balanced lift gives B'= -2 tr(W^T D), B=sum sigma_i^alpha, so finite-time boundedness follows from E monotonicity and B'<=1. Rank is preserved at every finite time by the bounded log-determinant derivative on GL and the rank-one singular equation; the fixed-rank vector fields are smooth. The k=1,N terms give

    -E' >= s^(-alpha) sum_i D_ii^2 (2 W_ii^2+W12^2+W21^2).

As diagonal entries are uniformly bounded, when s is sufficiently large this implies -E'>=E, while B'<=C sqrt(E). Integrating on each large-B excursion gives a uniform all-time bound on s for bounded starts. The critical set is Z={W11=W22=1}, 0, diag(1,0), diag(0,1); the endpoint terms force DW=WD=0 at criticality. Compact connected omega-limit sets, with fixed energy, give convergence to one nonglobal singleton or eventual small E. Once E<=1/8 the displayed bound gives uniform exponential decay, integrable residual and endpoint displacement bounded by a constant times sqrt(E). The log-determinant derivative is then integrable, so a full-rank start reaching small E has a full-rank endpoint.

For any compact set of PSD symmetric matrices with positive largest eigenvalue and both coordinates of its leading eigenvector nonzero, and with distinct eigenvalues, all the trajectories reach E=0. Indeed in the symmetric eigenchart with gap Delta>0, z_eig=cos(2theta) satisfies z_eig'=-A z_eig(1-z_eig^2). The absolute value cannot increase to one, so convergence to either missing-diagonal singleton is impossible. Convergence to zero contradicts positive leading-eigenvalue growth near zero. The same argument holds in the rank-one case, by its smooth eigenvector equations. Thus a compact set of such reference matrices has a uniform time to E<1/8 and uniformly bounded residual integral on sufficiently close starts: otherwise compactness, finite-time continuous dependence and the strict small-energy threshold give a contradiction. Continuous dependence across rank one follows from uniqueness and Arzela-Ascoli using the uniform finite-time bounds, as in the Critic proof. In particular we may use this uniform tail lemma on the compact PSD rank-one set and on compact PSD sets of mixed rank with a leading-eigenvector coordinate bounded away from zero.

## 3. Exact chart, order, and invariants

For det>0 and distinct singular values the signed-SVD equations are

    A=sum_{j=0}^{N-1} s^(alpha(N-1-j)) h^(alpha j)
      =(s^2-h^2)/(s^alpha-h^alpha),
    s'=N s^(1+p) [(1-x)cos phi-q cos^2 psi],
    h'=N h^(1+p) [(1-x)cos phi+q cos^2 psi],
    phi'=-(A/r)(1-x)sin phi,
    psi'=A cos psi sin psi.

They follow from rotating the two singular frames, whose difference and sum are phi and psi; alternatively insert D=(x-1)I+y diag(1,-1) in the entry-multiplier formula. Define H=h^(-p)-s^(-p)>0 and j=log|tan psi| (if both sine and cosine are nonzero). Then

    H'=-Np(s-h) cos^2 psi,    j'=A,
    ell'=-(A/r)(1-x),        ell=log|tan(phi/2)|.

The planes w=0 and z=0 are invariant by transpose and twisted transpose. Starting off them, their signs never change by full-rank uniqueness. In Theorem A z=0, y!=0 initially and H>0; H cannot reach zero at finite time because H'=-Np(s-h) and s-h is bounded by a multiple of H on every bounded positive-rank finite interval. The same bound handles near-skew starts. Thus the chart applies; for exact skew use cos^2 psi=1. The repeated-singular case is treated separately.

For sufficiently small epsilon, x(0)<1, and it remains <1. Differentiating x=r cos phi gives

    x'=(1-x)[(N/2)(s^(1+p)+h^(1+p)) cos^2 phi+A sin^2 phi]
       -(N/2)(s^(1+p)-h^(1+p))q cos^2 psi cos phi.

At x=1 the last term is strictly negative when q>0 and cos psi!=0. Those inequalities hold at all finite times in the present distinct chart. Hence x cannot first reach 1 from below. Once cos phi>0, |phi| is nonincreasing and h is strictly increasing.

There is also a diagonal Gram-difference invariant, from L'=-DW^T-WD and R'=-W^T D-DW for L=(WW^T)^(1/N), R=(W^TW)^(1/N). Their diagonal derivatives agree. Thus

    (L-R)_11=-4 C z w,     C=(s^alpha-h^alpha)/(s^2-h^2),

with the continuous positive value at s=h. C(0) for W0=epsilon G_epsilon equals epsilon^(alpha-2) C(G_epsilon). At any zero-loss endpoint s>=1, s uniformly bounded, and C is uniformly above zero and below infinity, including as h->0 or h->s. Consequently for finite kappa,

    epsilon^p log |z_inf w_inf| -> -kappa.                 (1)

This identity is useful for the separate exponents, but is not needed to infer the two distinct endpoint regimes.

## 4. Initial inner growth, then entry to the long plateau

Scale W(t)=epsilon Y(epsilon^p t); the inner limit has constant-force equation Y'=A_Y(I). In the above chart remove x and the q cos^2 psi terms from the singular equations and replace 1-x by 1. Then H=k is conserved, psi is fixed, and (log|tan(phi/2)|)'=-A/r<=-s^p. The base G0 has w!=0, so phi is not the repelling angle pi. If the inner solution were global, s'>=-N s^(1+p) implies integral s^p d tau=infinity. If it has finite maximal time, it must be unbounded by finite-time rank preservation; (log s)'<=N s^p again implies the same divergent integral. Thus phi->0, and after cos phi>3/4 the larger singular value blows up in finite time. The smaller one tends to k^(-1/p).

Fix a sufficiently large L and stop this base inner orbit at s=L on its increasing branch. At the corresponding true physical time t0, finite-time continuous dependence of the rescaled equation (G_epsilon->G0) gives s0/epsilon->L and cos phi0>3/4. The scaled H is k+o(1): equivalently H0 differs from its initial value by O(epsilon^(1-p)), since H' is O(epsilon) on a fixed bounded inner interval of duration O(epsilon^(-p)). The j gain is O(epsilon), so epsilon^p j(t0)->-kappa, with the extended interpretation for infinity, and j(t0)->-infinity (G_epsilon->G0). For exact skew omit j.

Fix rho=1/8. While s<=rho and after t0, cos phi>=3/4, |x|<=s, and q<=s/2. Hence

    (N/2)s^(1+p)<=s'<=N(1+rho)s^(1+p).

The trajectory reaches s=rho at t1; integral_{t0}^{t1} s dt <=2 rho^(1-p)/(N(1-p)), and integral A dt <=2N/N times a fixed interval length in s (since A<=N s^(1+p)). Therefore epsilon^p H(t1)->k, h(t1)=O(epsilon), epsilon^p j(t1)->-kappa, and j(t1)->-infinity. Also phi(t1)->0 since ell'<=-(1-rho)s^p and integral s^p dt>=log(rho/s0)/(N(1+rho)). The absolute ell change up to t1 is O(1+|log epsilon|), using the lower growth bound and r>=s/2.

Take 0<delta<1/20. We now reach s=1-delta at t2 in time bounded independently of epsilon (for fixed delta), with the same scaled H and j limits, h=O(epsilon), phi->0. To see it, write c=cos phi, v^2=cos^2 psi. The bracket in s' equals

    (c^2+v^2)/2 * (s_* - s),
    s_*=(2c+h(v^2-c^2))/(c^2+v^2).

For bounded s,h, s_*->1 uniformly as c,v^2->1. On a stopped interval where |tan psi| is small, c remains close to one and s' is bounded below by a positive delta-dependent multiple of s^(1+p) until 1-delta. Since A is bounded on the global bounded region and j(t1)->-infinity, the angular stop cannot occur in that bounded time; H changes by O(1). This proves the claim (with v^2=1 for exact skew).

## 5. The plateau stopping argument

After t2 stop at the first event h=delta or |tan psi|=delta, omitting the second for exact skew; call this t3. For small epsilon, phi stays arbitrarily small. For the entire stopped interval s stays in [1-delta,1+delta]: in that interval h<=delta, v^2>=1-delta^2, c>=1-delta^2, so the exact s_* formula places s_* strictly inside those barriers (|s_*-1|=O(delta^2) with absolute bound <delta). At least one event occurs at finite time, because h'>=c_delta h^(1+p)>0 on this interval. In the same compact plateau rectangle,

    -H'/A = Np(s-h)cos^2 psi/A = Np+O_N(delta),
    (-ell')/A=(1-x)/r = 1+O(delta).

These uniform limits simply evaluate the continuous ratios at (s,h,c,v^2)=(1,0,1,1), where A=1 and r=x=1/2. The O_N(delta) can be replaced throughout by a modulus omega_N(delta)->0; the metric includes h^alpha and need not be Lipschitz at h=0. In particular, if B=integral_{t2}^{t3} A dt, then

    (Np-omega)B <= H(t2)-H(t3) <= (Np+omega)B,
    (1-omega)B <= ell(t2)-ell(t3) <= (1+omega)B.            (2)

When angular event occurs, epsilon^p B->kappa (j(t3)=log delta), provided kappa is finite; if h event occurs, H(t3) is bounded and epsilon^p B is between k/(Np+omega)+o(1) and k/(Np-omega)+o(1). Thus for kappa<K* the angular event must occur for every sufficiently small fixed delta; for kappa>K* the h event must occur (also when kappa=infinity). Otherwise these inequalities contradict the strict comparison between kappa and K*, using j(t3)<=log delta at h event and H(t3)>=0 at angular event. At kappa=K* either event is possible, but epsilon^p H(t3)=O(omega)+o(1), epsilon^p B=K*+O(omega)+o(1); at an h event epsilon^p j(t3)>=-O(omega)+o(1). Here delta is fixed first, then epsilon->0, then delta->0.

**Uniform tails.** At an angular event the limiting initial matrices are symmetric PSD with s in [1-delta,1+delta], h in [0,delta], and a fixed nonzero |sin psi|=delta/sqrt(1+delta^2); their leading eigenvectors have both coordinates bounded away from zero. The compact tail lemma in section 2 gives a uniform residual integral for fixed delta. At an h event h>=delta forever thereafter (x<1, cos phi>0), so -E'>=2N delta^(1+p) E and the residual integral is uniformly bounded directly. In either case the tail ell change is bounded, because r>=a positive fixed lower bound at an h event, and at an angular event s cannot become arbitrarily small on the compact finite-time entry interval or after the small-energy threshold. Similarly |H'|=2Np q cos^2 psi<=2Np |y|, hence the total tail H change is bounded. The endpoints are full rank and zero loss. In particular (2) yields

    epsilon^p ell_inf -> -min(kappa,K*)

for finite kappa and -K* for infinity and exact skew. Because r_inf is bounded and >=1, log|w_inf|-ell_inf is bounded after phi has become small. This proves the asserted w exponents (also directly, independently of (1)).

For kappa<K*, (2) and the bounded tail H change imply epsilon^p H_inf->k-Np kappa>0. Since s_inf>=1 and uniformly bounded, h_inf/epsilon tends to the asserted positive coefficient. The uniform tail reference compact set may be taken rank one in this case (h(t3)->0); all its endpoints equal J_eta. Finite-time continuous dependence plus the uniform small-energy displacement estimate proves W_inf-J_eta->0. No assumption of uniformity as delta->0 is necessary.

For exact skew the h event is the only one, so the w exponent follows and z=0 identically; zero loss gives W_inf->I. At repeated singular values G=rR(phi), the metric is N r^(1+p) times the identity, the diagonal entries remain equal, and w'=0, x'=N r^(1+p)(1-x). Thus x->1 and w_inf=epsilon w(G), proving Theorem A.

## 6. The post-plateau angular suppression identity

We still need the endpoint z exponent after an h event, since the total j gain to infinity is infinite. Define

    R = Np(s-h)/(A H)
      = (N-2)(1-t^alpha)/[(1+t)(t^(-p)-1)], t=h/s in (0,1).

Then

    (log(H |sin psi|))'=A(1-R)cos^2 psi.                  (3)

For every N>=3, 0<R<=1, and 1-R=O_N((1-t)^2) near t=1. To prove this set u=-log t>0. The ratio becomes

    (N-2)/2 * sinh(u/N) /
        [cosh(u/2) sinh((N-2)u/(2N))].

For N>=4 the inequality sinh(c v)>=c sinh(v) for c>=1 gives R<=1/cosh(u/2). At N=3 the ratio is cosh(u/6)/cosh(u/2)<1. The even Taylor expansion at u=0 gives the quadratic estimate. This proves (3) is a monotone amplification identity, not merely an approximation near equal singular values.

After h event h>=delta and s<=M uniformly, so 1-R<=C_delta (s-h)^2 on the whole compact interval. Also H'= -Np(s-h)cos^2 psi. The integral of the right side of (3) on [t3,infinity) is bounded by

    C_delta integral (s-h)(-H') dt <= C'_delta H(t3)^2,

using s-h<=C H for h,s in [delta,M]. Thus

    log H_inf = log H(t3)+log|sin psi(t3)|+O_delta(1).     (4)

Indeed the positive product in (3) excludes H_inf=0 for each fixed epsilon, and psi tends to +/-pi/2 modulo pi since j'=A>=N delta^(1+p); hence |sin psi_inf|=1. At h event H(t3) is bounded above AND away from zero for fixed delta, by s(t3)>=1-delta and h(t3)=delta. In the supercritical case, (2) gives epsilon^p j(t3)->-(kappa-K*) after delta->0; j tends to -infinity, so log|sin psi(t3)|=j(t3)+O(1). Equation (4) proves epsilon^p log H_inf->-(kappa-K*), or -infinity for kappa=infinity.

At any zero-loss endpoint s>=1, s<=M, z_inf=q sin psi_inf=q times its sign (H_inf>0 by (3)), and there are uniform positive constants c,C such that

    c min(H_inf,1) <= |z_inf| <= C min(H_inf,1).

For H<=1 this follows from h=(s^(-p)+H)^(-1/p) and the mean value theorem with s>=1, h bounded away from zero; for H>=1 use monotonicity in H and bounded s. This transfers the exponent to z_inf, proves z_inf->0 and, with w_inf->0, W_inf->I.

At the critical value, epsilon^p H_inf->0 by (2). At an angular event (3) implies H_inf>=H(t3)delta/sqrt(1+delta^2), bounded below for fixed delta because h(t3)<=delta and s(t3)>=1-delta. At an h event (4) and the bound on epsilon^p j(t3) give liminf epsilon^p log H_inf>=-O(omega(delta)). Since H_inf<=H_initial=O(epsilon^(-p)), letting delta->0 proves epsilon^p log H_inf->0 and the stated z exponent. This handles both subsequences, without assuming which stop wins in the critical window.

## 7. Symmetric exceptional sector and all fixed directions

For symmetric G use real ordered eigenvalues lambda(t)>mu(t), not ordered absolute singular values. The inertia is fixed at finite times. If lambda(0)>0, under the constant-force inner system the two eigenvalues obey lambda'=N lambda^(1+p), mu'=N |mu|^(1+p), and the eigenvectors remain fixed. The positive larger eigenvalue diverges first, including when |mu(0)|>lambda(0); the other signed eigenvalue stays bounded and tends to the reciprocal-power constant. The exact signed difference

    K=sign(mu)|mu|^(-p)-lambda^(-p)

has derivative -Np(lambda-mu) cos^2(2theta). Here theta is the eigenangle of lambda; its doubled-angle cosine satisfies z_eig'=-A z_eig(1-z_eig^2), so its absolute value never increases. After the same inner matching at fixed large L, lambda dominates |mu|, then lambda grows from O(epsilon) to rho with derivative >=N(1-rho)lambda^(1+p) (both residual diagonal entries negative), and integral lambda dt is uniformly bounded since p<1. The derivative of K is O(lambda) on this interval. At rho the limit is PSD rank one with both coordinates bounded away from zero, so the compact tail lemma applies. On the tail |K'|<=2Np |D|. Thus K_inf=epsilon^(-p)(sign(mu0)|mu0|^(-p)-lambda0^(-p))+O(1), and the endpoint tends to J_eta. This gives Theorem C, including repeated absolute initial eigenvalues. Negative definite has endpoint zero by its inertia and the prior basin theorem.

For clarity all fixed real G are now covered for N>2. Diagonal matrices have the independent scalar limits 1 for positive entries and 0 for nonpositive entries. A nondiagonal twisted-symmetric G (z=0,w!=0) with det<0 is in the positive or negative definite WT basin of Agent12 and tends respectively to diag(1,0) or diag(0,1). With det>0 it has Theorem A. Symmetric nondiagonal invertible matrices have Theorem C. All remaining invertible matrices have the previously verified generic Critic theorem. Rank one is governed by Agent12's exact P=a+b support and Gram-difference formula: both coordinates of P nonzero give J_eta in the small-init limit, one gives the corresponding diagonal singleton, and P=0 gives zero. Rank zero remains zero. Depth two is already exactly solved by the balanced row formula. The new result is the skew exponential rate and crossover, and the signed-eigenvalue symmetric extension, not a recount of the original Gaussian question.

## 8. Reproduction and limitations

The analytic proof does not use numerical integration. [Diagnostic](../sims/skew_boundary_agent61.py) uses logs of s,H,tan psi,tan(phi/2), reconstructing h/s and 1-h/s via logaddexp/expm1. This avoids cancellation of H when the endpoint is exponentially close to repeated singular values. A finite residual/angle stop is used, not an exact computation of the endpoint. At N=3, epsilon=10^-12, a=2,b=1,phi=1, K*=0.2062994740, the measured epsilon^p log|w| is -0.20825657 (skew), -0.10510848 (half threshold), -0.20821172 (critical), -0.20825657 (1.5 threshold). The supercritical scaled log|z|=-0.10313394 versus predicted -0.1031497370; half-threshold scaled H=0.10313144 versus predicted 0.1031497370. N=4 at epsilon=10^-8 and N=8 at epsilon=10^-6 show the same trends, with finite-depth corrections; all reported residual/angle stops reached. Numerical evidence supports only the derived asymptotics.

No independent mathematical review or exhaustive external priority assessment yet. The critical window beyond the leading logarithmic scale, unequal positive target diagonals, and higher widths are separate next research directions. The three already verified original counts remain unchanged.
