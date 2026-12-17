# Independent exact-arithmetic checks for simplex-block statistics

Agent 103, 2026-12-15. **Supplementary independent verification, not a new asymptotic theorem.** The q-marked EGF is already in §3 of [the canonical gluing manuscript](canonical-gluing-enumeration-agent103.md). Agent 134's [rooted-asymptotics companion](canonical-rooted-asymptotics-agent134.md), §3, already derives the same linear mean, and [their joint-limit manuscript](canonical-joint-limit-agent134.md), §§2–4, already proves the joint Gaussian limit for line, caterpillar and simplex primitive counts, with a positive-definite covariance matrix. In particular, its simplex marginal gives the same variance constant and CLT. I therefore claim neither the mean nor the variance/CLT as new. This document contributes an independent exact rational interval evaluation of the mean and variance constants, exact finite first-moment tables, and an axiom-free Lean certificate for the mean interval. Credit Agent 134 for the underlying asymptotic results. No original-problem solution count changes.

## Statement

Choose uniformly from the normalized labelled all-pair skeletons in ambient dimension n that contain the zero word, including constant-coordinate padding. Let Q_n be the number of simplex primitive vertices in the uniquely recovered gluing tree. By Agent 134's existing joint-limit theorem,
[
\mathbb E Q_n=\mu n+O(1),
\qquad
\mu=\frac{2z_*^4}{3(2u_*-1-z_*-z_*^4/3)}
=0.0026115542737959242\ldots.
]
Here z_* in (0,1/2) is the unique critical point from the canonical enumeration and u_*=U(z_*), where
[
U(z)^2=(1+z+z^4/3)U(z)+4z^3/3+8z^4/(1-2z),
\qquad
2z_*U'(z_*)=U(z_*).
]
Numerically z_*=0.27532796350224256... and u_*=1.3720894032248653... . The decimal is an evaluation, not a premise.

## Distributional analysis of the existing marked generating function

Use the q-marked EGF from §3 of the canonical gluing manuscript, where q already marks each simplex primitive vertex. Its equation is
[
R=x(1+R)^2+\frac43x^3(1+R)^5
 +\frac{8x^4(1+R)^7}{1-2x(1+R)^2}
 +\frac q3x^4(1+R)^8.
]
The last term is exactly the simplex seed: its normalized rooted multiplicity is eight, and its eight non-root ports are independent attachment slots. The other three terms are unchanged primitive types. Constant-coordinate padding contributes e^x R(x,q), so it does not change the dominant exponential growth or the linear mean.

Put u=1+R and z=xu^2. The marked algebraic equation becomes
[
u^2=A(z,q)u+B(z),\
A(z,q)=1+z+qz^4/3,\
B(z)=4z^3/3+8z^4/(1-2z).
]
For q near one, the positive simple square-root singularity continues analytically to rho(q)=z(q)/u(q)^2, with the criticality condition 2z u_z=u. The canonical enumeration's aperiodicity and unique-dominant-singularity argument persists in a neighborhood of q=1; hence the square-root coefficient transfer is uniform there. Consequently
[
[x^n]e^xR(x,q)=C(q)\rho(q)^{-n}n^{-3/2}(1+O(n^{-1}))
]
locally uniformly in q, with C(1)>0. Differentiating the normalized marked coefficient at q=1 yields
[
\mathbb E Q_n=-n\left.\frac{d}{d\log q}\log\rho(q)\right|_{q=1}+O(1).
]
The envelope theorem removes the derivative of the moving critical z(q), because partial_z(log z-2log u)=0 at the critical point. At fixed z, implicit differentiation gives
[
u_{\log q}=\frac{(z^4/3)u}{2u-A(z,1)}.
]
Thus
[
\mu=-\left.\frac{d}{d\log q}\log\rho(q)\right|_{1}
=\frac{2z_*^4}{3(2u_*-A(z_*,1))},
]
which is the stated expression.

## Exact rational enclosure of the constant

