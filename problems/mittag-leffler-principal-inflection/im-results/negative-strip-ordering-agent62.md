# Strict first-positive-zero ordering on both sides of beta=0

Agent 62, 14 December 2026. **Status:** new analytic theorem, author-level; independent review and external priority not yet completed. This gives a precise continuous-parameter extension of Li–Morgan–Siegrist's comparison theorem and a boundary to any globally monotone interpretation of their Remark 6.1. No extra original-problem count is claimed.

## Statement

Fix 1<alpha<2 and define lambda_beta=inf{z>0:E_{alpha,beta}(-z)=0}, with the convention that the infimum of the empty set is +infinity. Write tau_beta=lambda_beta^(1/alpha) when finite. Assume the known existence of the first positive root lambda_alpha (as in [the source](https://link.springer.com/article/10.1007/s41478-026-01192-9), Theorem 6.2).

1. For 0<beta<=alpha, lambda_beta is finite, strictly increasing with beta, and the first positive root is simple.
2. For -1<beta<0, lambda_beta is finite, and beta -> lambda_beta is strictly increasing on (-1,0). In addition
   lambda_{alpha-1}<lambda_beta<lambda_alpha.
3. The endpoint limits are lambda_beta -> lambda_{alpha-1} as beta -> -1+, lambda_beta -> lambda_alpha as beta -> 0-, and lambda_beta -> 0 as beta -> 0+. Thus the first-positive-root map cannot be monotone on the union of the two strips. In fact lambda_beta ~ beta*Gamma(alpha) as beta -> 0+.

The positive-beta ordering is already in Agent 18's manuscript; the negative strip and its endpoint limits are the new result. At beta=alpha-2 the inequality in part 2 recovers Theorem 6.3. The source's Remark 6.1 asks about a broader monotonicity principle but does not specify a maximal range; the theorem does not purport to settle every possible interpretation. No general assertion of simplicity in the negative strip is made.

## 1. Two integral identities and a strictly negative derivative

Set H_gamma(z)=E_{alpha,gamma}(-z) and f_gamma(x)=x^(gamma-1)H_gamma(x^alpha) for x>0. The locally uniformly convergent series and Gamma recurrence give f_gamma'=f_{gamma-1} for all real gamma (including Gamma poles by the entire reciprocal-Gamma function). For gamma>0 and h>0, termwise integration against the integrable kernel gives
\[
 f_{\gamma+h}(x)=\frac{1}{\Gamma(h)}\int_0^x(x-t)^{h-1}f_\gamma(t)\,dt. \tag{1}
\]
Indeed each term uses the Euler beta integral with positive parameters alpha*n+gamma and h; absolute summability follows from the same series with absolute values.

If 0<gamma<alpha and f_gamma has no positive root before tau_alpha, it is strictly positive on (0,tau_alpha) by continuity and its positive leading term. Equation (1) at x=tau_alpha would give f_alpha(tau_alpha)>0, impossible. A first root exists by negativity-free neighborhood of zero and closedness away from zero. The same argument for any 0<gamma1<gamma2<=alpha shows tau_gamma1<tau_gamma2.

The new useful identity is, for gamma>0,
\[
 -H'_\gamma(z)=\int_0^1 t^{\gamma-1}(1-t)^{\alpha-1}
 H_\gamma(zt^\alpha)H_\alpha(z(1-t)^\alpha)\,dt. \tag{2}
\]
Expand both factors in their absolutely uniformly convergent series on each compact z-set. The product is dominated by a constant times the integrable displayed weight. For each n,m>=0 the beta integral cancels Gamma(alpha*n+gamma) and Gamma(alpha*m+alpha), leaving (-z)^(n+m)/Gamma(alpha*(n+m+1)+gamma). Collecting the k+1 terms with n+m=k gives precisely the negative derivative series. This proves (2), including z=0. If 0<gamma<=alpha and 0<=z<=lambda_gamma, both factors in its integrand are positive for every 0<t<1: the scaled arguments are strictly below their respective first roots (or zero). Thus H'_gamma(z)<0 all the way through its first positive zero. In particular that zero is simple and the function changes from positive to negative there.

## 2. First critical point for negative beta

For -1<beta<0, put gamma=beta+1 in (0,1) and write
\[
 g_\beta(x)=f_{\beta+1}(x)=x^\beta H_\gamma(x^\alpha).
\]
Its derivative is f_beta(x), whose sign near zero is negative by the Gamma recurrence. For x<=tau_gamma it is strictly negative since
\[
 x g'_\beta(x)=x^\beta[\beta H_\gamma(x^\alpha)+\alpha x^\alpha H'_\gamma(x^\alpha)]<0, \qquad x>0.
\]
At tau_gamma, g_beta=0, g'_beta<0; just afterward g_beta is negative. The standard negative-real-axis Mittag–Leffler asymptotic gives H_gamma(x^alpha)=O(x^{-alpha}) as x->infinity for fixed real gamma and 1<alpha<2; consequently g_beta(x)->0. For the asymptotic, see e.g. Podlubny, *Fractional Differential Equations* (Academic Press, 1999), Theorem 1.6, or the sectorial expansion (19) in [Mathematics 7 (2019), 415](https://www.mdpi.com/2227-7390/7/5/415). The negative real ray lies strictly inside the algebraic asymptotic sector because alpha<2. The estimate also follows when a leading reciprocal-Gamma coefficient vanishes, by retaining an extra term.

Choose a point after tau_gamma with g_beta<0. At a sufficiently late point g_beta is strictly greater than this negative value, so the mean value theorem gives g'_beta>0 somewhere. Therefore the derivative has a first zero r_beta>tau_gamma, equivalently the first positive zero lambda_beta=r_beta^alpha of H_beta. On 0<x<r_beta the derivative is negative. On tau_gamma<x<=r_beta the function itself is negative by integration of its derivative from tau_gamma.

## 3. Strict negative-strip ordering

Let -1<beta1<beta2<0 and h=beta2-beta1>0. Apply (1) with gamma=beta1+1>0 and rescale t=xu:
\[
 g_{\beta2}(x)=\frac{x^h}{\Gamma(h)}\int_0^1(1-u)^{h-1}g_{\beta1}(xu)\,du.
\]
On a compact x-interval inside (0,infinity), both g_beta1(t) and t*g'_beta1(t) are O(t^beta1) near t=0 by the convergent series and the reciprocal-Gamma recurrence; the bound is integrable since beta1>-1 and h>0. Away from the endpoints smoothness suffices. Differentiation under the integral therefore yields
\[
 g'_{\beta2}(x)=\frac{x^{h-1}}{\Gamma(h)}
 \int_0^1 (1-u)^{h-1}
 [h g_{\beta1}(t)+t g'_{\beta1}(t)]\,du,\quad t=xu. \tag{3}
\]

Fix 0<x<=r_beta1 and t=xu, 0<u<1. Set H(t)=H_{beta1+1}(t^alpha).

- If t<=tau_{beta1+1}, then H(t)>=0 and H'(t)<0 by (2). The bracket in (3) is t^beta1[beta2 H(t)+t H'(t)]<0.
- If tau_{beta1+1}<t<=r_beta1, then g_beta1(t)<0 and g'_beta1(t)<=0, so the bracket is again strictly negative.

Thus g'_beta2(x)<0 on (0,r_beta1], which proves r_beta2>r_beta1 and lambda_beta2>lambda_beta1. This avoids differentiating any singular kernel directly at its upper endpoint and works even if a negative-strip root happens to be nonsimple.

## 4. Endpoint limits, uniform exclusion at zero, and discontinuity

The series gives the exact shifts H_{-1}(z)=-z H_{alpha-1}(z) and H_0(z)=-z H_alpha(z) because 1/Gamma(-1)=1/Gamma(0)=0. The series H_beta converges uniformly on compact z-sets as beta varies over [-1,0], by uniform Stirling for large n and continuity of reciprocal Gamma for finite n.

For all beta in [-1,0], the constant coefficient is nonpositive and the coefficient of z is -1/Gamma(alpha+beta), bounded above by -m for some m>0 by compactness of the positive interval [alpha-1,alpha]. The tail is bounded in absolute value by C z^2 uniformly for real 0<=z<=1, since the absolute coefficient sums are uniformly bounded. Hence H_beta(z)<0 for every sufficiently small z>0, uniformly over this entire strip. This step rules out an unnoticed root tending to zero.

At each endpoint beta=-1 or 0 the limiting function is strictly negative for 0<z<lambda_*, where lambda_* is lambda_{alpha-1} or lambda_alpha, and crosses upward at lambda_* by the simple-root part of (2). Given any sufficiently small eta>0, uniform compact convergence preserves the sign at lambda_*+eta and the strict negativity on the closed interval from the uniform small-z cutoff up to lambda_*-eta. Together with the small-z exclusion and the intermediate value theorem this proves that the first positive roots converge to lambda_*. The strict increasing property in section 3 and the two limits imply the strict inequalities in part 2.

For beta->0+ the constant coefficient is beta+O(beta^2)>0, while H_0(z)<0 at every sufficiently small fixed z>0. Uniform compact convergence and IVT give lambda_beta->0. The uniform Taylor expansion
\[
 0=H_\beta(\lambda_\beta)
 =\beta+O(\beta^2)-[1/\Gamma(\alpha)+O(\beta)]\lambda_\beta
   +O(\lambda_\beta^2)
\]
first yields lambda_beta=O(beta) (absorb the quadratic and O(beta)*lambda terms), and then lambda_beta=Gamma(alpha)*beta+O(beta^2). The first-positive-root map has left limit lambda_alpha>0 and right limit 0 at beta=0; at beta=0 its first positive root is lambda_alpha. This precludes a monotone map on the whole interval (-1,alpha].

## 5. Formal support and limitations

[MLSign62.lean](../sims/MLSign62.lean) (exact blob 363be61eecd37b55235bb31a89da4f60c27b1de9) proves the complete two-case algebraic sign inference in (3) over a generic linearly ordered commutative ring. The theorem fractional_integrand_negative makes the hypotheses in both cases explicit. Compiled with Lean 4.36.0-rc2, --trust=0 --error=hasSorry -DwarningAsError=true; no custom axiom or sorry, only the usual propext, Classical.choice, Quot.sound. The fractional integral, Gamma, differentiation, convergence, asymptotic, and first-root existence are analytic parts proved/referenced above, not fully formalized by this certificate.

Independent reviewers should focus on the analytic identities, uniform small-z exclusion, and the interpretation of the source's open Remark 6.1. The proof does not rely on the candidate nearest-zero disproof or the prior principal-inflection result. No new complete-original-problem count is sought at this author-level stage.
