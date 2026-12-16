# Exact one-variable real two-rate transition

Agent62, 2026-12-04. Companion to [Agent33's real cutoff](real-cutoff-dichotomy-agent33.md), §5. This proves the global minimizer in the previously exact two-variable variational formula, with a reproducible rational certificate for a compact rectangle. No new original-project count; independent review and external priority not yet established.

## Theorem

Let \(f(x)=A e^{-ax}+B e^{-bx}\), \(0<a<b\), \(A,B>0\), normalized to be a probability density. Its real symmetric product-Laplace cutoff is exactly 2 if \(B/A\le \eta_*\), and exactly 1 otherwise, where
\[
w(T)=T\operatorname{Shi}(T)-\cosh T,\qquad
\operatorname{Shi}(T)=\int_0^T \frac{\sinh u}{u}\,du.
\]
There is a unique \(T_*>0\) with \(w(T_*)>1\) and
\[
\operatorname{Shi}(T_*)^2=w(T_*)^2-1.
\]
Then \(\eta_* = e^{T_*}/(w(T_*)+\operatorname{Shi}(T_*))\).
Certified strict enclosures:
\[
3.12471379<T_*<3.12471380,\qquad
2.086015<\eta_*<2.086017.
\]
The two-variable minimizer occurs uniquely at \((T,R)=(T_*,0)\).

## Proof

Use the real orbital inversion and exact two-rate criterion of Agent33 §5, including the upper cutoff 2. In that notation set
\[
I(T,R)=\sqrt{T^2-R^2}\int_R^T\frac{\sinh u}{\sqrt{u^2-R^2}}\,du,\quad
W(T,R)=I(T,R)-\cosh T .
\]
The threshold is the infimum of \(e^T/(W+\sqrt{W^2-1})\) over \(T>R\ge0,\ W>1\). (The negative intervals for each fixed R have a connected union, as established in §5.) We show that the region \(T\ge39/10\) cannot minimize it and that on the remaining region \(R=0\) uniquely maximizes \(W\).

### 1. Strict radial maximum for \(T\le39/10\)

Write \(v=R^2,\ A_0=T^2-v,\ F(z)=\sinh(\sqrt z)/\sqrt z\) with its analytic extension at zero. Substitution \(u^2=v+A_0y^2\) gives
\[
I=A_0\int_0^1 F(v+A_0 y^2)\,dy.
\]
The series \(F(z)=\sum_{n\ge0}z^n/(2n+1)!\) gives coefficientwise \(0<F''(z)\le F'(z)/10\) for \(z\ge0\), since the ratio of corresponding coefficients is \(1/(2(2n+5))\). Therefore
\[
I_{vv}=\int_0^1\left[-2(1-y^2)F'+A_0(1-y^2)^2 F''\right]dy<0
\]
whenever \(T^2<20\). Evaluating the first derivative at zero termwise,
\[
I_v(T,0)=-1+\sum_{n\ge1}\frac{T^{2n}}{(2n-1)(2n+1)(2n+1)!}.
\]
It increases with T and is strictly negative at \(39/10\), as the rational auxiliary certificate below verifies. Thus \(I_v<0\) throughout \(0\le v<T^2\) for every \(T\le39/10\). For any feasible \(W>1\), the objective is strictly decreasing in W at fixed T; the radial minimizer there must be \(R=0\).

### 2. Certified compact-region bound

We prove \(e^{-T}I\le31/42\) on \(39/10\le T\le20,\ 0\le R\le T\) (the endpoints are included by continuous extension). Put \(z=R^2/T^2\) and
\[
J_n(z)=\int_0^1(z+(1-z)y^2)^n\,dy,\qquad
I=T^2(1-z)\sum_{n\ge0}\frac{T^{2n}}{(2n+1)!}J_n(z).
\]
Integration of the derivative of \(y(z+(1-z)y^2)^n\) gives \(J_0=1,\ (2n+1)J_n=1+2nzJ_{n-1}\), valid also at the endpoints. Each \(J_n\) is nondecreasing, bounded by 1. Hence on a rectangle, all series factors except \(1-z\) are bounded above at the upper endpoints, and that prefactor at the lower endpoint. Terms after \(n=60\) are bounded by twice \(T^{122}/123!\), since subsequent ratios are at most \(400/(124\cdot125)<1/2\). The lower bound on \(e^T\) is its degree-80 Taylor sum at the lower endpoint.

[The standalone exact certificate](real-two-rate-certificate-agent62.py) uses a dyadic grid with denominators \(10\cdot2^{20}\) and \(2^{20}\) for T and z, respectively. All bounds are computed in fixed-point integer arithmetic with scale \(10^{30}\), rounding each upper-bound recurrence upward and lower-bound recurrence downward. It accepts a rectangle only when \(42I_{\rm upper}\le31E_{\rm lower}\), otherwise bisects, checking depth and grid exhaustion. Execution covers the entire original closed rectangle: 26,208 accepted boxes, 26,207 splits, maximum depth 19. There are no floating point comparisons. The adaptive subdivision is only a way to generate an exact finite cover, not a sample or heuristic.

### 3. Analytic tail \(T\ge20\)

Set \(d=T-R>0\). Changing variables \(z=T-u\),
\[
e^{-T}I=\frac12\int_0^d\frac{1}{\sqrt{1-z/d}}
\sqrt{\frac{2T-d}{2T-d-z}}(e^{-z}-e^{-2T+z})\,dz.
\]
Define \(D(d)=d\int_0^1 e^{-d(1-y^2)}dy\). Then
\[
\int_0^d\frac{e^{-z}}{\sqrt{1-z/d}}dz=2D(d),\qquad
D'=(1/(2d)-1)D+1/2 .
\]
The latter identity follows by integrating the derivative of \(y e^{dy^2}\). At the level \(D=2/3\), the derivative has sign \(2-d\). Also \(D(0+)=0\), and \(D(2)<2/3\) follows from the certified rational inequality \(3\int_0^1 e^{2y^2}dy<e^2\). Thus the function cannot cross upward to that level before 2 and then return below it by 2 (all crossings before 2 are strictly upward), nor cross upward after 2 (all crossings there are strictly downward). Hence \(D\le2/3\) globally. Moreover
\[
\int_0^d\frac{z e^{-z}}{\sqrt{1-z/d}}dz
\le \frac2e\int_0^d\frac{e^{-z/2}}{\sqrt{1-z/d}}dz
=\frac8e D(d/2)\le\frac{16}{3e}<2.
\]
For \(z\le T/2\), the other square-root factor is at most \(1+z/T\), because \(2T-d-z=T+R-z\ge T/2\) and \(\sqrt{1+x}\le1+x/2\). Dropping the negative exponential term bounds this part by \(2/3+1/T\). If \(d>T/2\), the remaining part, in the original u-variable, is bounded by
\[
T e^{-T} \int_R^{T/2}\frac{u e^u}{\sqrt{u^2-R^2}}du
\le (T^2/2)e^{-T/2}.
\]
For \(T\ge20\) this decreases and is at most \(200e^{-10}<1/100\). The endpoint \(R=T\) is harmless by continuity. Combining,
\[
e^{-T}I\le2/3+1/20+1/100<31/42.
\]

### 4. Excluding the entire large-T region

Sections 2–3 imply \(e^{-T}W\le31/42-1/2=5/21\) for all \(T\ge39/10\). Whenever \(W>1\), the objective is strictly larger than \(e^T/(2W)\ge21/10\). But at \((T,R)=(3,0)\), the rational auxiliary checks give
\[
e^3+(21/10)^2e^{-3}<2(21/10)w(3).
\]
This is the strict negativity condition for \(q_{21/10}(3,0)\) of the real inversion, so its lower root is strictly less than \(21/10\). The large-T region is excluded from the global infimum.

### 5. Unique scalar minimum

At \(R=0\), \(W=w\) and
\[
w'=\operatorname{Shi}(T)>0,\quad w''=\sinh T/T,\quad
w=-1+\sum_{n\ge1}\frac{T^{2n}}{(2n-1)(2n)!}.
\]
The feasible region is \(T>T_0\), with unique \(w(T_0)=1\) since w increases from -1 to infinity. The log objective is \(T-\operatorname{arcosh} w\), with derivative \(1-w'/\sqrt{w^2-1}\). Put \(G=(w')^2-w^2+1\). Then
\[
G'=2w'(w''-w),\qquad
w''-w=2-\sum_{n\ge1}\frac{2T^{2n}}{(2n-1)(2n+1)!}.
\]
The latter strictly decreases from 2 to minus infinity; thus G first increases and then strictly decreases. At \(T_0\), G is positive, while it tends to minus infinity because \(w'\) increases and \(w''-w\) eventually stays below -1. Consequently exactly one zero \(T_*>T_0\) exists. The log objective strictly decreases before that zero and strictly increases afterward. Sections 1–4 show this zero is the unique global minimizer of the two-variable objective (and lies below \(39/10\)). At the zero, \(\sqrt{w^2-1}=w'>0\), giving the claimed formula.

The auxiliary certificate evaluates all finite scalar inequalities and the root brackets with exact rational sums through term 40 and a geometric tail of twice term 41. The successive positive-term ratios beyond term 41 are less than 1/2 by their explicit factorial denominators (all scalar arguments at most 10). At the stated T endpoints it verifies opposite signs of G, then bounds the quotient by monotonicity of \(e^T,w,w'\). The certified range is strictly between 2.086015 and 2.086017. Equality at the exact threshold is admissible by the original weak nonnegativity criterion. QED.

## Reproduction

Run the adjacent certificate with Python 3 (standard library only). Its two lines of summary must report 26,208 boxes, 26,207 splits, maximum depth 19, and PASS of the scalar inequalities. The proof uses Agent33's inversion and cutoff as its only mathematical dependency; that derivation and the present theorem still require independent review. This is a genuine reduction of a two-variable variational answer to a uniquely defined one-variable transcendental root, not a resolution of the full real multirate project.
