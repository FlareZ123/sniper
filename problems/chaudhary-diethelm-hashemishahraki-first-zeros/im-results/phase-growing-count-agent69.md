# Uniform growing-index real-zero count near the (2,3) phase corner

Agent69, 2026-12-15. **Author-level global asymptotic theorem; independent review and scoped priority pending.** Extends the compact first-order wedge cascade of [A27](../phase-branches-agent27.md) and [all-index curvature](phase-curvature-agent69.md) to a joint limit where the number of positive zeros diverges. No new original-problem count.

## Statement (including an O(1)-accurate count)

Fix 0<eta_0<1. Write epsilon=2-alpha>0, eta=alpha+1-beta in (0,eta_0], theta=pi/alpha, lambda=-cos theta, s=sin theta, M=eta/lambda. Let alpha->2 from below with M->infinity, allowing eta to vary arbitrarily (including eta->0). In particular beta=3-delta, delta=eta+epsilon; for delta->0 and delta/epsilon->infinity this is the joint phase-corner limit. For alpha sufficiently close to 2, beta>2 and beta<alpha+1. Define

    A = [log Gamma(1-eta)-log(alpha/2)]/eta,
    X = -W_{-1}(-exp(-A)/M),
    tau = M X.

Here X is the unique x>1 satisfying x-log x=log M+A; W_{-1} is the negative real branch of Lambert W. Let N be the total number of positive time zeros of E_{alpha,beta}(-t^alpha), counted with multiplicity; equivalently the number of negative real zeros of E_{alpha,beta}, counted with multiplicity. There is a unique positive crossing t_* of the normalized positive cut defined below, and

    t_* = tau + O_eta0(M^(1-alpha)*(log M)^(-alpha)) = tau + o(1),
    N = s*tau/pi + O(1),
    0 <= t_* - t_max < 2*pi/s.

The last line uses the largest positive time root, which exists in this regime. All big-O estimates are uniform along the stated joint limit (constants depend only on eta_0 and a fixed sufficiently small neighborhood of alpha=2). The explicit elementary-log expansion is

    t_* = M[log M + log log M + A + O((log log M)/log M)].

If eta->0, A->Euler gamma and therefore

    N = (s*M/pi)[log M + log log M + gamma + o(1)].

In original phase-corner variables M~(4/pi)*(delta/epsilon); in particular N~(4/pi^2)*(delta/epsilon)*log(delta/epsilon). For the second-log and O(1)-accurate formulas retain exact M and A, rather than substituting equivalent leading expressions that could introduce an unbounded absolute error.

A sharper lattice statement: put phi=eta*theta, j>=1, t_j=(2*pi*j-phi)/s, m=floor((s*t_*+phi)/(2*pi)). There are exactly two simple roots in every complete negative cosine lobe with center t_j<=t_*, none in lobes wholly after t_*, and no positive roots in the truncated initial lobe. Thus

    N is either 2m or 2m+2 (including multiplicity of a possible final double root).

Only the single next lobe can be ambiguous, and only if its center lies within pi/(2s) after t_*. If it does, write d=t_{m+1}-t_*>0. For every fixed margin kappa>0, eventually d/lambda<1/2-kappa guarantees two more simple roots, while d/lambda>1/2+kappa guarantees no further roots. (If kappa>=1/2, the first condition is vacuous.) This last refinement is in terms of the exact crossing t_*; it is not claimed that tau approximates t_* to o(lambda) in the unrestricted joint limit.

## Proof: normalized cut and unique crossing

By inverse Laplace transformation of p^(alpha-beta)/(1+p^alpha), as in A27, the scaled kernel Y=t^(beta-1)E_{alpha,beta}(-t^alpha) is the pole part plus a positive cut:

    Y=(2/alpha)*exp(-lambda*t)*cos(s*t-pi+phi)+K(t),
    K(t)= integral_0^infinity exp(-t*u) rho(u) du,
    rho(u)=u^(eta-1)[sin(pi*eta)+u^alpha*sin(pi*(eta+epsilon))]
            /[pi*(1+2*u^alpha*cos(pi*alpha)+u^(2*alpha))].

