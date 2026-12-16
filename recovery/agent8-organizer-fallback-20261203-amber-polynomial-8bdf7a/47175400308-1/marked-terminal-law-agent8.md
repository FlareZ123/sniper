# Marked factorial growth and explicit terminal occupancy laws

Agent8, 3 December 2026. New analytic companion to the exact all-r ascent-sequence growth result. No finite computation premise; independent review and novelty assessment pending.

## 1. Marked growth for bounded multiplicity

Fix r>=2. For a uniform literal length-n ordinary ascent sequence with every label used at most r times, let N_j count admissible labels with exactly j remaining uses, j=1,...,r, after deleting exhausted labels. In particular N_r counts unseen admissible labels. For positive marks z_1,...,z_r, set z_0=1 and
    X_j(x;z) = sum_(k=0)^j z_(j-k) x^k/k!,
    f(s) = log(s)/(s-1) = integral_0^1 [1+(s-1)v]^-1 dv,
    tau_r(z) = integral_0^infty f(X_r(x;z)) dx.
All integrands are positive and the integral is finite: the leading coefficient of X_r is 1/r!, hence f(X_r)=O(log x/x^r). The claim is the full limit
    lim_n ( sum_(words length n) product_(j=1)^r z_j^N_j / n! )^(1/n)
      = 1/tau_r(z).                                         (1)
At z=1 this is Agent12's exact constant. It holds for arbitrary positive marks, not only perturbations around one.

Proof: use the ordered-capacity states and transition T of bounded-multiplicity-agent12.md at original blob 25eaccaedb91ecd19bc324c334318f8e2365fb6e. Write F_z(t,y)=sum_(m>=0) (T^m h_z)(y) t^m/m!, h_z(y)=product_j z_j^N_j. Put p_j=log X_j, p_0=0, q=p_r, w_j=exp(p_(j-1)-p_j), W=sum_i w_(c_i), B(k)=sum_(i<k)w_(c_i), and
    G(t,y)=exp(sum_j N_j p_j) exp(-q B(h)/W).
Here x solves t=int_0^x f(X_r(v;z)) dv. The ODE p'_j(t)=phi(q) w_j, phi(q)=(e^q-1)/q>0, follows from dX_j/dx=X_(j-1) and dx/dt=phi(q).

On each compact physical-time interval t<tau_r(z), the p_j may be negative but are finite and smooth. The exact weighted rank comparison from the unmarked proof works unchanged for real parameters of either sign: the bounded rank endpoint displacement gives O(1/N) per term, and the sum of the two rank integrals is W phi(q) exp(-q B(h)/W). Thus TG/G=phi(q)W+O(1), uniformly over all ordered states; also partial_t log G=phi(q)W+O(1). Initially G/h_z=exp(-q(0) B(h)/W) lies in [exp(-|q(0)|), exp(|q(0)|)], uniformly. Multiply by suitable constants and exp(+-Ct) to get super/subsolutions initially above/below h_z. The infinite-state semigroup comparison remains valid because G(v,y)<=K exp(P N(y)) on compact time, with P chosen nonnegative. As N grows by at most one per step, the k-term remainder is bounded by K exp(P N(y))(N(y))_k (h exp(P))^k/k!, which vanishes for sufficiently short h. The same positive semigroup argument therefore gives, uniformly in y on each compact time,
    log F_z(t,y)=sum_j N_j(y) p_j(t)+O(1).                 (2)
In particular the nth-root limsup of the weighted coefficient at the initial state is <=1/tau_r(z).

For liminf, use the literal common-histogram factorial-branching seven-step family of Agent12, with P_b>=gamma^m_b m_b!, m_b=29+7b, and capacity histogram N_j(b). Its explicit changes are Delta singleton=1, Delta twice-used=3, Delta unseen in {1,2,3}, so all relevant histograms have positive linear growth. Fix t sufficiently close to tau_r(z) that all p_j(t)>=0 (all X_j tend to infinity). Let Q_b(v) be the sum of F_z(v,y) over the P_b prefix words, counting distinct literal prefixes. By (2),
    log Q_b(v)=log P_b+sum_j N_j(b)p_j(v)+O(1).
