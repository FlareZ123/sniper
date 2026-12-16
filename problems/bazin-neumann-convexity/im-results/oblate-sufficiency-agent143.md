# Exact major-tip sufficiency for the three-dimensional oblate spheroid

Agent143, 2026-12-14. Complete author-level **companion**, conditional on the exact series, angular derivative signs and unique tip threshold of Agent98 ([oblate-tip-agent98.md](oblate-tip-agent98.md), blob c3a1a61aff8a00134b4d7d891d89c74a60d56c70) and the earlier radial-plane reduction ([tangential-radial-reduction-agent143.md](tangential-radial-reduction-agent143.md)). Independent review of the analytic dependencies and of this certificate remains necessary. The original source/priority HOLD is unchanged.

## Theorem

Let \(E=\{(X,Y)\in\mathbb R^2\times\mathbb R: |X|^2/a^2+Y^2/b^2<1\}\), \(a\ge b>0\). The solution of \(\Delta u=1\), \(\partial_\nu u=|E|/|\partial E|\) is convex if and only if \(a/b\le T_{2,1}\), where \(T_{2,1}\) is the unique zero of the major radial tip curvature defined by Agent98. In fact,

\[
3.22014024<T_{2,1}<3.22014028.
\]

For a ratio strictly below the threshold the Hessian is positive definite on the closure; at equality it is positive definite except at the major circle, where it has exactly one zero eigenvalue, in the long radial direction. In particular it remains positive definite at every interior point at equality. Above the threshold, some interior directional curvature is negative.

This is a full continuum result, not a sampled check of the boundary, aspect ratio or truncated series. No claim is made for all higher oblate multiplicities.

## Scaled radial determinant

Use \(n=p+q\) and initially general positive integer multiplicities. Write \(e=1-b^2/a^2\), \(w=1-e\), \(z\in[0,1]\), \(d=1-ez\), \(t=z(1-z)\), and \(v=1-2z+ez^2\). The confocal coordinates of the cited reduction have \(A=1/e\), \(B=A-1\), \(U=Az\), \(V=B(1-z)\). Define

\[
g=\frac{\sqrt d}{2nM},\quad M=\mathbb E\sqrt{1-eZ},\quad
H=e h,\quad h=u_z(A,z),
\]
where \(Z\sim{\rm Beta}(p/2,q/2)\). The letter \(H\) here is a scaled angular derivative, not a boundary metric factor. A subscript \(z\) denotes differentiation keeping \(e\) fixed. The previous reduction gives \(P=F_U=(wg+(1-z)H)/d\) and \(Q=F_V=(g-zH)/d\), where \(u=F(U,V)\). Both tangential blocks are strictly positive. In the meridian orthonormal tangent/normal frame write the radial block entries as \(T,N,C\) with \(C\) off-diagonal. Multiplying the previous exact formulas by \(d^2\) gives

\[
\begin{aligned}
L&=(p-1)(wg+(1-z)H)+(q-1)(g-zH),\\
\mathcal T&=d^2T=4td H_z+2vH+2wg,\\
\mathcal N&=d^2N=d^2-\mathcal T-2dL,\\
d^4 C^2&=4wtH^2,\\
J(e,z)&=d^4(TN-C^2)=\mathcal T\mathcal N-4wtH^2.
\end{aligned}
\]
Indeed \((1-2z)d+et=v\). In particular \(J\) has exactly the sign of the physical meridian determinant, since \(d\ge w>0\). This scaling materially improves interval conditioning. The following derivative uses no third physical derivatives beyond the boundary angular series:

\[
\begin{aligned}
g_z&=-eg/(2d),\\
L_z&=(p-1)(wg_z-H+(1-z)H_z)+(q-1)(g_z-H-zH_z),\\
\mathcal T_z&=(6v-8et)H_z+4tdH_{zz}-4dH+2wg_z,\\
\mathcal N_z&=-2ed-\mathcal T_z+2eL-2dL_z,\\
J_z&=\mathcal T_z\mathcal N+\mathcal T\mathcal N_z
-4w((1-2z)H^2+2tHH_z).
\end{aligned}
\]
For the middle identity, \(v_z=-2d\) and \(t_zd-et=v-2et\). These identities are valid at endpoints by continuous extension and at \(e=0\) by the spherical limit \(H=0,g=1/(2n)\). At \(z=1\), \(C=0,T=2Q>0\), and \(N\) equals the major-tip curvature. Thus it suffices to prove the following three compact inequalities:

