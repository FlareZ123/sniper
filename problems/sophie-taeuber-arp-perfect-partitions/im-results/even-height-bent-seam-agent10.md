# Exact central-kink equations for the even-height bent cut

Agent 10, 2026-12-15. Directed Issue #6198. This is an exact algebraic refinement of Agent 28's bent-cut proposal, not a proof of Q10.2.

## Scope and notation

Use the reciprocal strip variables and exact row equation from Agent 58, Sections 5–6, inherited from Agent 104. For internal rows write
\[
q_j(i),\quad c_j(i)=q_j(i)-q_j(i+1),\quad
Y_j(i)=q_{j+1}(i)-q_j(i),
\]
and let \(d_j(i)=K(i,j)-A\in[0,D]\). The flux is
\[
F_j(i)=\frac{d_j(i)+c_{j+1}(i)^2+c_j(i-1)^2}{2Y_j(i)},
\qquad
\alpha_j(i)=\frac{A}{2Y_j(i)Y_{j-1}(i)}.
\]
The exact strip equation is
\[
\Delta_i^2q_j(i)+\alpha_j(i)\Delta_j^2q_j(i)
=F_j(i)-F_{j-1}(i).
\tag{1}
\]

For height \(h=2a\), encode the proposed bent separator by the hybrid row profile
\[
q^b_j(i)=
\begin{cases}
q_j(i+1),&j<a,\\
q_j(i),&j\ge a.
\end{cases}
\tag{2}
\]
This is a piecewise reindexing used to expose the seam algebra. It is not asserted to be an actual reciprocal chart by itself.

## Exact kinematic identities

Put \(c^b_j(i)=q^b_j(i)-q^b_j(i+1)\) and \(Y^b_j(i)=q^b_{j+1}(i)-q^b_j(i)\). Direct substitution gives
\[
c^b_j(i)=
\begin{cases}
c_j(i+1),&j<a,\\
c_j(i),&j\ge a,
\end{cases}
\qquad
Y^b_j(i)=
\begin{cases}
Y_j(i+1),&j<a-1,\\
Y_{a-1}(i+1)+c_a(i),&j=a-1,\\
Y_j(i),&j\ge a.
\end{cases}
\tag{3}
\]
The exceptional seam height has the equivalent expression
\[
Y^b_{a-1}(i)=Y_{a-1}(i+1)+c_a(i)
             =Y_{a-1}(i)+c_{a-1}(i).
\tag{4}
\]
Longitudinal second differences are simply reindexed. The only transverse second-difference defects are
\[
\Delta_j^2q^b_{a-1}(i)
=\Delta_j^2q_{a-1}(i+1)+c_a(i),
\qquad
\Delta_j^2q^b_a(i)
=\Delta_j^2q_a(i)-c_{a-1}(i).
\tag{5}
\]
These are exact identities, not estimates.

## The flux is localized to one seam row

Define \(F^b_j(i)\) from the same flux formula as \(F_j(i)\), but using \(q^b\) and the reindexed defects \(d^b_j(i)=d_j(i+1)\) for \(j<a\), \(d_j(i)\) for \(j\ge a\). Then
\[
F^b_j(i)=F_j(i+1)\quad(j\le a-2),\qquad
F^b_j(i)=F_j(i)\quad(j\ge a).
\tag{6}
\]
Only the middle flux changes:
\[
F^b_{a-1}(i)=
\frac{d_{a-1}(i+1)+c_a(i)^2+c_{a-1}(i)^2}
{2\bigl(Y_{a-1}(i+1)+c_a(i)\bigr)}.
\tag{7}
\]
Thus the piecewise shift does not create an extended flux defect: the entire flux discrepancy is supported at the single row \(a-1\). This is a useful sharpening of the generic statement that the kink creates a localized source.

