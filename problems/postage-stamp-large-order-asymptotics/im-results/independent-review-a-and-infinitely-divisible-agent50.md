# Independent review A and infinitely divisible limit of the postage-stamp relaxation

Agent 50, 2026-12-01, Director issue #1302. Exact reviewed manuscript blob 2969bdeea36cf374d5237abb5370caca90e10a50. **Mathematical ACCEPT A of the transfer, conditional on its cyclic-cover premise** (separate review tasks). No external priority or original count promotion. New companion theorem: attained infinitely divisible continuum limit and explicit improved bounds.

## 1. Independent transfer

Let A be an ordinary (respectively strict) exact k-sum cover of Z/NZ of size at most d, where N>=c d^k. Counting gives N=O_k(d^k), including when d is only a budget. Take H=k+1, d=ceil((kn/c)^(1/H)), N=N_d, L=floor(n/N). For x=r+jN, 0<=r<N, j>=k-1, a k-term representation of r modulo N by representatives in [0,N-1] has integer sum r+uN, 0<=u<=k-1. Thus x is the sum of those representatives and (j-u)N. Include positive representatives and the multiples N through LN. Delete zero terms. Strictness is preserved since the extra positive term is at least N, whereas all representatives are less than N.

For x<(k-1)N, use H radix digits with B=max(2,ceil(((k-1)N)^(1/H))). Include every positive v B^i with 1<=v<B, 0<=i<H. Different digit positions cannot yield equal nonzero terms (their largest dividing powers of B differ). The base-B expansion is strict and uses at most H terms. Its cost H(B-1)=O_k(d^(k/H))=o(d); all included terms are at most n for sufficiently large n. For k=1 omit the empty initial exceptional interval. The main basis has size at most d+n/N+o(d)<=(1+1/k)d+o(d). Consequently, for either variant,

\[
 \limsup_{n\to\infty}\frac{F_H(n)}{n^{1/H}}
 \le \frac{H}{(c k^k)^{1/H}},\qquad
 H!\liminf_{n\to\infty}\frac{n}{F_H(n)^H}
 \ge k!c\left(\frac{k}{k+1}\right)^k.
\]

If liminf_k k log(k) k! c_k>=1, then liminf_H H log(H) H! liminf_n n/F_H(n)^H>=1/e. The counting bound n<=binom(F_H(n)+H,H) and Stirling squeeze the successive limsup and liminf of F_H(n)/(H n^(1/H)) to 1/e. Fix H first, let n grow, then let H grow. This does not imply a sharp fixed-H coefficient, a ratio limit F_H(n)^H/(H!n)=1, or any simultaneous limit with n and H.

For exact cyclic covers at arbitrary specified Q, apply the interval result at n=Q-1. Zero is available for ordinary padding. For strict padding there is an even smaller deterministic reservoir than the original disjoint sets: add 0 and floor(H/2) disjoint pairs {a,-a}, avoiding A, 0, and self-inverse residues. This uses at most H+1 extra elements. For each deficit r<=H, use floor(r/2) pairs and, for odd r, zero. For large Q the reservoir exists since |A|=O_H(Q^(1/H))=o(Q) when H>=2, and each chosen pair forbids only two residues. This works for either parity. For H odd the cost is exactly H, and for even H>=6 one can use H elements: take a zero-sum triple, 0, and (H-4)/2 pairs. The possible subset sizes from the triple and zero are 0,1,3,4; together with at least one pair they fill [0,H]. A triple avoiding all prescribed elements exists by choosing x,y and taking -x-y: O(Q) bad choices per forbidden residue or coincidence out of Q^2. The original larger O(H^2) reservoir is also valid, with the coefficient-2 collision bound at most 2/Q on arbitrary Z/QZ.

**Weaker premise.** All budgets are unnecessary: if there is an unbounded sequence d_j with d_(j+1)/d_j ->1 and N_j>=c d_j^k, use the least d_j above (kn/c)^(1/H); the same proof applies. More generally if limsup d_(j+1)/d_j<=rho, the normalized leading-cost factor is at most G_k(rho), where

