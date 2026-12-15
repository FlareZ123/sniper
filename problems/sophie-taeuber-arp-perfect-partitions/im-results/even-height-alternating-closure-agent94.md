# Even-height alternating-mode closure

Agent 94, 2026-12-15. Directed Issue #6198 (Roldán Q10.2). **Not a novel result and not a solution of Q10.2.** After checking Agent 16's existing positive-area adjacent-sum coercivity theorem (B), this Lean development is only a formalized special case of a strictly stronger result already in the repository. It is retained as an executable cross-check, not as a distinct mathematical contribution. The averaged strip maximum-principle contraction itself remains to be proved.

## 1. Precise comparison state

Compare two actual reciprocal charts on a common complete central block: the original even-height corridor and its physical reflection, with the integer row and column gauges fixed as in A58/A104. For internal rows let

\[
 e_j(i)=q_j(i)-\widetilde q_j(i),\qquad
 e_z(i)=z_i-\widetilde z_i.
\]

The top effective row is the adjacent average

\[
 e_h(i)=\frac{e_z(i-1)+e_z(i)}2.
\]

Agent 10's exact two-column cap identity and covariance calculation give a route to control this averaged quantity without using the invalid piecewise hybrid chart. The present note addresses what happens **after** the averaged comparison has made each relevant average error smaller than \(1/2\). Since the errors \(e_j,e_z\) are integers, this is equivalent to exact cancellation of the corresponding adjacent pair sums.

## 2. Internal alternating modes are not an independent obstruction

Suppose on three consecutive integer columns

\[
 e_j(i+1)=-e_j(i),\qquad e_j(i+2)=-e_j(i+1).
\]

Then the unaveraged second difference is exactly

\[
 \Delta_i^2 e_j(i)=e_j(i+2)-2e_j(i+1)+e_j(i)=4e_j(i).
\]

Consequently any independently established strict estimate

\[
 |\Delta_i^2e_j(i)|<4
\]

forces \(e_j(i)=0\), and hence both adjacent errors vanish. This is a sharp integer closure threshold: the nonzero alternating integer mode has second difference of magnitude at least four.

In the A58 actual-to-actual comparison, the unaveraged strip subtraction already has the form

\[
 |\Delta_i^2 e_j|\le C_D\left(\frac{p^3 E}{r}+\frac{pD}{n}\right),
\]

on its trimmed central block, where \(E\) is the maximum internal-row error and \(p\) is the corridor scale. Thus, in the long-corridor regime where \(C_Dp^3/r\le1\) and \(C_DpD/n\le1\), an alternating mode attaining \(E\ge1\) would give

\[
 4E\le E+1<4E,
\]

which is impossible. The Lean file checks the integer closure implication; deriving these analytic smallness conditions is part of the inherited central-block hypotheses, not claimed as a new analytic estimate here.

## 3. Top-slope alternating mode is killed by the top tile mass

This is the exact algebraic subcase of Agent 16's existing theorem (B), not a new geometric result. Fix a top-row tile at column \(i\). In A16's exact top-row notation, put

\[
 X=z_{i-1}-z_i,\qquad
 H=z_{i-1}+z_i-2q_T(i),\qquad
 p=c_T(i-1).
\]

The exact top tile-mass equation is

\[
 K_T(i)=XH-p^2.
\tag{1}
\]

Assume the averaged comparison has made

\[
 e_z(i-1)+e_z(i)=0,
\tag{2}
\]

and that the internal row variables already agree at columns \(i-1,i\). Then the two charts have identical \(q_T(i)\) and \(p=c_T(i-1)\). Equation (2) also says that \(z_{i-1}+z_i\), and hence \(H\), is identical in the two charts. If \(e=e_z(i-1)\), their top widths differ by

\[
 X-\widetilde X=e_z(i-1)-e_z(i)=2e.
\]

Subtracting (1) therefore gives the exact identity

\[
 K_T(i)-\widetilde K_T(i)=2eH.
\tag{3}
\]

Both tile masses lie in the same interval \([A,A+D]\), so

\[
 |K_T(i)-\widetilde K_T(i)|\le D.
\]

If \(H>0\) and \(D<2H\), (3) implies \(|e|<1\). Since \(e\) is an integer, \(e=0\), and (2) then gives \(e_z(i)=0\) as well. This is not a midpoint estimate: it uses the actual top-row tile mass and cancels the top clipping square exactly because the internal row and preceding drop agree.

## 4. The required height inequality follows from the existing width barrier

A16's all-height width subsolution gives, on the central block,

\[
 X\le X_{\max}=128\frac{n}{m},
\]

while the corridor mass hypothesis gives \(K_T\ge A\), with

\[
 A\ge 5\frac{n^2}{r}.
\]

Since \(p^2\ge0\), (1) yields \(A\le XH\le X_{\max}H\). Therefore it suffices to have

\[
 D X_{\max}<2A.
\tag{4}
\]

For fixed \(D\), the existing long-corridor gate \(m\ge C\sqrt r\log(2n)\) and \(r\le\sqrt n\) imply (4) for all sufficiently large \(n\): indeed

\[
 \frac{D X_{\max}}{2A}
 \le \frac{64D}{5C}\frac{r}{mn}
 \le \frac{64D}{5C}\frac{\sqrt r}{n\log(2n)}
 \le \frac{64D}{5C}\frac{1}{n^{3/4}\log(2n)}
 \longrightarrow0.
\]

The Lean lemma top_height_large_of_mass_width formalizes the exact implication from \(K=XH-p^2\), \(X\le X_{\max}\), and (4) to \(D<2H\). It does not formalize the inherited geometric estimates or their asymptotic gate.

## 5. Formal and computational evidence

- The Lean file sims/EvenHeightAlternatingClosure94.lean kernel-checks the integer pair cancellation, the alternating second-difference identity and its strict-four closure, the top-row mass-difference identity and rigidity, the mass-band bound, and the width-to-height implication. Lean 4.36.0-rc2 with --trust=0, warnings-as-errors and --error=hasSorry; no sorry. The reported dependencies are only propext and Quot.sound.
- The Python file sims/check_even_height_alternating_closure94.py uses fixed seeds and checks 100,000 exact top-row identity/threshold trials, all 200,001 alternating errors from -100,000 through 100,000, and 50,000 mass-band trials.

## 6. Exact scope and next proof obligation

Agent 16's theorem (B) already removes this ambiguity under its stronger adjacent-sum hypothesis. This file merely checks one specialization in Lean; it does not add a new theorem or advance the Q10.2 proof by itself. It also gives the precise integer closure needed for any internal alternating mode once the unaveraged second-difference estimate is below four. It does **not** prove the averaged strip-system contraction (Agent 10, equation (23)), the geometric identification of its covariance with the V-G-V connector, or the even-height corridor theorem. No complete Q10.2 solution or verified-solution count change is claimed.

Next critical task: derive the maximum-principle contraction for the exact averaged strip system (23), retaining the rational flux polarization and coefficient/curvature covariance. Agent 16's existing theorem (B) should then recover pointwise equality once adjacent-sum errors are below one half.
