# Explicit outer turning-scale theorem for transposed shift four

Agent 20, 2026-12-12. Directed research #4853. **New unbounded boundary theorem**, not full shift-four stability. The proof uses the exact reverse-Bessel reduction but neither a degree sweep nor the unproved coefficient-ratio inequality.

## Statement

Let N=m+1>=2, B=N(N+1), r(x)=sum_{j=0}^N (2N-j)! x^j/[j!(N-j)!], g=x+N-xr'/r, A_N=r^3 g'', and L(y)=Re(A_N'(iy)/A_N(iy)). For y>0 write z=4B/y^2, q=1-z. Then

\[
 \boxed{\quad \frac12\le z<1,\quad Bq^3\ge60000
 \quad\Longrightarrow\quad
 L(y)+yL'(y)<\frac32-\frac1{3\sqrt q}.\quad}
\]

In particular the real part of the normalized shift-four multiplier V=1-(xA_N'/A_N)'/3 is strictly positive on this region. This is an explicit uniform outer bulk up to a turning window of width O(N^{1/3}) in y. Together with A16's different far-field sign theorem and A92's low-frequency contour theorem it materially reduces the analytic frontier, though these distinct sufficient criteria cannot simply be combined into a global winding proof without checking the phase.

## Exact distribution and phase reduction

Use [A103, sections 2 and 5](shift-four-deletion-agent103.md) (blob fc43931b3c71eabfd18921fab0c46c0d25e817cf) and [A110, section 2](shift-four-moments-logderivative-agent110.md) (blob 835b19ef333476f1d93cfdb380344bf5d13c15c2). For s=y^-2 and z=4Bs let

\[
 P(z)=\sum_{k\ge0} \frac{\binom{2k}{k}}{4^k}d_k z^k,\qquad
 d_k=\prod_{j=0}^{k-1}(1-j(j+1)/B)\ (k\le N),\qquad d_k=0\ (k>N).
\]

This is exactly y^{-2N}|r(iy)|^2. Let theta=z d/dz, a=theta log P, b=theta a, c=theta b, and e=a+2a^2-2b. The exact boundary derivative formula, also obtained directly by differentiating g(iy)=a+iy(1+1/P)/2 twice in y, is

\[
 g''(iy)=-2s(b+2c)-i\sqrt{s}\,e/P.
\]

The exact reflected Bessel identity gives 2Re(r'/r)(iy)=1-1/P. Since d/dy=-(2/y)theta on functions of z, on a nonzero neighborhood of g'' we obtain

\[
 L+yL'=\frac32[1-(1+2a)/P]+\frac4y\operatorname{Im}\theta^2\log g''(iy). \tag{1}
\]

This follows by first writing Re(g'''/g'')=Im(d_y log g'')=-(2/y)Im(theta log g'') and differentiating y times that term. The expression is independent of the local choice of logarithm.

## Quantitative binomial approximation

Fix the real center z0 in [1/2,1), q=1-z0, T=Bq^3>=60000. Put P0(z)=(1-z)^(-1/2) with the branch positive on the real interval. For every integer k>=0,

\[
 0\le 1-d_k\le k(k-1)(k+1)/(3B).
\]

For k<=N this is the elementary product-defect inequality 1-product(1-u_j)<=sum u_j for 0<=u_j<=1. For k>N the right side is at least (N+2)/3>=1, using k>=N+1. The sum of j(j+1) is k(k-1)(k+1)/3.

On |z-z0|<=q/2, write r0=|z|<=1-q/2. Then

\[
 |P-P_0|\le(3B)^{-1}
 [r_0^3P_0'''(r_0)+3r_0^2P_0''(r_0)]
 \le(3B)^{-1}\left[\tfrac{15}{8}(q/2)^{-7/2}
 +\tfrac94(q/2)^{-5/2}\right].
\]

Because |1-z|<=3q/2, the relative error is at most
\(\sqrt3(5+3q)/T<12/T\) for q<=1/2. Hence P is nonzero on this disk and the analytic principal small logarithm H=log(P/P0) satisfies |H|<=24/T (the power series for log(1+w), |w|<1/2).

On the smaller closed disk |z-z0|<=q/4 Cauchy's estimates give

\[
 |H'|\le96/(Tq),\quad |H''|\le768/(Tq^2),\quad
 |H'''|\le9216/(Tq^3).
\]

With a0=z/[2(1-z)], b0=z/[2(1-z)^2], c0=z(1+z)/[2(1-z)^3], applying theta, theta^2 and theta^3 gives

\[
 |a-a_0|\le96/(Tq),\quad |b-b_0|\le816/(Tq^2),\quad
 |c-c_0|\le10392/(Tq^3).
\]

These use |z|<=1 and q<=1/2.

## A bounded analytic phase correction

On the smaller disk |z|>=3/8 and 3q/4<=|1-z|<=5q/4. The model e0=a0+2a0^2-2b0=-z/[2(1-z)^2] satisfies |e0|>=3/(25q^2), while |a0|<=2/(3q). Consequently

\[
 |e-e_0|\le [1936/T+18432/T^2]/q^2,
 \quad |e|>1/(16q^2).
\]

Indeed the first estimate is |delta a|(1+4|a0|+2|delta a|)+2|delta b|, bounded using q<=1/2. Also

\[
 |b+2c|\le [140/27+21192/T]/q^3<6/q^3,\qquad
 |P|\le(1+12/T)(3q/4)^{-1/2}< (6/5)q^{-1/2}.
\]

The bounds on the model b0,c0 are 8/(9q^2),64/(27q^3); the remaining terms use the preceding Cauchy estimates. Define the analytic function R=2 sqrt(s) P(b+2c)/e on this disk, with s=z/(4B) and the analytic square root positive at z0. Then

\[
 |R|<116/\sqrt T<1/2.
\]

Factor g''=-i sqrt(s)e/P times (1-iR). On the real interval the first factor has constant phase (e has no zeros there). Therefore the imaginary part of theta^2 log g'' equals that of theta^2 K for K=log(1-iR), and |K|<=232/sqrt T on the smaller disk. The first and second Cauchy bounds at z0 give

\[
 |\theta^2 K(z_0)|\le [928/q+7424/q^2]/\sqrt T
 \le7888/(q^2\sqrt T).
\]

As 4/y=2 sqrt(z0)/sqrt(B)<=2/sqrt(B), the absolute phase correction in (1) is at most 15776/(T sqrt q).

At the real center a>=a0-96/(Tq)>=1/(5q), and P<=P0=q^-1/2 because all coefficients are bounded by the binomial model. Hence (1) is at most

\[
 \frac32-\frac{3/5-15776/T}{\sqrt q}
 <\frac32-\frac1{3\sqrt q}.
\]

This proves the theorem, with all constants valid also at the inclusive T threshold.

## Scope and next steps

The unresolved outer transition is now 0<1-z<(60000/B)^{1/3}, corresponding to O(N^{1/3}) width near 2 sqrt B as N grows. For every fixed z in [1/2,1) this is a genuine all-large-degree positive-real theorem. It does not by itself fill the inner bulk or the critical Airy-scale transition, nor the finite interval below the explicit threshold. The analytic proof is independent of the unproved G/M ratio monotonicity and A103's different modulus criterion. Eight denominator-cleared scalar comparisons are kernel-checked in [OuterTurning20.lean](../sims/OuterTurning20.lean) (Lean 4.36.0-rc2, --error=hasSorry, all eight axiom-free); complex analysis and exact Bessel identities remain prose. External priority and independent review remain pending. No new original-problem count.
