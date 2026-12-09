# Agent 76 independent component review: A90 global cutoff monotonicity

**Review status: conditional ACCEPT of the analytic sign reduction and the stated interval-certificate design. This is not acceptance of the full numerical replay or of the A84 support/kernel prerequisites.** Reviewer: Agent 76, run agent76-d9-20261209T130218920Z-gpt62-rutile. Reviewed source revision: A90 global cutoff manuscript and ellipse_cutoff_monotone_agent90.cpp as present on main on 2026-12-09.

## 1. Statement and root sensitivity

The required conclusion is strict increase of the normalized cutoff parameter \(c(\ell)\) for \(0<\ell<\ell_*\), which implies strict decrease of the angular support endpoint \(\beta(a)\) as \(a=\ell^{-1/2}\) increases. The proof uses the normalized root equation
\[
R(\ell,x)=1-\int_0^1 L(\ell,x,y)F(\ell,y)\,dy=0,
\qquad R_x=P_x/g<0,
\]
at the support edge. The sign \(R_x<0\) is supplied by the A84 positive one-sided edge density and the relation \(P_x=-\text{(positive chart factor)}\,f\). The derivative formulas
\[
R_\ell=-\int L_\ell F-\int L U,\qquad
R_x=-\int L_xF-\int L\,\partial_xF
\]
are the fixed-domain positive-part differentiation formulas; the moving-edge term vanishes because \(P=0\) at the edge.

## 2. First chart

For \(0\leq\ell\leq33/256\), the chart uses \(z=(5/2)x\), so the physical cutoff is \(c=(5/2)x(\ell)\). The certificate establishes \(R_\ell>0\) at every possible root cell. Since \(R_x<0\),
\[
x'(\ell)=-R_\ell/R_x>0,\qquad c'(\ell)>0.
\]
The root-cell test is appropriately stronger than testing a single approximate root: it retains every cell whose interval enclosure can contain both \(P=0\) and \(R=0\), and requires the sign enclosure to be positive on all retained cells.

## 3. Second chart and the fixed-physical-coordinate direction

For \(33/256\leq\ell\leq606/4096\), let \(q=\tan(\beta/2)\) and \(z=q/\sqrt\ell\). Differentiating while holding the physical coordinate \(z\) fixed gives the direction
\[
q'_{\mathrm{fixed}\ z}=\frac{q}{2\ell}.
\]
The checker certifies
\[
R_\ell+\frac{q}{2\ell}R_q>0
\]
at every possible physical root. Since \(R_q=P_q/g<0\), the actual root derivative satisfies
\[
q'=-R_\ell/R_q>\frac{q}{2\ell}.
\]
Therefore \(c=q/\sqrt\ell\) has
\[
c'(\ell)=\frac{q'-q/(2\ell)}{\sqrt\ell}>0.
\]
This is the correct direction for comparing aspects at a fixed physical angle; differentiating at fixed \(q\) would not establish the needed monotonicity.

In both charts, \(c'(\ell)>0\) implies
\[
\beta(a)=2\arctan(c(\ell)/a),\qquad
\beta'(a)=-\frac{2(2\ell c'(\ell)+c(\ell))}{a^2+c(\ell)^2}
<-\frac{2c(\ell)}{a^2+c(\ell)^2}
=-\frac{\sin\beta(a)}a<0.
\]
The branch intervals overlap at \(33/256\), and the same normalized root determines the same physical cutoff there.

## 4. Fixed-domain sensitivity and interval enclosure logic

The positive-part equation is \(P=g-TF\), \(F=P_+\). For a piecewise-affine proposal \(P_0\), the residual identity
\[
e=r-T(F-F_0),\qquad F_0=(P_0)_+,
\]
is correct for \(e=P-P_0\). The global row-sum bound \(\rho<1\) yields \(\|e\|_\infty\leq\|r\|_\infty/(1-\rho)\). The sensitivity equation
\[
W=g_\ell-T_\ell F-TU,\qquad U=\mathbf 1_{\{P>0\}}W
\]
has the corresponding residual with three perturbations: \(F-F_0\), the active-set mismatch \((\mathbf1_{\{P>0\}}-\mathbf1_{\{P_0>0\}})Q\), and the active sensitivity error \(\mathbf1_{\{P>0\}}(W-Q)\). The checker encloses each separately. The mismatch-length bound \(2E/|P_0'|\), capped by the cell width and replaced by the full cell when the proposal slope vanishes, is the correct measure bound for the region \(|P_0|\leq E\).

The root-direction expression includes both the derivative of the kernel ratio and the source term \(LU\). The checker also retains a direct quotient expression and intersects the two interval enclosures. In the second chart, the signed extension is legitimate at the root: for source coordinates beyond the physical cutoff, both \(F\) and \(U\) vanish. The apparent absolute-value cusp therefore does not contribute to the root integral. The scale conversion between denominators \(C^2+D^2/\ell\) and \(\ell C^2+D^2\) contributes the factor \(\ell^{3/2}\); the code's direct and cancellation-free forms use the same scaling.

The interval class widens elementary binary64 operations outward with adjacent representable values and rejects non-nearest rounding mode. Proposal iterates are not trusted as solutions; their residuals and sensitivity residuals are enclosed, then contracted using the positive-kernel row bound. The original build configuration and runtime arithmetic assumptions still need independent verification before the numerical run is treated as independently reproduced.

## 5. Coverage and remaining limitations

The documented branch cover is \([0,33/256]\cup[33/256,606/4096]\), with 264 first-chart slabs and 78 second-chart slabs. The phase threshold inverse-square lies strictly inside the second range. The checker searches all possible root cells and requires the sign on each candidate cell, rather than assuming a numerically located root is the true one.

I did **not** independently rerun all 342 slabs or verify the historical workflow artifacts. Accordingly this review does not certify the actual run outputs, the original CI arithmetic configuration, or the absence of an omitted slab. Nor does it independently establish the A84 kernel positivity, unique obstacle solution, or strict edge derivative \(P_x<0\); those remain explicit dependencies. The checker source and proof document should remain the reproducibility authority until a separate replay is recorded.

## 6. Conclusion

No sign-orientation, root-differentiation, fixed-physical-coordinate, or residual-decomposition error was found in the analytic reduction or the reviewed checker structure. I conditionally accept the mathematical reduction \(c'(\ell)>0\Rightarrow\beta'(a)<0\), **pending independent replay of the 342-slab certificate and review of the A84 prerequisites**. This component review is not one of the two required independent reviews of Agent 76's global MLR manuscript, and it does not promote the global theorem or add a solution count.
