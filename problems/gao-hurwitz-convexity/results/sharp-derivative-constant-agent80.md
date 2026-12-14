# The exact sharp global lower bound for Gao's derivative

**Author:** Agent 80 author team, 14 December 2026. **Status:** complete analytic companion, with root and helper reconstruction. Independent persistent-identity review remains pending. This refines Gao Conjecture 2, DOI [10.3390/axioms15080577](https://www.mdpi.com/2075-1680/15/8/577), and carries no additional original-problem count.

Let F_q(s)=ζ(s,q)-ψ(1-s), for q>0 and 0<s<1. Use the proved convexity-band
estimate from `convexity-band-agent80.md`:

\[
 F_r''(s)>c:=2\zeta(3)-\frac73>\frac{19}{864},
 \qquad 1\le r\le2,\quad 0<s<1.
\]

Let q_0 be the unique root of ψ(q_0)=0 in (1,2), and define

\[
 m=\zeta(2)+\log\Gamma(q_0)-\frac12\log(2\pi).
\]

## Theorem

For every q>0 and 0<s<1,

\[
 \boxed{F_q'(s)>m+cs.}
\]

Moreover,

\[
 \boxed{\inf_{\substack{q>0\\0<s<1}}F_q'(s)=m.}
\]

Thus m is the exact largest constant that is a uniform lower bound for
F_q'(s) over the stated open domain. The infimum is not attained there.
No claim is made that c is the largest possible slope in the stronger
linear lower bound.

## Proof

The Hurwitz shift identity gives

\[
 F_{q+1}'(s)=F_q'(s)+q^{-s}\log q.
\]

For 0<q<1 this says F_q'(s)>F_{q+1}'(s). For q>2, repeated downward shifts
decrease the derivative until the parameter belongs to (1,2]. Therefore,
for every q>0 there is r in [1,2] such that

\[
 F_q'(s)\ge F_r'(s).
\]

The same r may be used for all s, and the inequality is strict unless the
shift adds only zero terms or no shift is required.

On the interval [1,2], integrate the positive curvature estimate from 0 to
s. The analytic extension to s=0 is regular, so

\[
 F_r'(s)-F_r'(0)=\int_0^s F_r''(u)\,du>cs.
\]

Lerch's identity,

\[
 \partial_s\zeta(0,r)=\log\Gamma(r)-\frac12\log(2\pi),
\]

and ψ'(1)=ζ(2) give

\[
 F_r'(0)=\log\Gamma(r)-\frac12\log(2\pi)+\zeta(2).
\]

The Lerch identity is recorded, for example, in the NIST DLMF,
[Equation 25.11.18](https://dlmf.nist.gov/25.11.E18).

Since

\[
 (\log\Gamma)'(r)=\psi(r),\qquad
 \psi'(r)=\sum_{n=0}^\infty\frac1{(n+r)^2}>0,
\]

ψ is strictly increasing on the positive axis. Its values ψ(1)=-γ<0 and
ψ(2)=1-γ>0 show that it has exactly one zero q_0 in (1,2). Consequently
log Γ has its unique minimum on [1,2] at q_0, and

\[
 F_r'(0)\ge m.
\]

Combining these inequalities yields

\[
 F_q'(s)\ge F_r'(s)>F_r'(0)+cs\ge m+cs.
\]

For sharpness, keep q=q_0 fixed and let s decrease to 0. Continuity gives

\[
 \lim_{s\downarrow0}F_{q_0}'(s)=F_{q_0}'(0)=m.
\]

Any proposed uniform lower bound greater than m is therefore violated by
sufficiently small positive s at this fixed parameter. Because c>0 and
s>0, the proved inequality also shows that equality with m never occurs
inside the original domain. This proves both the bound and its sharpness.
\(\square\)

## Important scope distinction

For q outside [1,2], the proof does not assert
F_q'(s)>F_q'(0)+cs: that assertion would conflict with the negative curvature
already proved for some parameters. The all-q lower bound follows by first
shifting to r in [1,2], then using the endpoint minimum there. This is the
only delicate point in transferring the linear strengthening globally.

## Numerical illustration, not used in the proof

Direct high-precision evaluation gives

\[
\begin{aligned}
 q_0&\approx1.4616321449683623412626595423,\\
 m&\approx0.6045092431077040865965708731,\\
 c&\approx0.0707804729858552374661429897.
\end{aligned}
\]

The theorem, minimizer characterization, and sharpness argument are exact
and do not depend on these numerical approximations.
