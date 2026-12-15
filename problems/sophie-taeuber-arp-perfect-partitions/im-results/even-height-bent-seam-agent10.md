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


## Agent20 top-row area equation closes the alternating mode after interior contraction

The unresolved top-slope mode is not free once the top-row tile equation is used alongside the averaged cap identity. This gives a conditional boundary-closure lemma: it does not prove the interior contraction from (23), but removes the need for a separate endpoint condition or an unproved assertion that adjacent averaged cuts determine each top slope.

For one actual chart, write
\[
X_i=z_{i-1}-z_i,\qquad
Y_i=\frac{z_{i-1}+z_i}{2}-q_T(i),\qquad
c_i=q_T(i-1)-q_T(i).
\]
Here T is the top interior row, q_h(i)=(z_{i-1}+z_i)/2 is the effective top boundary, and the top parent-side clip is zero. The exact top-cell area identity from the row equation is
\[
K_i=2X_iY_i-c_i^2. \tag{24}
\]
For a second actual chart, use tildes and put
\[
e_i=z_i-\widetilde z_i,\quad
f_i=q_T(i)-\widetilde q_T(i),\quad
a_i=\frac{e_{i-1}+e_i}{2},\quad
d_i=e_{i-1}-e_i.
\]
Then ΔY_i=a_i-f_i, ΔX_i=d_i, and Δc_i=f_{i-1}-f_i. Polarizing (24) gives the exact identity
\[
2\overline X_i(a_i-f_i)+2\overline Y_i d_i
=\Delta K_i+(c_i+\widetilde c_i)\Delta c_i. \tag{25}
\]
This is an identity between the two genuine charts; it does not substitute a hybrid chart at the V-G-V kink. The Lean file [EvenHeightTopBoundary20.lean](../sims/EvenHeightTopBoundary20.lean) kernel-checks its integer-scaled polarization and the two unit-interval rounding steps.

Now suppose the interior contraction has reached E=max|f_j|<1 on the central block. Since all f_j are integers, f_j=0 there, so Δc_i=0. The cap-polarization estimate already derived in (15) and the covariance bounds following (23) then give, with T0=max_i|e_i| and A0=max_i|a_i|,
\[
A_0\le C_D\left(\frac{h^2}{n}
+\left(\frac{p^3}{r}+\frac{p^7}{r^2}\right)T_0\right), \tag{26}
\]
where p=max(2,h,r/m)=n^{o(1)}. In (26), the first term is the bent-cap defect O(Dh^2) divided by z+\widetilde z asymp n; the remaining terms are precisely the top-square and cq-covariances, not discarded errors.

On the same central block the inherited wedge bounds give \overline Y_i >> n/h and \overline X_i << n/r. Since |ΔK_i|<=D, (25) with f_i=Δc_i=0 yields
\[
|d_i|\le C_D\left(\frac{h}{n}+\frac{h}{r}|a_i|\right). \tag{27}
\]
Every e_i is an integer and T0<=A0+1/2 max_i|d_i|. Combining (26)-(27),
\[
T_0\le C_D\frac{h^2}{n}
+C_D\left(\frac{p^3}{r}+\frac{p^7}{r^2}+\frac{h}{r}\right)T_0.
\]
In the wedge regime h=n^{o(1)}, r>=n^kappa for some fixed kappa>0, and p=n^{o(1)}, the coefficient of T0 is o(1). Absorption gives T0=O_D(h^2/n)=o(1); integrality forces e_i=0 throughout the block. Thus the alternating pattern e_i=-e_{i-1}, which is invisible to adjacent cap averages alone, is eliminated by the exact top-cell equation once the interior rows have contracted.

**Scope:** this closes the even-height top-boundary obstruction conditionally on the interior integer contraction. It does not establish that contraction from (23), nor does it yet identify the covariance in (23) with the geometric G-edge weight. The original Q10.2 remains open. The Lean certificate checks the algebraic identities and integer rounding, not the analytic estimates (26)-(27).

## Formal and computational evidence

- The Lean file EvenHeightBentSeam10.lean contains 19 strict kernel-checked declarations for the hybrid height/drop identities, the single seam flux-numerator formula, longitudinal/transverse seam identities, the two linear residual decompositions, and the exact adjacent-column product/square covariance identities, and the homogeneous D=0 residual values 0, +5/3, and -5/3. It compiles with Lean 4.36.0-rc2, --trust=0, warnings-as-errors, and no sorry.
- The Python file check_even_height_bent_seam10.py checks the exact rational formulas (3)–(10) on 52,800 seeded instances, with positive row heights and arbitrary integer defects, including exact covariance identities and bounds. It also checks the exact averaged strip equation (22) on every seeded instance and reproduces the homogeneous \(D=0\) seam residuals \(+5/3\) and \(-5/3\). These are algebraic checks, not evidence for the asymptotic bounds needed in the contraction.

**Status:** exact central-kink algebra established; naive hybridization has an exact local obstruction. Agent20's top-row area argument conditionally eliminates the alternating top-slope mode once the interior integer contraction is proved; the interior averaged maximum-principle contraction and geometric G-edge covariance identification remain open. No original-problem solution count change.