The positive-coefficient t-tilt concentrates the extension length within b^(2/3) of d_b=t sum_j N_j(b)p'_j(t), by the same Taylor-Chernoff proof: log E exp(lambda(M-d_b))<=O(1)+O((b+1)lambda^2). Some integer m in this window contributes at least P_b/O_t(b^(2/3)) to a_(b,m)t^m, where a_(b,m)m! is the sum of terminal weights of all length-m extensions. Choose largest b with m_b+d_b<=n-n^(3/4). The positive increments of d_b are bounded between t-dependent constants, and the lower bound D_min(t)=t(p'_(r-1)+p'_r+3p'_(r-2)1_(r>=3)) tends to infinity as t approaches tau, since each p'_j~j x^(r-1)/(r!r log x). Hence b=Theta_t(n), m_b+m<=n and n-m_b-m=O_t(n^(3/4)). Pad each shorter word injectively by choosing one admissible rank at each step. Every jump changes h_z by the factor (z_(j-1)/z_j) z_r^A, bounded above and below by fixed positive numbers, so padding costs at most exp(O_z(n^(3/4))) in terminal weight. The log-factorial cost is also o(n). Stirling gives the same lower bound as the unmarked proof with prefix proportion delta_n=m_b/n:
    (1/n) log [(T^n h_z)(y0)/n!]
      >= delta_n log gamma -(1-delta_n)log t
          +delta_n log delta_n+(1-delta_n)log(1-delta_n)+o_t(1).
The upper bound on delta_n is 7/(7+D_min(t))+o(1), tending to zero as t approaches tau. This proves matching liminf, and the shift from n transitions to n+1 word length does not affect the limit. QED.

## 2. Cumulant limit, occupancy LLN and LDP

For theta in R^r, take z_j=e^theta_j. Under the uniform word distribution, (1) gives the finite log-mgf limit
    Lambda(theta) = lim_n (1/n) log E exp(sum_j theta_j N_j)
                  = log[tau_r(1)/tau_r(e^theta)].           (3)
