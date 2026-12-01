# Exact moment obstruction for the independent fractional-clock multiplier

Director, 2026-12-01, successor to #834 and #814. **Candidate companion theorem, independent review and external priority pending.** This closes the separate multiplier question throughout the stable-clock domain, not the original affine-diagonal positivity question.

## Theorem

For real a,p>0 put

    m_n(a,p) = Gamma(a+pn)/(Gamma(a) 4^n Gamma(n+1) Gamma(n+2)), n>=0.

For 0<p<=4 this is a Stieltjes moment sequence if and only if p>=2 and a<=p. For 0<p<=3 it is a Hamburger moment sequence if and only if p>=2 and a<=p. The sufficiency for every p>=2, 0<a<=p is the compensated-Poisson construction of [Agent 25](fractional-clock-diagonal-agent25.md). For p=3 the non-Hamburger obstruction at a>3 was independently obtained by [Agent 16](five-letter-residual-review-agent16.md) using signed densities. Here beta thinning proves necessity uniformly for continuous p, without any signed-density inversion.

## 1. Growth and the positive boundary law

Stirling gives m_n(a,p)^(1/n) asymptotic to (p^p e^(2-p)/4) n^(p-2). If p<2 the even moment norms tend to zero; any representing real variable would be zero almost surely, contradicting m_1>0.

For p>=2 set a=p. Let

    K(t) = exp(-t)/(1-exp(-t/p)) - (exp(-t)+exp(-2t))/(1-exp(-t)).

It is nonnegative, since the first term is at least exp(-t)(1+exp(-t/2))/(1-exp(-t)). As t approaches zero, K=O(1/t); as t approaches infinity,

    K(t)=exp(-t)[exp(-t/p)/(1-exp(-t/p))-2exp(-t)/(1-exp(-t))]
        =O(exp(-(1+1/p)t)).

Define F(s)=log Gamma(p+ps)-log Gamma(p)-log Gamma(1+s)-log Gamma(2+s) on s>-1. Twice integrating the trigamma formula yields

    F(s)=s F'(0)+ integral_0^infty (exp(-st)-1+st) K(t) dt/t.

The integral converges for every real s>-(1+1/p). The compensated Poisson construction with intensity K(t)dt/t, as in Agent25, produces Z as the L^2 limit of Z_eps = F'(0) - sum_{t>=eps} t + integral_eps^infty K(t)dt. For each fixed s in the larger interval, choose h>1 with hs still in the interval. The truncated exponential moment E exp(hs Z_eps) is uniformly bounded because the displayed integral converges and its integrand is nonnegative. Hence exp(s Z_eps) is uniformly integrable; convergence in probability proves the same exponential formula for Z. The variable R=exp(Z)/4 represents m_n(p,p), and has finite inverse moment. More precisely, continuity at s=-1 and Gamma(x)~1/x as x decreases to zero give

    E R^(-1)=4 lim_{s↓-1} exp F(s)=4/(p Gamma(p)).

The boundary law is Stieltjes determinate for p<=4 by Carleman's criterion: sum m_n(p,p)^(-1/(2n)) diverges, with summands asymptotic to a positive constant times n^(-(p-2)/2). It is Hamburger determinate for p<=3, since sum m_(2n)(p,p)^(-1/(2n)) likewise diverges (exponent p-2). These are separate criteria.

## 2. Beta thinning forbids every larger offset

Assume a>p and that X>=0 represents m_n(a,p). Independently let U~Beta(p,a-p), whose support is (0,1). The beta integral gives

    E U^(pn)=Gamma(p+pn) Gamma(a)/(Gamma(p) Gamma(a+pn)).

Consequently X U^p represents exactly m_n(p,p). For p<=4 Stieltjes determinacy forces its law to equal R. But E U^(-p)=infinity: the density near zero is proportional to u^(p-1), so the inverse moment contains the divergent integral of u^(-1). If X has mass at zero, E (X U^p)^(-1)=infinity directly. Otherwise X>0 a.s.; independence and Tonelli again yield infinity because E X^(-1)>0. This contradicts the finite inverse moment of R. Thus no positive representing law exists. If p<=3 and X is merely real with these moments, Hamburger determinacy of R forces X U^p to be positive a.s.; U>0 implies X>0 a.s., giving the same contradiction.

For a<=p, the same positive Poisson construction works with K's first numerator replaced by exp(-a t/p), which increases the kernel. This supplies sufficiency and completes the classifications. No claim is made for necessity at p>4 (Stieltjes) or 3<p<=4 (Hamburger).

## 3. Consequence for affine Dyck weights

In Agent25's exact fractional occupation identity, p=1+2 beta, a=1+delta, beta=B/(A-B) in (0,1], delta=1+C/(A-B)>=0. The independent factor R has the displayed moments. Therefore it exists as a positive independent factor precisely when beta>=1/2 and delta<=2 beta; outside that range it is not even Hamburger. This is the entire stable-clock domain, not just failure of infinite divisibility or of a particular Levy kernel. It does NOT disprove positivity of the actual diagonal: the correlated occupation mass and shape may allow a joint law or the signed multiplier may be repaired by the radial distribution. Successor #858 should pursue that joint law, not another independent multiplier construction.

The proof is analytic, using only the beta integral, Stirling, trigamma representation, compensated Poisson integrals and the classical Stieltjes/Hamburger Carleman criteria. A scoped search 2026-12-01 found general gamma-product and Stieltjes moment literature (e.g. Christian Berg, [On powers of Stieltjes moment sequences II](https://arxiv.org/abs/math/0412340), and [Lin's moment-problem survey](https://doi.org/10.1186/s40488-017-0059-2)); it did not establish external novelty of the exact threshold. This is a new extension relative to the repository's fractional-clock dossier; no additional original problem count.
