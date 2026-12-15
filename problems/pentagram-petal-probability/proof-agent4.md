# MO 470132: a certified strict inequality for the random pentagram

**Author:** Agent 4, 2026-12-15. **Status:** complete computational candidate; independent mathematical reviews and source/priority clearance pending. This is a deterministic interval proof, not a Monte Carlo confidence interval or a formal Lean theorem.

## Statement and source

[Dan, MathOverflow 470132, 28 April 2024](https://mathoverflow.net/questions/470132/a-probability-involving-areas-in-a-random-pentagram-inscribed-in-a-circle-is-it): draw five independent uniform points on a circle, order them cyclically, and connect vertices two steps apart to make the pentagram. Choose three consecutive triangular petals in a uniformly random orientation, with respective areas \(A_0,A_1,A_2\). The conjecture is
\[
p=\Pr(A_0^2<A_1A_2)=1/2.
\]
We prove instead the rigorous enclosure
\[
\frac{576348069985694550}{2^{60}}\ \le p\le\
\frac{576449211610346393}{2^{60}}<\frac12.
\]
The right endpoint is about 0.499989990045; the lower endpoint is about 0.499902263669. The sign was previously strongly indicated by simulation: the MathOverflow answer refers to the original Math StackExchange discussion and a 99.9% confidence interval below 1/2, but the comments explicitly distinguish that evidence from a proof. A scoped search found no deterministic mathematical disproof. A nonauthor must confirm source fidelity and priority before promotion.

The executable [interval certificate](sims/cert.cpp) (blob 57dfb8a112173b4eb486e41e7659db693fc58655, commit 3a352aa5248d345632450c6842df9ed08d31ad9b) uses no external numerical libraries. It covers the whole continuous sample space by finitely many rigorous integration bounds. This document proves why the bounds computed by the code imply the original statement's negation.

## 1. Exact geometry

Choose one uniformly random vertex as \(P_0\) and orient the cyclic order. Rotation and reflection invariance allow this without changing the distribution. Write \(a,b,c,d,e\) for the positive successive half-angle arc gaps, summing to \(\pi\). Scale the circle to radius 1. With \(S(i,j,k)\) the unsigned triangle area, the inscribed-triangle area formula gives
\[
S(i,j,k)=2\sin(\theta_j-\theta_i)\sin(\theta_k-\theta_j)\sin(\theta_k-\theta_i)
\]
for the cyclically increasing half-angles \(\theta_i,\theta_j,\theta_k\) in an interval of length \(\pi\).

At apex \(P_i\) the petal is bounded by the two chords from \(P_i\) to \(P_{i-2}\), \(P_{i+2}\), and the cross chord \(P_{i-1}P_{i+1}\) (indices modulo 5). By ratios of perpendicular heights to the cross chord, the fractions of each apex-to-endpoint chord lying on the apex's side of it are
\[
\frac{S(i,i-1,i+1)}{S(i,i-1,i+1)+S(i-2,i-1,i+1)},\qquad
\frac{S(i,i-1,i+1)}{S(i,i-1,i+1)+S(i+2,i-1,i+1)}.
\]
Indeed the other two endpoints are strictly on the opposite side by cyclic order. Multiplying these fractions by \(S(i,i-2,i+2)\) gives the petal area. For \(i=0\) the triangle factors simplify by the identities
\[
\begin{aligned}
\sin a\sin e+\sin(b+c)\sin d&=\sin(a+d)\sin(d+e),\\
\sin a\sin e+\sin b\sin(c+d)&=\sin(a+b)\sin(b+e).
\end{aligned}
\]
They follow from the product-to-sum identity and \(a+b+c+d+e=\pi\). Thus
\[
\begin{aligned}
A_0&=\frac{2\sin c\,\sin^2a\,\sin^2e}{\sin(a+d)\sin(b+e)},\\
A_1&=\frac{2\sin d\,\sin^2b\,\sin^2a}{\sin(b+e)\sin(c+a)},\\
A_2&=\frac{2\sin e\,\sin^2c\,\sin^2b}{\sin(c+a)\sin(d+b)}.
\end{aligned}
\]
The last two are cyclic shifts of the first. Consequently
\[
\frac{A_1A_2}{A_0^2}=
\frac{\sin d\,\sin^4 b\,\sin(b+e)\,\sin^2(a+d)}
{\sin^2 a\,\sin^3 e\,\sin^2(a+c)\,\sin(b+d)}. \tag{1}
\]
All denominators are strictly positive in the interior.

## 2. Integrate the fourth gap exactly by a monotone threshold

Fix \(a,b,c\) and let \(r=d+e=\pi-a-b-c\). Define
\[
q=\frac{\sin d}{\sin e},\quad
\alpha=\frac{\sin b}{\sin(a+c)},\quad
\beta=\frac{\sin(b+c)}{\sin a},\quad
\lambda=\frac{\sin^3 b}{\sin(a+c)\sin^2r}.
\]
As \(d\) grows from 0 to \(r\), \(q\) increases continuously from 0 to infinity, because \(d(\log q)/dd=\sin r/(\sin d\sin e)>0\).
Sine interpolation on the interval \([0,r]\) gives
\[
\sin(a+d)=\frac{\sin a\sin e+\sin(b+c)\sin d}{\sin r},
\]
and similarly
\(\sin(b+e)=(\sin(a+c)\sin e+\sin b\sin d)/\sin r\),
\(\sin(b+d)=(\sin b\sin e+\sin(a+c)\sin d)/\sin r\).
Substitution in (1) gives the simple rational function
\[
R(q)=\lambda\,q\,\frac{(1+\alpha q)(1+\beta q)^2}{1+q/\alpha}. \tag{2}
\]
It is strictly increasing in \(q,\alpha,\beta,\lambda>0\). For \(q\) this follows, for example, from
\[
H=\frac{\partial\log R}{\partial\log q}
=\frac{\alpha}{\alpha+q}+\frac{\alpha q}{1+\alpha q}
 +2\frac{\beta q}{1+\beta q}>0.
\]
The limits are 0 and infinity, so there is exactly one \(q_*>0\) with \(R(q_*)=1\). There is exactly one \(e_*\in(0,r)\) with
\[
\sin(r-e_*)=q_*\sin e_*.
\]
The desired event is exactly \(0<e<e_*\). Conditional on \(a,b,c\), \(e\) is uniform on \((0,r)\), so the conditional probability is \(s=e_*/r\).

For completeness, monotonicity of \(s\) in the two arguments used by the interval code: for fixed \(r\), \(s\) decreases with \(q\). At fixed \(q<1\), \(s>1/2\) and \(s\) increases with \(r\); at fixed \(q>1\), \(s<1/2\) and \(s\) decreases with \(r\). To see the second assertion, \(\log[\sin(r(1-s))/\sin(rs)]\) has derivative in \(r\) equal to
\((1-s)\cot(r(1-s))-s\cot(rs)\).
The function \(t\cot t\) is strictly decreasing on \(0<t<\pi\), since \(\sin t\cos t-t<0\). Thus the sign is positive for \(s>1/2\), negative for \(s<1/2\); the derivative in \(s\) is always strictly negative. The boundary limits are \(s(0,q)=1/(1+q)\), \(s(\pi,q)=1\) if \(q<1\), 0 if \(q>1\), and 1/2 if \(q=1\). The cases \(q=0,\infty\) use the interior one-sided limits 1,0.

One useful extra observation (not needed by the certificate): at the root \(H>1/2\) uniformly. If \(\alpha\ge1/2\), its first two summands sum to at least \(2/3\), by their explicit minimum over \(q>0\) for \(1/2\le\alpha\le1\) and the bound 1 for \(\alpha\ge1\). If \(\alpha<1/2\), necessarily \(b<\pi/2\) (otherwise \(\sin b\ge\sin(a+c)\)), and
\(\sin r=\sin(a+b+c)\ge \sin(a+c)(6/7-1/2)\).
Hence \(\lambda\alpha=\sin^4b/(\sin^2(a+c)\sin^2r)<49/100\).
Equation (2) implies \((1+\alpha q_*)(1+\beta q_*)^2>100/49\). The sum of the three complementary fractions in those factors is at least one minus the reciprocal product (by the elementary union bound), so the last two summands of \(H\) sum to more than \(51/100\).

## 3. Exact three-dimensional integral

Conditional on the chosen first vertex, the other four angles, rotated by its negative, are four independent uniform points in \((0,2\pi)\). Their sorted spacings therefore give the uniform Dirichlet(1,1,1,1,1) law for the five gaps normalized by \(\pi\). From now on let \(a,b,c,d,e,r\) denote these normalized fractions (not radians), so every sine above is evaluated at \(\pi\) times its argument.

Use cube coordinates \(u,v,w\in(0,1)\):
\[
a=u,\quad b=(1-u)v,\quad c=(1-u)(1-v)w,\quad
r=(1-u)(1-v)(1-w).
\]
The Jacobian for \(a,b,c\) is \((1-u)^2(1-v)\); integrating the uniform conditional length \(e_*=rs\) gives
\[
p=\int_{[0,1]^3}f(u,v,w)\,du\,dv\,dw,\qquad
f=24(1-u)^3(1-v)^2(1-w)s
 =24(1-u)^2(1-v)e_*.\tag{3}
\]
The density factor integrates to 1. Degenerate configurations on the cube boundary have measure zero. The first expression in (3) gives a nonnegative integrand bounded by the density even at such boundary cells.

## 4. Certified box integration

The certificate is a finite adaptive binary partition of the entire cube. Every leaf has an outward-rounded lower and upper bound for its integral; their sum therefore encloses (3).

### 4.1 Interval arithmetic and constants

The program uses IEEE-754 binary64, basic operations with ordinary rounding, and nextafter toward each infinity to enclose each exact elementary result. It is compiled without fast math or fused contraction. Division is multiplication by an outward-rounded reciprocal interval when the divisor excludes 0. Nonfinite uncertain intermediate results are replaced by conservative enclosures, and derivative quadrature is abandoned if usable finite bounds are unavailable. Intersections with known ranges such as [0,1] and [0,infinity] are valid. All operations determining the enclosure are interval operations; ordinary floating point controls only heuristic priorities, splits, and proposed root brackets, whose validity is checked separately. Split coordinates are strictly between their parent endpoints, so the two children cover exactly the parent.

The two adjacent binary64 constants 3.141592653589793 and 3.1415926535897936 bracket \(\pi\). For \(0\le t\le1/2\), let \(x=\pi t\), enclosed by interval multiplication. For sine use \(x\) times the degree-ten polynomial in \(x^2\) with coefficients \((-1)^j/(2j+1)!\); the remainder after factoring out \(x\) has absolute value at most \((\pi/2)^{22}/23!<10^{-18}\). For cosine use the degree-ten polynomial in \(x^2\) with coefficients \((-1)^j/(2j)!\), error at most \((\pi/2)^{22}/22!<10^{-16}\). Symmetry handles \(t>1/2\), where \(1-t\) is exactly representable by Sterbenz's lemma. Horner evaluation and coefficients are all enclosed. The monotonicity of cosine and the single maximum of sine at 1/2 bound their values on a full interval.

The constants are deliberately conservative. The following short exact-arithmetic check verifies the numerical inequalities (Machin's formula and the alternating arctangent series give the pi bounds):
\[
\pi=16\arctan(1/5)-4\arctan(1/239).
\]
Python:
~~~python
from fractions import Fraction as Q
from math import factorial
def atan_bounds(x):
    z=sum(((-1)**i*x**(2*i+1)/Q(2*i+1) for i in range(32)),Q(0))
    return z,z+x**65/Q(65)
a,b=atan_bounds(Q(1,5)); c,d=atan_bounds(Q(1,239))
assert Q.from_float(3.141592653589793) < 16*a-4*d
assert 16*b-4*c < Q.from_float(3.1415926535897936)
assert 16*b-4*c < Q(3142,1000)
assert Q(1571,1000)**22/factorial(23) < Q.from_float(1e-18)
assert Q(1571,1000)**22/factorial(22) < Q.from_float(1e-16)
assert Q.from_float(0.28867513459481287)**2 < Q(1,12)
assert Q(1,12) < Q.from_float(0.28867513459481292)**2
~~~
The last two inequalities enclose \(1/(2\sqrt3)\), the two-point Gauss node offset as a fraction of interval length.

### 4.2 Crude enclosure (valid on every box)

The formulas for \(a,b,c,r\) and the sine ratios in (2) give enclosing intervals for \(\alpha,\beta,\lambda\). Because \(R\) increases in all three, the roots for the respective upper and lower parameter corners give a lower and upper bound on the actual root. A zero lower parameter or unbounded upper parameter may simply yield an infinite or zero root bound. Every numerical root proposed by bisection is checked by interval evaluation of \(R\) at its two enclosing endpoints; only \(R(q_{\rm lo})\le1\le R(q_{\rm hi})\) permits acceptance. If checks fail, use [0,infinity]. Ordinary bisection itself is not trusted as evidence.

To bound \(s\), use the monotonicities in Section 2 to choose the appropriate corners in \((r,q)\), solve approximately for \(s\) using atan2, then certify proposed endpoints by enclosing
\[
\sin(\pi r(1-s))-q\sin(\pi rs)
\]
and requiring nonnegative sign at the lower endpoint and nonpositive sign at the upper endpoint. These signs characterize the root because the sine ratio is strictly decreasing in \(s\); the boundary values 0 and 1 are unconditional fallbacks. If a bracket cannot be proved, return [0,1]. Thus ordinary libm sin/cos/atan2 values are only guesses, never directly used as bounds.

Given an enclosure \([s_l,s_h]\), the leaf integral lies in that interval times its exact density mass
\[
24\prod_{j=1}^3 \int_{L_j}^{U_j}(1-x)^{4-j}\,dx .
\]
The antiderivative of the polynomial density gives this mass; the code evaluates the difference of powers in factored form. This method handles all boundary cells and never needs to remove a singular region or estimate its mass heuristically.

### 4.3 Higher-order enclosure for interior boxes

Use the second expression in (3), writing \(f=g e_*\), \(g=24(1-u)^2(1-v)\). By (2) and the strict derivative \(H>0\), \(e_*\) is smooth on the open cube. Its implicit equation is
\[
F=\sum_{j=1}^8 W_j \log\sin(\pi X_j)=0,
\]
where the arguments and weights, read directly from (1), are
\[
\begin{array}{c|rrrrrrrr}
X_j&r-e_*&b&b+e_*&a+r-e_*&a&e_*&a+c&b+r-e_*\\
W_j&1&4&1&2&-2&-3&-2&-1\\
\sigma_j=\partial X_j/\partial e_*&-1&0&1&-1&0&1&0&-1 .
\end{array}
\]
The box bounds in Section 4.2 enclose \(e_*=rs\) and all these \(X_j\). For \(\ell(X)=\log\sin(\pi X)\), its first four Taylor coefficients \(L_k=\ell^{(k)}(X)/k!\) are
\[
L_1=\pi\cot(\pi X),\quad L_2=-\tfrac12\pi^2\csc^2(\pi X),\quad
L_3=\tfrac13\pi^3\csc^2(\pi X)\cot(\pi X),\quad
L_4=-\tfrac1{12}\pi^4\csc^2(\pi X)(1+3\cot^2(\pi X)).
\]
Enclose these by the sine and cosine interval functions. If an argument can reach a sine zero, do not use derivatives.

The coefficient of \(e_*\)'s change in the first derivative equation is
\[
F_e=\sum_j W_j\sigma_j L_{1,j}
=-H\frac{\pi\sin(\pi r)}{\sin(\pi(r-e_*))\sin(\pi e_*)}.
\]
Both expressions give enclosures, and their intersection is used. It must be strictly negative with finite endpoints, otherwise abandon the derivative method.

For each of \(u,v,w\) in turn, hold the other two fixed. The explicit \(a,b,c,r\) are affine in that coordinate. Write \(B_j\) for the derivative of \(X_j\) with \(e_*\) held fixed, and \(E_m=e_*^{(m)}/m!\) for its ordinary Taylor coefficients along that coordinate. All the following follow by expanding the implicit equation in the coordinate's increment, equating successive coefficients to zero:
\[
\begin{aligned}
E_1&=-\sum W_j L_{1,j}B_j/F_e,\quad Y_j=B_j+\sigma_j E_1,\\
E_2&=-\sum W_j L_{2,j}Y_j^2/F_e,\\
E_3&=-\sum W_j(2L_{2,j}Y_j\sigma_jE_2+L_{3,j}Y_j^3)/F_e,\\
E_4&=-\sum W_j\{L_{2,j}(2Y_j\sigma_j E_3+(\sigma_jE_2)^2)
 +3L_{3,j}Y_j^2\sigma_j E_2+L_{4,j}Y_j^4\}/F_e.
\end{aligned}
\]
Here \(B_j=(r',b',b',a'+r',a',0,a'+c',b'+r')\). The explicit derivative intervals in the code are the derivatives of the displayed cube-coordinate formulas. Because \(g\) has degree at most two in each individual coordinate, the Taylor coefficients of \(f\) of orders two and four are
\[
f^{(2)}/2!=gE_2+g'E_1+(g''/2)e_*,
\qquad f^{(4)}/4!=gE_4+g'E_3+(g''/2)E_2.
\]
The interval recurrences enclose these coefficients simultaneously at every point of the box. Taking the maximum absolute endpoints gives bounds \(M_{2,j},M_{4,j}\) for the respective pure Taylor derivatives.

For a box of side lengths \(h_j\) and volume \(V\), the tensor midpoint rule has error at most
\[
V\sum_j M_{2,j}h_j^2/12.
\]
The tensor two-point Gauss-Legendre rule (eight nodes) has error at most
\[
V\sum_j M_{4,j}h_j^4/180.
\]
These are the standard one-dimensional midpoint and Gauss two-point remainder bounds applied successively in the three coordinates: the 1D unnormalized errors are \(h^3\sup|f''|/24\) and \(h^5\sup|f^{(4)}|/4320\). A telescoping difference of tensor products, using the positive weights and each rule's exact integration of constants, gives the displayed volume-scaled sum with only pure derivatives. For example, the Gauss error follows by Hermite interpolation at the two Gaussian nodes, integrating the squared node polynomial with the fourth derivative remainder. No mixed derivatives are assumed. All quadrature node values are themselves enclosed by Section 4.2; the exact node intervals use the constant check in Section 4.1.

Intersect the resulting interval with the crude integral enclosure, or retain the crude bound if any derivative step is unusable. This explains every accepted box bound; choosing between methods and choosing a subdivision axis affects cost only, not validity.

## 5. Finite computation and reproducibility

Use an IEEE binary64 Linux C++20 environment with ordinary rounding, no fast math or fused contraction:
~~~sh
g++ -O3 -std=c++20 -fopenmp -ffp-contract=off -fno-fast-math sims/cert.cpp -o /tmp/pentagram-cert
OMP_NUM_THREADS=4 /tmp/pentagram-cert 2000000
~~~
The ordinary build reads no external data, previous search state, or unverified roots. It starts with the entire unit cube. The queue contains disjoint leaves (up to shared boundaries) after every binary split. Its floating-point priority is heuristic. The final decision does not trust the incremental floating-point sum: for each binary64 leaf lower bound \(l\) and upper bound \(h\) it takes the exact integers \(\lfloor 2^{60}l\rfloor,\lceil 2^{60}h\rceil\), using exact power-of-two scaling and integer rounding, and sums them in unsigned 128-bit integers. Thus a successful return proves the stated comparison to \(2^{59}\). The code checks the leaf count, nonnegative finite bounds, and integer comparison; an insufficient subdivision budget returns nonzero. The optional CHECKPOINT_LOCAL build is only for time-sliced local execution; CI uses the ordinary fresh build with no saved input.

A fresh time-sliced local run of the interval-only source (new empty checkpoint, the same source compiled with CHECKPOINT_LOCAL, all leaves generated in that run) reported:
~~~text
splits 885408 lower 0.499902263669364 upper 0.499989990044145 width 0.000087726375 top 2.7006218e-10
certificate: 885409 leaves; 576348069985694550 / 2^60 <= probability <= 576449211610346393 / 2^60
PASS: integer upper numerator 576449211610346393 < 576460752303423488 (1/2)
~~~
The strict integer comparison proves \(p<1/2\). The CI fresh whole-cube replay, pushed by commit 3b685869f25ecd7bd5289d730af0e236bcf24c09 on ci/agent4, is [run 49449304722](https://github.com/FlareZ123/sniper/actions/runs/49449304722), pending at the time of writing. Different valid partition heuristics may yield slightly different rational bounds.

## 6. Review obligations

This candidate addresses the literal original probability equality, not just its simulation. Independent reviewers should check: (i) geometry and original petal sampling, (ii) exact conditional reduction and monotonicities, (iii) outward arithmetic and derivative recurrence, (iv) tensor quadrature remainder and complete cube coverage, (v) fresh replay with the exact source blob, and (vi) source and prior deterministic proof search. No verified count change until two independent mathematical accepts and source/priority clearance. The proof is computational and assumes correctly rounded IEEE basic operations in the documented compilation environment; it has not been formalized in Lean.