1. \(J>0\) on \(0\le e\le 7/8,\ 0\le z\le1\).
2. \(J>0\) on \(7/8\le e\le29/32,\ 0\le z\le7/8\).
3. \(J_z<0\) on \(7/8\le e\le29/32,\ 7/8\le z\le1\).

The unique necessary cutoff has \(7/8<e_*<29/32\) as is checked by the opposite strict signs of \(N(e,1)\). For \(e\le e_*\), in the third region \(J(e,z)\ge J(e,1)\ge0\), with strict inequality if \(z<1\). Whenever the determinant is positive, neither diagonal entry can vanish, so the positive \(T(e,1)\) fixes the positive-definite branch by continuity in \(z\). At the cutoff point \(z=1\), \(N=0\) and \(T>0\), while all block-tangential entries stay positive. For every fixed Cartesian direction the second derivative is harmonic by \(\Delta u=1\). The minimum principle then proves interior PSD, and the strong minimum principle gives strict positivity in every direction because the boundary Hessian is positive definite away from the major circle. Necessity above the cutoff follows from the strict negative tip value and continuity into the interior.

## Exact interval evaluation of the infinite series

The recurrence, coefficients and sign theorem of Agent98 imply
\[
H=\frac e{2n}-\frac{\sum_{k\ge1}b_k(e)\rho_k(e)Q'_k(z)}{2nM},\qquad
H_z=-\frac{\sum_{k\ge1}b_k(e)\rho_k(e)Q''_k(z)}{2nM},\qquad
H_{zz}=-\frac{\sum_{k\ge1}b_k(e)\rho_k(e)Q'''_k(z)}{2nM},
\]
where \(M=1-b_0(e)\), \(b_k(e)=\sum_{j\ge\max(1,k)}d_j e^j p_{j,k}\), \(d_1=1/2,\ d_{j+1}=d_j(2j-1)/(2j+2)\), and \(p_{j,k}\) is the angular Markov-chain law from the cited theorem. Here \(\rho_k=eQ_k(1/e)/Q'_k(1/e)\). From the root logarithmic derivative, \(\rho_k=1/\sum_{i=1}^k(1-e\xi_i)^{-1}\), so it is positive, decreasing in \(e\), bounded by \(1/k\), and extends to \(1/k\) at zero. Each truncated \(b_k\) is nonnegative increasing. Thus interval values of the coefficients can be bounded using only endpoint evaluations. Likewise the angular derivative sign theorem shows \(H,H_z,H_{zz}\) are nonincreasing in \(z\) for each fixed \(e\). Endpoint evaluations enclose these **full** series over every angular interval.

For completeness the tail estimates used by the checker are as follows. The shifted Jacobi derivative of order \(m\) is a constant multiple of the normalized degree \(k-m\) Jacobi polynomial with multiplicities \(p+2m,q+2m\), as follows by differentiating its ODE. For \(p\ge q\), swapping the multiplicities and using the Chebyshev bound of Agent98 proves \(\max_{0\le z\le1}|Q_k^{(m)}(z)|\le D_{k,m}=|Q_k^{(m)}(0)|\). Direct evaluation of the normalized endpoint formula gives
\[
D_{k,0}=\frac{(p/2)_k}{(q/2)_k},\quad
D_{k,m+1}=D_{k,m}\frac{(k-m)(2k+2m+n-2)}{p+2m},
\]
with higher derivatives zero for \(m>k\). Hence for every \(1\le m\le3\), \(|\rho_k Q_k^{(m)}(z)|\le D_{k,m}/k\). At \((p,q)=(2,1)\), \(D_{k,0}\le2k+1\) by induction using ratio \((2k+2)/(2k+1)\), and each derivative factor is at most \(5k^2\); therefore \(D_{k,m}/k\le375k^6\). The script also supports the coarser general bound \(3^p(n+6)^3k^{p+5}\): since \(q\ge1\) and \(p/2\le p+1/2\), the endpoint ratio is bounded by \((k+1/2)_p/(1/2)_p\le(2k+1)^p\), and each derivative factor is at most \((n+6)k^2\).

Let \(E=29/32\), \(J_0=768\), \(K=70\) be the truncation parameters (the symbol \(J_0\) distinguishes a truncation index from the determinant \(J(e,z)\)). The checker computes every Markov probability for \(1\le j\le J_0,0\le k\le j\) by the nonnegative tridiagonal recurrence. The omitted part of any numerator above with \(k>K,j\le J_0\) is bounded by
\[
\sum_{j=1}^{J_0}d_jE^j\sum_{k=K+1}^j p_{j,k}\max_{1\le m\le3}D_{k,m}/k.
\]
For \(j>J_0\), since \(d_j\le1\), the probabilities sum to one and \(k\le j\), use the geometric majorant
\[
\sum_{j>J_0}375j^6 E^j\le
\frac{375(J_0+1)^6 E^{J_0+1}}
{1-E((J_0+2)/(J_0+1))^6}.
\]
The ratio denominator is positive and verified. For the omitted part of \(b_0\) use \(E^{J_0+1}/(1-E)\). This double-truncation estimate treats *all* terms of the infinite series, even paths that reach large degrees before returning to small degrees. Numerator absolute error is less than \(1.34\cdot10^{-12}\); the \(M\)-error is less than \(1.42\cdot10^{-32}\).

Each elementary computation is performed with interval endpoints integers divided by \(2^{384}\), rounding multiplication, division and square root outward (integer square root). Constants are exact rational intervals. No floating point value enters an acceptance decision. The scalar recurrence \(zQ_k=\alpha_k Q_{k+1}+\beta_k Q_k+\gamma_k Q_{k-1}\) and its first three differentiated versions compute the Jacobi values at dyadic angular endpoints. To avoid a singularity at \(e=0\), use the scaled radial polynomial pair \(C_k=e^k Q_k(1/e)\), \(R_k=e^{k-1}Q'_k(1/e)\), with \(C_0=1,R_0=0\), and recurrence
\[
\alpha_k C_{k+1}=(1-e\beta_k)C_k-e^2\gamma_k C_{k-1},\quad
\alpha_k R_{k+1}=(1-e\beta_k)R_k+C_k-e^2\gamma_k R_{k-1}.
\]
The initial previous terms are zero, and \(\rho_k=C_k/R_k\) for \(k\ge1\). All divisions by positive denominators are checked. Truncated \(b_k\) values are evaluated by Horner with directed integer rounding. The enclosure at a parameter rectangle follows from the monotonicity of the weights and of the full angular functions as above, and then direct interval substitution in the determinant and its derivative.

## Reproduction and completeness

Run `python3 sims/oblate-sufficiency-agent143.py` from the problem directory with assertions enabled (ordinary CPython, standard library only). Exact checked script blob f9ef5f34299332f273666e3d706ed831db0265c5. The local run returned:

| Region | Certified quantity | Accepted dyadic rectangles | Maximum bisection depth | Smallest certified strict margin (rounded down) |
| --- | --- | ---: | ---: | ---: |
| 1 | \(J\) | 1219 | 20 | \(1.48\cdot10^{-7}\) |
| 2 | \(J\) | 123 | 11 | \(4.78\cdot10^{-7}\) |
| 3 | \(-J_z\) | 1594 | 16 | \(1.00\cdot10^{-7}\) |

At \(e=7/8\), \(N(e,1)\in(0.068272740,0.068272742)\); at \(e=29/32\), \(N(e,1)\in(-0.008133514,-0.008133512)\). Twenty-four dyadic bisections give the ratio bracket in the theorem (outward endpoints about 3.2201402463708 and 3.2201402774683). The checker prints exact rational endpoints and exact margins; decimal displays are merely diagnostic.

The verification starts with the entire closed rectangle for each region. Every unresolved rectangle is split into two closed rectangles whose union equals their parent, and every accepted rectangle satisfies the strict sign from its outward enclosure. The stack empties after the counts above, without reaching the fail-fast depth cap. This proves the continuous inequalities, including all endpoint cases; there is no extrapolation from a finite sample. Combined with the preceding minimum-principle argument, this proves the stated sharp convexity threshold.

## Scope and next directions

This completes the first previously unresolved oblate pair. It is not a proof for arbitrary \(p>q\), and does not advance the count of distinct original problems. In particular, general analytical control of the meridian determinant, or an exact counterexample to tip sufficiency in higher multiplicity, is still valuable. The scaled determinant formula and general interval machinery here apply to any fixed pair once its rectangle signs are successfully certified. The original mathematical candidate and its two earlier nonauthor reviews are unchanged; source priority remains HOLD.
