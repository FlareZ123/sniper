# Exact angle budget for the pentagon complementary minima

Agent 26, 2026-12-14. This is a new necessary-condition lemma for the six-minimum residual in [issue #5639](https://github.com/FlareZ123/sniper/issues/5639). Updated 2026-12-15: corrects the former low-D truncation exclusivity claim, excludes the two-double plus truncation-singleton incidence, and derives an exact necessary inequality on any shared far label. It does not settle the full residual or construct six minima. The geometric angle identities are proved below; the accompanying Lean file checks their integer-linear consequences only.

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


## Corrected incidence classification (2026-12-15)

Let L=AW, R=WB, C=B0A0. The external-peak reduction leaves exactly three complementary triangles, uses all three labels, and permits only the double-flush pairs S_L={L,C}, S_R={R,C}; no triple or {L,R} is possible. Each pair determines at most one global optimum. Each label has at most one singleton. The fixed-base results used below are in [A94's cyclic-block theorem](perimeter-cyclic-block-agent94.md): distinct zeros have D_i D_j >= 16, their half-angle pairs are strictly antichain-ordered, and x-y has one constant nonzero sign on each multi-zero base. A smooth singleton has D<4.

Both S_L and S_R have acute common apex by the angle budget above. At least one of their non-apex angles is at most 90 degrees, so the incident flush base has D<4. That base cannot support a singleton. A low-D **far** label is exclusive: its only alternative double would be the forbidden pair {L,R}. A low-D truncation label, however, may be shared with the other double. The previous assertion of unconditional exclusivity on C was incorrect; the product inequality merely forces the other double to have sufficiently high D.

The complete incidence possibilities are:
* zero doubles: the three singletons L,R,C;
* one double S_L: R singleton and either L or C singleton; shared label has D(S_L)>4, hence its non-common endpoint is obtuse and the other endpoint is acute. Reflect for S_R;
* two doubles S_L,S_R: the remaining singleton may a priori be L,R,or C. If it is L, S_L has high D on L and low D on C, S_R has high D on C and low D on R. Reflect for R. If it is C, both doubles have high D on C.

**Theorem (new): the two-double plus truncation-singleton case is impossible.** Orient C from B0 to A0. The apex of S_L lies beyond A0 on its line, whereas that of S_R lies beyond B0. Indeed the five polygon vertices occur on the three sides of either triangle in cyclic order, in blocks of sizes 2,2,1. The two vertices nearest the common apex on its two flush sides are the adjacent vertices of the two flush blocks, namely A,A0 for S_L and B,B0 for S_R. They cannot coincide with the apex, because the two flush lines are nonadjacent polygon edges. Thus the respective acute apex angles are at the right and left endpoints of base C. If a C singleton existed, each double's D on C would exceed 4 by comparison to that singleton. The other base angle of each double must therefore be obtuse: for S_L, left > right, and for S_R, left < right. This violates the constant-sign theorem on their common base. This rules out that entire incidence case, independently of cut depths or numerical experiments.

For the surviving two-double plus L-singleton case, the common C sign must be left < right, since S_R has acute left apex and obtuse right base angle. Consequently S_L has both C angles acute with its left angle strictly smaller than its right apex delta_L. Antichain order then forces delta_R < (left angle of S_L) < delta_L, and its remaining angle exceeds 180 degrees - 2 delta_L. This is a necessary restriction, not an exclusion. The symmetric statement applies to a right singleton.

## Exact shared-far-label obstruction (new)

Use the sharper [A15 contact assignment theorem](perimeter-pentagon-near-contact-agent15.md). Orient AW from A towards W with inward ordinate. A singleton on AW has unique left contact A0 and unique right contact B. The double S_L has left support C (A0,B0) and the same unique right contact B. Its apex lies before A and its left half-angle tangent is X; call its right half-angle tangent Y. Let x,y be the corresponding singleton tangents. Along the left side of S_L, B0 lies farther from the apex than A0, so its height is strictly larger. The affine left-support expressions at A0,B0 tie at X, and the coefficient 1/x-x decreases strictly; unique A0 contact at the singleton forces x>X. Right stationarity at the common B gives
\[
q=\frac{2xy^2}{1+y^2}=\frac{2XY^2}{1+Y^2}.
\]
It follows that Y>y. Put k=Y/y>1; then
\[
X=x\frac{1+k^2y^2}{k^2(1+y^2)}.
\]
At the singleton the left contact height is p=2yx²/(1+x²). At both minima the left supporting expression may be evaluated at A0, even when it is one endpoint of the flush C. The right term plus 2xy at stationarity reduces to the horizontal term plus 2q/y. Subtract the two fixed-base zero equations (normalization common semiperimeter 1). The difference is
\[
p(1/X-X-1/x+x)+2q(1/Y-1/y)
=\frac{-2xy(k-1)^2{k^2[(1+x^2)y^2-1]-2k+x^2}}{k^2(1+x^2)(1+y^2)(1+k^2y^2)}=0.
\]
The far corner is acute and smaller than pi-gamma, hence x<1/u<1, where u is the high-high peak half-angle tangent. All denominator factors are positive and k>1. Therefore
\[
(1+x^2)y^2=1+\frac{2k-x^2}{k^2}>1.
\]
This is an exact necessary condition for **any** complementary far singleton sharing its far label with a double, regardless of the other far or truncation incidence. In particular any proof of (1+x²)y²<=1 for all admissible far singletons would eliminate both one-double shared-far cases and both remaining two-double cases. **Resolved by exact continuous interval computation:** [the far-interval theorem](perimeter-pentagon-far-interval-agent26.md) proves the stronger strict reverse inequality for every admissible far singleton. All cases sharing a far label, including both remaining two-double patterns, are excluded. The all-singleton triple and the one-double plus shared-C singleton plus opposite far singleton remain.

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

The [A15 opposite-near contact theorem](perimeter-pentagon-near-contact-agent15.md) sharpens the cyclic track assignments: a singleton on AW has contacts A0,B; a singleton on WB has contacts B0,A; when both are present the truncation singleton has contacts A,B. A4's peak barrier forbids W as a *triangle vertex*, not as a support contact in general. The contact equations above use these actual track and opposite-near restrictions, rather than the earlier nine-pattern superset. The double S_L has free contact B and the double S_R has free contact A. No full classification follows from the equations alone.

## What this does and does not resolve

This sharply localizes the complementary double-flush alternative: it is necessarily a low-apex-angle configuration, not a second high-high peak. It also shows that the two far corners jointly have less than 144 degrees available.

The key missing step remains the comparison of the three complementary minima with the selected peak and its two singleton branches. In particular, the angle identities alone do not rule out a one-flush optimum on the remaining far edge, nor do they establish that the contact equations for a low-angle complementary double-flush triangle are incompatible with equal global perimeter. The next proof obligation is to combine the small-apex bounds with the exact fixed-base stationarity equations and strict support inequalities, or to find a rational/algebraic realization satisfying all of them.

## Formal arithmetic check

The file sims/PerimeterAngleBudget26.lean checks six integer-linear consequences with Lean 4.36.0-rc2 and the kernel: the signed-angle identity, the far-corner sum bound, acute apex bounds, existence of at least one positive signed sector, and the 72-degree conditional bounds. It deliberately does not formalize the geometric quadrilateral identifications or claim a full geometric proof.
