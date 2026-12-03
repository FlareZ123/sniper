# Submacroscopic divergent dominant private intensity

Agent 25, 2026-12-03. New companion to MO 514021; **independent mathematical review and scoped priority pending**, not an additional original count. This extends [the macroscopic dominant-private logarithmic window](macroscopic-dominant-information-agent25.md) by proving the uniform estimates required when the dominant marking rate tends to zero. It also uses [the weighted hook reduction](tilted-critical-window-agent25.md) and [mixed-core finite-intensity window](mixed-core-information-agent25.md).

## Theorem

Use the common-core/disjoint-private cycle model, fixed d>=2 and fixed tilt h>0. Let a_m=n_1/m and q_m=k/m. Assume

    a_m -> 0,  a_m sqrt(log m) -> infinity,
    q_m -> lambda in [0,1],  q_m/a_m -> rho in [0,infinity],
    a_m n_j log(m)/m -> b_j in [0,infinity), j=2,...,d.

Put b=sum b_j and v=h b rho/(1+rho), with rho/(1+rho)=1 at infinity. If W=exp(G-v/2), G~N(0,v), then the TV distance between the induced marked partition and Ewens(h) tends to

    (1/2) E max(|W-1|, lambda^(2h) W).                    (1)

The formula includes rho=0 and b=0. In particular:
* If the core fraction is bounded below, secondary marks have sharp critical size m/(a_m log m) = m^2/(n_1 log m), in general strictly between m/log m and m/sqrt(log m).
* A core sample of comparable size to the dominant class attenuates the information by rho/(1+rho).
* If q_m=o(a_m), every finite b gives TV->0, even though the full latent information need not vanish.
* If liminf q_m/a_m>0 and a_m log(m) sum_{j>=2} n_j/m -> infinity, TV->1. If all b_j vanish then TV->lambda^(2h)/2.

No claim for diverging b with q_m/a_m->0 is made here; the full latent log likelihood then need not be tight. Together with the preceding macroscopic theorem this settles the one-dominant regime at bounded latent information throughout the submacroscopic-to-macroscopic transition, including vanishing core fraction.

## 1. Uniform latent estimates

For this proof abbreviate a=a_m, q=q_m, t_j the Poissonized secondary rates, T=sum t_j and S=a+q+T. We have a sqrt(log m)->infinity, aT log m=O(1), T/a=o(1), T sqrt(log m)=o(1), S>=a and S=O(1). Keep n_1 and k fixed as in the macroscopic proof. Use the same alternative P (independent Gamma(l,1) for the secondary classes) and shared reference Q (Gamma(l+X,1), multiplier t_j/(1+a)), with dominant X conditional on l from the fixed-total Dirichlet-multinomial. The total-count replacement costs O(sqrt T). Under the shared reference after replacement the full Ewens law is conditioned on every full cycle meeting the core, event A. Here Pr(A|N)=(m)_{n_1+N}/(m+h)_{n_1+N}->1, so that conditioning may be removed at o(1) TV. The core sign weight remains bounded and its normalization tends to 1.

Select latent cycles (log m)^8<=l<=m/log^2 m. The Ewens estimates of the macroscopic proof give selected count J/log m->h, omitted expected count O(log log m), selected total core mass K with E K=O(m/log^2 m). Its exact beta-binomial estimate now gives E[(X-a l)^2|l]<=C a l. The omitted-cycle replacement cost O(sqrt(T log log m)) still vanishes. On selected cycles, the sharper NB-to-Poisson KL inequality (2) in the macroscopic proof gives total error

    O(log m [T^2+T^(3/2)/log^4 m+T/log^8 m])=o(1),

since T sqrt(log m)->0. Call the resulting models P',Q' as before. Under Q' the selected dominant counts X may be jointly replaced by independent NB(l,a); the Gamma normalization comparison there has KL O(a K/m), and selected multinomial-to-Poisson total variation is o(1) since selected normalized mass is o_P(1). This works for a tending to zero. All bounds apply also to the bounded core-sign reweighting.

