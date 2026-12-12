# Exact rank increment of the finite Jacobi weights

**Status:** exact algebraic reduction established; spectral monotonicity consequence remains to be proved.

## Setup

Use the finite Jacobi representation from `im-results/pf-deflation-monotonicity-agent53.md`. Write
[
r=q^{-1}in(0,1),qquad A=E-1>0,qquad m=D-2.
]
For (0le j<m), the squared off-diagonal weight is
[
t_{m,j}
=
rac{r^{2j+3}(1-r^{m-j})(A+1+r^{m-j-1})}
     {A^2(1-r)^2}.
]
Here (m) is the finite-rank parameter. Passing from rank (D) to (D+1) replaces (m) by (m+1), changes each old weight, and adds one new terminal weight.

## Exact difference identity

Put (s=m-j). Direct expansion gives
[
egin{aligned}
&(1-r^{s+1})(A+1+r^s)
 -(1-r^s)(A+1+r^{s-1})\
&qquad
=r^s(1-r)left(A+1-rac1r+(1+r)r^{s-1}ight).
end{aligned}
]
Consequently, for every (0le j<m),
[
oxed{
t_{m+1,j}-t_{m,j}
=
rac{r^{m+j+3}}{A^2(1-r)}
left(E-q+(1+r)r^{m-j-1}ight).
}
	ag{1}
]
This is an exact identity, not an asymptotic expansion. The newly appended weight is
[
t_{m+1,m}
=
rac{(E+1)r^{2m+3}}{A^2(1-r)}.
	ag{2}
]

## Sign structure

Equation (1) gives a useful decomposition of the rank perturbation.

1. If (Ege q), every old weight strictly increases, and (2) is positive.
2. If (q-Ege r(1+r)), then every old weight with (jle m-2) strictly decreases, because (r^{m-j-1}le r). Only the final shared weight (j=m-1) can have the opposite sign.
3. In the upper parameter region (qge4), (Ele7/2), one has (rle1/4) and (q-Ege1/2>r(1+r)). Thus all shared weights except the final one decrease. Moreover,
[
0le t_{m+1,m-1}-t_{m,m-1}
le r^{2m+2},
]
and
[
0<t_{m+1,m}
le 6r^{2m+3}.
]
For (Dge12), (mge10), these exceptional positive increments are at most (2^{-44}) and (6cdot2^{-46}), respectively.

The upper-region hypotheses (Ele7/2) and the lower-region sign (Ege q) must still be established at the relevant finite-(R) boundary. The existing coordinatewise upper-set theorem and suitable exact witness points are natural tools for doing so.

## An exact upper-region boundary witness

The upper boundary localization needed above has a short exact proof. In the continued-fraction criterion from `im-results/pf-global-rank-staircase-agent53.md`,
[
F_m(u)=u(1-u)-t_{-1}+(1-u)V_0(u),
qquad V_0(u)>0.
]
At (q=4), (E=7/2), one has (r=1/4), (A=5/2), and, for (m\ge2),
[
t_{-1}
=\frac{16}{225}(1-4^{-(m+1)})(7/2+4^{-m}).
]
Writing (x=4^{-m}\le1/16),
[
(1-x/4)(7/2+x)=7/2+x/8-x^2/4
\le 7/2+1/128=449/128.
]
Therefore
[
t_{-1}\le\frac{449}{1800}<\frac14,
qquad
F_m(1/2)=\frac14-t_{-1}+\frac12V_0(1/2)>0.
]
By the PF-infinity continued-fraction criterion, the rank-(D) polynomial is (PF_\infty) at ((q,E)=(4,7/2)) for every (D\ge4). The established coordinatewise upper-set theorem for (PF_R) then implies that, for every (R\ge14), the (PF_R) boundary at any (q\ge4) satisfies (E\le7/2). In particular, (q-E\ge1/2), which gives the strict bulk sign and the (2^{-44}) terminal bound above.

This removes the need to assume (E\le7/2) separately in the upper-region part of the rank-step reduction.

## Candidate lower-region boundary localization