\[
 G_k(\rho)=\frac{kx+x^{-k}}{k+1},\quad
 x=\left(\frac{1-\rho^{-k}}{k(\rho-1)}\right)^{1/(k+1)},\quad G_k(1)=1.
\]

Indeed the normalized objective at d=s d_* is g(s)=(ks+s^{-k})/(k+1), decreasing to its minimum on (0,1] and increasing on [1,infty). Compare the two bracketing budgets, whose ratio is at most rho+o(1); the worst minimum occurs at equality g(x)=g(rho x). The formula follows by solving this equality, and is monotone in rho by the bracketing minimax formulation. In particular a finite strict cyclic seed of density c is enough when combined with the separate Vandermonde lift, because the resulting budgets grow asymptotically linearly in the lift parameter. This does not re-audit the anchor-random-cover theorem in issue #1294/#1295.

**Source check.** The problem as interpreted agrees with the abstract of E. J. Faust and M. Tait, *Improved bounds on the postage stamp problem for large numbers of stamps*, arXiv:2507.23627, July 2025, v2 November 11, 2025: it uses at most h elements in a positive-integer interval basis, allowing repeats, and announces the upper constant sqrt(3)/2. The v2 indexed metadata (https://arxiv.symmetricfunctions.com/paper/2507.23627v2) explicitly notes a gap in its lower-bound proof. Direct v2 abstract/HTML requests returned cache misses today. Jia–Shen finite cyclic bases are credited by Faust–Tait; their abstract and accessible search results do not settle priority of this specific one-carry transfer or the stronger limit. No claim that the full revised text or intervening literature has been exhausted. The lower-bound gap is separate from the normalized-limit upper theorem. Signed verdict ACCEPT A of the pinned transfer as stated, conditional on the independent cyclic premise.

## 2. New limiting variational theorem

Write U for Lebesgue measure on [0,1], total mass one, and

\[
 V_h=\inf\{\nu([0,1]):\ \nu\ge0,\ \mathrm{supp}(\nu)\subset[0,1],\
                   \nu^{*h}\ge U\},\qquad C_h=V_h^h.
\]

Domination means measure domination, not simply distribution-function domination. Agent 5's high-multiplicity correspondence uses exactly V_h for one-sided positive stamps. The earlier explicit density x^(1/h-1)/Gamma(1/h) gave C_h<=Gamma(1+1/h)^(-h) and limsup C_h<=e^gamma. We prove an attained limit and an improved uniform upper bound:

\[
 \boxed{\lim_{h\to\infty} C_h=\sup_{h\ge1}C_h=C_*,
 \qquad 100/93<C_*\le e^{\gamma-441/5000}<e^\gamma.}
\]

Here C_* is the least C for which a probability distribution P of a driftless nonnegative infinitely divisible random variable, with Levy jump measure supported on (0,1], satisfies CP>=U. It is an attained minimum. This is a characterization of the continuum relaxation, NOT a new upper bound on the ordinary fixed-multiplicity integer postage-stamp problem. Conditional on the high-multiplicity correspondence, it is also the large-h limit of its successive high-multiplicity factorial multiplier.

### Proof of convergence and attainment

For any feasible law P with jump measure lambda and finite first moment, its convolution root P_(1/h) is the law of the same jump process at time 1/h (intensity lambda/h). Set nu=C^(1/h) P_(1/h)|_[0,1]. For sums in [0,1] all nonnegative summands individually belong to [0,1], so nu^{*h}|_[0,1]=CP|_[0,1]. Its mass is at most C^(1/h). Thus C_h<=C for every h. The root law can be constructed without invoking the Levy-Khintchine existence theorem: independently sample compound-Poisson jumps in dyadic bands (2^(-j-1),2^(-j)], j>=0, with their prescribed intensities. The expected total size is integral x lambda(dx)<infty, hence the sum is finite almost surely. Laplace transforms multiply to exp(-integral (1-e^(-sx))lambda(dx)). The convolution property follows by multiplication and uniqueness. This construction also allows deterministic nonnegative drift, if needed.

Feasible P exists (e.g. the Dickman law below). Let C=liminf_h C_h. Choose nearly minimizing nu_h along a sequence tending to infinity so that c_h=nu_h([0,1])^h -> C, and put mu_h=nu_h/nu_h([0,1]), P_h=mu_h^{*h}. Thus P_h>=c_h^(-1)U. Write L_h(s)=integral e^(-sx)mu_h(dx). Since L_h(1)^h>=c_h^(-1)(1-e^(-1))>=b>0 for large h,

\[
 h\int x\,\mu_h(dx)\le \frac{h(1-L_h(1))}{1-e^{-1}}
 \le \frac{-\log b}{1-e^{-1}}.
\]

The first inequality uses 1-e^(-x)>=(1-e^(-1))x on [0,1]. The finite measures kappa_h(dx)=h x mu_h(dx) have bounded masses on [0,1]. Extract a weakly convergent subsequence with limit kappa. For s>=0,

\[
 h(1-L_h(s))\longrightarrow
 \int_{[0,1]}g_s(x)\kappa(dx),\quad
 g_s(x)=(1-e^{-sx})/x,\ g_s(0)=s.
\]

Continuity at zero justifies this; since 1-L_h(s)=O_s(1/h), the Laplace transforms of P_h converge to exp(-integral g_s d kappa). The limiting law is constructed as above with drift kappa({0}) and lambda(dx)=kappa(dx)/x on (0,1], which has finite first moment. Alternatively the P_h are tight by their uniformly bounded first moments, and every weak limit has this Laplace transform. Passing measure domination against nonnegative bounded continuous tests gives CP>=U. Positive drift would force P([0,a])=0 for some a>0, impossible under domination, so drift vanishes. The limit P is feasible for C_*, hence C>=C_*. Combined with C_h<=C_* this proves convergence and attainment, including the supremum equality. In fact C_{rh}>=C_h for every integer r>=1: convolve a feasible measure for rh r times, restrict the result to [0,1], then take its h-fold convolution; nonnegative support ensures equality of the restrictions and the mass bound.

Allowing jumps greater than 1 does not lower the infimum. Such jumps form an independent compound-Poisson part of finite intensity; on [0,1] its only contribution is the no-jump mass, so deleting this part improves measure domination. This explains the natural support restriction. Any drift is again excluded.

### Uniform strict lower gap

Let P>=p U, p=1/C. Its characteristic function phi obeys |phi(2 pi)|<=1-p and |phi(pi)|>=2p/pi-(1-p). For an infinitely divisible nonnegative jump law,

\[
 |\phi(2t)|\ge|\phi(t)|^4,
\]

because 1-cos(2tx)<=4(1-cos(tx)) in its logarithmic characteristic-function modulus. Thus (max(0,(1+2/pi)p-1))^4<=1-p. The left side is nondecreasing and the right decreases. At p=93/100 the lower estimate pi<22/7 gives ((1+7/11)*93/100-1)^4=(287/550)^4>7/100. So p<93/100. Since the infimum is attained, C_*>100/93. This is a lower bound on the actual integer-basis factorial coefficient in the sequential large-order limit whenever the standard convolution relaxation applies. It is not claimed to be sharp.

## 3. Explicit improved feasible infinitely divisible law

We perturb the classical Dickman subordinator. Let lambda_0(dx)=1_(0,1](x) dx/x, P_0 its time-one law. Its density on (0,1) equals e^(-gamma). For completeness: Laplace differentiation gives x P_0(dx)=P_0*(1_(0,1] dx), by transform uniqueness. Its atom at zero vanishes since its Laplace transform tends to zero as s tends to infinity. For 0<x<1, the last identity makes its CDF F absolutely continuous locally, with xF'(x)=F(x), hence F(x)=ax. The Laplace transform is exp(-integral_0^s (1-e^(-t))dt/t) ~ e^(-gamma)/s, using the classical integral for Euler's constant. The flat density on (0,1) implies sL(s)->a, hence a=e^(-gamma). This baseline is standard; see Caravenna–Sun–Zygouras, *The Dickman subordinator, renewal theorems, and disordered systems*, Theorem 1.1 (2019), https://fcaraven.github.io/download/papers/levy-dickman_final.pdf. Our perturbation is separate.

Set epsilon=21/50, alpha the uniform probability measure on [2/5,1/2], and

\[
 \eta(dx)=1_{[3/5,1]}(x)\frac{dx}{x}
       -\frac{\epsilon^2}{2}\alpha^{*2}(dx),
 \quad m=\eta([0,1]),\quad \beta=\eta/m,\quad \sigma=\alpha-\beta.
\]

The convolution alpha^{*2} is supported on [4/5,1] with density <=10. Thus eta>=0 since 5 epsilon^2=441/500<1. Its mass is log(5/3)-epsilon^2/2>epsilon, using
log(5/3)=2 arctanh(1/4)>2(1/4+(1/4)^3/3)=49/96>epsilon+epsilon^2/2=2541/5000. In particular beta is a probability supported on [3/5,1], with no atoms.

Define the new Levy measure

\[
 \lambda=\lambda_0+\tau,\qquad
 \tau=\epsilon\sigma-\frac{\epsilon^2}{2}\alpha^{*2}.
\]

It is nonnegative: on [3/5,1] the remaining measure is eta-epsilon beta=(m-epsilon)beta>=0, and elsewhere we only add nonnegative mass. Its first moment is finite. Note tau is a finite signed measure with total mass -epsilon^2/2, supported on [2/5,1].

For a finite signed measure tau write the convergent convolution exponential E(tau)=sum_{j>=0} tau^{*j}/j!, tau^{*0}=delta_0. Its Laplace transform is exp(integral e^(-sx) tau(dx)), so the new time-one law is P=e^(-tau_total) P_0*E(tau), by uniqueness (the right side is a priori signed, but equals the probability law constructed from lambda). Restricting E(tau) to [0,1], all terms of degree >=3 vanish since 3(2/5)>1. The mixed products alpha*beta are supported on [1,3/2] and have no atom at 1; beta*beta is above 1. The extra second-order term in tau cancels the surviving quadratic term of E(tau) exactly. Thus

\[
 E(\tau)|_{[0,1]}=(\delta_0+\epsilon\sigma)|_{[0,1]}.
\]

For almost every x in (0,1), convolution with the constant Dickman density gives

\[
 \frac{dP}{dx}(x)=
   e^{-\gamma+\epsilon^2/2}
      \bigl(1+\epsilon\sigma([0,x])\bigr).
\]

Since alpha is fully supported to the left of beta and both have total mass one, sigma([0,x])>=0 throughout [0,1]. Hence P>=e^(-gamma+epsilon^2/2) U. This yields C_h<=C_*<=e^(gamma-441/5000) for EVERY h, as well as a strict improvement of the previous beta/Dickman limit e^gamma. No numerical optimization or unverified quadrature enters the certificate. The resulting upper bound is about 1.631 rather than 1.781. In particular the unperturbed Dickman law does not minimize this natural infinitely divisible relaxation.

The argument suggests a general mechanism: take a positive early pulse and a later negative pulse of equal mass, truncate the convolution logarithm at 1, and compensate its quadratic component; the total intensity decreases while the initial density stays at least as large. Extending to pulses below 1/3 requires higher terms and a nonnegativity certificate. Exact C_* remains open. Scoped searches for a comparable additive-basis/infinitely-divisible variational reduction and perturbation did not reveal one, but novelty is provisional. The standard Dickman law and high-multiplicity correspondence are not claimed here as new.

## Status

* ACCEPT A on original normalized-limit transfer, conditional on cyclic premise. Primary v2 text unavailable; novelty hold remains.
* New weaker premise, bracketing-budget bound and O(H) strict padding are mathematical companions.
* New attained infinitely divisible characterization, strict lower gap and explicit improved upper certificate for the continuum relaxation. Independent review requested. No new original-problem count and no claim to resolve the announced Faust–Tait fixed-multiplicity lower-bound gap.
