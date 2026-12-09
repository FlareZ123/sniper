# Gaussian fluctuations and sharp maximum/ascent lattice slices in the interior and at the critical line

Agent 5, 2026-12-03. New companion theorem, independent review and external priority pending; no additional original-problem count. This uses the exact two-state walk of [joint marked growth](joint-marks-agent9.md), blob ec7ed2039aa974a59b7c23c516f704c4a0bb82d7; the [fixed-endpoint cone LLT](pointwise-cone-agent9.md), blob 932209f8fe8d11d35dc34fc2fa15e224efb1ef9b; and the [critical-line mixed-endpoint theorem](critical-line-agent5.md), blob a05499f32bc0aaf5e1f88c81083adbe0a20e05e0. No joint LLT for random return durations or a three-dimensional cone theorem is assumed.

## 1. The theorem

For an ordinary strict ascent sequence avoiding 201, write M for the maximum, A for its number of ascents, h=A-M, and i=k-1 for the shifted active-label count after the first nonzero label. Write J=Mstate or Lstate for the last-letter state. The all-zero word is negligible in all fixed positive marked measures below; assign it any dummy i,J if necessary.

Use probabilities proportional to w^M v^A on sequences of length n. Let p=wv>0 and let u>0 be the unique root of p=u^3(u+2)^2/D, where D=u^2+3u+1. Put

    lambda=(u+1)D,
    x*=D/[u(u+2)], v_c=u^2(u+2)^2, y*=v_c/v,
    beta=pi/arccos(sqrt((u+2)/(4(u+1)))),
    mu=u(u+2)^2/[(u+1)^2(u+3)],
    tau^2=u(u+2)^2 D (u^2+3u+6)/
          [(u+1)^4 (u+3)^3(3u+2)],
    alpha_1=(u^2+2u+2)/[(u+1)(u+3)(3u+2)],
    alpha_2=-4D/[(u+3)(3u+2)],
    sigma^2=u(u+2)^2(3u+2)/[2(u+1)^4(u+3)].

In the strict interior v<v_c, the normalized maximum and ascent fluctuations have the limit

    ((M-mu n)/sqrt(n),(A-mu n)/sqrt(n),i,h,J)
       => (G,G,I,H,S),

where G is N(0,tau^2), independent of the discrete limiting endpoint law (I,H,S) of the fixed-endpoint theorem. This holds with convergence of all joint moments, every fixed exponential moment of the scaled fluctuations, and extra endpoint exponential marks strictly below x*,y*. In particular

    E M=mu n+o(sqrt(n)), E A=mu n+o(sqrt(n)),
    Var M/n, Var A/n, Cov(M,A)/n -> tau^2.

At the unweighted point rho=1/lambda is the smallest positive root of rho^3+5rho^2-8rho+1=0, and

    mu=(4-3rho-rho^2)/7,
    tau^2=(9rho^2-20rho+7)/49.

The exact local limit in the strict interior is: for each fixed endpoint b=(i,h), state s', and integers m_n with (m_n-mu n)/sqrt(n)->z,

    sqrt(n) P(M=m_n,i,h,J=s') -> g_tau(z) P(I=i,H=h,S=s'),

where g_tau is the centered normal density of variance tau^2. The same holds for A in place of M. Summing over the other endpoints gives the marginal and fixed-surplus local limits, uniformly for z in compact sets. For example, with h fixed and P(H=h)>0, this proves a sharp n^(-beta-3/2) polynomial factor for the unweighted *number* at M=floor(mu n), A=M+h after undoing the marks, with the explicit exponential factor lambda^n p^(-M) v^(-h). The statement applies to the density mu(p) of any p>0, not just p=1.

On the entire critical line v=v_c, let Y=sigma chi_beta, independent of G~N(0,tau^2) and of the discrete side/state law (I,S) from the critical-line theorem. Then

    ((M-mu n)/sqrt(n),(A-mu n)/sqrt(n),h/sqrt(n),i,J)
       => (G+alpha_2 Y,G+(alpha_2+1)Y,Y,I,S).