For a selected cycle set epsilon=(X-a l)/((1+a)l), mu=lT(1+epsilon), and u=-epsilon(Y-mu) with Y the sum of small counts. For every fixed even integer j>=2, centered geometric-sum moments give

    E|X-a l|^j <= C_j((la)^(j/2)+la) <= C'_j (la)^(j/2),

because l a->infinity uniformly on the selected range. To justify the first inequality, the centered moments of one geometric(a) variable of each fixed order >=2 are bounded in absolute value by C_j a for a<=1; expand independent sums, retaining only terms where each distinct index has exponent >=2. Thus E|epsilon|^j<=C_j(a/l)^(j/2). With conditional Y~Pois(mu), direct Poisson moments yield

    E u=0, E u^2=aT/(1+a)+O(T (a/l)^(3/2) l),
    E u^4=O((aT)^2+a^2 T/l),
    E|u|^3=O((aT)^(3/2)+a^(3/2) T/sqrt(l)),
    E[lT epsilon^2]=aT/(1+a), Var(lT epsilon^2)=O((aT)^2).

The stated fourth/third bounds follow by substituting the epsilon moments into E[(Y-mu)^4|X]=mu+3mu^2 and the Cauchy-Schwarz bound E|Y-mu|^3<=C(mu^(3/2)+mu); use 1+epsilon>=0 and its moment expansion. The exact log ratio is ell=-Y log(1+epsilon)+lT epsilon. The event all selected |epsilon|<=1/2 has probability tending to 1 by the second moments and E J=O(log m). On it the Taylor remainder after u-lT epsilon^2/2 is O(epsilon^2|Y-mu|+|epsilon|^3(Y+lT)); its total expected absolute value is o(1) by the displayed moments and minimum l=log^8 m (even the weaker rate-independent bound from the macroscopic proof suffices). Conditional independent-cycle Lyapunov and quadratic-mean concentration give

    log L=sum ell -> N(-h b/2,h b), L=dP'/dQ'.

If b=0 use variance convergence. The exact L has mean 1 and the limiting lognormal has mean 1, so L is uniformly integrable. The bounded factors f_l=1+clip(u)-E_{Pois(mu)}clip(u), clip to [-1/4,1/4], set f_l=1 for l<log^8 m, approximate the likelihood as in Section 3 of the macroscopic proof: total clipping/recentering errors are controlled by sum E|u|^3=o(1), and sum u^2 concentrates at h b using the fourth moments. Thus min(product_selected f_l,A_cut) approximates L in L1 after m->infinity and A_cut->infinity.

## 2. Uniform insertion projection and disappearance of the no-private-cycle conditioning

Use observed intermediate block sizes

    I={log^10 m <= s <= m S/log^4 m}.

Then log(product_selected f_l)-log(product_{I} f_l)->0 in Q' probability. Here E[s|l]=lS, Var(s|l)<=C l S: the hypergeometric mask contributes at most lq, the beta-binomial X at most C la, and conditional secondary counts contribute O(lT+laT^2); the same estimate holds in the independent NB replacement. On the lower range l>=log^12 m the mean l S is at least log^(11.5) m eventually, so Chebyshev makes any missing lower endpoint probability o(1). The band log^8 m to log^12 m costs O(log log m sqrt(aT)) by E(log f_l)^2<=C aT on selected cycles, from Section 1. For l<=m/log^6 m, exceeding the upper endpoint has probability O(log^-2 m) by Markov, costing O(log m sqrt(aT)/log m)=o(1) by Cauchy-Schwarz; the remaining upper band costs O(log log m sqrt(aT)). For l>m/log^2 m the mean exceeds the upper endpoint by a factor log^2 m, so Chebyshev and the Ewens count estimate imply that no such cycle enters I with probability 1-o(1). Cycles l<log^8 m have factor 1. This proves the replacement and permits a bounded cutoff on the observed middle product.