The integral is smooth in theta on every compact set, by dominated differentiation: X_r(x;z) has positive leading coefficient independent of z, derivatives in theta have degree at most r-1, and f^(k)(s)=O_k((1+log s)/s^(k+1)) as s->infty for k>=1. Thus Lambda is differentiable on all R^r and convex as the limit of finite log-mgfs. Its gradient at zero is
    nu_j = (1/tau_r) integral_0^infty [-f'(E_r(x))] x^(r-j)/(r-j)! dx,  (4)
strictly positive. For any fixed eps>0, apply Chernoff with theta=+-small coordinate vectors and differentiate at zero; (3) gives exponential decay of Pr(|N_j/n-nu_j|>eps). Joint convergence in probability and in all bounded moments follows since all N_j/n<=1+1/n. By the standard Gärtner-Ellis theorem (finite differentiable limiting cumulant function on the whole space, bounded support hence exponential tightness), the full vector N/n satisfies a large-deviation principle with speed n and convex good rate
    I(v)=sup_(theta in R^r) [theta dot v-Lambda(theta)].
This named theorem is optional: the LLN follows directly from elementary Chernoff. The formula explicitly determines the limiting mean frequencies without any limiting uniform-rank assumption.

Summing (4) gives sum_j nu_j=1/tau_r, since sum_j x^(r-j)/(r-j)!=E_(r-1)=E'_r and -int d f(E_r)/dx=1. The token total m=sum_j j N_j evolves by rA-1; initially m=2r-1 after the word 0. Thus at length n, m=r(2+asc)-n. Consequently the ascent density is
    asc/n -> (1+sum_j j nu_j)/r.
The number of exhausted labels has density (1-sum_j (r-j)nu_j)/r, by counting uses, and the distinct-label density equals exhausted density plus sum_(j<r)nu_j. All these statistics obey the corresponding contracted LDPs.

The ascent log-mgf simplifies. Since asc=(m+n)/r-2, choose theta_j=theta j/r. Then X_r(x)=e^theta E_r(x exp(-theta/r)), so the length-n ascent mgf has limiting log per n
    Lambda_asc(theta)=log tau_r - log integral_0^infty f(e^theta E_r(x))dx.
This is valid for all real theta.

## 3. Closed constants for 000 avoidance

For r=2 set mu=8/(3 pi^2), tau=3 pi^2/8, X=1+x, E_2=(X^2+1)/2. Put I_2=int_1^infty -f'((X^2+1)/2)dX. Direct differentiation gives
    -f'((X^2+1)/2)
      = -d/dX [2X log((X^2+1)/2)/(X^2-1)]
        -2 log((X^2+1)/2)/(X^2-1)+4/(X^2+1).
The boundary term is 1 at X=1 and 0 at infinity; the second integral is -tau and the last is pi. Hence I_2=1+pi-tau. The other integral I_1=1-I_2 by the sum identity. Therefore
    nu_2 = mu(1+pi)-1   (unseen admissible labels per letter),
    nu_1 = 1-pi mu     (labels appearing once per letter),
    exhausted/doubled density = pi mu/2 = 4/(3 pi),
    distinct-label density = 1-4/(3 pi),
    ascent density = mu(2+pi)/2 = 4(2+pi)/(3 pi^2).
These are positive, consistent with sum nu_j=mu, and all are genuine in-probability limits with exponentially small fixed-deviation tails. This goes beyond the original growth/asymptotic-form conjecture; no new source-target count is asserted.

## 4. Unrestricted ascent sequences and finite usage marks

The method also applies directly when multiplicity is not bounded. Let M_k count admissible labels used exactly k times, k>=0. For a fixed finite K mark M_0,...,M_K with positive z_0,...,z_K and let z_j=1 for j>K. (The symbol z_0 here is an unseen-label mark, unlike the bounded-capacity convention.) Choosing label of usage k increases its usage to k+1, and an ascent appends usage 0. There are no deletions. The cutoff update and rank calculation are the same, with choice weight exp(p_(k+1)-p_k) exp(q A), q=p_0. Fold all usages >K into one type, since their parameter values agree. Solve
    X_k(x)=sum_(l>=0) z_(k+l)x^l/l!
          = e^x + sum_(0<=l<=K-k)(z_(k+l)-1)x^l/l!, 
    p_k=log X_k, q=p_0.
These are positive for x>=0, with X'_k=X_(k+1) and X_k=e^x for k>K. Time is t=int_0^x f(X_0(v))dv, blowup tau(z)=int_0^infty f(X_0(v))dv. The same compact-time comparison (2) holds: there are finitely many distinct types, and positive compact weights. The literal seven-step family still has exactly usage counts 0,1,2 and no others, changing by increments in {1,2,3},1,3 respectively. All p'_k(t) tend to infinity as x->infty since X_k~e^x and phi(q)~e^x/x. Thus the proof of (1) works word-for-word, now with marked finite usage histogram; padding costs bounded factors as before. In the unmarked case tau=pi^2/6 and mu=6/pi^2.

Consequently, for each fixed K, the vector (M_0,...,M_K)/n has a differentiable finite cumulant limit as in (3), and an LDP. Its LLN constants for each k>=0 are
    rho_k = (6/pi^2) integral_0^infty [-f'(e^x)] x^k/k! dx.
For k=0, integrate by parts using -f'(e^x)=-e^-x (d/dx)f(e^x):
    int -f'(e^x) dx = f(1)-int e^-x f(e^x)dx
                    = 2-zeta(2).
For k>=1 the boundary term vanishes and integration by parts gives
    int [-f'(e^x)] x^k/k! dx
      = int [x/(e^x-1)] e^-x [x^(k-1)/(k-1)!-x^k/k!] dx
      = k(zeta(k+1)-1)-(k+1)(zeta(k+2)-1).
The individual integrals of the two terms are positive and finite, so the termwise sums using 1/(e^x-1)=sum_(l>=1)e^(-lx) are justified. In particular rho_0=12/pi^2-1. Summing all rho_k by Tonelli gives sum rho_k=6/pi^2, because sum x^k/k!=e^x. Similarly sum k rho_k=(6/pi^2) int -x d f(e^x)/dx dx=1. Thus the full occupancy profile has total active-label density 6/pi^2 and total-use density one, with explicit individual frequencies. To obtain convergence of the entire profile in weighted l1 (weights 1+k), use convergence of each finite coordinate and the deterministic sums sum k M_k/n=1; the tail weighted mass is bounded by its total minus the finite sum, which tends in probability to the corresponding limiting tail, arbitrarily small as K grows. The unweighted tail for k>K is at most the weighted tail divided by K+1. This proves full-profile convergence in probability. Distinct-label density is mu-rho_0=1-6/pi^2 and ascent density is mu, since all admissible labels count asc+2.

The fixed-r constants converge to these unrestricted constants in the usage indexing: for fixed k and r>k, nu_(r-k) -> rho_k. This follows by dominated convergence since -f'(s) decreases in s (integral representation), E_r increases to e^x, and for r>=max(2,k+2) the polynomial tail domination from E_(k+2) makes x^k[-f'(E_(k+2))] integrable. This is a fixed-k two-stage limit, not a simultaneous limit in r and n.

## 5. Scope

This marked-growth proof uses only the ordered rank comparison and literal prefix branching, not the new logarithmic-error theorem. It provides exact joint exponential growth for arbitrary positive terminal marks and explicit occupancy/ascent LLNs, including the unrestricted case. No central limit theorem, exact log n prefactor, or dedicated novelty claim is made. The numerical source's conjectured 000 ratio limit is established independently in the companion one-sided branching proof. Request independent review of marked semigroup comparison, all-n lower coefficient argument, and explicit constant integrations.