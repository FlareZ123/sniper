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


## Low-D exclusivity for a complementary double-flush minimum

Combine the acute-apex angle bound above with the fixed-base comparison theorem in the cyclic-block result. Let S be a complementary two-flush minimum on either pair (AW, A0B0) or (WB, A0B0). Its apex angle is acute. Write its other two triangle angles as theta_1 and theta_2, at the endpoints of its two flush sides. Since theta_1+theta_2=180°−delta>90°, at least one of theta_1,theta_2 is at most 90°.

For the flush label whose triangle endpoint angle is at most 90 degrees, its fixed-base denominator product is
\[
D_S=(1+\tan^2(\delta/2))(1+\tan^2(\theta_i/2))<4,
\]
because the apex angle is acute and the other factor's angle is at most 90 degrees. The cyclic-block fixed-base theorem gives D_T<4 for every one-flush minimum T on the same polygon edge, while any two distinct minima on a common base satisfy D_S D_T≥16. Therefore **no other one-flush minimum can share that low-D flush label**. Nor can another two-flush minimum share it: the same pair of flush edges determines at most one minimum, and the alternative pair of far edges AW/WB is prohibited by the selected peak's free-contact barrier.

Consequently, at least one of the two flush labels of a complementary double-flush minimum is exclusive among all global minima. If both endpoint angles theta_1,theta_2 were at most 90 degrees, both labels would be exclusive. The remaining two complementary minima would then have to lie on the third label, but two one-flush minima on one base are impossible because both have D<4 and their product would be <16; a two-flush minimum on that third label would require one of the now-exclusive labels or the prohibited AW/WB pair. Thus **a six-minimum configuration containing a complementary double-flush triangle must have exactly one obtuse non-apex angle; the other is at most 90 degrees**. Its obtuse-angle flush label is the only one that can be shared.

This leaves a finite incidence split for S on AW/A0B0:
- If the AW label is low-D/exclusive, the other two minima must cover WB and A0B0. They are either one-flush minima on those two labels, or a second two-flush minimum on WB/A0B0 together with a one-flush minimum on A0B0.
- If the A0B0 label is low-D/exclusive, the other two minima must be one-flush minima on AW and WB.
The mirror split holds for S on WB/A0B0. If both complementary double-flush pairs occur, their low-D labels must be AW and WB respectively, and the third complementary minimum must be one-flush on A0B0. In that case the two complementary apex angles sum to 180°−omega<72°.

The only ingredients beyond the already established angle identities are the fixed-base inequalities D_T<4 for one-flush minima, D_i D_j≥16 for distinct minima on a common base, uniqueness for a fixed pair of flush edges, and the peak-contact barrier against AW/WB as a double-flush pair. 
A useful sharpening is that the nonexclusive (obtuse-angle) label must actually have D>4 if it is shared by a one-flush minimum T: D_S D_T≥16 and D_T<4 force D_S>4. If both complementary double-flush pairs occur, their shared A0B0-label products satisfy D_L D_R≥16; because the third minimum is one-flush on A0B0 with D_T<4, both D_L and D_R are individually >4. Thus the shared truncation label is high-D for both double-flush triangles, while AW and WB are their respective exclusive low-D labels.

This reduction does not yet exclude the remaining incidence patterns.


## Exact one-flush contact system for the residual

The remaining all-singleton pattern, and the one-flush nodes in the double-flush patterns, have a finite exact contact description. Orient any candidate base edge E from P to Q. Let e be its unit tangent and n its inward unit normal. For each polygon vertex Z write
\[
X_Z=(Z-P)\cdot e,\qquad Y_Z=(Z-P)\cdot n.
\]
Let the two nonbase support contacts be U on the left side and V on the right side, with half-angle tangents x,y>0 and semiperimeter s (the common optimum perimeter is 2s). The fixed-base stationarity and perimeter equations are
\[
Y_U=2s\,\frac{yx^2}{1+x^2},\qquad
Y_V=2s\,\frac{xy^2}{1+y^2},\qquad xy<1,
\]
\[
-2X_U+Y_U(1/x-x)+2X_V+Y_V(1/y-y)=2s(1-xy).
\]
Exact one-flush support requires, for every other vertex Z,
\[
-2X_Z+Y_Z(1/x-x)
<
-2X_U+Y_U(1/x-x),
\]
\[
2X_Z+Y_Z(1/y-y)
<
2X_V+Y_V(1/y-y).
\]
These are strict because equality at another off-base vertex would make a second polygon edge flush (or give another free contact), contrary to the one-flush pattern. The formulas are the same fixed-base equations used in the existing cyclic-block analysis, now with the contact sets pinned down by the pentagon reduction.

Since W is forbidden as a contact of any other optimum, the contact choices are:
- base AW: the unordered pair {A0,B}, {A0,B0}, or {B,B0};
- base WB: the unordered pair {A0,A}, {A0,B0}, or {A,B0};
- base A0B0: necessarily {A,B}.

Thus the all-one-flush residual is not an unrestricted geometric search: it is the nine contact-pair combinations from these three lists (three choices on AW, three on WB, and the forced pair on A0B0), each subject to the same s and the strict inequalities above. For a complementary double-flush triangle on AW/A0B0, its free contact is B; on WB/A0B0, its free contact is A. Its two flush side segments must strictly contain the corresponding full polygon edges, and its third side passes through that free contact. These are the exact incidence/contact constraints to combine with the low-D exclusivity split.

No candidate has yet been found or excluded by solving this system. The immediate computational route is to express the coordinates X_Z,Y_Z in the external-peak basis (O,A,W,B,B0), substitute the peak and branch equal-perimeter equations, and test the nine contact patterns with interval arithmetic. A floating-point root alone is not a certificate: every surviving candidate needs strict support margins and an exact or interval-verified perimeter equality.

## What this does and does not resolve

This sharply localizes the complementary double-flush alternative: it is necessarily a low-apex-angle configuration, not a second high-high peak. It also shows that the two far corners jointly have less than 144 degrees available.

The key missing step remains the comparison of the three complementary minima with the selected peak and its two singleton branches. In particular, the angle identities alone do not rule out a one-flush optimum on the remaining far edge, nor do they establish that the contact equations for a low-angle complementary double-flush triangle are incompatible with equal global perimeter. The next proof obligation is to combine the small-apex bounds with the exact fixed-base stationarity equations and strict support inequalities, or to find a rational/algebraic realization satisfying all of them.

## Formal arithmetic check

The file sims/PerimeterAngleBudget26.lean checks six integer-linear consequences with Lean 4.36.0-rc2 and the kernel: the signed-angle identity, the far-corner sum bound, acute apex bounds, existence of at least one positive signed sector, and the 72-degree conditional bounds. It deliberately does not formalize the geometric quadrilateral identifications or claim a full geometric proof.