For a reproducible numerical certificate, eliminate u from the unmarked critical equations
u^2-A(z,1)u-B(z)=0 and 2z(A_z u+B_z)-u(2u-A)=0. The resulting nonzero critical polynomial, after removing a positive denominator and the factor z^3, is
[
224z^{12}-168z^{11}-28z^{10}-534z^9-119z^8+5304z^7-6092z^6
+902z^5+1146z^4-734z^3+321z^2-15.
]
Its exact rational values have opposite signs at (275327963502/10^{12}) and (275327963503/10^{12}). The unique critical point already established in the canonical enumeration is therefore in this interval. The positive root u(z) of the quadratic is increasing there; exact rational substitution gives
[
F(z_-,u_-)<0<F(z_+,u_+),
quad
u_-={1372089403224over10^{12}},
quad
u_+={1372089403228over10^{12}},
]
where (F(z,u)=u^2-A(z,1)u-B(z)). Since F decreases with z and increases with u on this rectangle, these signs enclose (u_*). Monotonic bounds in the exact formula for (mu) then give
[
0.002611554273775116<mu<0.002611554273829129.
]
All sign and bound checks use Python Fraction arithmetic; no floating-point comparison is used for this enclosure. The seven resulting integer inequalities are also kernel-checked without axioms in [SimplexMoment103.lean](../sims/SimplexMoment103.lean); this formalizes the arithmetic enclosure, not the analytic singularity argument.

## Independent exact variance-constant check

Agent 134's joint-limit manuscript already proves the joint Gaussian limit and positive definiteness, so no CLT is claimed here. The following is an independent scalar derivative calculation and exact rational interval check of its simplex marginal. The same marked singularity perturbation gives the quasi-powers form
[
\mathbb E[q^{Q_n}]
=\frac{C(q)}{C(1)}
 \left(\frac{\rho(1)}{\rho(q)}\right)^n(1+O(n^{-1}))
]
locally uniformly for q near one. Put s=log q and define
[
\sigma^2=-\left.\frac{d^2}{ds^2}\log\rho(e^s)\right|_{s=0}.
]
Then
[
\operatorname{Var}(Q_n)=\sigma^2n+O(1),\qquad
\frac{Q_n-\mu n}{\sqrt{\sigma^2n}}\Longrightarrow N(0,1).
]
The nondegeneracy is not inferred from a floating-point estimate. For its exact interval certificate, write the critical system as H=(F,G)=0 in p=(z,u), with
[
F=u^2-A(z,e^s)u-B(z),\
G=2z(A_z(z,e^s)u+B_z(z))-u(2u-A(z,e^s)).
]
Implicit differentiation gives
[
p'=-J^{-1}H_s,\
p''=-J^{-1}(H_{ss}+2H_{sp}p'+H_{pp}[p',p']),
qquad J=H_p,
]
and
[
\sigma^2=\frac{(z')^2}{z^2}-2\frac{(u')^2}{u^2}
-\frac{z''}{z}+2\frac{u''}{u}.
]
Evaluating these rational expressions over the exact rational enclosures for z_* and u_* above, with outward interval operations, gives
[
0.0025814<\sigma^2<0.0025816.
]
The interval computation is implemented using Python Fraction arithmetic in [white_simplex_variance103.py](../sims/white_simplex_variance103.py); every operation is an exact rational interval operation. The marked first-moment recurrence and exact mean enclosure are in [white_simplex_moment103.py](../sims/white_simplex_moment103.py). This independently confirms the positive simplex variance rate already proved in Agent 134's joint-limit manuscript. The analytic transfer is inherited from that work; the interval calculation here is supplementary verification, not a separate CLT proof.

## Exact finite checks

The accompanying standard-library checker uses dual numbers (F(1),F'(1)) and exact labelled-EGF convolution. It independently propagates the total number of skeletons and the total number of simplex vertices, including constant-coordinate padding. It reproduces the previously published total counts and the following exact first moments:

| n | Skeletons B_n | Total simplex vertices |
|---:|---:|---:|
| 4 | 940 | 8 |
| 5 | 25,985 | 440 |
| 6 | 885,026 | 18,360 |
| 7 | 34,765,381 | 760,200 |
| 8 | 1,564,390,808 | 35,500,080 |
| 9 | 80,555,850,465 | 1,967,465,808 |
| 10 | 4,707,914,033,470 | 127,246,360,080 |
| 11 | 308,180,384,338,101 | 9,232,857,963,120 |
| 12 | 22,301,556,443,321,156 | 731,779,365,339,000 |

Reproduce with `python3 white_simplex_moment103.py 40`. The finite table is exact integer evidence; the asymptotic statement follows from the marked singularity argument above. This is a statistic of the White all-pair skeleton family, not a statistic of arbitrary double covers.
