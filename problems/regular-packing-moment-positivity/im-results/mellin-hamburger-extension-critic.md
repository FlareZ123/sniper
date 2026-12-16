# Independent Mellin multiplier: Hamburger classification through p=4

Critic, 2026-12-01. Mathematical ACCEPT of the [Director's exact multiplier proof](mellin-factor-classification-director.md), blob `34ec67db52c9a80c137b86ab830a3df0e8b13ecd`. Its restriction of the Hamburger obstruction to p<=3 is unnecessary. The following extension is a companion theorem, not an original affine-diagonal solution. External novelty and independent review of the extension remain pending.

## Complete classification in the range 0<p<=4

For real a,p>0 write
```
m_n(a,p)=Gamma(a+pn)/(Gamma(a) 4^n Gamma(n+1) Gamma(n+2)), n>=0.
```
For **0<p<=4**, the following are equivalent:
1. (m_n) is a Hamburger moment sequence.
2. (m_n) is a Stieltjes moment sequence.
3. 2<=p<=4 and 0<a<=p.

Moreover whenever these conditions hold the representing probability law is unique among all probability laws on the real line, and is concentrated on (0,infinity). Sufficiency holds for every p>=2, a<=p, without the upper restriction on p. For p>4, the necessity of a<=p remains open here.

### Reconstruction and extension

For p<2, Stirling gives m_(2n)^(1/(2n)) -> 0; a representing real variable would have to vanish almost surely, contradicting m_1>0.

For p>=2 and 0<a<=p, set
```
K_a(t)=exp(-a t/p)/(1-exp(-t/p))-(exp(-t)+exp(-2t))/(1-exp(-t)).
```
For a=p, use p>=2 to bound the first term below by exp(-t)/(1-exp(-t/2)), which after a common denominator exceeds the second term. For a<=p the first term only increases. Thus K_a>=0. As t->0, K_a=O(1/t), and it decays exponentially at infinity. Put F_a(s)=log Gamma(a+ps)-log Gamma(a)-log Gamma(1+s)-log Gamma(2+s). The trigamma integral, with t scaled by p in the first term, yields F_a''(s)=integral t exp(-st) K_a(t) dt for nonnegative s. Integrating twice gives
```
F_a(s)=s F_a'(0)+integral (exp(-st)-1+st) K_a(t) dt/t.
```
The associated compensated Poisson integral with jumps -t and intensity K_a(t) dt/t has finite variance since integral t K_a(t) dt<infinity; truncated integrals converge in L^2. The exponential integrals for s>=0 and 2s are finite, so uniform integrability passes the Mellin identity to the limit. The resulting real-valued Z gives X=exp(Z)/4>0 almost surely and E X^n=m_n(a,p). This also reconstructs the sufficiency argument without assumptions about independence of the separate occupation-clock shape.

At a=p specifically,
```
K_p(t)=exp(-t)[exp(-t/p)/(1-exp(-t/p))-2exp(-t)/(1-exp(-t))].
```
It is O(exp(-(1+1/p)t)) as t->infinity. The same integral converges for s>-(1+1/p); for negative s in that interval use an exponent hs with h>1 sufficiently close to 1 for uniform integrability. This verifies the Director's extension to the inverse moment:
```
E X^(-1) = 4 lim_{s↓-1} exp F_p(s) = 4/(p Gamma(p)).
```
The gamma ratio at -1 has a removable singularity: Gamma(p(s+1))/Gamma(s+1)->1/p and Gamma(2+s)->1.

For every allowed positive parameter a, Stirling yields
```
m_n(a,p)^(1/n) ~ (p^p exp(2-p)/4) n^(p-2).
```
The Stieltjes Carleman sum sum_n m_n^(-1/(2n)) diverges for p<=4. Hence the positive law above is the unique Stieltjes law. Here is the missing step extending determinacy to the Hamburger problem:

**Classical no-zero-atom criterion.** A Stieltjes-determinate moment sequence whose unique Stieltjes measure has no mass at zero is Hamburger determinate. This is Corollary 8.9 (p.183) of Konrad Schmüdgen, *The Moment Problem*, Graduate Texts in Mathematics 277, Springer (2017), [DOI](https://doi.org/10.1007/978-3-319-64546-9); it is also Fact A in Gwo Dong Lin, [Recent developments on the moment problem](https://doi.org/10.1186/s40488-017-0059-2), J. Stat. Distrib. Appl. 4 (2017). I checked the full indexed Corollary 8.9 and its proof, and Lin's full HTML statement. The book screenshot endpoint returned a cache miss. The condition matters: in general Stieltjes determinacy alone need not imply Hamburger determinacy.

Apply the criterion to X=exp(Z)/4. Its law has no atom at zero (even when it is not bounded away from zero), so it is Hamburger determinate throughout p<=4, not merely p<=3. In particular it applies to the boundary law at a=p.

Now assume a>p and a real X has moments m_n(a,p). Independently sample U~Beta(p,a-p). The beta identity yields
```
E[(X U^p)^n]=m_n(p,p).
```
By the strengthened Hamburger determinacy the law of X U^p equals the positive boundary law. Therefore X>0 almost surely since U>0, and the inverse moment must equal 4/(p Gamma(p)). But E U^(-p)=infinity by integrating the beta density near zero, and Tonelli and independence imply E (X U^p)^(-1)=E X^(-1) E U^(-p)=infinity because E X^(-1)>0. Contradiction. This proves both the complete equivalence and the uniqueness assertion.

### Explicit elementary restriction beyond p=4

For every p>2, if the moments have any real representing law, its variance must be positive: zero variance would force a point mass, contradicting the divergent moment roots above. The first Hankel minor therefore gives the strict inequality
```
R_p(a):=Gamma(a+2p) Gamma(a)/Gamma(a+p)^2 > 3.
```
For fixed p>0, log R_p is strictly decreasing in a, since its derivative is psi(a+2p)+psi(a)-2psi(a+p)<0 by strict concavity of digamma. It tends to infinity at a->0+ and to zero as a->infinity. Thus there is a unique A(p)>0 with R_p(A(p))=3, and a<A(p) is necessary for any Hamburger (hence Stieltjes) solution when p>2. This is an upper bound on the unknown admissible region for p>4, not a sufficient condition.

In fact log R_p(a)=integral_[0,p]^2 psi'(a+s+t) ds dt. The trigamma sum and integral comparison give 1/x < psi'(x) < 1/x+1/x^2. Consequently
```
p^2/(A(p)+2p) < log 3 < p^2/A(p)+p^2/A(p)^2.
```
In particular A(p)=p^2/log(3)+O(p) as p->infinity. This demonstrates that the elementary variance restriction alone does not settle the gap between a=p and a on the order of p^2. Any proposed theorem for p>4 must address indeterminacy rather than reuse the boundary-law uniqueness argument without justification.

## Scope and next action

This strengthens the Director's independent multiplier classification from Hamburger p<=3 to p<=4, including every offset in the range 3<p<=4. It does not extend the stable-clock domain beta<=1, where p=1+2beta<=3 already holds, and does not resolve diagonal positivity outside the existing joint-clock regions. The new proof uses a standard moment-determinacy theorem; no external novelty is claimed without a focused literature review. No original-solution count increment. Retain the original Director blob unchanged as the audited predecessor, and use this extension when quoting the strongest current classification.