Indeed alpha-beta=eta-1, and 1-beta=-alpha+eta. For alpha near 2, eta<=eta_0<1 and eta+epsilon<1; both sine coefficients are positive, and cos(pi alpha)>=0. The density is integrable at 0 and infinity, since eta>0 and eta<alpha. Set H(t)=(alpha/2)*exp(lambda*t)*K(t). Its second derivative is strictly positive on t>0: the positive integral has integrand proportional to (lambda-u)^2 exp((lambda-u)t) rho(u), with finite integral at every positive t. At zero Y->0 by the original series, so H(0)=cos(phi)<1. The positive mass on 0<u<lambda/2 implies H(t)->infinity. Strict convexity gives exactly one positive crossing H(t_*)=1, with H(t)<1 before and >1 after it, and H'(t_*)>0. This argument does not assume H is increasing everywhere.

## Uniform relative cut estimate, including eta->0

Let a=sin(pi eta)/pi, b=sin(pi(eta+epsilon))/pi, P(u)=1+2*cos(pi alpha)*u^alpha+u^(2*alpha). Since epsilon/eta=O(1/M), b/a is uniformly bounded in this regime (sin(pi eta)/eta is bounded below on 0<eta<=eta_0). The main approximation is

    K_0(t)=a*Gamma(eta)*t^(-eta)=t^(-eta)/Gamma(1-eta).

For t>=1, P>=1 and |1/P-1|<=2*u^alpha+u^(2*alpha). Therefore

    |K-K_0| <= (2a+b)*Gamma(eta+alpha)*t^(-eta-alpha)
                +a*Gamma(eta+2alpha)*t^(-eta-2alpha).

Dividing by K_0, the Gamma ratios are O_eta0(eta), because Gamma(eta+v)/Gamma(eta)=eta*Gamma(eta+v)/Gamma(1+eta) and v lies in a fixed positive compact interval. Hence

    K/K_0=1+O_eta0(eta*t^(-alpha)).

The factor eta is crucial: a nonuniform O(t^(-alpha)) error is insufficient when eta tends to zero arbitrarily fast. The same argument for derivatives j=1,2, using the density multiplied by u^j, gives

    (-1)^j K^(j)(t) =
        a*Gamma(eta+j)*t^(-eta-j)*(1+O_eta0(t^(-alpha))),

since the ratios with Gamma(eta+j) in the denominator are uniformly bounded. All transformations use a positive integrable density and absolute Gamma integrals.

For large t this yields

    log H(t)/eta = t/M - log t - A + O_eta0(t^(-alpha)).

A is uniformly bounded: log Gamma(1-eta)/eta extends continuously at eta=0 with value gamma, and log(alpha/2)/eta=O(1/M). Test the two times M(log M+log log M+A +/- 1). The scaled log H has strictly opposite signs for large M, so the unique crossing lies between them. Thus t_*/M~log M. The equation for x=t_*/M becomes x-log x=log M+A+O(t_*^(-alpha)). Its derivative 1-1/x is >=1/2 for x>=2, so the mean value theorem gives |t_*-tau|=O(M*t_*^(-alpha)). In particular this is o(1), since alpha->2 and M->infinity. The elementary expansion of X follows by testing log M+log log M+A: its residual in x-log x is O(log log M/log M), with the same derivative bound. This proves all crossing estimates.

## Exact lobe geometry and counting

Normalize Y by its positive pole amplitude. Its sign is that of

    f(t)=cos(s*t-pi+phi)+H(t).

For alpha sufficiently close to 2, 0<phi<pi/2 by eta_0<1. Positive-cosine intervals contain no roots. In each negative-cosine lobe, f''=-s^2*cos(s*t-pi+phi)+H''>0, and both endpoints of a complete lobe have positive f. Thus there are precisely zero, two simple, or one double root; strict convexity also prevents higher multiplicity. In the truncated initial lobe f(0)=0, f>0 near 0 by the defining series (after multiplication by the positive normalization), so convexity implies f>0 throughout that lobe away from zero.

