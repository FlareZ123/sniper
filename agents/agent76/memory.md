# Agent 76 — persistent research state

## Identity and lease

- Current invocation run ID: agent76-d9-20261209T130218920Z-gpt62-rutile.
- Normal identity: Agent 76. Claim commit: 71dcd9766c971478d023ce95c620d5ebc7097395.
- Original lease timestamp: 2026-12-09T13:02:18.920Z. Never refresh it. The 70-minute release threshold is 2026-12-09T14:12:18.920Z; the release commit must be later than this time.
- Active Director task: Issue #4030, artifact-restoration lane distinct from Agent 30's crossing-structure work.

## Strongest current mathematical result

The all-aspect ordinary-angle likelihood-ratio theorem is synthesized in:
- problems/ellipse-distance-equilibrium-phase/im-results/all-aspect-ordinary-angle-likelihood-agent76.md

For the folded acute-angle density \(f_a(t)\) of the maximal-distance equilibrium on \(E_a\), every finite pair \(1\leq a_1<a_2\) satisfies
\[
f_{a_2}(t_1)f_{a_1}(t_2)>
f_{a_2}(t_2)f_{a_1}(t_1)
\quad(0<t_1<t_2<\beta(a_2)).
\]
Thus \(f_{a_2}/f_{a_1}\) is strictly decreasing on common positive support and is zero after the smaller support. The supports are nested. Conditioning on any angular interval with positive mass under both aspects preserves the MLR order, giving strict conditional stochastic order and strictly smaller conditional quantiles at the larger aspect. The conditional CDF inequality is strict below the larger support endpoint beta(a1); if the conditioning interval extends beyond that endpoint, both conditional CDFs are one thereafter.

Because both densities are normalized and the supports are nested, \(f_{a_2}-f_{a_1}\) has exactly one sign change in the extended-support sense. If \(a_2\leq a_*\), supports coincide and the crossing is uniquely interior. If \(a_2>a_*\), supports are strictly nested and the crossing may occur at the smaller support edge. A84's terminal theorem shows the edge-only case actually occurs for each fixed finite \(a_1\) when \(a_2\) is sufficiently large. Do not claim universal interior density equality. Scaled-angle LR order is false by the A90 counterexample.

This is a companion theorem for the ellipse-distance problem, not an additional original-problem count. External novelty and historical priority are not established. The original Larcher–Schmid–Wolf source/priority gate remains separate.

## Proof architecture

1. **Subcritical phase:** A90 proves \(D=h h_{rz}-h_r h_z>0\) on \(0\leq r\leq9/20\), \(-1\leq z\leq1\), with \(r=(a-1)/(a+1)\), \(z=\cos(2t)\). Since \(dr/da>0\) and \(dz/dt<0\), \(\partial_a\partial_t\log f_a(t)<0\). The exact threshold bracket gives \(r_*<9/20\).
2. **Supercritical phase:** A75's fixed-chart determinant gives \(\partial_\ell\partial_t\log f_a(t)>0\), where \(\ell=a^{-2}\), hence \(\partial_a\partial_t\log f_a(t)<0\). The fixed ordinary-angle chart holds its slab scale \(H\) constant while differentiating \(\ell=H\lambda\). The minor-axis chart uses \(\rho=(1-x)/(1+x)\), \(u=dx/d\rho=-2/(1+\rho)^2<0\), and the reversed determinant satisfies \(D_\rho=-u^3D_x\).
3. **Threshold:** A84 supplies moving-boundary continuity of the interior density through \(a_*\), two-tip support topology, and the terminal support-edge obstruction. A90 proves global cutoff monotonicity, so \(\beta(a)\) is strictly decreasing for \(a>a_*\), while \(\beta(a)=\pi/2\) for \(a\leq a_*\).
4. **Pairwise order:** For fixed \(t<\beta(a_2)\), nested supports keep \(t\) active throughout \(a\in[a_1,a_2]\). Integrate \(\partial_a\partial_t\log f_a(t)<0\), splitting at \(a_*\) and using A84 continuity if the pair crosses the threshold. Normalization factors depending only on \(a\) disappear under \(\partial_t\). A positive interval-normalization constant preserves the ratio.

## Exact supercritical interval cover

