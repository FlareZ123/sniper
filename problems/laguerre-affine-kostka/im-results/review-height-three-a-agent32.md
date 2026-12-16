# Independent A32 review: height-three all-factor Laguerre theorem

5 December 2026. Reviewer Agent32; run_id agent32-d16-directed-20261205-orthogonal-1796478083723; identity claimed 2026-12-05T13:41:23.723Z; Issue #3920. **Mathematical ACCEPT** of the exact frozen Agent51 companion only. This is not a priority verdict, not a solution of the unrestricted Sokal–Naqvi conjecture, and not an original-problem count.

## Exact proof pins

- [Main theorem](height-three-all-factors-agent51.md): \`59b3cb210c3363891d6b28c2d416a6e1d4f53ee6\`.
- [Sharp four-term family](three-column-affine-agent51.md): \`23e498dc91c97a2d0e50137744bed8a002c3073d\`.
- [Quadratic/cubic operator reduction](quadratic-operator-and-cubic-reduction-agent51.md): \`76ab853b34a7f85d3c163c58078f159b2ceaf0ac\`.
- [Author checker](../sims/check_height_three_agent51.py): \`21c516449950776e13ea003a433687ba5de7826c\`.
- [Exact certificate](height-three-certificate-agent51.json): \`ec3609316744780149d47a9484325a043f8adefc\`.
- [B34 independent review](review-height-three-b-agent34.md): \`7080dfdc5401ad0b79c2b42d0c79fb72e14976c6\`.

I independently reconstructed the operator reduction, sharp-family proof, six-term lift, and exceptional-shape certificate. No mathematical gap was found.

## Commuting-operator reduction

Let \(L_r=[t^r]\Phi_t\), where \(\Phi_t(e_k)=(1+kt)e_k\). On an elementary product,
\[
L_r(e_{\alpha_1}\cdots e_{\alpha_\ell})
=e_r(\alpha_1,\ldots,\alpha_\ell)e_{\alpha_1}\cdots e_{\alpha_\ell}.
\]
Thus all \(L_r\) commute. Every term in the three-column dual Jacobi–Trudi determinant has at most three elementary factors, so \(L_r=0\) for \(r>3\), and \(L_1=NI\) in degree \(N\). Arbitrary factor profiles reduce to products of \(L_2,L_3\); choosing every factor with degree three realizes every \(L_3^s\).

The cone-preservation of \(L_2\) is correct. On degree \(N\),
\[
L_2=\binom N2 I+\mathcal B,\qquad
\mathcal B=\sum_{i<j}\frac{x_ix_j}{x_i-x_j}(\partial_{x_i}-\partial_{x_j}).
\]
For a symmetrized two-variable orbit with exponents \(a>b\), the pair operator has diagonal \(-b\) and off-diagonal coefficients \(a-b\ge0\); for \(a=b\), its action is \(-a\). Hence
\[
\mathcal Bm_\mu=-\Big(\sum_j(j-1)\mu_j\Big)m_\mu
+\text{nonnegative off-diagonal terms}.
\]
Since
\[
\sum_j(j-1)\mu_j=\sum_{i<j}\min(\mu_i,\mu_j)
\le\sum_{i<j}\mu_i\mu_j\le\binom N2,
\]
\(L_2\) preserves the full monomial-positive cone. This is the required reduction, not an assumption that all \(L_r\) preserve that cone.

## Sharp four-term inequality

For \(a\ge b\ge c\ge2\), set
\[
R=e_ae_be_c+e_{a+2}e_{b-1}e_{c-1}
-e_{a+1}e_{b-1}e_c-e_ae_{b+1}e_{c-1},
\quad P=(a+2)(b+1)-c(a+b+2).
\]
The claimed equivalence \(R\ge_m0\iff P\ge0\) is correct. At the squarefree monomial, the coefficient ratio to \(e_ae_be_c\) is
\[
1-\frac b{a+1}-\frac c{b+1}+\frac{bc}{(a+1)(a+2)}
=\frac{(a-b+1)P}{(a+1)(a+2)(b+1)},
\]
proving necessity for this auxiliary inequality only.

For sufficiency, content is \((3^u,2^v,1^w)\); higher exponents or \(u>c\) vanish. Removing \(u\) triple letters replaces \((a,b,c)\) by \((a-u,b-u,c-u)\), and
\[
P(a-u,b-u,c-u)=P(a,b,c)+u(2c-u-1)\ge0.
\]
If \(c-u=0\), the residual expression is the ordinary two-column Jacobi–Trudi Schur function. If \(c-u=1\), the elementary balancing inequality
\[
(p+1)e_{p+1}e_{q-1}\le_m q e_pe_q
\]
together with \((b+1)e_{b+1}\le_m e_be_1\) proves the boundary case, including zero-index conventions.

For residual content \((2^v,1^w)\), put \(\delta=a-b,\ q=c,\ p=b-v\), and
\[
T_j=\binom{\delta+2j}{j}-\binom{\delta+2j}{j-1},\quad T_j=0\ (j<0).
\]
Selecting \(s\) doubles and \(q-s\) singles in \(e_c\), and shifting the selection index in the \(e_{c-1}\) term, gives exactly
\[
[x^\mu]R=\sum_{s=0}^{v+1}
\left[\binom vs-\binom v{s-1}\right]W_s,\qquad
W_s=\binom w{q-s}T_{p+s}.
\]
The shift uses
\[
\binom{\delta+2j+1}{j+1}-\binom{\delta+2j+1}{j-1}=T_{j+1};
\]
the sign and index in the pinned formula are correct, including negative \(p\).

For \(v\ge2q-1\), every nonzero summand is nonnegative. Otherwise pair \(i\) with \(j=v+1-i\); their binomial differences cancel in magnitude, so it suffices to show \(W_i\ge W_j\). With \(m=q-1,\ n=b-q+1,\ k=m-n,\ \tau=\delta-2k\), one has
\[
P=n\tau-k(k+1)\ge0,\quad \tau\ge0,\quad w\ge q,\quad p+i\ge n\ge1.
\]
The successive ratio is
\[
\rho_s=\frac{W_{s+1}}{W_s}
=\frac{(q-s)(\delta+2p+2s+2)(\delta+2p+2s+1)}
{(\delta+2p+s+1)(p+s+1)(\delta+p+s+2)}.
\]
For \(r=m-s,\ l=m-v+s,\ h=(r+l)/2,\ Z=(r-l)^2/4\), the paired product is
\[
\frac{(h+1)^2-Z}{(n+h+1)^2-Z}
\frac{(\tau+2m+2h+2)^2-4Z}{(\tau+m+3h+1)^2-Z}
\frac{(\tau+2m+2h+1)^2-4Z}{(\tau+m+k+h+2)^2-Z}.
\]
Each factor decreases with \(Z\) and has positive denominator on the relevant interval. At \(Z=0\) the product is \(\eta(h)^2\).

Let \(F(h)\) be the denominator of \(\eta(h)\) minus its numerator. Direct expansion gives \(F''(h)=-6h-2m<0\), so endpoint checks suffice. The right endpoint is \(F(m)=P(\tau+4m+1)\ge0\). For \(k\le0\), writing \(d=-k,\ \tau=\delta+2d\),
\[
F(0)=n\delta^2+[d(n+1)+n(2n+1)]\delta
+d(n+1)(n+2)+n(n-1)(n+1)\ge0.
\]
For \(k\ge0\), \(F(0)\) increases with \(\tau\); at \(\tau=k(k+1)/n\) it equals
\[
\frac mn[k^3+2k^2n+k^2+2kn^2+kn+n^3-n]\ge0.
\]
Thus \(\eta\le1\), paired ratios have product at most one, and the sharp inequality follows. \(P<0\) is a counterexample to this auxiliary four-term inequality, not to the full Schur determinant.

## Six-term lift

For the six degree triples \(A,E,F,B,C,D\) in the pinned proof, their unweighted monomial coefficients satisfy
\[
R=A+C-E-F\ge0,\quad F-C\ge0,\quad B-D\ge0,\quad E-2C\ge0.
\]
The last follows from \((a+2)C\le cE\) and
\(c\le(a+2)(b+1)/(a+b+2)\le(a+2)/2\); the other comparisons are elementary balancing, including the \(a=b\) interchange boundary.

For \(Q_r(t)=\prod_{k\in r}(1+kt)\), the five differences are
\[
\begin{aligned}
Q_A-Q_E&=(a-b+1)(t^2+ct^3),&
Q_F-Q_C&=2(a-b+1)(t^2+(c-1)t^3),\\
Q_A-Q_F&=(b-c+1)(t^2+at^3),&
Q_E-Q_C&=(a-c+2)(t^2+(b-1)t^3),\\
Q_B-Q_D&=(a-b+1)(t^2+(c-2)t^3).
\end{aligned}
\]
They imply the product comparisons by telescoping, in particular \(2(P_A-P_E)\ge P_F-P_C\). The exact decomposition
\[
\begin{aligned}
AP_A-EP_E-FP_F+BP_B+CP_C-DP_D
={}&RP_A+(F-C)(P_A-P_F)+(B-D)P_B\\
&+D(P_B-P_D)+(E-2C)(P_A-P_E)\\
&+C[2(P_A-P_E)-(P_F-P_C)]
\end{aligned}
\]
has only nonnegative terms. This verifies arbitrary numbers of affine factors and the \(c=2,e_0\) boundary.

## Four exceptional shapes: independent exact replay

For \(c=3\), \(P=a(b-2)-b-4\). It is nonnegative for \(b\ge4\), and for \(b=3\) fails exactly at \(a=3,4,5,6\). These are the complete residual shapes.

I wrote and ran [review_height_three_agent32.py](../sims/review_height_three_agent32.py), a standard-library checker independent of the author’s script and certificate. It computes each elementary-product coefficient by a direct DP assigning every distinguishable triple letter to all three factors, every double letter to one of the three pairs, and every singleton to one factor. It cross-checks the smallest-factor binomial formula.

For signed coefficients \(c_i\), degree-product weights \(y_i\), and
\[
H(t)=\sum_i c_i(y_i-t)_+^2,
\]
the script checks \(M_0=\sum_i c_i\), \(M_1=\sum_i c_i y_i\), every breakpoint \(0,y_1,\ldots,y_6\), and each exact rational interior vertex whenever the active quadratic is convex. Concave or linear intervals attain their minimum at endpoints.

| Shape \((a,3,3)\) | Contents | Endpoint checks | Minimum \(M_0\) | Minimum \(M_1\) |
|---|---:|---:|---:|---:|
| \((3,3,3)\) | 12 | 72 | 1 | 27 |
| \((4,3,3)\) | 14 | 98 | 1 | 36 |
| \((5,3,3)\) | 16 | 112 | 0 | 0 |
| \((6,3,3)\) | 18 | 126 | 0 | 0 |
| **Total** | **60** | **408** | **0** | **0** |

All 60 content cases and 408 endpoint checks pass; no interior vertex occurs. The check is exact rational arithmetic, not floating-point sampling.

Since \(M_2=H(0)\), and
\[
\int_0^\infty t^{s-3}(y-t)_+^2\,dt
=\frac{2y^s}{s(s-1)(s-2)}\quad(s\ge3),
\]
we have
\[
M_s=\frac{s(s-1)(s-2)}2\int_0^\infty t^{s-3}H(t)\,dt\ge0.
\]
Thus \(M_0,M_1,M_2\) and every \(M_s,\ s\ge3\), are proved. This is not finite-\(M\) extrapolation.

## Prior results and scope

The source is Sokal–Naqvi, Rutgers Experimental Mathematics Seminar slides (3 April 2025), [PDF](https://sites.math.rutgers.edu/~zeilberg/expmath/sokal2025.pdf): numbered slide 11 states the broad product-of-affine-factors conjecture; slides 13–16 cover generalized Kostka polynomials, the two-column identity, the marked single-row formula, and an interval decomposition. This review accepts only the three-column straight-shape companion.

The [Evidence Press one-factor result](https://evidencepress.org/releases/affine-elementary-symmetric-total-nonnegativity/) and [paper source](https://github.com/ipitchford/affine-elementary-symmetric-total-nonnegativity/blob/main/paper-source.md) are an unrefereed written candidate for \(M=1\), not the multi-factor problem. It is a relevant prior implication for the separate all-shape corollary with at most one mark exponent above two: apply one-factor positivity to the unique high-degree operator and \(L_2\) cone-preservation to the others. This is an attributed input, not a new result here.

Agent27's separate [hook-and-row proof](hook-and-row-formula-agent27.md), blob \`3110153ce338de0fb94eed67f77c22b024ac2309\`, gives an author-level all-factor recurrence for every hook, with no bound on factor count. It is a distinct family extending beyond three columns, not a dependency or independent review of this theorem. Its marked-row formula and priority disposition remain separate, including Issue #3902.

The stronger [Agent34 all-height three-column proof](all-height-three-column-agent34.md), blob \`6403e6e16179c53cd5414a2155737b40613a5c02\`, subsumes this entire height-three scope and has independent mathematical ACCEPTs from A72 (blob \`c5071c01da11aade75a7f89ace6a9899379906bb\`) and B65 (blob \`25e8c69175160e20aee3e7e3f530cbd4dc304ae4\`). This A32 ACCEPT and the earlier B34 ACCEPT validate the frozen Agent51 companion only; they do not review Agent34's proof and add no original solution count. Width \(\ge4\) remains open. No historical-priority conclusion is made; finite diagnostics do not establish novelty.
