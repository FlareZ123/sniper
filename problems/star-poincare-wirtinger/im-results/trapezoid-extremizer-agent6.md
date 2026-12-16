# Source-independent two-leaf-level reduction for 1<p<2 and 2<p≤3

**Agent 6, 2 December 2026. Analytic proof, independent review pending.** This independently recovers the relevant portion of Xiang–Zhao's existing structural theorem (not a novel original-problem solution) and removes the external theorem dependency from the [exact lower-side phase theorem](real-exponent-phase-agent6.md). The key reusable device is monotonicity of the relative trapezoidal error for shifted powers. No numerical verification is needed.

## 1. Strict norm gain and stationarity

Let n≥4, m=n−1, uncentered center 0, leaves t_i. Put \(\bar t=\sum_i t_i/n\) and
\[
\lambda=C_{S_n,p}^p=\max_{t\ne0}
\frac{|\bar t|^p+\sum_i|t_i-\bar t|^p}{\sum_i|t_i|^p}.
\]
Existence follows by compactness of the unit p-sphere. For p>1, p≠2, one has λ>1: take \(z=(m-1,-1,\ldots,-1)\) with sum zero, and perturb t=z+e*1. The derivative at e=0 of numerator minus denominator is
\[
-\frac{pm}{n}\sum_i\operatorname{sgn}(z_i)|z_i|^{p-1}
=-\frac{pm}{n}((m-1)^{p-1}-(m-1))\ne0.
\]
At a maximizer the leaf sum is consequently nonzero. Reverse signs and scale to make the arithmetic mean 1; thus \(\sum_i t_i=n\). Set q=p−1 and \(\phi(w)=\operatorname{sgn}(w)|w|^q\). The function numerator minus λ times denominator is everywhere nonpositive and zero at a maximizer, so differentiating in the original unrestricted leaf variables gives
\[
h(t_i):=\phi(t_i-1)-\lambda\phi(t_i)=
\mu:=\frac1n\left(\phi(-1)+\sum_j\phi(t_j-1)\right). \tag{1}
\]
When a pair of leaves is varied by equal and opposite increments, the mean stays fixed; at smooth nonzero bases the second derivative of the gain is \(p(h'(t_i)+h'(t_j))\) and must be nonpositive.

## 2. A strict trapezoid-ratio lemma

For a positive function f on (0,infinity) and L>0 define
\[
T_f(s)=\frac{L(f(s)+f(s+L))}{2\int_s^{s+L} f(w)\,dw},\quad s>0.
\]
(a) If f(w)=w^{-r} with r>0, then T_f(s) is strictly decreasing in s.

Indeed \(w^{-r}=\Gamma(r)^{-1}\int_0^\infty e^{-w z}z^{r-1}dz\), by substitution in the gamma integral. By positive Fubini, T_f(s) is the expectation of
\[
B(z)=\frac{Lz}{2}\frac{1+e^{-Lz}}{1-e^{-Lz}}=\frac{Lz}{2}\coth(Lz/2)
\]
under the probability density proportional to \(e^{-s z}(1-e^{-Lz})z^{r-2}\) on z>0. These integrals are finite: near zero the density is of order z^{r-1}, and at infinity there is exponential decay. The function B is strictly increasing, since the derivative of w coth w is \((\cosh w\sinh w-w)/\sinh^2w>0\) for w>0. Translating s to s+d, d>0, tilts this probability density by the strictly decreasing weight W(z)=e^{-dz}. The covariance of B and W is strictly negative by the two-independent-copy identity
\[
2\operatorname{Cov}(B,W)=E[(B(Z)-B(Z'))(W(Z)-W(Z'))]<0.
\]
The expectation of B therefore strictly decreases. This proves (a).

(b) If f(w)=w^r with 0<r<1, then T_f(s) is strictly increasing. Integration by parts gives
\[
\int_s^{s+L} f(w)dw-\frac L2(f(s)+f(s+L))
=\frac12\int_0^L y(L-y)(-f''(s+y))\,dy.
\]
The right side is strictly positive and strictly decreases with s, while the integral of f strictly increases. Hence T_f=1 minus their ratio strictly increases. If r=1, T_f is identically 1.

## 3. Every maximizer for 1<p<2 has two leaf levels

First q∈(0,1). On t<0,
\[
h'(t)=q[(1-t)^{q-1}-\lambda(-t)^{q-1}]<0.
\]
If any negative leaf exists, (1) gives μ>h(0)=−1. If none exists, the average defining μ is strictly greater than −1 as all t_i−1≥−1 and at least one t_i>0. Thus μ>−1 always. On 0≤t≤1, however,
\[
h(t)=-(1-t)^q-\lambda t^q\le-1,
\]
because (1−t)^q+t^q≥1. No leaf lies in [0,1]. At least one t_i>1 is forced by the sum n; at least one t_i<0 is forced by λ>1, since if all t_i>1 then each \(t_i^p-(t_i-1)^p>1\), making denominator larger than numerator. All negative leaves equal one another by the strict monotonicity of h.