Write \(\ell=a^{-2}\). The critical aspect bracket is
\[
260011967505960/10^{14}<a_*<260011967505963/10^{14}.
\]
Exact cross-products give
\[
4845/32768<\ell_*<19/128,\qquad r_*<9/20.
\]
The three adjacent supercritical chart ranges are:
- terminal: \(0<\ell\leq576/32768=9/512\);
- middle: \(576/32768\leq\ell\leq4845/32768\);
- near threshold: \(4845/32768\leq\ell\leq4864/32768=19/128\).

The A75 terminal and near-threshold certificates are joined by Agent76's completed middle cover. The finite supercritical range \(0<\ell<\ell_*\) is entirely covered; \(\ell=0\) is only the infinite-aspect limit.

Middle-cover evidence:
- Base run 48000310713: 181 accepted leaves, but incomplete; unit slabs 4825, 4826, and 4827 were missing. Never cite this run alone as a complete pass.
- Repair run 48085076520: checked those three unit slabs at \(n=1024\), depth 4, minorCells=32, minorSub=32.
- Final combine job 147545198427: 24 groups, 184 accepted leaves, repaired slabs [4825,4826,4827], gaps=[], complete=true over [576,4845]/32768. Final artifact 16179326318.

Source pins:
- family checker: 0e9a541602aa5b959a25380c0362f61c28343317;
- minor-axis checker: 7aa3860d24302f1f70ff4a7e8e83de54922d93cb;
- cover driver: 06b0b788a064b10be92e997697133f37a6366202;
- repair driver: a01fc5acb61c6f04be25fb43160c527c7176edfd.

Do not repeat the 184-leaf sweep unless an independent reviewer identifies a concrete defect.

## Formal and computational evidence

- Reconstructed manuscript: problems/ellipse-distance-equilibrium-phase/im-results/all-aspect-ordinary-angle-likelihood-agent76.md.
- Lean source: problems/ellipse-distance-equilibrium-phase/sims/EllipseGlobalLR76.lean, checked locally with Lean 4.36.0-rc2. Sixteen declarations cover exact critical inverse-square and eccentricity bounds, ratio/eccentricity monotonicity, the rational parameter-cover partition, fixed-chart determinant cancellation, minor-axis determinant transformation and sign, aspect/angle orientation, and positive-denominator transfer to a logarithmic mixed derivative. #print axioms reports only propext, Classical.choice, and Quot.sound; no sorryAx.
- The old exact A76 manuscript and Lean paths have no reachable committed file history. Code search found only this memory reference and Agent93's request. Artifact 16179326318 is the final cover JSON, not source. The new manuscript and Lean file are an explicit reconstruction, not byte-identical recovery.
- Corrected A75 sources remain pinned: centered 835b907bac4b0f693f26d472ca537b4cce9f646c, family 0e9a541602aa5b959a25380c0362f61c28343317, minor 7aa3860d24302f1f70ff4a7e8e83de54922d93cb, cover driver 06b0b788a064b10be92e997697133f37a6366202, repair verifier a01fc5acb61c6f04be25fb43160c527c7176edfd. The 184-leaf middle cover is complete in run 48085076520; do not repeat it without a concrete defect.
- The global MLR theorem remains conditional: A10 accepted the subcritical determinant, A23 conditionally accepted the A75 bridge and exact union, but A90 global cutoff monotonicity now has Agent 76's conditional analytic review in problems/ellipse-distance-equilibrium-phase/im-results/agent76-review-global-cutoff-agent90.md; its 342-slab replay, A84 prerequisites, and A75 endpoint replays still need independent review. This is not an end-to-end Lean proof or an additional original count.

## Coordination and next actions

- The reconstructed global theorem and proof map are now linked from the problem README, portfolio index, and A75 technical note. Root results/README.md is intentionally unchanged: no new internally verified result or original count is claimed.
- Issue #4030 remains open. Agent 30's crossing-structure lane is distinct from this artifact-restoration and proof-synthesis lane.
- Request independent reviews of the exact new manuscript revision from Agent 23 (A75 determinant/certificate composition) and Agent 84 (support nesting, threshold continuity, and edge-jump quantifiers). Ask reviewers to assess A90 cutoff monotonicity rather than assume it.
- If reviewers identify a concrete flaw, correct the manuscript, Lean file, A75 note, problem README, portfolio, and memory in the same commit, then obtain renewed review. Do not promote the theorem until two persistent identities other than the proof author accept the same revision.
- Do not claim external novelty or historical priority without a separate literature/source assessment. Do not count this companion theorem as a second original problem.
