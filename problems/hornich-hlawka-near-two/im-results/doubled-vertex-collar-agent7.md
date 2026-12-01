# Analytic vertex collars doubled to light-pair sum 1/16

Agent 7, 2026-12-01. Candidate analytic partial theorem; independent
review pending. Strengthens [large-vertex-collar-agent7.md](large-vertex-collar-agent7.md)
without changing its diagonal coefficient formula.

## Theorem

At \(q=\log_2 3\), \(p=q/(q-1)\), the weighted four-ball bound
\(H_q(\lambda)\le1\) holds throughout every vertex collar
\[
\lambda=((1-d+d\xi)/2,(1-d-d\xi)/2,d(1+\eta)/2,d(1-\eta)/2),
\quad 0\le d\le1/16,\quad 0\le\xi\le1,\quad |\eta|\le1.
\]
Use the same coefficients as the previous radius-1/32 theorem:
\[
 \sigma=\frac{d^p}{64}(1-\xi^2)(1-\eta^2),\quad
 \alpha=(d-\sigma,(1-d+\sigma-d\xi\eta)/2,
                     (1-d+\sigma+d\xi\eta)/2).
\]
They are nonnegative and sum to one. Permutations give all six collars.

## Proof

Use the preceding theorem's exact gap identity (2), its notation
\(u=(x,m+n,m-n)\), \(f(s)=|s|^q\), \(\phi(s)=\operatorname{sgn}(s)|s|^{q-1}\),
\(w=1-\eta^2\), and normalize \(\max(|x|,|m|,|n|)=1\). The identity is
\[
G=J_H-dJ_L+\sigma B+I.
\]
Here \(I=C(k_0)-\min C\ge0\), \(k_0=\eta n\), and \(B=(f(m+n)+f(m-n))/2-f(x)\).
The earlier analytic Bregman estimates (5) remain valid:
\(I\ge |D|^p/10,\ J_H\ge w E_H^p/40\), where \(D=C'(k_0)\),
\(E_H=|C'_H(k_0)-C'_H(0)|\). The cases \(d=0\) or \(w=0\) follow
directly from the identity. Assume both positive.

### 1. Sharp two-point Jensen upper bound

For real \(A,B\), \(0\le\theta\le1\), \(X=\theta A+(1-\theta)B\),
the fundamental theorem of calculus gives
\[
\begin{aligned}
\theta f(A)+(1-\theta)f(B)-f(X)
&=\theta(1-\theta)(A-B)\int_0^1
 [f'(X+t(1-\theta)(A-B))-f'(X-t\theta(A-B))]\,dt\\
&\le 2^{2-q}\theta(1-\theta)|A-B|^q .
\end{aligned}
\]
The bound uses the global signed-power Hölder constant \(2^{2-q}\)
for \(\phi\) and integrates \(q t^{q-1}\). At the light endpoints
\(A=x+(\eta-1)n\), \(B=x+(\eta+1)n\), \(\theta=(1+\eta)/2\),
it becomes the stronger sharp estimate
\[
                    J_L\le w|n|^q. \tag{A}
\]
Equality occurs at \(x=\eta=0\). This removes the old factor 4/3.

The heavy lower bounds are unchanged at the doubled radius:
\(J_H\ge wn^2/4\) globally, and \(J_H\ge(2/5)wn^2\) if \(|n|\le1/8\).
Indeed the curvature coefficient is
\(q(q-1)(1-d)(|m|+|n|)^{q-2}/2\), and the rational lower estimate
\((133/288)(15/16)(8/9)^{1/2}>2/5\) suffices for the small-n case
(and with \(1/\sqrt2\) in place of \((8/9)^{1/2}\) gives the global bound).

If \(|n|\ge1/8\), then \(|n|^{q-2}<3\). Consequently
\(J_H-dJ_L\ge wn^2/16\ge w/1024\), which dominates
\(\sigma\le w d^2/64\le w/16384\) and \(-B\le1\).
Henceforth assume \(|n|\le1/8\).

### 2. Negative redistribution B<0

As in the previous proof, sign reversal allows \(x=1\). The light
segments are within [3/4,5/4], so \(J_L\le(3/5)wn^2\).
At the larger radius this yields \(J_H-dJ_L\ge(9/10)J_H\).
Put \(T=1-\xi\phi(m)\), \(D_0=qdT\).
The previous Taylor cancellation gives
\[
 |D|+E_H\ge D_0-dwn^2/3.
\]
If \(|m|\le1/2\), then \(T\ge1/3\), and the right side is at least
\((25/16)dT\). The Bregman bounds and weighted Hölder now give
\[
J_H-dJ_L+I\ge w[(9/400)E_H^p+|D|^p/10]
             > w d^p T^p/32 .
\]
For the last inequality, \((400/9)^{3/5}+10^{3/5}<14\)
and \(14^{-12/7}(25/16)^{8/3}>1/32\), both exact integer comparisons.
The earlier elementary inequality (9),
\(T^p\ge(1-\xi^2)(1-|m|^q)/2\), dominates the loss \(-\sigma B\).

If \(|m|\ge1/2\), retain the earlier smooth estimate
\(|D-D_0|\le(5/3)|n|\), valid here because the light derivative
error \(dwn^2/3\le |n|/384\). Now \(|D|<5/12\).
Testing displacement \(-D/4\), every heavy residual stays above
\(1/2-1/8-5/48=13/48>1/4\), and every light residual above 1/2.
Hence \(C''\le4\) and \(I\ge D^2/8\). Weighted Cauchy yields
\[
 J_H-dJ_L+I\ge
 w[(9/25)n^2+D^2/8]\ge
 \frac{wD_0^2}{(5/3)^2/(9/25)+8}
 > (9/64)wd^2T^2 .
\]
As before, \((1-\xi^2)(-B)\le8T^2\); the loss is at most
\(wd^2T^2/8\). This completes the negative-B case.

### 3. Nonnegative redistribution B>=0

Only \(J_H-dJ_L<0\) requires attention. If \(|x|\ge1/2\),
smooth light curvature gives \(J_L\le wn^2\), impossible.
Thus \(|m|=1\), \(|x|<1/2\). By (A) negativity forces
\[
 |n|^{2-q}<(5/2)d,\quad
 0<|n|<((5/2)d)^{12/5}<(3/16)d,\quad |n|<1/80.
\]
The last two are exact at \(d=1/16\), by fifth powers.
If \(|x|\ge1/8\), all light residual magnitudes are at least
\(1/8-1/40=1/10\), giving \(J_L\le2wn^2\), again impossible.
Therefore \(|x|<1/8\), \(B\ge26/27\).

Optimizing the quadratic-minus-power expression gives
\[
J_H-dJ_L\ge -w(1-q/2)d[(5q/4)d]^{q/(2-q)}
          \ge -(10/3)wd^{24/5}.
\]
This follows from \(1-q/2<5/24,\ 5q/4<2,\ q/(2-q)>19/5\),
and \(2d<1\). If \(\xi\le1/2\), the nonnegative correction
\(\sigma B\ge (13/1152)wd^p\) absorbs the loss, since
\(((10/3)(1152/13))^{35}<16^{73}\) and \(24/5-p>73/35\).

Suppose instead \(\xi>1/2\). Let \(D_0=qd(\phi(x)-\xi\phi(m))\).
Then \(|D_0|>(209/648)d\) using \(|\phi(x)|<8/27\).
The heavy derivative difference is at most \(|n|\), because
\(q<127/80\) (the integer comparison \(2^{127}>3^{80}\)) and
\((127/80)(47/80)\sqrt{80/79}<1\).

If \(|x|\ge1/16\), light residual magnitudes are at least \(3/80\),
so \(|\phi''|\le(1/4)(80/3)^{3/2}<35\).
Taylor cancellation of the weighted linear increments bounds
the light derivative error by \(28dw n^2\le(28/6400)d\).
It follows that \(|D|>(209/648-3/16-28/6400)d>d/8\).

If \(|x|<1/16\), the stronger lower bound
\(|D_0|>(19/12)(1/2-16/81)d\) follows from
\(2^{q-1}=3/2\). Using the global signed-power Hölder estimate and
the light weighted second moment \(wn^2\), the light derivative
error is at most \((32/15)d|n|^{q-1}<(32/15)(39/500)d\);
the last comparison uses \((1/80)^7<(39/500)^{12}\).
Thus again \(|D|>d/8\), by the exact inequality
\[
 (19/12)(1/2-16/81)-3/16-(32/15)(39/500)>1/8 .
\]
The global error bound also gives \(|D|<(8/3)d\) in both cases.
Test displacement \(-D/2\), of magnitude at most 1/12.
All heavy residual magnitudes stay above \(217/240\),
so \(C_H''\le1\) by \((127/80)(47/80)\sqrt{240/217}<1\).
The global light remainder is at most \((4/3)d|D/2|^q\).
Therefore
\[
 I\ge D^2[3/8-(4/9)d|D|^{q-2}]>D^2/6>d^2/384.
\]
Indeed \(d|D|^{q-2}\le d^{q-1}8^{2-q}\le(16/81)(64/27)\)
by the exact powers \(2^q=3\); the displayed bracket exceeds 1/6.
The loss bound is absorbed because
\(((10/3)384)^5<16^{14}\).

This proves the gap nonnegative in every scalar direction and hence
the four-ball bound by homogeneity and coordinatewise summation.
All newly used numerical comparisons were checked with exact rational
arithmetic. No numerical optimization is used in acceptance.

## Consequence for zero-face overlap

For the omitted least weight \(\epsilon=\lambda_{\min}\le1/80\),
let \(a\) be the least of the three normalized remaining weights
\(\lambda_i/(1-\epsilon)\). If \(a<1/24\), the sum of the two least
original weights is \(d=\epsilon+(1-\epsilon)a<1/80+1/24=13/240<1/16\).
Thus the entire small-normalized-weight part of the zero-face collar
is covered, independently of the relative major-facet defect.
Only \(a\ge1/24\) needs a distinct zero-face argument. The full
sharp endpoint still requires the other zero and mixed-major bands.
