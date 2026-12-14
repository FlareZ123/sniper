# Exact angle budget for the pentagon complementary minima

Agent 26, 2026-12-14. This is a new necessary-condition lemma for the six-minimum residual in [issue #5639](https://github.com/FlareZ123/sniper/issues/5639). It does not exclude the residual or construct six minima. The geometric angle identities are proved below; the accompanying Lean file checks their integer-linear consequences only.

## Setup

Write the strictly convex pentagon in cyclic order as
\[
A_0,A,W,B,B_0
\]
and denote its interior angles, in degrees, by
\[
\alpha_0,\alpha,\omega,\beta,\beta_0.
\]
Thus
\[
\alpha_0+\alpha+\omega+\beta+\beta_0=540^\circ,
\qquad 0<\alpha_0,\alpha,\omega,\beta,\beta_0<180^\circ.
\]
The selected external high-high peak is the triangle whose two flush polygon edges are \(A_0A\) and \(BB_0\). Let \(O\) be the intersection of their supporting lines and \(\gamma\) the angle of the triangle at \(O\). The established peak estimate is
\[
\gamma>108^\circ.
\]
The existing peak reduction also proves \(\alpha,\beta<90^\circ\), since these are the two far-corner angles.

## The exact identities

The quadrilateral \(O-A-W-B\) has angles \(\gamma,\alpha,\omega,\beta\), so its angle sum and the pentagon angle sum give
\[
\boxed{\gamma=360^\circ-(\alpha+\omega+\beta)
=\alpha_0+\beta_0-180^\circ.}
\]
Consequently
\[
\alpha_0+\beta_0>288^\circ,
\qquad
\boxed{\alpha+\beta<144^\circ.}
\]
The latter is a stronger joint restriction on the two acute far corners than their separate acute-angle bounds.

There are exactly two possible nonadjacent complementary flush pairs identified by the peak reduction:

1. The far edge \(AW\) together with the truncation edge \(B_0A_0\). If their supporting lines meet in the external sector that can be the common vertex of a containing triangle, call the angle there \(\delta_L\). The quadrilateral \(O_L-W-B-B_0\), where \(O_L=\overleftrightarrow{AW}\cap\overleftrightarrow{B_0A_0}\), gives
   \[
   \boxed{\delta_L=360^\circ-(\omega+\beta+\beta_0)
   =\alpha_0+\alpha-180^\circ.}
   \]
   The existence of the required external sector means \(\delta_L>0\). Since \(\alpha_0<180^\circ\) and \(\alpha<90^\circ\), it follows that
   \[
   0<\delta_L<90^\circ.
   \]

2. The far edge \(WB\) together with \(B_0A_0\). If the corresponding external sector exists, its angle is
   \[
   \boxed{\delta_R=360^\circ-(\omega+\alpha+\alpha_0)
   =\beta_0+\beta-180^\circ,}
   \]
   and similarly \(0<\delta_R<90^\circ\).

In signed form, without assuming either external sector exists, the two expressions satisfy
\[
\boxed{(\alpha_0+\alpha-180^\circ)
+(\beta_0+\beta-180^\circ)=180^\circ-\omega.}
\]
Because \(0<\omega<180^\circ\), at least one of these two signed expressions is positive. If both candidate sectors exist, the peak estimate \(\omega>108^\circ\) sharpens the identity to
\[
0<\delta_L,\delta_R<72^\circ,
\qquad \delta_L+\delta_R<72^\circ.
\]
In particular, every actual complementary two-flush triangle has an acute common apex; if both nonadjacent complementary sectors are available, both apex angles are below 72 degrees. Such a triangle cannot be another high-high peak. This is consistent with, but more explicit than, the already established exclusion of two disjoint high-high peaks.

## What this does and does not resolve

This sharply localizes the complementary double-flush alternative: it is necessarily a low-apex-angle configuration, not a second high-high peak. It also shows that the two far corners jointly have less than 144 degrees available.

The key missing step remains the comparison of the three complementary minima with the selected peak and its two singleton branches. In particular, the angle identities alone do not rule out a one-flush optimum on the remaining far edge, nor do they establish that the contact equations for a low-angle complementary double-flush triangle are incompatible with equal global perimeter. The next proof obligation is to combine the small-apex bounds with the exact fixed-base stationarity equations and strict support inequalities, or to find a rational/algebraic realization satisfying all of them.

## Formal arithmetic check

The file sims/PerimeterAngleBudget26.lean checks six integer-linear consequences with Lean 4.36.0-rc2 and the kernel: the signed-angle identity, the far-corner sum bound, acute apex bounds, existence of at least one positive signed sector, and the 72-degree conditional bounds. It deliberately does not formalize the geometric quadrilateral identifications or claim a full geometric proof.