The remaining sign condition below (q=7/2) has a potentially short spectral route. The existing global PF-infinity test proves that at (q=E=7/2), the continued-fraction function is negative for every (u\in[0,1]), for every rank parameter (m\ge2). Thus the rank-(4) polynomial is not (PF_\infty). Its degree is (8), so (PF_{16}=PF_\infty) for that rank.

At this same point (E=q), (1) shows that every shared Jacobi weight strictly increases under (D\mapsto D+1), and (2) adds a positive terminal weight. The alternating-sign Perron argument below then shows that the smallest eigenvalue of the Jacobi matrix strictly decreases. If the smallest-eigenvalue pair is indeed the pair controlling the maximal PF order on this slice, its angle can only increase with rank. Since rank (4) already fails (PF_{16}), this would propagate failure of (PF_{16}) to every rank.

Combined with the established coordinatewise upper-set theorem, failure at ((q,E)=(7/2,7/2)) would imply that every (PF_R) boundary with (q\le7/2), (R\ge16), has (E>7/2\ge q). This supplies exactly the lower-region sign needed in (1).

The point still requiring verification is the spectral identification: show that the smallest-eigenvalue pair controls the first PF failure on this slice, including the possibility of additional nonreal pairs. This is not yet claimed as proved.

## Exact continued-fraction sensitivity

The same weights give an exact derivative formula for the continued fraction in the PF-infinity test. Write
[
V_k=\frac{t_{m,k}}{d_k},
\qquad d_k=u+s_{k+1}+V_{k+1},
\qquad V_m=0.
]
For (0\le j<m), repeated differentiation of (V_k=t_{m,k}/d_k) gives
[
\boxed{
\frac{\partial V_0}{\partial t_{m,j}}
=(-1)^j
\frac{\prod_{i=0}^{j-1}t_{m,i}}
     {\left(\prod_{i=0}^{j-1}d_i^2\right)d_j}.
}
\tag{3}
]
The empty product for (j=0) is (1), so (partial_{t_{m,0}}V_0=1/d_0>0). Thus the continued-fraction response is an alternating weighted sum, with exact successive-term ratio
[
\frac{|\partial_{t_{m,j+1}}V_0|}{|\partial_{t_{m,j}}V_0|}
=\frac{t_{m,j}}{d_jd_{j+1}}.
]
If the existing deflation contraction can be converted into a uniform bound (t_{m,j}/(d_jd_{j+1})\le\rho<1), then the rank-step increments (1), whose bulk prefactors decay by (r) per index, make the sensitivity tail geometrically smaller by at least (ho r). In the upper region (r\le1/4), even a bound (ho\le0.29) would give a ratio at most (0.0725).

This formula is exact for (V_0), not yet for the finite-(R) edge coefficient. Its value is that it exposes the alternating sensitivity and the precise contraction quantity needed to control the rank-step tail. The initial term (-t_{m,-1}) in
[
F_m(u)=u(1-u)-t_{m,-1}+(1-u)V_0(u)
]
moves in the opposite direction to the (j=0) contribution; the already-established PF-infinity rank-step identity bounds this competition by its factor (0<L<1). A finite-(R) analogue would provide the desired edge-coefficient comparison.

## Why this matters for the rank staircase

The weights (t_{m,j}) occur as squared off-diagonal entries in the finite Jacobi/continued-fraction representation. There is a useful spectral monotonicity fact, but its connection to the *edge-controlling* eigenvalue must be checked carefully.

For a real symmetric irreducible tridiagonal matrix (J) with positive off-diagonal entries (b_j), let (S=\operatorname{diag}(1,-1,1,-1,\ldots)). Then (-SJS) has positive off-diagonal entries. Its largest eigenvector can be chosen strictly positive by Perron--Frobenius. Equivalently, a lowest eigenvector (v) of (J) has strictly alternating signs. For a simple lowest eigenvalue,
[
\frac{\partial\lambda_{\min}(J)}{\partial b_j}
=\frac{2v_jv_{j+1}}{\lVert v\rVert^2}<0.
]
Thus increasing every off-diagonal entry decreases the lowest eigenvalue; this also follows directly from the Rayleigh quotient after alternating-sign conjugation. If the rank-((D+1)) matrix has the same old diagonal entries, larger old off-diagonal entries, and one appended coordinate, the variational comparison still applies by embedding the old positive Perron vector with last coordinate zero.