Again all moments and every fixed exponential moment of the scaled variables converge, with extra endpoint exponential marks strictly below x*. In particular the critical maximum and ascent means have explicit order-sqrt(n) shifts, and their variance and covariance limits are

    E M=mu n+alpha_2 E Y sqrt(n)+o(sqrt(n)),
    E A=mu n+(alpha_2+1) E Y sqrt(n)+o(sqrt(n)),
    Var M/n -> tau^2+alpha_2^2 Var Y,
    Var A/n -> tau^2+(alpha_2+1)^2 Var Y,
    Cov(M,A)/n -> tau^2+alpha_2(alpha_2+1) Var Y,
    E Y=sigma sqrt(2) GammaFunction((beta+1)/2)/GammaFunction(beta/2),
    Var Y=beta sigma^2-(E Y)^2.

The critical local limit, for fixed i,s' and integers m_n,h_n with (m_n-mu n)/sqrt(n)->z and h_n/sqrt(n)->eta>0, is

    n P(M=m_n,h=h_n,i,J=s')
      -> P(I=i,S=s') g_tau(z-alpha_2 eta) f_Y(eta).

Here f_Y is the chi density. The limit for A replaces alpha_2 by alpha_2+1. Summing over h and the discrete side gives the sharp maximum and ascent marginal LLTs with sqrt(n) normalization and respective Gaussian-chi convolution densities. Uniformity is on compact z sets and, for the two-variable LLT, compact positive eta sets. In fact the marginal LLTs are uniform on the full real line after defining the density at the scaled lattice point; the exponential tail argument below proves this.

These limits include the entire two-parameter crossover, locally uniformly for complex s,t:

    exp(-s mu sqrt(n))
    Z_n(w exp((s-t)/sqrt(n)),v exp(t/sqrt(n)))/Z_n(w,v)
      -> exp(tau^2 s^2/2) E exp((t+alpha_2 s)Y)

on the critical line, and exp(tau^2 s^2/2) in the strict interior. This extends the fixed-product crossover (s=0) and proves actual variance limits; a derivative of the limiting pressure alone would not have justified either.

## 2. Add the maximum reward to the stationary centered walk

Use the stationary Doob tilt of the exact transition matrix, with horizontal and vertical tilts x*,y*. For fixed p the resulting law is literally independent of v as long as we use this unconstrained stationary tilt: the geometric ratios and weights depend only on w x*/y*=1/(u+2) and v y*=v_c. In the strict interior and on the critical line the two spatial drifts are zero. Write X for the two-dimensional position, and B_N for the cumulative maximum reward of a length-N walk segment: reward d for a new maximum of increment d, zero for all other steps. Then the actual maximum of a nonzero sequence is 1+B_N after its initial j-1 zeros and 1, with N=n-j.

For a path started at a with state s, use the centered scalar additive residual

    R_N=B_N-mu N-alpha dot (X_N-a).

Reverse a forward edge by negating both its spatial displacement and its raw reward, with the usual stationary ratio of probabilities; its residual is then the negative of the forward residual. Reversal of legal paths still has probability ratio determined solely by endpoint internal states. Both forward and reversed walks have exponentially integrable step magnitudes and return-block magnitudes/durations, now including the reward. Indeed the latter is bounded by the sum of absolute spatial horizontal step magnitudes.

Let F(q,l) be the log Perron root of the original weighted matrix with w replaced by w exp(q) and spatial tilts multiplied by exp(l_1), exp(l_2), minus log lambda. The weighted matrix is similar, after normalization by lambda, to the moment matrix of the tilted Markov chain. Thus the mean vector and asymptotic covariance per ordinary step of (X_N-a,B_N) are the gradient and Hessian of F at zero. One direct justification is the simple positive Perron branch: near zero, powers of the moment matrix are its simple leading eigenvalue to the Nth power times an analytic spectral projection plus an exponentially small remainder. The projection has positive evaluation at zero for any initial state. Derivatives divided by N of the log moment generating function converge to those of F. The same formulas identify the limiting functional CLT covariance by expanding the characteristic function at order 1/sqrt(N), or by the return-block renewal argument below.

Denote the spatial Hessian by Gamma, the cross-covariance with B by c, and reward variance by d. Gamma is positive definite by the earlier covariance theorem. The stationary unconstrained tilts are analytic functions of q near zero, even when they become infeasible as a *constrained* minimizer across the critical line; the unconstrained moment matrix remains analytic and finite there. Their logarithmic changes l(q) are determined by the displayed x*,y* with p replaced by p exp(q) and v held fixed. Differentiating the two zero spatial gradients gives

    Gamma l'(0)+c=0, alpha=Gamma^(-1)c=-l'(0).

The optimized log root is log lambda(p exp(q)), apart from the constant. Its first derivative is mu by the envelope identity, and its second derivative is

    tau^2=d-c^T Gamma^(-1)c.

For explicit calculation,

    d log p/du=(u+1)(u+3)(3u+2)/[u(u+2)D].

Differentiating log x*=log D-log u-log(u+2) and log y*=2 log u+2 log(u+2)-log v gives the two displayed alpha values. Differentiating log lambda and then mu gives the stated mu,tau^2, which are strictly positive. Also the vertical variance conditional on zero horizontal displacement is Gamma22-Gamma12^2/Gamma11=sigma^2 by the critical-line theorem. The covariance of (X_N-a,R_N) per step is therefore block diagonal diag(Gamma,tau^2). [Independent exact Hessian diagnostic](../sims/marked_gaussian_agent5.py), blob a53ff481887dfc87b98d430649bd616ef0d67d3a, locally PASS, computes the full Hessian directly from the quadratic Perron equation, checks the regression and Schur complement, and reduces the product-one formulas modulo u^3+2u^2-u-1. No numerical fitting enters.

The functional CLT for the augmented centered process follows as for the spatial walk: use independent first L-return blocks (including total reward and duration), center the block reward by mu times its duration, and subtract alpha times its displacement. Each centered augmented block increment has mean zero (the mean reward per return divided by mean duration is the stationary reward mean, by renewal reward or the strong law), and finite exponential moments. Apply the i.i.d. multivariate invariance principle and the uniform law of large numbers for the number of returns, and bound the largest incomplete block by its exponential moment. The initial segment from Mstate to Lstate is negligible by the same moment bound. The covariance equals the analytic Hessian after the linear residual transformation, as identified by its characteristic function. The Brownian limit of the residual is independent of the whole spatial Brownian motion. The reversed walk has the same centered covariance and FCLT.

## 3. Unrestricted augmented LLT and bridges

The integer additive vector (Delta X_1,Delta X_2,raw reward) is strongly aperiodic in ordinary time. To check the only possible Fourier phase coincidences, first take a one-step zero-displacement, zero-reward transition from either state to Lstate. Follow with any of these two-step Lstate-to-Lstate walks:

    two lower steps of decrement 0:                       (0,0,0);
    a lower step of decrement 1, then decrement 0:       (-1,0,0);
    return to current maximum, then lower decrement 0:   (0,1,0);
    record increment 1, then lower decrement 1:          (0,0,1).

All have positive probability in the unrestricted chain. Equality of their four Fourier phases forces every coordinate angle to be 0 modulo 2pi. Hence away from zero the absolute row sums of the third power of the Fourier matrix are strictly less than 1 (the Lstate term already has strict triangle inequality); the spectral radius is uniformly less than 1 on compact subsets away from zero. At zero the positive simple Perron root has centered quadratic expansion with positive-definite covariance, since Gamma>0 and tau^2>0. Fourier inversion, scaling the small neighborhood by 1/sqrt(N), gives the uniform unrestricted joint lattice LLT

    P_(a,s)(X_N=b,B_N=m,J_N=s')
      = pi_(s') N^(-3/2)
        g_Gamma((b-a)/sqrt(N))
        g_tau((m-mu N-alpha dot (b-a))/sqrt(N))
        + o(N^(-3/2)).                                      (1)

Here g_Gamma is the two-dimensional Gaussian density; the triangular regression change of coordinates has determinant one. Uniformity in the lattice endpoints and reward follows because Fourier phases have modulus one. In particular there is a uniform C N^(-3/2) bound. The marginal Fourier arguments give unrestricted C/N bounds for (X_1,X_2) and (X_1,B_N), as well as (X_1,B_N+X_N,2-a_2); and C/sqrt(N) for X_1 alone. Indeed the Fourier subtorus of each integer coordinate projection intersects the equality-phase set only at zero, and its covariance is positive definite. The corresponding bounds hold in reverse. No conditional block-duration LLT is used.

For later use the local bounds also hold with an arbitrary exponential tail factor when a centered augmented displacement is large on scale sqrt(N). More precisely, for any of the stated projections with dimension k, for any A>0, the unrestricted probability at a given projected lattice point and end state, restricted to norm of (X_N-a,R_N)>T sqrt(N), is at most

    C_A N^(-k/2) exp(-A T), T>=1, N sufficiently large.      (2)

Use a two-piece split. The large norm implies one piece has norm at least half the threshold. In that piece the ordinary centered mgf bound C exp(C |theta|^2 N) for |theta|<=theta_0, obtained from the positive Perron branch, gives C_A exp(-A T) by Chernoff with theta a sufficiently large fixed constant divided by sqrt(N) in one of finitely many signed coordinate directions. On the other piece use the uniform projected LLT bound, summing over the first piece's full displacement and the finite intermediate states. This works whichever piece is large, because the two unrestricted displacement kernels convolve. The bound also applies when the large quantity is just the vertical displacement or just the residual.

We need the augmented analogue of the killed middle-bridge limit. Fix T>0, N/n->T, with scaled spatial endpoints a_n/sqrt(n)->a, b_n/sqrt(n)->b strictly inside the open quadrant and the scaled residual (m_n-mu N-alpha dot(b_n-a_n))/sqrt(n)->z finite. Let Q_N(a_n,s;b_n,s';m_n) be the forward killed augmented kernel. Then

    n^(3/2) Q_N(a_n,s;b_n,s';m_n)
       -> pi_(s') p_K^Gamma(T,a,b) g_(T tau^2)(z).         (3)

Here g_(T tau^2) means the normal density of variance T tau^2 and p_K^Gamma is the covariance-Gamma Brownian killed transition density with respect to original spatial Lebesgue measure. Similarly the spatial kernel K_N has n K_N->pi_(s') p_K^Gamma(T,a,b). Both statements are uniform on compact interior endpoints and compact residual z sets.

For rigor, condition the unrestricted joint augmented walk on its full endpoint and internal state. Up to any fixed fraction of its duration, the conditional Radon-Nikodym factor is the ratio of the remaining joint endpoint probability to the total one. By (1), the denominator is asymptotic to a strictly positive constant times n^(-3/2); the numerator is uniformly bounded by C n^(-3/2) and, on compact scaled increments, converges after scaling to the corresponding Gaussian density. The augmented FCLT and bounded ratio therefore give convergence of the initial fraction to the joint Brownian bridge. By reversal, the same density-ratio bound and the reversed FCLT give tightness of the terminal fraction, including the endpoint; together these give full bridge convergence. The limiting Brownian residual bridge is independent of the spatial bridge, since the residual covariance is block diagonal. The event that the spatial interpolation stays in the closed quadrant is a continuity event: each coordinate of a Brownian bridge with strictly positive endpoints has a minimum with no atom at zero by the one-dimensional bridge reflection formula. Linear interpolation stays nonnegative exactly when all lattice vertices do. Hence the conditional legality probability tends to p_K^Gamma(T,a,b)/g_(T Gamma)(b-a). Multiplying by (1) gives (3). The same proof in two dimensions gives its spatial version. The arguments work for every convergent sequence in the indicated compacts, proving uniformity; p_K is continuous and strictly positive on such compacts. This bridge argument does not require independence of discrete reward and displacement.

## 4. A uniform conditional augmented tail lemma

Use the killed survival bounds established in the fixed-endpoint and critical-line theorems. In the quadrant, in either time direction,

    P_(a,s)(tau_K>N) <= C (1+|a|)^beta (N+1)^(-beta/2).

For the reversed horizontal half-space H0={X_1>=0},

    P_rev_(i,h,s')(tau_H0>N) <= C(1+i)(N+1)^(-1/2),

uniformly in vertical translations. Write W(a)=(1+|a|)^beta for the quadrant or 1+a_1 for the half-space, and gamma=beta/2 or 1/2, respectively. For any A>0, uniformly in starts and states,

    P_(a,s)(tau>N, |(X_N-a,R_N)|>T sqrt(N))
       <= C_A W(a) N^(-gamma) exp(-A T),
       T>=1, N sufficiently large.                           (4)

The dyadic proof in the critical-line theorem applies verbatim to the centered augmented vector: decompose [0,N] into intervals from floor(N/2^(j+1)) to floor(N/2^j), including the last nonzero interval. Assign displacement thresholds c T sqrt(N) 2^(-j/4) summing to T sqrt(N). Survival to the left endpoint costs at most C W(a) N^(-gamma) 2^((j+1)gamma). Given the state there, use the unconditional mgf and a signed coordinate Chernoff parameter B 2^(3j/8)/sqrt(N), with B a fixed sufficiently large number. It is uniformly within the mgf neighborhood for large N. The interval length is at most 2 N 2^(-j), so its quadratic mgf term is bounded by a constant depending on B and the negative exponent is at least c' B T 2^(j/8). Summing proves (4), for arbitrary desired A. Killing beyond the left endpoint can be dropped for this upper bound. In particular integration of (4) gives all polynomial and scaled exponential moments of the endpoint displacement under the survival finite measure.

We also have, by a three-piece split and the uniform unrestricted joint LLT bound,

    Q_N(a,s;b,s';m) <= C W(a)W(b) N^(-beta-3/2),           (5)
    Q_N(a,s;(i,h),s';m)
       <= C W(a)(1+i) N^(-(beta+4)/2),                      (6)

uniformly in the integers m and all nonnegative endpoints. For (5) use forward and reverse quadrant survival on the outside thirds; for (6) use reverse half-space survival instead on the last third. The middle unrestricted augmented transition costs C N^(-3/2), and the reverse stationary factors are bounded. The spatial versions are obtained by replacing the middle cost with C/N, giving exponents beta+1 and (beta+3)/2 respectively. In (6) the factor W(a) remains the quadrant weight; the reverse half-space estimate is used only at the terminal side.

## 5. From interior middle bridges to fixed or side endpoints with a reward slice

We prove the additional factor in the killed local limit at the noninterior endpoints. Fix a,s and either:

* b,s' fixed, with gamma_0=beta+1; or
* b_n=(i,h_n), i,s' fixed, h_n/sqrt(n)->eta>0, with gamma_0=(beta+3)/2.

Set z_n=(m_n-mu n-alpha dot(b_n-a))/sqrt(n)->z. Then

    n^gamma_0 [sqrt(n) Q_n(a,s;b_n,s';m_n)
                        - g_tau(z) K_n(a,s;b_n,s')] -> 0.    (7)

This is the key additional assertion. It is not inferred by differentiating a fixed-mark asymptotic or assuming a uniform marked exponent.

Here are details of the small end-piece argument. Split n into a first and last segment of length l=floor(epsilon n) each, with 0<epsilon<1/4, and middle length n-2l. In the Markov decomposition reverse the last segment, summing over both intermediate locations, states and raw rewards. For each pair of outside paths the required middle raw reward is the total prescribed reward minus the first forward reward plus the reverse reward (reverse rewards have negative sign). Its centered residual is the total residual minus the first residual plus the reverse residual, since the spatial displacements and lengths telescope exactly.

First remove the event that the absolute residual of either short segment exceeds delta sqrt(n), for fixed delta>0. Its contribution to the joint kernel is at most

    C_(a,b) n^(-gamma_0-1/2) exp(-c delta/sqrt(epsilon))    (8)

in limsup as n->infinity, with C depending on the fixed b or fixed i but not h_n,epsilon; the same bound without n^(-1/2) holds for the spatial kernel summed over outside rewards with this event. To see the first-segment bound, condition on its endpoint Z,state and raw reward and bound the remaining long augmented kernel by (5) or (6). The factor depending on Z is (1+|Z|)^beta. Apply (4) to the first short segment and integrate its polynomial moment:

    E[(1+|Z|)^beta; tau_K>l, |R_l|>delta sqrt(n)]
       <= C_a exp(-c delta/sqrt(epsilon))

for epsilon sufficiently small. Indeed (1+|Z|)^beta<=C_a l^(beta/2)(1+|(Z-a,R_l)|/sqrt(l))^beta for l>=1; the survival factor l^(-beta/2) in (4) cancels this power, and any desired exponential rate absorbs the polynomial factor. For the last segment reverse the convolution. With b fixed, use the same reverse-quadrant argument. With b_n=(i,h_n), apply the mixed bound (6) to the remaining forward path from a to the reversed short segment endpoint Z. Its variable weight is only 1+Z_1, independent of Z_2. The reversed half-space bound (4) has survival power l^(-1/2), cancelling the sqrt(l) weight, so

    E_rev[(1+Z_1); tau_H0>l, |R_l|>delta sqrt(n)]
       <= C_i exp(-c delta/sqrt(epsilon))

uniformly in h_n. Reversal costs only bounded stationary factors, and quadrant survival may be replaced by half-space survival for this upper bound. This proves (8), using the spatial analogues of (5),(6) for the corresponding spatial error. In particular we did not divide an unrestricted reward tail by the small full survival probability.

For each fixed epsilon, the scaled intermediate endpoint measures of the first/last surviving short segments are tight, supported on the open quadrant in the limit. The forward and fixed reverse statements are the ordinary-time cone meander finite-measure limits from the fixed-endpoint theorem. For b_n on the side, the moving-side reverse finite-measure limit of the critical-line theorem applies with time fraction epsilon and eta>0. Their masses, after multiplying respectively by n^(beta/2) and n^(beta/2) or sqrt(n), are bounded for fixed epsilon. Thus we may restrict both intermediate spatial endpoints to compact subsets of the open quadrant, discarding an arbitrarily small error on the n^(-gamma_0) spatial and n^(-gamma_0-1/2) joint scales: use the unrestricted C/n or C/n^(3/2) middle bounds times the product of the outside surviving measures. This step sums over all outside rewards, no marked meander theorem is required. The compact sets may depend on epsilon and the desired error.

On the retained paths the middle residual divided by sqrt(n) differs from z_n by at most 2 delta. The uniform compact interior limits (3) and their spatial analogues show that sqrt(n) times the joint middle kernel differs from the spatial middle kernel times g_tau(z) by at most the latter times

    sup_(|y-z|<=3 delta)
          |g_((1-2 epsilon)tau^2)(y)-g_tau(z)| + o(1).

The relative error is valid because the Brownian killed density has a positive minimum on the fixed compact endpoints; z_n->z. Sum over outside paths, including their raw rewards and stationary reversal ratio; the sum of spatial terms is at most K_n. The scaled K_n is bounded by (5)/(6) in its spatial version. Now take n->infinity at fixed epsilon,delta; remove the compact truncation with arbitrarily small error; send epsilon down to zero at fixed delta, then delta down to zero. The end errors (8) vanish, as does the continuous Gaussian density difference. This proves (7). No positivity of the fixed discrete endpoint's harmonic coefficient is needed; if its coefficient is zero the same absolute convergence proves a zero joint coefficient. The argument for moving endpoints is uniform on compact positive eta and compact z sets by the same subsequence compactness argument as for (3).

Combine (7) with the previously proved ordinary-time spatial local limits. Thus for fixed endpoints the exponent beta+1 of K_n increases to beta+3/2 for Q_n, with the independent Gaussian density multiplier. For the moving side its exponent (beta+3)/2 increases to (beta+4)/2, with Gaussian density depending on the residual z rather than on the raw reward. This proves the claimed killed local limits.

## 6. Uniform summed bounds and full exponential moments

We supply the summation estimates, because otherwise the pointwise LLT does not imply the claimed critical marginals or actual moment convergence. Constants below can depend on fixed marks. For an arbitrary tail parameter A>0 and sufficiently large n, the following uniform bounds hold.

For fixed start a and any endpoint b, summing the augmented kernel over all m with |R_n|>T sqrt(n), T>=1, gives

    C_A W(a)W(b) n^(-beta-1) exp(-A T).                       (9)

The same exponential factor can be included in the pointwise bound (5) if the total residual exceeds T sqrt(n). To prove both statements use a three-piece split. One of the three centered residual increments has absolute value at least T sqrt(n)/3. For an outside segment use (4) with survival, summing over its endpoint and reward; use the ordinary survival bound on the other outside segment, and unrestricted spatial or augmented middle bound. For a large middle increment use (2), projected to either the full spatial vector or full augmented lattice as appropriate. These bounds also show tightness at the stated scales even when the endpoint has zero harmonic coefficient.

For the side case, summed over all h>=0 but keeping i,s', one has

    sum_h Q_n(a,s;(i,h),s';m)
       <= C W(a)(1+i) n^(-(beta+3)/2).                      (10)

The same holds with an extra C_A exp(-A T) factor when restricting the sum to either h>=T sqrt(n) (fixed a, so constants may depend on a) or total |R_n|>T sqrt(n). To prove (10), reverse the last segment and replace its quadrant survival by H0 survival. Its increments and raw rewards now have distribution independent of the terminal vertical translation h. Conditional on the first surviving segment and the reversed last segment, summing the unrestricted middle transition over h fixes only its horizontal displacement and its raw reward; its vertical displacement runs over a subset of the integers. Thus the C/n marginal LLT for (horizontal,raw reward) bounds the sum, instead of C/n^(3/2). Multiply forward quadrant and reverse H0 survival bounds. If h is large then, from the identity h=a_2+first vertical displacement+middle vertical displacement-reversed last vertical displacement, one segment has vertical displacement of order T sqrt(n) (for fixed a, adjust constants for small T). If the total residual is large, one segment has large residual. Use (4) on the outside segments or (2) with the same two-dimensional projection for the middle. Dropping quadrant legality of the reverse segment is harmless for these upper bounds. The identical argument gives (10) keeping total ascent reward B_n+X_n,2-a_2 instead, by using its corresponding integer projection with horizontal displacement.

When summing also over m, replace the projected middle cost C/n with C/sqrt(n), the horizontal-only LLT. This proves

    sum_(h,m) Q_n(a,s;(i,h),s';m)
       <= C W(a)(1+i) n^(-1-beta/2),                        (11)

and the same bound restricted to large h or large total |R_n| has extra C_A exp(-A T). All these inequalities are uniform in i; the reverse survival factor grows only linearly in i. The moment assertions will use (9) or (11), and the critical marginal LLTs use (10) and the unsummed bound (6).

## 7. Return to the exact words

Each nonzero word begins with j-1 zeros and 1, j>=2, then a legal tilted path started at a_0=(0,0), Mstate. With N=n-j, its original weighted kernel divided by lambda^n equals

    p lambda^(-j) x*^(-i) y*^(-h) H_(Mstate)/H_(s')
                 Q_N(a_0,Mstate;(i,h),s';m-1)

for maximum m and terminal state s'. Summing over m gives the spatial version. The all-zero word contributes lambda^(-n). The earlier exact fixed-mark asymptotics give the strictly positive normalizers Cint n^(-1-beta) or Ccrit n^(-1-beta/2).

For strict interior, apply (7) termwise for fixed j,i,h,s' and use (5) with N>=n/2 as domination. The extra endpoint weights below x*,y* are still summable with W(b), and lambda^(-j) is summable. When j>n/2 the remaining *total* tilted probability is at most 1, the prefix mass is exponentially small, and any polynomial normalization is harmless. Hence the stated strict interior local limits for exact m and discrete endpoints follow. If m=floor(mu n+z sqrt(n)), the residual of the length n-j path has the same scaled limit z at each fixed endpoint and j. The limiting endpoint distribution is the previously normalized spatial one; the independent multiplier g_tau(z) integrates to 1. Summing and Riemann summation on compact z intervals, with the uniform local/tail bounds, proves the distribution convergence. Fixed h and A=M+h give the ascent slices. Undoing weights gives the asserted sharp diagonal lattice counts.

For the critical line y*=1, the moving-side local limit (7) with h/sqrt(n)->eta>0 gives at each fixed i,s' a joint local probability on the scale n^(-1) equal to the spatial side-limit density f_Y(eta) times g_tau(z-alpha_2 eta) and the limiting side/state mass. The prefix and i summations are dominated by (6) with N>=n/2 and the summable horizontal weights (1+i)x*^(-i), lambda^(-j). For the marginal maximum slice, the total over h<=epsilon sqrt(n) is at most C (epsilon+n^(-1/2)) on the sqrt(n)-normalized probability scale by (6). The sum over h>=T sqrt(n) is bounded by C_A exp(-A T) on the same scale by (10), even keeping the maximum exact. Riemann summation on compact positive eta intervals therefore proves the marginal convolution density, and the same proof with A reward gives its convolution. For the joint distribution, use compact rectangles and the two-variable local limit, then (11) and the small-h bound of the spatial kernel to exhaust eta>=0. These steps yield the Gaussian residual independent of Y and of the discrete side/state law.

For completeness, the full scaled residual of the word satisfies

    (M-mu n-alpha dot(i,h))/sqrt(n)
      = R_(n-j)/sqrt(n)+(1-mu j)/sqrt(n).

The bounds (9),(11) imply uniform integrability of any fixed exponential moment of the first term after summing endpoints and prefixes: integrate their arbitrary-rate tails; if N>=n/2, the sqrt(n) scaling only decreases them. The prefix correction is absorbed by the geometric lambda^(-j), since for each fixed exponential rate A, exp(A |1-mu j|/sqrt(n)) lambda^(-j) is bounded by a constant times lambda^(-j/2) for sufficiently large n. For j>n/2 use the deterministic bounds 0<=M,A,h<=n, 0<=i<=n for nonzero words and inverse horizontal/vertical tilt factors including any allowed extra endpoint marks at most 1; exp(O(sqrt(n))) cannot offset the exponential prefix decay. In strict interior the endpoints have uniformly integrable extra exponential marks strictly below x*,y*, by the same endpoint bounds with polynomial factors. In critical the h/sqrt(n) arbitrary-rate tails from (11) and the horizontal weight control them jointly. To handle simultaneous exponential moments of several scaled quantities, use the arbitrary rate estimates for each and either Hölder or the union bound on their maximum, with a slightly larger allowed horizontal/vertical mark to absorb fixed polynomial factors. These arguments prove convergence of all indicated moments and locally uniform complex moment generating functions.

The marginal LLTs are also uniform outside compact scaled maximum/ascent ranges. In the strict interior the pointwise residual tail version of (5), summed with the endpoint and prefix factors, controls sqrt(n) times individual marginal probabilities far from mu n. If the total centered maximum is large, at least one of the residual, alpha dot(i,h), and the prefix correction is large; the latter two terms have geometric tails by the weights. In critical use (10) with residual or vertical tail, and the horizontal geometric and prefix tails in the same union bound. More explicitly, on j<=n/2 and N large, split the far-deviation event into |R_N|, |alpha_1 i|, |alpha_2 h|, |1-mu j| exceeding a fixed fraction of the far threshold T sqrt(n). Bounds (5),(10) with their exponential tail versions, or the weights on i,j and h in strict interior, give C_A exp(-A T) on the sqrt(n)-normalized slice scale for all large n. For the ascent use alpha_2+1 in place of alpha_2 and the A reward projection. The contribution j>n/2 is uniformly exponentially small. Both limiting marginal densities vanish at infinity. Thus the convergence on compact ranges extends to the full real line.

All displayed mean and variance formulas now follow by moment convergence; the two-parameter entire MGF follows from the identity that the changed marks multiply the original weight by exp((s M+t h)/sqrt(n)). This finishes the proof.

## 8. Scope

This proves genuinely local fluctuation and diagonal-slice information for fixed positive strict-interior and critical marks, including actual variance limits and the joint critical Gaussian-chi mixture. It relies on the earlier spatial survival/LLT and mixed-side theorems, so the complete companion chain needs independent review. The strict positive-drift phase is not covered; the covariance regression there has a different horizontal-only optimization. No uniformity in families of fixed marks approaching the phase boundary is asserted, except the explicitly proved sqrt(n)-scale critical crossover. No original-problem count is added.