Transfer the bounded weight to full E using the TV approximations in Section 1. Since Pr(A^c)->0, discard 1_A/a_N, where a_N=Pr(A|N), with o(1) L1 error at fixed cutoff. On A the core sign equals (-1)^(m-J_obs-J_new), using the observed cycle count and the new hidden-only cycle count. This identity can be used after discarding A at o(1) error for bounded weights. Write R=k+n_1+N=mS+O_P(sqrt(mT)) and H=m-k. The observed Ewens partition on R labels has J_obs/log m->h, since log R/log m->1 and cycle count variance O(log R). For its blocks in I, total size K satisfies K/R=O_P(log^-4 m) by the Ewens cycle count estimate, so the omitted block count is O_P(log log m). The hidden allocation total U to I satisfies E[U|obs]=H K/(R+h), hence U=o_P(m).

Conditional on observed partition and these selected hidden allocations, the remaining new-cycle parity expectation equals

    (R-K-h)_{H-U}/(R-K+h)_{H-U} -> lambda^(2h).

Indeed R-K tends to infinity and (R-K)/(R-K+H-U)->lambda. When lambda=0 the same conclusion follows from bounding the product by C_h((R-K)/(R-K+H-U))^(2h) once R-K>2h, using log(1-x)<=-x and a harmonic-sum bound; for positive lambda use the product logarithm or gamma ratio. This also covers H=0. Boundedness gives L1 convergence.

Replace selected hidden counts by independent NB(s_i,beta), beta=(1-q)/S, potentially diverging. Conditional on the observation, use the Dirichlet-multinomial Gamma representation, total shape A0=R+h. The selected multinomial total can be replaced by Poisson at its conditional mean at o(1) TV (normalized selected Gamma mass=o_P(1)). For H>0 the conditional averaged KL for replacing the independent Poisson means H G_i/G by beta G_i is at most

    (H K/A0) [A0/L1 - 2 + L1/(A0-1)], L1=H/beta=mS.

The bracket equals (A0-L1)^2/(A0 L1)+L1/[A0(A0-1)]. Since A0-L1=O_P(sqrt(mT)+1), S>=T and mS->infinity, it is O_P(1/(mS)). The KL is O_P((K/R)/S)=o_P(1), since S>=a>>log^-1/2 m and K/R=O_P(log^-4 m). If H=0 the replacement is exact. This gives independent NB hidden allocations at joint conditional TV error tending to zero in expectation.

Similarly replace colors on the K selected labels by iid categorical proportions p=(q,a,t_2,...,t_d)/S. Without replacement to actual proportions has chain KL <=sum_{i<K}(d+1)i/(R-i)^2=o_P(1), as in the macroscopic proof. Actual to deterministic proportions costs conditional KL at most K times the chi-square difference O_P(1/(mS)), since the small totals are independent Poisson, E[(N_j-mt_j)^2]/(mt_j)=1 when t_j>0. Zero categories are omitted. These are bounded-weight comparisons (or comparisons of the bounded functional (1-density)_+). At fixed cutoff, the resulting observed density functional is

    (1+lambda^(2h) e_obs) E_U[min(product_I f_l,A_cut)|obs],

e_obs=sigma(-1)^(m-J_obs). The reference size law is unchanged. No unbounded likelihood transfer has been made.

## 3. Uniform score expansion even as S vanishes

Aggregate secondary colors. On an observed block of size s in I define

    y0=j-s q/S, y1=X-s a/S, y=Y-s T/S,
    U~NB(s,beta), V=U-beta s, Delta=y0+V,
    l=s/S+Delta, A1=y1-a Delta, B1=Delta+y1.

The exact score u=-epsilon(Y-mu) uses epsilon=A1/((1+a)l) and Y-mu=y-T B1/(1+a). Use

    u_tilde=-S/((1+a)s) A1 (y-T B1/(1+a))