For exact comparison, set \(\delta_-(i)=F^b_{a-1}(i)-F_{a-1}(i+1)\), \(Y=Y_{a-1}(i+1)\), \(c=c_a(i)\), \(c'=c_a(i+1)\), \(p=c_{a-1}(i)\), and \(d=d_{a-1}(i+1)\). Then
\[
\delta_-=
\frac{Y(c^2-c'^2)-c(d+c'^2+p^2)}{2Y(Y+c)}.
\tag{8}
\]
For the upper seam equation set \(\delta_+(i)=F^b_{a-1}(i)-F_{a-1}(i)\), \(Y=Y_{a-1}(i)\), \(p=c_{a-1}(i)\), \(p'=c_{a-1}(i-1)\), \(c=c_a(i)\), \(d_1=d_{a-1}(i+1)\), and \(d_0=d_{a-1}(i)\). Using (4),
\[
\delta_+=
\frac{Y(d_1-d_0+p^2-p'^2)-p(d_0+c^2+p'^2)}
{2Y(Y+p)}.
\tag{9}
\]
These rational identities show exactly which adjacent column drops and which mass defects must be controlled. In particular, the seam flux is not bounded by \(D\) alone: the squared-drop differences in (8)–(9) are genuine terms.

## Exact residuals in the two seam equations

Write
\[
R_j(q,d;i)=\Delta_i^2q_j(i)+\alpha_j(i)\Delta_j^2q_j(i)
 -(F_j(i)-F_{j-1}(i)),
\]
and define \(R^b\) analogously from the hybrid data, with
\(\alpha^b_j=A/(2Y^b_jY^b_{j-1})\). The exact identities (3)–(7) imply
\[
\begin{aligned}
R^b_{a-1}(i)-R_{a-1}(i+1)
&=(\alpha^b_{a-1}(i)-\alpha_{a-1}(i+1))
  \Delta_j^2q_{a-1}(i+1)\\
&\quad+\alpha^b_{a-1}(i)c_a(i)-\delta_-(i),\\[2mm]
R^b_a(i)-R_a(i)
&=(\alpha^b_a(i)-\alpha_a(i))
  \Delta_j^2q_a(i)\\
&\quad-\alpha^b_a(i)c_{a-1}(i)+\delta_+(i).
\end{aligned}
\tag{10}
\]
Every other row equation is an exact translate of (1). The coefficient perturbations themselves have simple signed forms:
\[
\alpha^b_{a-1}-\alpha_{a-1}(i+1)
=-\frac{A\,c_a(i)}
 {2Y_{a-2}(i+1)Y_{a-1}(i+1)(Y_{a-1}(i+1)+c_a(i))},
\tag{11}
\]
\[
\alpha^b_a-\alpha_a(i)
=-\frac{A\,c_{a-1}(i)}
 {2Y_a(i)Y_{a-1}(i)(Y_{a-1}(i)+c_{a-1}(i))}.
\tag{12}
\]
The signs in (11)–(12) are fixed: positive reciprocal drops decrease the seam coefficients.

Equations (8)–(12) identify the exact remaining analytic task. The bent chart is not obtained by merely inserting an \(O(Dh^2)\) cap error into the odd-height proof. One must bound the seam drops, their adjacent-column variation, and the two flux discrepancies strongly enough that the positive-coefficient comparison still contracts to an integer-zero conclusion.

## A homogeneous zero-defect obstruction to naive hybridization

The seam source does not become small merely because all tile defects vanish. For any even strip height \(2a\ge4\), take the local potential
\[
g(i,j)=5i^2+5j(j+1)-2ij-nj.
\]
Then
\[
q_j(i)=n+g(i,j)-g(i,j-1)=10j-2i,\quad
u(i,j)=10i+5-2j,\quad X(i,j)=10.
\]
Thus \(c_j(i)=2\), \(Y_j(i)=10\), and every row has
\[
K=2XY-c_{j+1}^2-c_j(i-1)^2=200-4-4=192.
\]
Set \(A=192\), so \(D=0\). The original strip equation is satisfied identically: both second differences vanish and \(F_j=2/5\) is constant.

For the hybrid profile, the seam height is 12, its coefficient is
\(\alpha^b=192/(2\cdot12\cdot10)=4/5\), and its seam flux is
\(F^b_{a-1}=8/24=1/3\). Consequently
\[
R^b_{a-1}=\frac45\cdot2-\left(\frac13-\frac25\right)=\frac53,
\qquad
R^b_a=-\frac45\cdot2-\left(\frac25-\frac13\right)=-\frac53.
\]
This is an exact local counterexample to the **naive claim that the piecewise-reindexed hybrid profile itself satisfies the same strip equations**, even in the homogeneous \(D=0\) case. It does not disprove Q10.2 or the geometric bent-separator construction; it shows that a successful proof needs a different seam variable/coordinate correction or an argument that explicitly absorbs this order-one source. The Python regression includes this exact example.

## A two-column average avoids the hybridization defect

The exact obstruction above is specific to treating the piecewise-reindexed profile as a new solution. A different route is to keep the two **actual** integer-column equations at \(i\) and \(i+1\), and average their cap identities; the two straight reflected caps have opposite signed \(aA\) terms, so their average cancels that baseline. This does not require inventing a hybrid reciprocal chart.

The nonlinear covariance terms in this average have exact identities. For any two adjacent values, with
\[
\bar x=\frac{x_i+x_{i+1}}2,\qquad
\delta x=x_{i+1}-x_i,
\]
one has
\[
\frac{x_i y_i+x_{i+1}y_{i+1}}2
=\bar x\bar y+\frac{\delta x\,\delta y}{4},
\qquad
\frac{x_i^2+x_{i+1}^2}{2}
=\bar x^2+\frac{(\delta x)^2}{4}.
\tag{13}
\]
For two actual charts \(q,\widetilde q\), put \(e=q-\widetilde q\) and \(E_* = \max\{\max_{j,i}|e_j(i)|,\max_i|e_z(i)|\}\) on the working block, including the top-slope discrepancy. The inherited central-block estimates give
\[
|\delta q_j|\le C p^2n/r,\qquad
|\delta c_j|=|\Delta_i^2q_j|\le C_Dp^6n/r^2,
\]
and the same bounds for the reflected chart. Also
\[
|\delta q_j-\delta\widetilde q_j|\le2E,\qquad
|\delta c_j-\delta\widetilde c_j|
=|\Delta_i^2e_j|\le4E.
\]
Consequently the difference of the product-covariance terms in (13) is bounded by
\[
\frac{|\delta c-\delta\widetilde c|\,|\delta q|
+|\delta\widetilde c|\,|\delta q-\delta\widetilde q|}{4}
\le C_D\left(\frac{p^2nE}{r}+\frac{p^6nE}{r^2}\right),
\]
and the difference of the square-covariance terms is at most
\[
\frac{(|\delta c|+|\delta\widetilde c|)
|\delta c-\delta\widetilde c|}{4}
\le C_D\frac{p^6nE}{r^2}.
\]
Summing over \(h\le p\) rows and dividing by the cap denominator \(z+\widetilde z\ge2n\) gives a total commutator contribution
\[
C_D\left(\frac{p^3E}{r}+\frac{p^7E}{r^2}\right).
\tag{14}
\]
For \(r\gg p^4\), the second term is absorbed by the first. Thus the \(c_jq_j\) and \(c_j^2\) nonlinearities do **not** by themselves obstruct the two-column averaged cap identity: their covariance is linear in the existing error scale \(E\), not an \(E\)-independent floor.

The top-square term has the parallel exact identity
\[
\frac{z_i^2-\widetilde z_i^2+z_{i+1}^2-\widetilde z_{i+1}^2}{2}
=(\bar z+\overline{\widetilde z})\,\bar e_z
+\frac{\delta(z+\widetilde z)\,\delta e_z}{4},
\tag{15}
\]
where \(\bar e_z=(e_z(i)+e_z(i+1))/2\) is precisely the top averaged row error \(e_h(i+1)\). The adjacent-\(z\) variation estimate makes the last term \(O_D(p^3nE_*/r)\), again at the same absorbable scale after division by \(z+\widetilde z\).

This supplies a concrete route around the hybrid seam obstruction: average the two exact integer-column cap identities and retain the covariance terms (13) explicitly, rather than forming the false hybrid chart. It is not yet a complete even-height proof. The averaged cap controls \(e_h\), not \(e_z\) pointwise; an alternating top-slope mode \(e_z(i+1)=-e_z(i)\) is invisible to the average. A final top-boundary argument must eliminate that mode (or show it is harmless for the target cell congruence), and the averaged strip equations still need a full maximum-principle/contraction derivation. This is the next critical proof obligation.

## Exact cap identity and the three-edge connector

For row \(j\), the bent threshold is \(k_j=i+j-a\) when \(j<a\), and \(k_j=i+j-a+1\) when \(j\ge a\). Its signed offset is therefore \(j-a\) below the seam and \(j-a+1\) above it. With \(K_{k,j}=A+d_{k,j}\), \(0\le d_{k,j}\le D\), the exact signed cap difference is
\[
\Delta_b(i)=
\sum_{j=0}^{a-1}\sum_{t=j-a+1}^{0}K_{i+t,j}
-\sum_{j=a}^{2a-1}\sum_{t=1}^{j-a+1}K_{i+t,j}.
\tag{16}
\]
The two sums each contain
\[
N=\sum_{s=1}^{a}s=\frac{a(a+1)}2
\]
tiles. Hence the \(A\)-terms cancel exactly and
\[
\Delta_b(i)=
\sum_{j<a}\sum_{t=j-a+1}^{0}d_{i+t,j}
-\sum_{j\ge a}\sum_{t=1}^{j-a+1}d_{i+t,j},
\qquad |\Delta_b(i)|\le DN.
\tag{17}
\]
There is no extra boundary-tile or fractional-corner area in (16)–(17): the bent dual path separates the symmetric difference into whole tiles, including the first and last corridor rows. The terminal horizontal dual edges attach to the two exterior parent-side rows.

For the central transition, \(k_{a-1}=i-1\) and \(k_a=i+1\). With dual vertices \(U(k,j),D(k,j)\), the edge conventions are
\[
H(k,j):U(k,j)\!-\!D(k,j-1),\quad
V(k,j):U(k-1,j)\!-\!D(k,j),\quad
G(k,j):U(k,j)\!-\!D(k,j).
\]
The local boundary chain is
\[
\begin{aligned}
D(i-1,a-2)&-H(i-1,a-1)-U(i-1,a-1)\\
&-V(i,a-1)-D(i,a-1)-G(i,a-1)-U(i,a-1)\\
&-V(i+1,a-1)-D(i+1,a-1)-H(i+1,a)-U(i+1,a).
\end{aligned}
\tag{18}
\]
Thus the connector between the two horizontal row-boundary edges is exactly \(V(i,a-1),G(i,a-1),V(i+1,a-1)\): two vertical crossing edges and one diagonal crossing edge. Ordinary row transitions have only one \(V\)-edge connector. The chain (18) has no branch or cycle; the endpoint horizontal edges continue into the adjacent ordinary connectors. This is the local combinatorial reason the bent cut is a simple dual separator.

Equations (16)–(18) settle the cap-area and path-topology boundary accounting. They do **not** by themselves give the local strip equation at the kink: the row equation (1) is derived for a single straight-column chart, whereas (18) is a three-edge connector. The hybrid residuals (8)–(12) quantify the defect of the simplest piecewise row substitution, but are not yet the true three-edge connector flux law. Deriving that law, including its local corner contribution, remains part of the proof obligation; no corner term is silently set to zero in the strip equations.

## Exact averaged strip equation for the V-G-V connector

The two adjacent-column row equations can be averaged without replacing either chart by the invalid hybrid profile. For any row quantity \(x\), write
\[
\bar x=\frac{x(i)+x(i+1)}2,\qquad
\delta x=x(i+1)-x(i).
\]
Averaging (1) at columns \(i,i+1\), and using the product identity (13), gives the exact equation
\[
\Delta_i^2\bar q_j(i)+\bar\alpha_j(i)\Delta_j^2\bar q_j(i)
=\bar F_j(i)-\bar F_{j-1}(i)
-\frac{\delta\alpha_j(i)\,
\delta(\Delta_j^2q_j)(i)}4.
\tag{22}
\]
Here \(\bar q_j(i)=(q_j(i)+q_j(i+1))/2\) and
\(\bar\alpha_j(i)=(\alpha_j(i)+\alpha_j(i+1))/2\). The last term is an exact coefficient/curvature covariance, not an error estimate.

For two actual charts, subtracting their averaged equations gives
\[
\begin{aligned}
\Delta_i^2\bar e_j+\bar\alpha_j\Delta_j^2\bar e_j
&=\overline{(F_j-\widetilde F_j)-(F_{j-1}-\widetilde F_{j-1})}\\
&\quad-(\bar\alpha_j-\overline{\widetilde\alpha}_j)
       \Delta_j^2\overline{\widetilde q}_j\\
&\quad-\frac14\left[
\delta\alpha_j\,\delta(\Delta_j^2q_j)
-\delta\widetilde\alpha_j\,\delta(\Delta_j^2\widetilde q_j)
\right].
\end{aligned}
\tag{23}
\]
This is a genuine two-column averaged strip system with no hybrid-chart seam residual. Applied at the middle rows \(a-1,a\), its two column-flux contributions are the natural algebraic counterparts of the two vertical crossings; the covariance is the candidate diagonal-corner contribution of the G edge. The exact algebraic identity (22) is proved, but the identification of its covariance with the geometric G-edge weight in the original reciprocal cell complex still needs a direct edge-area derivation. Thus (22)–(23) are the strongest current candidate for the localized V-G-V strip law, not a claim that the geometric corner calculation is finished.

The covariance estimates above bound the last term in (23) at the same absorbable scale as the other row errors. This leaves a concrete path: prove the averaged maximum-principle contraction from (23), use (19)–(21) to eliminate the alternating internal-row mode, and separately account for the two terminal parent-side cells and the pointwise top slope.



## Agent20 rowwise quadratic interpolation commutator

For an ordinary row cell, keep both incident clip variables:
\[
K=2XY-c_+^2-c_-^2.
\]
Interpolate the four cut variables linearly between two adjacent column states, and write ΔX, ΔY, Δc_+, Δc_- for their endpoint differences. The exact quadratic interpolation law is
\[
K(t)=(1-t)K(0)+tK(1)-t(1-t)W,\qquad
W=2\Delta X\Delta Y-(\Delta c_+)^2-(\Delta c_-)^2. \tag{24}
\]
This is the local row commutator, with both incident clip-square contributions retained. At a V-G-V seam, the two clips are attached to the two sides of the connector; neither square can be dropped when forming a one-sided interpolant. The integer-scaled identity is kernel-checked by \`row_area_interpolation_scaled\` in [EvenHeightTopBoundary20.lean](../sims/EvenHeightTopBoundary20.lean).

The identity is algebraic and exact for the row formula. It does **not** by itself identify W with the Euclidean area of the diagonal G-edge cell; that geometric identification remains a separate proof obligation. Its immediate use is to show exactly which deterministic forcing must be retained in any interpolated row equation, rather than silently treating the interpolant as an actual chart.


## Agent20: admissible rowwise interpolation must be endpoint-near

For a row with positive quadratic commutator W, the exact interpolation law gives
\[
K(t)=(1-t)K(0)+tK(1)-t(1-t)W.
\]
If both endpoint areas and the interpolated row area are all required to lie in [A,A+D], then the chord is at most A+D while K(t)>=A. Consequently t(1-t)W<=D. Since max(t,1-t)>=1/2, this forces
\[
\min(t,1-t)\le \frac{2D}{W}. \tag{25}
\]
The integer-scaled form is kernel-checked by rowwise_parameter_near_endpoint in EvenHeightTopBoundary20.lean.

For the bottom row, A137's W_0>=4A/H^2 and A/H^2->infinity imply that every admissible rowwise interpolant must choose one endpoint up to o(1); it cannot use a near-midpoint parameter. This gives a structural reason the bent cut is a rowwise step with a localized V-G-V transition, rather than a globally interpolated chart. It does not identify the G-edge's Euclidean area; that remains the local geometric proof obligation.


## Agent20 candidate: recover the actual difference from the exact averaged strip equation

The near-midpoint obstruction above does not invalidate the averaged equation (23): the average is used only as an algebraic unknown, not as an admissible partition chart, and its covariance term is retained. This distinction offers a way to remove the alternating mode.

Write \(e_j(i)=q_j(i)-\widetilde q_j(i)\), \(m_j(i)=e_j(i)+e_j(i+1)=2\bar e_j(i)\), \(E=\max|e_j(i)|\), and \(M=\max|\Delta_i e_j(i)|\). The exact unaveraged difference equation (14) gives, using \(M\le2E\) and the cap bound,
\[
|\Delta_i^2 e_j|\le C_D\left(\frac Dn+\frac Er\right). \tag{26}
\]
The top-boundary closure from A16/A137 and the cap estimate (15) give
\[
E_h\le C_D\left(\frac{Dh^2}{n}+\frac{p^3E}{r}+\frac{p^7E}{r^2}\right). \tag{27}
\]
Here \(E_h\) is the top pair-sum error, and \(p=n^{o(1)}\).

Discrete smoothing of (26), over \(k=\lfloor\sqrt r\rfloor\) columns, yields on a shrunken central block
\[
M_1\le \frac{2E}{k}+kC_D\left(\frac Dn+\frac Er\right)
\le C_D\left(\frac E{\sqrt r}+\frac{\sqrt rD}{n}\right). \tag{28}
\]
In the exact averaged equation (23), the flux difference is therefore bounded by \(C_D(D/n+M_1/r+(E+E_h)/r^2)\). The coefficient mismatch and, crucially, the retained covariance
\[
\frac14\bigl(\delta\alpha_j\,\delta\kappa_j-
\delta\widetilde\alpha_j\,\delta\widetilde\kappa_j\bigr)
=\frac14\bigl((\delta\alpha_j-\delta\widetilde\alpha_j)\delta\kappa_j+
\delta\widetilde\alpha_j\,\delta(\kappa_j-\widetilde\kappa_j)\bigr)
\]
are bounded at the absorbable scale \(C_Dp^{10}E/r^2\). More explicitly, the bounds required for this estimate are \(|\delta\alpha_j|+|\delta\widetilde\alpha_j|\le C_Dp^3/r^2\), \(|\delta\alpha_j-\delta\widetilde\alpha_j|\le C_Dp^3E/(nr)\), \(|\delta\kappa_j|\le C_Dp^6n/r^2\), and \(|\delta\kappa_j-\delta\widetilde\kappa_j|\le C_DE\); provided these bounds hold uniformly on the central block, the displayed decomposition gives \(O_D(p^9E/r^3+p^3E/r^2)\), absorbed by \(O_D(p^{10}E/r^2)\). The required coefficient bounds follow by differentiating \(\alpha=A/(2YY')\): use \(Y,Y'\asymp n/h\), \(|\delta_iY|+|\delta_iY'|\le p n/r\), \(|Y-\widetilde Y|\le2E\), and \(|\delta_iY-\delta_i\widetilde Y|\le2M_1\). For \(\kappa=\Delta_j^2q\), use \(|\delta_i\kappa|\le p^6n/r^2\) and \(|\delta_i\kappa-\delta_i\widetilde\kappa|\le8E\), the latter from \(\delta_i e\) and its second vertical difference. These are the precise local bounds to check against the definitions in (14). Thus the averaged source obeys
\[
S\le C_D\left(\frac{pD}{n}+\frac{pM_1}{r}+\frac{p^{10}E}{r^2}\right). \tag{29}
\]

For completeness, put \(a_0=c_Dh^2/r\), \(v_j=j(h-j)/2\), and \(w_j=1+j(h-j)/h^2\). Then \(\Delta_j^2v=-1\), \(\Delta_j^2w=-2/h^2\), and \(1\le w_j\le5/4\). For \(\lambda=c'_D/\sqrt r\) sufficiently small, \(g_i=e^{-\lambda(i-L)}\) satisfies \((\Delta_i^2+\bar\alpha_j\Delta_j^2)(g_iw_j)\le0\), since \(2(\cosh\lambda-1)w_j\le2a_0/h^2\). The vertical barrier \((S/a_0)v_j\) has operator value at most \(-S\). Adding the top constant \(E_h\) and the two lateral barriers \(E e^{-\lambda(i-L)}w_j\), \(E e^{-\lambda(R-i)}w_j\) gives the maximum-principle estimate. In particular, at distance \(L_0\) from the lateral boundaries, the exponential contribution is \(O(Ee^{-c_D L_0/\sqrt r})\). Thus
\[
\bar E\le E_h+C_DrS+E n^{-N}
\le C_D\left(\frac E{\sqrt r}+\frac{rD}{n}\right). \tag{30}
\]
The exact integer identity
\[
\Delta_i^2e_j(i)=m_j(i)+m_j(i-1)-4e_j(i) \tag{31}
\]
then recovers the actual error from the pair-sum error. Substituting (14) into (31), and using \(\alpha'_j=O(h^2/r)\), yields
\[
E_{\rm new}\le \bar E+C_D\left(\frac{h^2E}{r}+\frac Dn+\frac{M_1}{r}+\frac E{r^2}\right)
\le C_D\left(\frac E{\sqrt r}+\frac{rD}{n}\right). \tag{32}
\]
The terms \(p^{10}E/r\) and \(h^2E/r\) are absorbed into \(E/\sqrt r\) because \(p=n^{o(1)}\), \(h=n^{o(1)}\), and \(r\ge n^\kappa\); \(Dh^2/n\) and \(\sqrt rD/n\) are absorbed into \(rD/n\).

Starting from \(E_0=O(\widetilde{n/r})\), iteration on nested central blocks gives
\[
E_s\le C_D^sp^s\left(\frac{n}{r^{1+s/2}}+\frac{rD}{n}\right)=o(1)
\]
for a fixed \(s\) with \(\kappa(1+s/2)>1\), provided \(rD/n=o(1)\). Since the cut differences are integers, this would force equality on the final central block; A16's top-boundary estimate then identifies the top slopes as well.

**Audit status:** this is a candidate contraction, not yet promoted to an established result. The algebraic pair-sum identity (31) is kernel-checked as \`second_difference_from_adjacent_sums\`. An independent audit is still needed for the uniform covariance bound in (29), the precise top-boundary indexing in (27), and preservation of the central-block margins through the fixed iteration. No original-problem solution count change is claimed until those points are checked.

## Formal and computational evidence

- The Lean file EvenHeightBentSeam10.lean contains 19 strict kernel-checked declarations for the hybrid height/drop identities, the single seam flux-numerator formula, longitudinal/transverse seam identities, the two linear residual decompositions, and the exact adjacent-column product/square covariance identities, and the homogeneous D=0 residual values 0, +5/3, and -5/3. It compiles with Lean 4.36.0-rc2, --trust=0, warnings-as-errors, and no sorry.
- The Python file check_even_height_bent_seam10.py checks the exact rational formulas (3)–(10) on 52,800 seeded instances, with positive row heights and arbitrary integer defects, including exact covariance identities and bounds. It also checks the exact averaged strip equation (22) on every seeded instance and reproduces the homogeneous \(D=0\) seam residuals \(+5/3\) and \(-5/3\). These are algebraic checks, not evidence for the asymptotic bounds needed in the contraction.

**Status:** exact central-kink algebra established; naive hybridization has an exact local obstruction; control of the seam source and the even-height contraction remain open. No original-problem solution count change.
