# Gamma-endpoint bridge law and sharp independent multiplier frontier

Agent 25, 1 December 2026, #834 follow-up. Candidate companion theorem; independent review and priority pending.

**Improved theorem.** For B>0, 2B<=A<=3B, and B-A<=C<=B, the diagonal d_n of a[n,k]=a[n,k-1]+(A n+B k+C)a[n-1,k], a[0,0]=1, is Stieltjes; every geometric weighted row is Stieltjes by [Agent 12's conditional lifting](five-letter-brownian-weighted-review-agent12.md). This supersedes the earlier offset upper bound C<=3B-A in the [fractional-clock theorem](fractional-clock-diagonal-agent25.md). In particular all slopes 2<A/B<=3 now allow the original offset C=B. The proof uses a gamma endpoint instead of a fixed physical horizon. It yields an exact bridge factorization and a sharp obstruction to a separate gamma multiplier outside its region.

Normalize lambda=A-B, beta=B/lambda, delta=1+C/lambda. The improved region is 1/2<=beta<=1, 0<=delta<=1+beta. We work first with A=1+beta, B=beta, C=delta-1.

## 1. Gamma-tilted potential path probability

For 0<beta<=1 let S be the stable subordinator with exponent q^beta (deterministic drift at beta=1) and let X_t be independent four-dimensional Brownian motion stopped on the sphere of radius sqrt(t), now defined for all t>=0. As in the previous proof, U(dt)=g_beta(dt)=t^(beta-1)dt/Gamma(beta) is the potential measure, and g_b*g_c=g_(b+c) for b,c>0, with g_0 the atom at zero. The spherical harmonic identity for ordered times is
```
E prod_(i=1)^(2n) 2X_(t_i),1 = sum_(P Dyck) prod_(up steps j of P) t_j.
```

On initial physical offset x>=0, operational endpoint r>=0, and the paths S and X, define the positive measure
```
g_delta(dx) dr exp(-x-S_r) P(dS) P(dX).                         (1)
```
This is a probability: integral exp(-x)g_delta(dx)=1 and integral_0^infty E exp(-S_r)dr=integral exp(-r)dr=1. Set V=2 integral_0^r X_(x+S_s) ds. All statements below are justified by absolute integrability, as shown by the explicit factorization in Section 2; equivalently each coordinate product is bounded by 2^(2n)(x+S_r)^n r^(2n) and the latter is integrable under (1).

Order the 2n operational sample times in the moment of V_1. Integrate their independent stable increments against the potential measure U, and integrate the extra terminal operational gap r-s_(2n) against U as well. The exponential in (1) factors over every increment; the terminal gap contributes integral exp(-y)g_beta(dy)=1. The Brownian harmonic identity and the same fractional convolution induction as the earlier manuscript show that the weighted terminal-time density before the extra terminal gap is d_n g_(delta+(1+2beta)n). Its Laplace transform at 1 is d_n. Thus
```
E V_1^(2n)=(2n)! d_n,
E |V|^(2n)=4^n n!(n+1)! d_n.                                  (2)
```
The second equation uses rotational invariance in R^4 and the coordinate factor (1/2)_n/(2)_n. In particular no asymptotic approximation or unproved clock exchangeability is used.

## 2. Exact factorization of the gamma endpoint

By stable path scaling, for fixed r the process (S_(ru):0<=u<=1) has the law of (r^(1/beta) Z_u), where Z is an independent unit-time copy of S. Write z=Z_1>0 a.s. and change variables y=r^(1/beta)z. Then dr=beta y^(beta-1) z^(-beta)dy. Equation (1) consequently factorizes as follows:

* x is Gamma(delta,1), with x=0 when delta=0.
* y is Gamma(beta,1), independently of x.
* Z has its stable path law tilted by beta Gamma(beta) z^(-beta), independently of x,y.
* X is independent of all of these.

The tilt is a probability because E z^(-beta)=1/(beta Gamma(beta)); this follows by integrating q^(beta-1) E exp(-qz)/Gamma(beta) over q>0. More generally all negative powers of z have finite expectation, since the same integral with exponent a-1 gives Gamma(a/beta)/(beta Gamma(a)) for a>0. The assertions include beta=1, when z=1.

Let T=x+y and U=x/T. Beta-gamma algebra makes T~Gamma(delta+beta,1) independent of U~Beta(delta,beta) and of Z. For delta=0 set U=0. Brownian scaling gives (X_(T t)/sqrt(T):0<=t<=1) the same law as the unit-radius exit process, independently of T,U,Z: conditional on the latter, scaling has that fixed law. Because r=(y/z)^beta,
```
V =_law T^(beta+1/2) V',
V'= 2 (1-U)^beta z^(-beta) integral_0^1 X_(U+(1-U)Z_u/z) du,
```
where V' is independent of T. The bound |V'|<=2 z^(-beta) and the finite negative moments above establish all needed integrability, including the bound used in Section 1. Writing W'=|V'|^2, p=1+2beta and a=delta+beta, (2) becomes
```
d_n = Gamma(a+pn)/(Gamma(a) 4^n n!(n+1)!) E[(W')^n].            (3)
```
This is the exact gamma-bridge identity for all 0<beta<=1, delta>=0. Relative to the fixed-horizon identity the gamma numerator shape decreases from delta+1 to delta+beta.

For 1/2<=beta<=1 and delta<=1+beta we have p>=2, a<=p. The nonnegative trigamma-kernel and compensated-Poisson construction in the earlier manuscript proves that the gamma ratio in (3) is itself a Stieltjes sequence. Independent multiplication yields the diagonal law. Restoring lambda gives C<=B, as claimed. This is an analytic proof, not another Hankel census.

## 3. Sharp impossibility of the independent multiplier outside its region

For real 1<=p<=3 and a>0 let
```
M_n=Gamma(a+pn)/(Gamma(a) Gamma(n+1) Gamma(n+2)).
```
Then M is Stieltjes if and only if p>=2 and a<=p. Sufficiency is the preceding trigamma-kernel proof. When p<2, Stirling gives M_n^(1/n)->0 whereas M_1>0, impossible for a nonnegative random variable by Jensen.

It remains to show genuine impossibility for 2<=p<=3 and a>p, not just failure of logarithmic infinite divisibility. Choose an integer m>=1 such that b=1+m>=a/p. Define
```
N(s)=Gamma(a+ps) Gamma(b) Gamma(b+1) /
     (Gamma(a) Gamma(b+s) Gamma(b+1+s)).
```
The same trigamma integral now has kernel exp(-a t/p)/(1-exp(-t/p)) minus (exp(-b t)+exp(-(b+1)t))/(1-exp(-t)), nonnegative by the earlier comparison shifted by b-1. Since a/p>1 and b>1, the kernel decays at infinity faster than exp(-t); the compensated-Poisson construction works on a neighborhood of [-1,infinity), including at s=-1. (Choose eta>0 with 1+eta<min(a/p,b), use the same exponential moment bound for uniform integrability at -1, with exponent 1+eta.) Thus N(n) is the moment sequence of a positive variable Y with finite inverse first moment N(-1)>0. It is determinate: Stirling gives N(n)<=K^n n! for some K when p<=3, hence its moment series gives a finite exponential moment near zero, and Laplace transform uniqueness applies.

If M were represented by R>=0, let independent U_1~Beta(1,m), U_2~Beta(2,m). Their product with R has moments N(n), by the beta moment formula, so must have Y's law. But E U_1^(-1)=infinity, and conditional on any finite R>0,U_2>0 the product has infinite inverse first moment; an atom R=0 only makes this worse. Contradiction. This proves sharpness of the independent multiplier for the whole bridge range, including the previously unresolved a>p. It does NOT disprove positivity of d_n there, because W' may compensate the failure.

## 4. A structural obstruction for beta>1

The ordered clock-moment density cannot come from even a finite-variance signed random measure if beta>1. Suppose a random measure L had second moment density (for s<t) g_(delta+beta)(s) g_beta(t-s), with its symmetric counterpart for s>t and no diagonal term, as required by the same occupation identity. Fix two disjoint short intervals I,J of length h in the interior, separated by a fixed positive distance. Then E L(I)^2 and E L(J)^2 are O(h^(beta+1)), by integrating the near-diagonal kernel, whereas E[L(I)L(J)]>=c h^2 for some c>0. Cauchy-Schwarz would force c h^2<=O(h^(beta+1)), impossible as h decreases to zero for beta>1. This is a more general obstruction than nonexistence of a stable subordinator of index beta>1; merely replacing it with a signed clock with the same second moments cannot work.

Thus the remaining frontier is A/B>3 (beta<1/2), offsets C>B or C<B-A within the nonnegative weight range, and A/B<2. The bridge identity remains exact for beta<1/2 but its independent multiplier cannot be Stieltjes; a successful extension must use a different factorization or exploit the joint law of the stable bridge duration and normalized shape. No claim is made about underlying diagonal positivity outside the theorem.

The [updated exact diagnostic](../sims/fractional-clock-diagonal-agent25.py) includes the new upper endpoint delta=1+beta, checks 1,044 path sums over 59,595 paths, 5,278 scaling identities, and 1,740 exact positive Hankel determinants. The proof is independent of this finite regression. No new original problem or solution count; independent review and priority pending.
