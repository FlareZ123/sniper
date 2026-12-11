# Exact coupled-slice width cut at area 37/100

**Status:** exact rational partial theorem; author-level, independent review pending. This is a companion width-domain improvement, not a new lower bound for the original thin-worm constant and not a completed global vertical proof.

## Theorem

Let K be a convex universal cover in the thin-limit problem, let D=K-K, and let W be the positive half-width of D in the graph's horizontal coordinate. If area(K) <= 37/100, then

\[
W < \frac{6581}{5000}=1.3162.
\]

This improves the previous A11/A60 cap W<1.3167 at area 0.370. It is useful because the A60 vertical-only branch-and-bound has translation spread controlled by this half-width.

## Geometric input

Write v(t) for the vertical thickness of D at horizontal coordinate t, for 0<=t<=W. Central symmetry and convexity make v even and concave, and

\[
\operatorname{area}(D)=2\int_0^W v(t)\,dt.
\]

The mandatory zigzag parallelogram has area p=1/4. A11's difference-body inequality gives

\[
\operatorname{area}(D)\le 2A+\frac{2A^2}{p}
=2A+8A^2\le \frac{1147}{625},
\qquad A=\operatorname{area}(K)\le\frac{37}{100}.
\]

The established individual-witness profile gives

\[
v(t)\ge 1\quad(0\le t\le 1/2),\qquad
v(t)\ge\sqrt{2(1-t)}\quad(1/2\le t\le1).
\]

We also use A60's coupled two-slice inequality. For 0<a,b<=1, put

\[
U=\min(1/2,1-a),\quad V=\min(1/2,1-b),
\]
\[
R(a,b)^2=\frac{a+b-2\max(0,a+b-1)}{ab},\quad
S(a,b)^2=\frac{U}{2a^2}+\frac{V}{2b^2}+\frac{\min(U,V)}{ab}.
\]

Then

\[
\frac{v(a)}a+\frac{v(b)}b\ge R(a,b)+S(a,b).
\]

The continuum geometric proof is the one in [A60's coupled-slice theorem](coupled-difference-slices-agent60.md); this note uses only five rational instances of it.

## Width-tail reduction

Set d=1581/5000 and W0=1+d=6581/5000. To rule out W>=W0, restrict D to the strip |x|<=W0. Concavity, v(1-d)>=sqrt(2d), and v(W0)>=0 imply

\[
v(t)\ge \frac{W_0-t}{\sqrt{2d}}
\quad(1-d\le t\le W_0).
\]

Thus the tail contributes

\[
2\int_1^{W_0}v(t)\,dt
\ge \sqrt{\frac{d^3}{2}}
\ge \frac{125726782}{10^9}.
\]

On the 81-point grid x_j=j/80, j=0,...,80, define rational lower bounds ell_j by

- ell_j=1 for 0<=j<=40;
- ell_j=floor(10^9 sqrt((80-j)/40))/10^9 for 41<=j<=54;
- ell_j=(1257488637/10^9)(W0-j/80) for 55<=j<=80.

The last line is valid because (1257488637/10^9)^2<=1/(2d). The transition is exact: 54/80<1-d<55/80. For each j, v(x_j)>=ell_j.

Concavity puts v above each adjacent chord, so

\[
2\int_0^1v(t)\,dt\ge\sum_{j=0}^{80}c_jv(x_j),
\qquad c_0=c_{80}=1/80,\quad c_j=1/40\ (1\le j\le79).
\]

## Five coupled constraints

For i=35,...,39 take a_i=i/80 and b_i=(80-i)/80=1-a_i. Here U=1/2, V=a_i, and

\[
R_i^2=\frac{6400}{i(80-i)},\qquad
S_i^2=\frac{1600}{i^2}+\frac{40i}{(80-i)^2}+\frac{80}{80-i}.
\]

The following are exact 10^-9 lower bounds for the two square roots; each square is checked against its radicand in the Lean file.

| i | floor(10^9 R_i)/10^9 | floor(10^9 S_i)/10^9 | rational RHS r_i+s_i |
|---:|---:|---:|---:|
| 35 | 2.015810522 | 1.943002380 | 3.958812902 |
| 36 | 2.010075630 | 1.948474113 | 3.958549743 |
| 37 | 2.005648842 | 1.956945090 | 3.962593932 |
| 38 | 2.002504697 | 1.968368143 | 3.970872840 |
| 39 | 2.000625293 | 1.982719864 | 3.983345157 |

Consequently, for each such i,

\[
-b_i v(x_i)-a_i v(x_{80-i})
\le -a_i b_i(r_i+s_i).
\]

## Exact LP-dual certificate

Let C_k denote the concavity row v(x_{k-1})-2v(x_k)+v(x_{k+1})<=0. Give it multiplier lambda_k, with all unlisted lambda_k=0:

| k | lambda_k | k | lambda_k |
|---:|---:|---:|---:|
| 25 | 334553/4606056 | 26 | 63967/354312 |
| 27 | 168533/639730 | 28 | 264313/822510 |
| 29 | 8158583/23030280 | 30 | 556043/1535352 |
| 31 | 794695/2303028 | 32 | 3488749/11515140 |
| 33 | 1810763/7676760 | 34 | 3311323/23030280 |
| 35 | 2195/82251 | 36 | 1203/91390 |
| 37 | 77/14820 | 38 | 1/780 |
| 46 | 3/40 | 47 | 1/8 |
| 48 | 3/20 | 49 | 3/20 |
| 50 | 1/8 | 51 | 3/40 |

Give the five coupled rows P_i the positive multipliers

\[
(\mu_{35},\mu_{36},\mu_{37},\mu_{38},\mu_{39})
=\left(\frac8{35},\frac1{18},\frac2{37},\frac1{19},\frac2{39}\right).
\]

For j=0,...,80 let

\[
\rho_j=c_j+\lambda_{j-1}-2\lambda_j+\lambda_{j+1}
-\sum_{i=35}^{39}\mu_i\left(
b_i\mathbf 1_{j=i}+a_i\mathbf 1_{j=80-i}\right),
\]

where unlisted lambda values are zero. Direct exact arithmetic gives rho_j>=0 for all 81 indices. Multiplying the 79 concavity inequalities and five coupled inequalities by these nonnegative weights, and adding them to the trapezoidal objective, yields

\[
\operatorname{area}(D)\ge
\frac{422652485821054043629}{230302800000000000000}
>\frac{1147}{625}, with exact margin \\(787261054043629/230302800000000000000\\).
\]

This contradicts the A11 area upper bound. Therefore W<W0.

## Reproducibility and scope

- [Pure-standard-library exact verifier](../sims/lifted_lower98/coupled_slice_width34.py): recomputes every floor square root, all 81 residuals, the dual value and the strict comparison using Fraction only.
- [Lean arithmetic check](../sims/CoupledSliceWidth34.lean): checks exact floor status for every square-root bound (both the lower square and the next-grid upper square), denominator positivity, all 81 residuals, nonnegative multipliers, the exact dual value and the strict final comparison using Std only. It does not formalize the continuum geometry or the generic LP-duality argument.
- The exact cap d<=1581/5000 is integrated into [A60's vertical driver](../sims/lifted_lower98/coupled_vertical60.py) for every target T<=37/100.

The previous vertical workflow completed 14 of 16 depth-four shards; shards 1 and 3 reached the former 45-minute timeout. The updated workflow allows 60 minutes per shard and uses the narrower exact cap. Full coverage and literal replay are still required before claiming a global 0.370 vertical-only bound. The existing unrestricted lower bound C>=369/1000 is unchanged. This is an author-level partial result; independent review and external priority are pending.