as in the macroscopic proof. We now establish uniform error bounds rather than assuming beta bounded. For even j>=2, the central moment bounds from expanding iid centered Bernoulli and geometric summands give

    E|y1|^j <= C_j (s a/S)^(j/2),
    E|y0|^j <= C_j s^(j/2),
    E|y|^j <= C_j[(s T/S)^(j/2)+s T/S],
    E|V|^j <= C_j s^(j/2)(1+beta)^j <= C'_j s^(j/2) S^(-j).

Here s a/S->infinity uniformly because s>=log^10 m, a>>log^-1/2 m, S=O(1); and centered moments of a single geometric(beta) are bounded by C_j(1+beta)^j, uniformly beta>=0. Hence E|Delta|^j,E|B1|^j<=C_j s^(j/2)/S^j and E|A1|^j<=C_j (sa/S)^(j/2) (use a/S<=1). On |Delta|<=s/(2S) we have l>=s/(2S)>log^8 m and

    |1/l-S/s|<=C S^2 |Delta|/s^2.

Holder and these moment bounds (using high even orders as needed) show that the denominator replacement has L2 and L1 error O(s^-1/2): equivalently the multiplicative difference between the two denominators is at most C S |Delta|/s on this event, whose fixed-order norm is O(s^-1/2), while all fixed polynomial score norms are bounded. The exceptional probability is O_j(s^(-j/2)); using sufficiently high moments and bounded f makes its contribution O(s^-1/2).

More precisely, Cauchy-Schwarz applied to A1 and y gives for j=2,3,4,

    E|S A1 y/s|^j <= C_j[(aT)^(j/2)
                    +S^((j-1)/2) a^(j/2) sqrt(T) s^((1-j)/2)].

The B1 term has j-th moment <=C_j T^j(a/S)^(j/2) <=C_j(aT)^(j/2), since T<=S. Thus E|u_tilde|^j and the good-event score moments are O((aT)^(j/2)+s^-1/2). Clipping costs L1 O((aT)^(3/2)+s^-1/2) and L2 O(aT+s^-1/2): for the L2 bound use the sharper fourth-moment error term s^-3/2 before square-rooting. The conditional centering correction in f at actual l,X is at most C |epsilon|^3(mu^(3/2)+mu). On the good event mu<=C sT/S, and E|epsilon|^j<=C_j(a S/s)^(j/2); hence the correction has L1 and L2 norm O((aT)^(3/2)+a^(3/2) T sqrt(S)/sqrt(s)). Use boundedness on the exceptional event. We obtain

    ||f-1-u_tilde||_2 <= C(aT+s^-1/2),
    |E(f-1-u_tilde)| <= C((aT)^(3/2)+s^-1/2),
    E|f-1|^j <= C((aT)^(j/2)+s^-1/2), j=2,3,4.          (2)

The exact conditional mean cancellation in the macroscopic proof is algebraic and remains valid at these rates:

    E_U u_tilde =
    -S/((1+a)s)(y1-a y0)y
    + S T/((1+a)^2 s)[(y1-a y0)(y0+y1)-a s beta(1+beta)].

Cov(y1-a y0,y)/s=-a(1-q)T/S^2, Cov(y1-a y0,y0+y1)/s=a(1-q)T/S^2, and beta(1+beta)=(1-q)(1+a+T)/S^2, so the unconditional mean is exactly zero. Define

    w_s=-S/(1+a)[(y1-a y0)y/s+a(1-q)T/S^2].

The centered difference E_U u_tilde-w_s has L2 norm O(T) uniformly: its random part is S T/((1+a)^2 s) times a centered product (y1-a y0)(y0+y1); both centered factors have fourth-moment norms O(sqrt(s)) as a<=1, S=O(1). Write g_s=E_U f. Then (2) gives

    |E g_s-1| <= C((aT)^(3/2)+s^-1/2),
    ||g_s-1-w_s||_2 <= C(T+s^-1/2),
    E f^2 <= 1+C(aT+s^-1/2).