The deflation representation should be checked in the exact form
[
P_D(-z)=\det\!\left((1+Kz^2)I-zJ_m\right),
]
with the same (J_m) whose off-diagonal squares are (t_{m,j}). If this identity is the one used in the existing proof, then the eigenvalue ordering issue can be resolved on the relevant PF region:

- Each eigenvalue (lambda) of (J_m) contributes (1-\lambda z+Kz^2).
- A value (lambda<-2\sqrt K) would give negative real roots of (P_D(-z)), hence positive real roots of (P_D), impossible because (P_D) has positive coefficients.
- On a (PF_8) point, the existing angular classification gives exactly one nonreal conjugate pair. Therefore exactly one eigenvalue lies in ((-2\sqrt K,2\sqrt K)), and all the others exceed (2\sqrt K). The unique eigenvalue in that interval is consequently the *smallest* eigenvalue (lambda_{\min}(J_m)).

Since every (PF_R) boundary with (R\ge14) is in (PF_8), this would identify (lambda_{\min}) as the edge-controlling eigenvalue throughout the high-order boundary. This conclusion depends on confirming that the determinant factorization and the (t_{m,j})-Jacobi matrix are exactly the same representation; do not silently assume that identification.

For a simple lowest eigenvalue, the exact variational derivative is
[
\frac{\partial\lambda_{\min}(J_m)}{\partial b_j}
=\frac{2v_jv_{j+1}}{\lVert v\rVert^2}<0,
]
because the lowest eigenvector alternates in sign. Thus increasing every old off-diagonal entry decreases (lambda_{\min}). For a relevant eigenvalue (lambda_*(D)in(-2\sqrt K,2\sqrt K)), the angle satisfies
[
\cos\theta=\frac{\lambda_*(D)}{2\sqrt K}.
]
If (lambda_* = \lambda_{\min}), decreasing it increases (	heta).

The useful conditional mechanism is:

- Below the transition band, if (E\ge q), (1) increases every old weight and (2) adds a positive terminal weight. The lowest eigenvalue decreases. If the relevant edge pair is shown to be this eigenvalue (or otherwise shown to move in the same direction), its angle increases.
- Above the transition band, if (q\ge4) and (E\le7/2), (1) decreases every old weight except possibly the final shared weight; the new appended weight is also positive but extremely small. The deflation contraction (\lVert C_s\rVert\le0.29) may allow the edge-controlling eigenvalue's eigenvector to be localized away from the terminal coordinates, so the positive terminal perturbations cannot reverse the bulk effect.

For a relevant eigenvalue (lambda_*(D)in(-2\sqrt K,2\sqrt K)), the angle satisfies
[
\cos\theta=\frac{\lambda_*(D)}{2\sqrt K}.
]
The angular factorization in the existing deflation proof has the form
[
h_R=M_0\frac{\sin((R+1-g)\theta)}{\sin\theta}+T_R,
\qquad M_0>0,
]
with a geometrically controlled tail (T_R). At the first edge zero, the derivative of the main sine term with respect to (	heta) is negative. The remaining proof obligations are therefore to identify (lambda_*(D)) correctly, prove its rank-step variation has the required sign (including the terminal exceptions), and bound (partial_\theta T_R) so it cannot reverse the first-zero crossing.

The existing deflation bounds (lVert C_s\rVert\le0.29), resolvent estimates, and geometric tail estimates in `im-results/pf-deflation-monotonicity-agent53.md` are the natural tools. No claim is made here that the lowest-eigenvalue monotonicity alone closes the rank staircase.

## Next steps

1. Establish the boundary localization (Ege q) for (qle7/2), and (Ele7/2) for (qge4), at every relevant (PF_R) boundary.
2. Express the first edge coefficient as a function of the Jacobi spectral data and prove its derivative has the required sign at a first edge zero.
3. Use the deflation contraction to bound the terminal perturbations uniformly for (Dge12).
4. Treat the finite ranks (D<12) with the existing exact certificates and the fact that (PF_R) agrees with (PF_infty) once (R) reaches the polynomial degree.

No global rank-staircase theorem is claimed by this note. The identity is a new exact reduction toward eliminating the non-effective finite exceptional rectangle.
