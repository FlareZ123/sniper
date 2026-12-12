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

## Why this matters for the rank staircase

The finite Jacobi matrix in the deflation representation is real symmetric tridiagonal, with positive off-diagonal entries (b_j=sqrt{t_{m,j}}). Let (J_m) denote this matrix and let (S=operatorname{diag}(1,-1,1,-1,ldots)). Then (-S J_m S) has positive off-diagonal entries. Its top eigenvector can be chosen strictly positive by Perron--Frobenius; equivalently, the lowest eigenvector (v) of (J_m) has strictly alternating signs.

For a simple lowest eigenvalue, the exact variational derivative is
[
rac{partiallambda_{min}(J_m)}{partial b_j}
=rac{2v_jv_{j+1}}{lVert vVert^2}<0.
]
The outer quadratic factor in
[
det!left((1+Kz^2)I-zJ_might)
]
is (1-lambda_{min}z+Kz^2). When its roots are nonreal, their angle satisfies
[
cos	heta=rac{lambda_{min}}{2sqrt K}.
]
Thus increasing any (b_j) increases the outer-pair angle (	heta).

The angular factorization used in the existing deflation proof has the form
[
h_R=M_0rac{sin((R+1-g)	heta)}{sin	heta}+T_R,
qquad M_0>0,
]
with a geometrically controlled tail (T_R). At the first edge zero, the phase is near (pi), so the derivative of the main sine term with respect to (	heta) is negative. Subject to a quantitative bound showing that the derivative of (T_R) cannot reverse this sign, increasing the bulk weights decreases (h_R).

This gives a natural rank-comparison mechanism:

- Below the transition band, if the boundary has (Ege q), (1) increases every old (t_{m,j}). The lowest eigenvalue decreases, the angle increases, and the first edge coefficient decreases. This is the direction corresponding to the rank-((D+1)) PF threshold lying above the rank-(D) threshold.
- Above the transition band, if the boundary has (qge4) and (Ele7/2), (1) decreases every old weight except possibly the final shared weight; the new appended weight is also positive but extremely small. The deflation contraction (lVert C_sVertle0.29) gives geometric decay of the Perron eigenvector into the tail. Hence the positive terminal perturbations should be dominated by the negative bulk perturbation in the Rayleigh-quotient derivative. This is the direction corresponding to the rank-((D+1)) threshold lying below the rank-(D) threshold.

The remaining proof obligation is now quite specific: obtain a uniform lower bound for the bulk contribution
[
sum_{j=0}^{m-2}2v_jv_{j+1},Delta b_j
]
and an upper bound for the exceptional terminal contribution, including the appended coordinate. Then control (partial_	heta T_R) at the first zero. The existing deflation bounds (lVert C_sVertle0.29), resolvent estimates, and geometric tail estimates in `im-results/pf-deflation-monotonicity-agent53.md` are the natural tools.

## Next steps

1. Establish the boundary localization (Ege q) for (qle7/2), and (Ele7/2) for (qge4), at every relevant (PF_R) boundary.
2. Express the first edge coefficient as a function of the Jacobi spectral data and prove its derivative has the required sign at a first edge zero.
3. Use the deflation contraction to bound the terminal perturbations uniformly for (Dge12).
4. Treat the finite ranks (D<12) with the existing exact certificates and the fact that (PF_R) agrees with (PF_infty) once (R) reaches the polynomial degree.

No global rank-staircase theorem is claimed by this note. The identity is a new exact reduction toward eliminating the non-effective finite exceptional rectangle.