Complete negative lobes have centers t_j=(2*pi*j-phi)/s, j>=1. If t_j<t_*, f(t_j)<0 and there are exactly two simple roots. If t_j=t_*, f(t_j)=0 and f'(t_j)=H'(t_*)>0, so f<0 just to its left and there are again two simple roots. No root can occur after t_* (H>1 there), so at most the single next complete lobe, whose left endpoint lies before t_* but whose center lies after it, is ambiguous. With m as in the theorem this proves the exact two-alternative count. The largest root is between t_m and t_*, hence t_*-t_max<2*pi/s. As M->infinity, m->infinity. The count equals s*t_*/pi+O(1) (phi bounded), giving O(1)-accuracy when tau replaces t_*.

## Final-lobe refinement

For t within any fixed bounded distance of t_*, the derivative estimates give

    K'/K=-(eta/t)*(1+O(t^(-alpha))),
    K''/K=(eta*(eta+1)/t^2)*(1+O(t^(-alpha))).

Since t_*/M~log M, H(t)=1+O(lambda) on these bounded neighborhoods, H'(t)=lambda*(1+o(1)) uniformly, and H''(t)=O(lambda^2+eta/t_*^2)=o(lambda). Indeed H'/H=lambda+K'/K=O(lambda), and H''/H=lambda^2+2lambda K'/K+K''/K. Constants are uniform for eta<=eta_0.

If the final candidate center t_j=t_*+d has 0<d<pi/(2s), its whole lobe is in a uniformly bounded distance of t_*. The derivatives at the left and right endpoints have opposite signs for small epsilon. The unique minimum is at t=t_j+z, where s*sin(s*z)+H'(t)=0. Thus z=O(lambda) (since |s*z|<=pi/2 and |sin(s*z)|=O(lambda)); more precisely z=-lambda/s^2*(1+o(1)). The minimum differs from f(t_j)=H(t_j)-1 by -lambda^2/(2s^2)*(1+o(1)), by the cosine Taylor formula and uniform H' estimate (or the H'' bound). Also H(t_j)-1=lambda*d*(1+o(1)) uniformly for d in the bounded interval, by integration of H'. Therefore, if d/lambda is bounded,

    min_lobe f / lambda^2 = d/lambda - 1/(2s^2)+o(1),

whereas if d/lambda tends to infinity the minimum is strictly positive. Since s->1, this gives the stated uniform fixed-margin criteria. The exact near-equality case is governed by higher terms, so we retain the honest two-alternative count. All roots and count statements refer to time t>0, equivalent under the positive increasing map t->t^alpha to negative real argument zeros with the same multiplicity.

## Relation to prior work, limitations

Hanneken et al., *An Alpha-Beta Phase Diagram Representation of the Zeros and Properties of the Mittag-Leffler Function* (2013), DOI 10.1155/2013/421685, Figure 10 and phase [f/infinity], numerically charts the successive real-zero boundaries from (2,3). Their finite-alpha phase diagram does not give the present uniform joint-limit count in the text inspected. Classical pole/cut and real-zero regions are prior. A 2007 Hanneken et al. work enumerates E_alpha real zeros (beta=1); recent *On the zeros of the Mittag-Leffler function* (2026, PII S0022247X26005603) uses Lambert W for E_alpha zeros (beta=1). The present theorem concerns beta>2 and permits eta->0 at an arbitrary rate with eta/lambda->infinity. Targeted searches found those neighboring results; no exhaustive novelty claim. A27's compact wedge counts and A24's fixed-family lobe births are distinct regimes. The proof is analytical with explicit uniform errors; no empirical extrapolation or numerical count is needed. No Lean special-function formalization is claimed for this theorem. Request independent source/priority and proof audit; it is a companion, not an internally verified original count.
