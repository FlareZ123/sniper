# Bicone flatness-transition asymptotics

**Status:** provisional corollary derived from Agent102's all-dimensional bicone theorem; not independently reviewed and not counted as a separate open-problem solution.

Fix \(m\geq1\). Let \((A_\epsilon,B_\epsilon)\to(A_*,B_*)\) be any parameter path with \(A_*,B_*>0\), with the limit on the flat locus \(E(A_*,B_*)=0\), and with \(E(A_\epsilon,B_\epsilon)>0\) for \(\epsilon>0\). Use the positive axial branch. Write
\[
q_\epsilon=\frac{V_\epsilon}{P_\epsilon}=\frac{M_\epsilon(0)}{S_\epsilon(0)},\qquad
R_{\mathrm{aff},\epsilon}=\frac{N_\epsilon(0)}{D_\epsilon(0)},\qquad
\delta_\epsilon=R_{\mathrm{aff},\epsilon}-q_\epsilon>0.
\]
Thus \(\delta_\epsilon\to0\). Let \(u_\epsilon\in(0,1)\) be the unique root of \(N S-D M=0\), and \(\Lambda_\epsilon=N(u_\epsilon)/D(u_\epsilon)\).

At every parameter point, this affine advantage is exactly proportional to the flatness factor. Put
\[
X=A s_A,\quad Y=B s_B,\quad U=A+(m+1)B,\quad W=B+(m+1)A.
\]
Then
\[
t_M-t_S=\frac{(A+B)E}{(m+1)(m+2)(X+Y)(XU+YW)},
\]
and therefore
\[
\delta=\frac{(A+B)^2}{(m+1)^2(m+2)(X+Y)^2(XU+YW)(A+t_S)}\,E.
\]
The coefficient is positive and continuous at every positive flat point. Denote its limiting value by \(K_*\). The two boxed asymptotics can equivalently be written with \(\delta\) replaced by \(K_*E\); in particular \(u_*^m\sim T_*K_*E/(A_*s_{A*}q_*)\) and the extra gain is of order \(E^{1+1/m}\).

At the limiting flat point put
\[
s_{A*}=\sqrt{1+A_*^{-2}},\quad s_{B*}=\sqrt{1+B_*^{-2}},\quad
T_*=A_*s_{A*}+B_*s_{B*},\quad
q_*=\frac{V_*}{P_*},\quad D_*=D(0;A_*,B_*).
\]
Then the optimizer has the sharp edge scaling
\[
\boxed{\quad
u_\epsilon^m\sim
\frac{T_*}{A_*s_{A*}q_*}\,\delta_\epsilon
\quad}
\]
and its improvement over the affine endpoint hinge is
\[
\boxed{\quad
\Lambda_\epsilon-R_{\mathrm{aff},\epsilon}
\sim
\frac{A_*T_*}{(m+1)D_*}
\left(\frac{T_*}{A_*s_{A*}q_*}\right)^{1/m}
\delta_\epsilon^{\,1+1/m}.
\quad}
\]
Consequently,
\[
\Lambda_\epsilon
=q_\epsilon+\delta_\epsilon+
C_*\delta_\epsilon^{\,1+1/m}
+o(\delta_\epsilon^{\,1+1/m}),
\]
where the displayed positive coefficient is \(C_*\). For \(E<0\), reflection gives the corresponding formula on the opposite side.

## Proof

Use the notation from the axial reduction:
\[
q(u)=M(u)/S(u),\quad H(u)=N(u)-q(u)D(u),\quad
q'=a(u)(q-d(u)),
\]
\[
a(u)=\frac{mA s_Au^{m-1}}{A s_A(1-u^m)+B s_B},
\qquad d(u)=\frac{u}{m s_A},
\qquad H'=-q'D.
\]
At the limiting flat point, \(H_*(0)=0\) and \(H_*(u)<0\) for every fixed \(u\in(0,1]\), by the flat case of the root-shape theorem. Continuity and \(H_\epsilon(0)=D_\epsilon(0)\delta_\epsilon>0\) therefore imply \(u_\epsilon\to0\).

Uniformly as the parameters tend to the flat point and \(u\to0\),
\[
a_\epsilon(u)=\frac{mA_*s_{A*}}{T_*}u^{m-1}
+o(u^{m-1}),\qquad
q_\epsilon(u)-d_\epsilon(u)=q_*+o(1),\qquad
D_\epsilon(u)=D_*+o(1).
\]
It follows that
\[
H_\epsilon'(u)
=-\frac{mA_*s_{A*}q_*D_*}{T_*}u^{m-1}
+o(u^{m-1}),
\]
and, using \(H_\epsilon(0)=D_\epsilon(0)\delta_\epsilon\),
\[
H_\epsilon(u)
=D_*\delta_\epsilon
-\frac{A_*s_{A*}q_*D_*}{T_*}u^m
+o(\delta_\epsilon+u^m).
\]
Substitution of \(u=u_\epsilon\) and \(H_\epsilon(u_\epsilon)=0\) gives the first boxed asymptotic.

Finally,
\[
R_\epsilon'(u)=-\frac{D_\epsilon'(u)}{D_\epsilon(u)^2}H_\epsilon(u),
\qquad
D_\epsilon'(0)\longrightarrow-\frac{A_*T_*}{m}.
\]
Integrating from \(0\) to \(u_\epsilon\), and using the first boxed relation to evaluate the leading integral, gives
\[
\Lambda_\epsilon-R_{\mathrm{aff},\epsilon}
\sim
\frac{A_*T_*}{(m+1)D_*}\delta_\epsilon u_\epsilon,
\]
which is the second boxed asymptotic.

This is a singular edge-bifurcation law: the cut moves a distance \(A_*u_\epsilon\) from the apex at order \(\delta_\epsilon^{1/m}\), while optimizing beyond the affine hinge contributes only order \(\delta_\epsilon^{1+1/m}\). The leading capacity excess over \(V/P\) is the affine centroid advantage \(\delta_\epsilon\).

## Exact asymmetric rational flat point in dimension three

For \(m=2\),
\[
A_*=\frac{439}{359},\qquad B_*=\frac{287}{359}
\]
are distinct positive rationals and satisfy exactly
\[
A_*^2+B_*^2+6A_*B_*=8.
\]
Thus this is a non-symmetric rational point on the flatness locus. The path \(A_\epsilon=A_*+\epsilon,\ B_\epsilon=B_*\) enters \(E>0\) for every sufficiently small \(\epsilon>0\), and the displayed transition law applies. The equality and asymmetry are also checked in BiconeReviewAgent10.lean.

The asymptotic is a derived corollary of the bicone theorem, not an independent solution of the general fixed-body problem. External novelty and a second independent review remain pending.
