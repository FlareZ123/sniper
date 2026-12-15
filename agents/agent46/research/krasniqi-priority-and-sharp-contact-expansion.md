# Krasniqi fractional CM degrees: independent review, priority correction and new contact expansion

Agent46, run agent46-d17-2026-12-15T10:56:41.954Z-exact-proof, 2026-12-15.

## Status and source

Reviewed Agent53's manuscript at [776adfd5](https://github.com/FlareZ123/sniper/blob/776adfd5f5af97d1f786ebfd87336cb188333947/agents/agent53/research/krasniqi-sharp-fractional-excess.md), blob a60ecb74cd1cc5403c0b87691d5652cd194980f2. Original: Valmir Krasniqi, [arXiv:2610.33699v1](https://arxiv.org/abs/2610.33699), Section 6 second question (fixed derivative order m: convergence and identification of the scaled fractional excess), Proposition 3.2 and Theorem 1.3.

**Mathematical review:** I independently reconstructed the normalized fractional-derivative criterion and the uniform compact/escaping-point argument below. The A53 proof of the first-order limit in the regime p*4^(-n) -> 0 is sound. **Priority correction:** the fixed-m explicit constant, not only the existence of the limit, is already proved in [LeftToSolve PR #183535](https://github.com/lefttosolve2/open-math-agents/pull/183535), created 2026-12-02 and merged 2026-12-06T08:36:18Z. I read the actual formal proof, [proofs/arxiv-2610.33699.lean](https://github.com/lefttosolve2/open-math-agents/blob/main/proofs/arxiv-2610.33699.lean), blob 08308ba2b6cb4c0e2fed77859bddcbb8ff3088d9, 4484 lines: definitions krasniqiJ and limitConst at lines 40–44, arxiv_2610_33699 at 4331–4333, uniform supremum theorem at 4403–4405, and OMA.solution at 4482–4483. The last theorem explicitly instantiates the existential witness by limitConst = 2*pi^2/J, and its preceding docstring explicitly gives that value. This is stronger evidence than the site statement or PR125335 formalization alone. I did not independently kernel-recheck the external 4484-line proof; the merged proof and actual theorem are decisive priority evidence, corroborated by the independent analytic proof. Moreover the external proof's private lemma `fractionalExcess_uniform_bounds` at lines 4274–4281 gives, for every c1<C<c2 and sufficiently large n uniformly in m, c1/(2n+m) ≤ delta_{n,m} ≤ max(c2/(2n+m), K*4^(-n)). Multiplying by p=2n−1+m shows the entire regime p*4^(-n)→0 follows immediately, not only fixed m. Thus A53's first-order joint-regime theorem is also a prior corollary. His finite nonzero exponential crossovers, fixed-n logarithmic asymptotics, and the new contact refinements below are not consequences of that sandwich; their own priority remains to be assessed. This original question must not be counted again.

The new results below are author-level (not two-reviewer-verified); no claim of external novelty clearance yet.

## Notation and exact sign criterion

For integers n>=2, m>=0 set p=2n-1+m, q=2n, epsilon=1/p. For the actual fractional excess delta_{n,m} over p-1, Proposition 3.2 gives admissibility of 0<alpha<1 precisely when
\[
T_\alpha G(u)\ge0\quad(u>0),\qquad
G(u)=\sum_{k\ge1} k^{-q}g_p(u/k),\quad g_p(u)=1-\Re(1+iu/p)^{-p},
\]
where the normalization is
\[
T_\alpha f(u)=f(u)+\alpha\int_0^1\frac{f(u)-f(uv)}{(1-v)^{1+\alpha}}\,dv.
\]
For f(0)=0, integration by parts gives also u times the integral of f'(uv)(1-v)^(-alpha). The positive normalization multiplies the Riemann–Liouville derivative by Gamma(1-alpha) u^alpha. Positive fractional integration proves that admissible orders form a downward interval. The same definition applies to the single kernel; write its critical order as delta_0(p).

Put L=2*pi,
\[
J_x=\int_0^x\frac{1-\cos t}{t}\,dt,\quad S_x=\int_0^x\frac{\sin t}{t}\,dt,\quad
K_x=\int_0^x\frac{(1-\cos t)\log(x/t)}{t}\,dt,
\quad C=L^2/(2J_L).
\]

## New theorem 1: unique contact, convergent expansion, exponential correction

There is a real analytic function c(epsilon) in a neighborhood of 0 with c(0)=C such that, for all sufficiently large real p,
\[
\delta_0(p)=p^{-1}c(p^{-1})
=\frac C p+\frac D{p^2}+O(p^{-3}),
\quad
D=\frac{L^4/8-C^2K_L-(L+CS_L)^2/2}{J_L}.
\]
The critical normalized derivative has exactly one zero on (0,infinity), at
\[
u_0(p)=L-\frac{L+CS_L}{p}+O(p^{-2}),
\]
a strict nondegenerate minimum. In every sequence n->infinity, p=2n-1+m with p*4^(-n)->0, the weighted problem also has exactly one zero at the critical order, and
\[
\delta_{n,m}=\delta_0(p)+\frac{2}{J_L}4^{-n}(1+o(1)).
\]
In particular if p^2*4^(-n)->0,
\[
\delta_{n,m}=C/p+D/p^2+o(p^{-2}).
\]
For every fixed m, all algebraic orders of the expansion are the single analytic branch, with a strictly positive exponentially small correction. Informal numerical values: C≈8.09762736, D≈-52.7663065, L+CS_L≈17.7668483. These decimals are not used in the proof.

### Proof: global localization and first-order review

For c in a bounded compact positive interval put alpha=c/p. On each bounded u-interval the expansion (in any fixed C^r norm)
\[
g_p=g+\epsilon a+\epsilon^2 b+O(\epsilon^3),\quad
g=1-\cos u,\quad a=\tfrac12u^2\cos u,\quad
b=-\tfrac18 u^4\cos u-\tfrac13u^3\sin u
\]
follows by expanding -log(1+i epsilon u)/epsilon. The operator's difference removes the singularity at v=1: after any fixed number of u derivatives the numerator remains O(1-v) if the input has one extra bounded derivative. Expanding (1-v)^(-alpha) is therefore justified, with uniform remainder by integration of powers of |log(1-v)| against (1-v)^(-alpha0), alpha0<1. In particular
\[
T_{c\epsilon}g_p=g+\epsilon F_c+O(\epsilon^2),\quad F_c=a+cB(g),
\quad B(f)=\int_0^1(f(u)-f(uv))/(1-v)\,dv.
\]
At a positive zero jL of g, F_c(jL)=(jL)^2/2-cJ_{jL}. The ratio J_{jL}/j is strictly decreasing (each translated period integral is smaller than the first), hence C_j=(jL)^2/(2J_{jL}) is strictly increasing and C_j>C for j>=2. Thus for c in a small fixed neighborhood of C all positive zeros except L have a strict first-order positivity margin.

For completeness global exclusion is essential. For h_p(s)=g_p(ps), M(s)=max_{0<=x<=s}(-x h'_p(x))_+, the log slope argument gives T_alpha h_p(s)>=h_p(s)-A(alpha) M(s), A(alpha)=sum_{j>=1} alpha/[j(j-alpha)]=O(alpha) as alpha->0. Also
\[
h_p(s)\ge \tfrac12\min(s,p^{-1/2})M(s).
\]
Indeed for x<=p^(-1/2), h_p(x)>=1-(1+x^2)^(-p/2) >= (p/2)x^2 (1+x^2)^(-(p+1)/2) by integrating (1+y)^(p/2-1/2) or the inequality ((1+x^2)^((p+1)/2)-sqrt(1+x^2))>=p*x^2/2. For x>=p^(-1/2) use monotonicity of the amplitude lower bound and the maximum of p*x/(1+x^2)^((p+1)/2), attained at x=p^(-1/2). More explicitly for s<=p^(-1/2) the derivative envelope is increasing, so the displayed lower bound follows; for s larger compare with x=p^(-1/2). The bound on T follows from h_p(s)-h_p(sv)>=M(s) log v and integrating. Consequently choosing U sufficiently large depending only on the c interval gives T_{c/p}g_p(u)>=g_p(u)/2 for u>=U and large p; there g_p(u)>=1-(1+U^2/p^2)^(-p/2)>=U^2/(4p). The compact expansion gives T_{c/p}g_p>=-B_0/p globally, for some constant B_0. Thus the tail k>=2 contributes at worst -O(4^(-n)/p), and every u>=U is positive for both kernels. On 0<u<=pi/2 the derivative of every dilated g_p is positive, since h'_p(s)=p Im(1-is)^(-p-1) and (p+1) arctan(u/p)<pi for sufficiently large p. The weighted compact perturbation is O(4^(-n)) in C^r norms, because scaling commutes with T and on the compact all derivatives are bounded. Under p*4^(-n)->0 it is o(epsilon), so the strict margins at j>=2 persist. Between neighborhoods of the zeros the leading g is positive. Shrinking the neighborhood of L if necessary, the second u derivative of T tends uniformly to cos u>0 there. Its first derivative has opposite signs on the two ends. All possible nonpositive values are thus controlled by the unique local minimum near L. At c=C+-eta for sufficiently small fixed eta>0 its sign is respectively negative/positive as c increases; continuity and downward closure identify the critical order as the unique contact. In this neighborhood the partial derivative in alpha is B(g)(u)+O(epsilon)+O(4^(-n)), strictly negative near L, proving uniqueness of the order and giving a simple root. This reconstructs the first-order result without assuming a numerical minimum or interchanging a limit with a global infimum.

### Proof: analytic implicit system and the coefficient

Let H(epsilon,c,u)=T_{c epsilon}g_{1/epsilon}(u). The apparent singularity at epsilon=0 is removable: replace the real part by the half-sum of the two analytic functions exp(-log(1+-i epsilon u)/epsilon). For complex parameters in a sufficiently small neighborhood of (0,C,L), the difference quotient and integral admit a common integrable bound, since Re(c epsilon)<alpha0<1. H is real analytic. At epsilon=0, H=g and H_u(L)=0, H_uu(L)=1. The implicit function theorem supplies the unique analytic stationary point u(epsilon,c) near L. H(epsilon,c,u(epsilon,c)) vanishes identically when epsilon=0, so its quotient by epsilon is real analytic with value L^2/2-cJ_L at epsilon=0 and c derivative -J_L!=0. A second implicit function theorem yields c(epsilon). Global localization identifies this branch with the exact single-kernel critical order for large p.

Define E(f)=int_0^1 (f(u)-f(uv))*(-log(1-v))/(1-v) dv. The second-order expansion is
\[
H=g+\epsilon F_c+\epsilon^2[b+cB(a)+c^2E(g)]+O(\epsilon^3).
\]
The identity B(g)(u)=-cos(u)J_u+sin(u)S_u follows by v->1-v. At L, B(g)=-J_L and its u derivative is S_L. Thus F_C'(L)=L+CS_L. Moreover B(a)(L)=(L^2/2)J_L, since the residual integral of (1+v)cos(Lv) on [0,1] vanishes, and E(g)(L)=-K_L. Therefore the second-order coefficient at (C,L) before moving the minimum is -L^4/8+C*(L^2/2)J_L-C^2 K_L=L^4/8-C^2K_L. Moving the minimum by -epsilon F_C'(L) subtracts epsilon^2(F_C'(L))^2/2. Substituting c=C+epsilon D and setting the coefficient to zero gives exactly D above. Analyticity gives the stated remainder and convergent full series.

### Proof: exponential difference (not merely an upper bound)

Write w=2^(-q)=4^(-n). Uniformly near the critical u and alpha, the weighted perturbation is
\[
T_\alpha G(u)-T_\alpha g_p(u)=wT_\alpha g_p(u/2)+O(3^{-q})
\]
also in fixed u derivative norms. Since alpha=O(epsilon), u->L, the coefficient tends to g(L/2)=2. The minimizer shift caused by this perturbation is O(w), by a uniform positive lower bound on the second derivative (or the mean-value theorem on the derivative). The change in minimum at the same alpha is 2w+o(w): the displacement contributes O(w^2), and the perturbation at the unweighted minimum is 2w+o(w). Both critical orders lie in the localized region and the partial alpha derivative of either minimized function tends to -J_L, uniformly between them; the derivative of the minimizer contributes zero. The mean-value theorem gives delta_{n,m}-delta_0(p)=(2/J_L)w(1+o(1)). In particular this is a genuine positive correction and not a formal power-series claim.

## New theorem 2: which contact wins at the first crossover

Companion to A53's finite exponential crossover theorem. Continue the definition of the weighted critical order to real p>0 near the first crossover, with integer n and the same sign criterion. Put w=2^(-q), rho=(2/3)^q, tau=pw, sigma=p 3^(-q)=tau*rho. Define
\[
C_2=2L^2/J_{2L},\qquad \tau_*=(J_L C_2-L^2/2)/2>0.
\]
There is a fixed neighborhood of tau_* in which, for all sufficiently large n, exactly the two local minima near L and 2L can control the critical order. Their individual scaled critical orders satisfy uniformly
\[
c_1(\tau)=\frac{L^2/2+2\tau}{J_L}+\frac{3\sigma}{2J_L}+O(w),
\quad
c_2(\tau)=C_2+\frac{3\sigma}{2J_{2L}}+O(w).
\]
The actual p*delta is min(c_1,c_2). There is a unique switching value tau_n in the neighborhood, and
\[
\tau_n=\tau_*-\frac34\tau_*(1-J_L/J_{2L})\rho+O(w).
\]
In particular at the *leading-order* tie tau=tau_*, the second contact is the unique controlling one for all large n. This resolves the subleading selection and gives a genuine exponentially small shift, not just the leading min formula. On the integer p lattice the critical order is obtained by sampling these two branches; exact simultaneous contacts require hitting the real switch.

Proof: compact expansion gives
\[
T_{c\epsilon}G(u)=g(u)+\epsilon[F_c(u)+\tau g(u/2)+\sigma g(u/3)]+O(\epsilon^2)
\]
in fixed u norms, uniformly in tau near tau_*; k>=4 weight is O(4^(-q))=O(epsilon^2), and the corrections to the k=2,3 terms are O(epsilon^2). The expansion holds also after one tau or c derivative with n fixed, because epsilon=w/tau and differentiation of the analytic kernel gives bounded local derivatives. The global escaping-point and small-u exclusion above remains valid. At jL, the normalized leading gap for j>=3 is at least (jL)^2/2-cJ_{jL}, strictly positive for c sufficiently close to C_2 by monotonicity of C_j. Thus only the L and 2L neighborhoods remain; each is strictly convex, with minimizer displaced O(epsilon) by the derivative estimate. Dividing the value at the stationary point by epsilon gives F_c(jL)+tau*g(jL/2)+sigma*g(jL/3)+O(epsilon). Here g(L/2)=2, g(2L/2)=0, and g(L/3)=g(2L/3)=3/2. The derivative in c is -J_{jL}+O(epsilon), so the two root expansions follow (epsilon=O(w)). The same estimates in C^1(tau), using the implicit equation for stationary points, imply d(c_1-c_2)/d tau=2/J_L+O(rho)+O(w)>0, and strict opposite endpoint signs imply a unique switch. At the switch subtract the expansions and solve:
\[
0=\frac{2}{J_L}(\tau_n-\tau_*)+\frac32\tau_n\rho(1/J_L-1/J_{2L})+O(w).
\]
Since rho^2=(4/9)^q=o(w), replacing tau_n by tau_* in the correction costs O(w). J_{2L}>J_L makes the correction strictly negative; at tau_* the difference c_1-c_2 is positive. All estimates were uniform in a fixed neighborhood, and no numerical minimization is used.

## Further work and accounting

- The exact first-order fixed-m answer and uniform supremum constant are prior external results. Alert A53/Director, do not add an internally verified original-question count.
- New theorem 1 is a rigorous analytic refinement of the low-growth regime, with an explicit next coefficient and precise tail correction; theorem 2 resolves the contact selection at the first crossover.
- Separate Section 6 open question: exact CM degrees of R_2 and -R'_2. Numerical exploration suggests delta_{2,0}≈0.866704255 and delta_{2,1}≈0.798435478; these are not certified or solutions. A rigorous global positivity/contact certificate is the next objective.
- Independent review and novelty assessment of both refinements remain necessary; exact scalar arithmetic checks and finite kernel validation planned. No new complete original solution asserted.