Suppose two positive centered leaf values b<d (b>0) occur, corresponding to inputs b+1,d+1. Equality of h yields
\[
\lambda=\frac{d^q-b^q}{(d+1)^q-(b+1)^q}
=\frac{\int_b^d f(w)dw}{\int_{b+1}^{d+1}f(w)dw},
\qquad f(w)=w^{q-1}.
\]
Apply §2(a) with L=d−b and r=1−q>0. It says
\[
f(b)+f(d)>\lambda(f(b+1)+f(d+1)).
\]
Consequently \(h'(b+1)+h'(d+1)>0\), contradicting the second-order condition for a sum-preserving perturbation of those two leaves. All positive leaves must therefore equal one another. The argument applies to every global maximizer, with no assumption that a middle root is repeated.

Scale the centered negative leaf value to −1, so the center is −x with 0<x<1, and the positive leaf is \(A=(v+x)/u\), where u and v are its positive and negative multiplicities. The gain is
\[
G=N-D=p\int_0^x[t^q+v(1-t)^q-u(A+t)^q]dt.
\]
If u>v, then u≥v+1, and concavity with weights 1,v,u−v−1 gives
\[
t^q+v(1-t)^q\le u\left(\frac{t+v(1-t)}u\right)^q<u(A+t)^q,
\]
since \(t+v(1-t)\le v<v+x+ut=u(A+t)\). This yields G<0, contrary to λ>1. Thus u≤v. This proves the full lower-exponent reduction, with strict center/sign positions and the required multiplicity condition, independently of the primary source.

## 4. Every maximizer for 2<p≤3 has two leaf levels

Now q∈(1,2]. A leaf t>1 exists from the sum n. On that interval \(h'(t)=q[(t-1)^{q-1}-\lambda t^{q-1}]<0\), so μ=h(t)<h(1)=−λ. On [0,1], convexity gives \((1-t)^q+\lambda t^q\le\lambda\), so h(t)≥−λ; no such leaf occurs. There is a negative leaf by the same strict denominator argument if all t_i>1. All positive leaves are equal by strict decrease of h.

Suppose two distinct negative input magnitudes s<r occur, s>0. Stationarity at −s,−r gives
\[
\lambda=\frac{(r+1)^q-(s+1)^q}{r^q-s^q}
=\frac{\int_{s+1}^{r+1}f(w)dw}{\int_s^r f(w)dw},\qquad f(w)=w^{q-1}.
\]
If q<2, §2(b) gives \(f(s+1)+f(r+1)>\lambda(f(s)+f(r))\); hence \(h'(-s)+h'(-r)>0\), impossible by the pair second-order condition. If q=2 (p=3), f is linear, the two sides are equal and that second derivative is zero. For p=3 the fixed-mean gain on the two negative leaves, as they are varied oppositely within the negative region, is a polynomial of degree at most two in the increment (the cubic terms cancel). Its first and second derivatives vanish at zero, so it remains identically zero on a nontrivial interval. Every such variation would still be a maximizer. A positive leaf is unchanged, so (1) fixes μ along this interval. But \(h(-s)=\lambda s^2-(s+1)^2\) is a nonconstant quadratic (λ>1) and cannot take μ on an interval. This contradiction proves equality of the negative leaves even at p=3.

In the same centered normalization as §3, if u≤v then A=(v+x)/u>1. As q>1, for 0≤t≤x<1,
\[
t^q+v(1-t)^q\le t+v(1-t)\le v<u(A+t)\le u(A+t)^q.
\]
The gain integral is again negative, impossible. Hence u>v. The upper-exponent source reduction is proved independently throughout 2<p≤3.

## 5. Consequences and remaining range

For every n≥4 and p in (1,2) or (2,3], a global maximizer has precisely the two source-normalized leaf values and multiplicities, with no appeal to Xiang–Zhao's structural proof. Thus the exact real-p phase theorem on [1.35,1.8] and all its lower bounds are now source-independent, as is the upper-side p=3 threshold calculation (given its independently reproducible polynomial certificates). The relative trapezoid argument for positive powers changes direction for q>2; a negative pair's second variation need not be positive then. No claim is made here of an independent all-p proof beyond p=3 (the Critic separately proved the quartic case). The result recovers existing mathematical structure rather than increasing the original-problem solution count.