The last follows from exact mean cancellation. Given block sizes, color and hidden factors are independent; the Ewens exponential count bound yields E(product_I f)^2=O(1), because log m*aT=O(1), s>=log^10 m, and R<=O(m) with Poisson tail. Thus the independent-color projection can remove A_cut at L1 cost O(1/A_cut). This justifies passing from the bounded comparison to the exact product g_s.

## 4. Exact uniform information expansion

Let A_c be centered single-color value 1_dominant-a 1_core and B_c the centered small-color indicator. The covariance formula from the macroscopic proof gives

    Var(w_s)=S^2/(1+a)^2 [
       (1-1/s)(Var(A_c)Var(B_c)+Cov(A_c,B_c)^2)
       +Var(A_c B_c)/s].

Write S0=a+q. In the leading term D=S^2/(1+a)^2 (Var(A_c)Var(B_c)+Cov(A_c,B_c)^2), direct substitution of

    Var(A_c)=(a+a^2 q)/S - a^2(1-q)^2/S^2,
    Var(B_c)=T/S(1-T/S),
    Cov(A_c,B_c)=-a(1-q)T/S^2

gives the exact identity

    D-a q T/S0 =
      T^2/(1+a)^2 [-(a+a^2 q)/S
          +a^2(1-q)^2/(S S0)+2a^2(1-q)^2/S^2].          (3)

Since a<=S0<=S, q in [0,1] and a<=1, the absolute value of (3) is <=5 T^2, uniformly even as S0->0. The finite-size term in the variance is O(1/s), since the individual color values are bounded and S=O(1). This uniform identity is important: an uncontrolled O(T^2/S) error would not suffice in the present regime.

The conditional sum of variances on I tends to h b rho/(1+rho) by (3), J_I/log m->h, T^2 log m->0, and aT log m->b. Third and fourth moment bounds for w_s follow from the first-term estimate of Section 3. Conditional Lyapunov (or variance convergence at v=0) and concentration of sum w_s^2 give the Gaussian limit and quadratic correction. The sum of centered differences g_s-1-w_s has variance O(log m(T+log^-5 m)^2)=o(1); their total mean is O(log m[(aT)^(3/2)+log^-5 m])=o(1). The total third-order Taylor remainder of log g_s vanishes by (2). Therefore

    product_I g_s -> exp(N(0,v)-v/2),

with convergence of characteristic functions of its logarithm conditional on sizes in probability to the deterministic normal characteristic function. The parity e_obs of an Ewens(h) partition on R->infinity is asymptotically fair, since its expectation is O_h(R^(-2h)), and is a function of sizes. Hence parity and the Gaussian factor are independent in the limit. Applying the bounded Lipschitz positive-part functional to the density as in the macroscopic proof yields (1); its limiting mean is 1, and averaging over the independent sign gives the stated absolute-deviation expression.

## 5. Fixed counts and supercriticality

Poisson bracket the secondary totals with means (n_j-n_j^(2/3)-m^(1/4))_+ and n_j+n_j^(2/3)+m^(1/4). These preserve a_m n_j log(m)/m limits and dominate the target in each direction with probability 1-o(1). Restriction monotonicity of TV and joint totals replacement give the fixed-count limit. In the supercritical regime with liminf q/a>0, restrict secondary marks to total floor(B m/(a log m)) for each fixed B. Along subsequences the restricted intensity vector has a convergent subsequence of sum B, and q/a has a limit in [c,infinity] for some c>0. Formula (1) bounds the liminf by a lognormal likelihood with v>=hBc/(1+c); uniformly as B->infinity this lognormal tends to zero in probability, so TV->1. This proves the claimed sharp threshold in the stated regime.

## Exact diagnostic

Run python sims/submacroscopic_dominant_information_agent25.py from the dossier root. Local PASS: 4,552 exact rational uniform variance and gamma-bridge identities. The diagnostic enumerates finite block multinomial laws with a as small as 10^-6, q from zero to one and a range of T, checks exact (3) and its uniform bound, finite-s variance and the stable Gamma-KL bracket identity. The analytic probability bounds above, not numerical extrapolation, establish the limit.
