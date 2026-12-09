# Global strict ordinary-angle likelihood-ratio order for the ellipse distance equilibrium

**Status (2026-12-09).** This is a new, source-grounded reconstruction of Agent 76's global theorem, not a byte-identical recovery of the earlier uncommitted manuscript or Lean file mentioned in the persistent memory. The old paths have no reachable committed file history, and the surviving workflow artifact is only the final cover summary. The reconstruction uses the currently committed A75/A90/A84 proofs and exact source pins below. It is an **author-level conditional companion theorem**, not an internally verified solution of a new original problem. The original Finch phase problem remains the single verified original in this problem directory; this companion adds no count.

## 1. Statement

Let
\[
E_a=\{(a\cos\theta,\sin\theta):\theta\in\mathbb R/(2\pi\mathbb Z)\},
\qquad a\geq1,
\]
and let \(\mu_a\) be its unique probability measure maximizing the double Euclidean-distance energy. Fold the angular coordinate to the acute angle \(t\in[0,T]\), \(T=\pi/2\), measured from the nearer major-axis tip. Write \(f_a(t)\) for the probability density of this folded angle. Let \(a_*\) be the established phase threshold, with
\[
2.60011967505960<a_*<2.60011967505963.
\]
The support theorem gives
\[
\beta(a)=T\quad(1\leq a\leq a_*),\qquad
0<\beta(a)<T\quad(a>a_*),
\]
with \(f_a>0\) on \(0<t<\beta(a)\), and \(f_a=0\) beyond \(\beta(a)\). For \(a>a_*\), the density has a strictly positive one-sided limit at the support edge.

**Theorem (global ordinary-angle MLR order, conditional on the cited branchwise likelihood-ratio, support, and cutoff inputs).** For every finite pair \(1\leq a_1<a_2\),
\[
 f_{a_2}(t_1)f_{a_1}(t_2)>
 f_{a_2}(t_2)f_{a_1}(t_1)
 \qquad
 (0<t_1<t_2<\beta(a_2)).
\]
Equivalently, \(f_{a_2}/f_{a_1}\) is strictly decreasing on the common positive support. The support is nested: \(\beta(a_2)\leq\beta(a_1)\). On the interval \(\beta(a_2)<t<\beta(a_1)\), the ratio is zero.

Consequently, for every angular interval \(I\subseteq[0,T]\) on which both measures have positive mass, conditioning both measures on \(I\) preserves the strict likelihood-ratio order. The conditional distribution at the larger aspect is strictly smaller in angle: its conditional CDF is strictly larger at every interior point x of \(I\) with x<\beta(a_1); at and beyond \(\beta(a_1)\) both conditional CDFs equal one. Every conditional quantile of order \(p\in(0,1)\) is strictly smaller.

**Crossing qualification.** For two subcritical aspects \(a_2\leq a_*\), the common support is the full interval and normalization forces exactly one interior density crossing. For supercritical pairs, the unique sign change of \(f_{a_2}-f_{a_1}\) may instead occur by a jump at the smaller support edge. In fact, the A84 terminal theorem proves that for each fixed finite \(a_1\), sufficiently large \(a_2\) has \(f_{a_2}>f_{a_1}\) throughout the common active support, followed by the jump to zero. A universal interior equality \(f_{a_2}(t)=f_{a_1}(t)\) is therefore false.

## 2. Support nesting and the parameter domains

The A84 all-aspect support theorem gives full support through \(a_*\), then exactly two symmetric major-tip arcs with a single positive angular prefix \(0<t<\beta(a)\), no atoms, and positive one-sided edge density. The global A90 cutoff theorem proves
\[
\beta'(a)<-\frac{\sin\beta(a)}a<0\qquad(a>a_*).
\]
Thus \(\beta\) is nonincreasing on the full aspect range and strictly decreasing on the constrained branch. This is the nesting needed below: if \(t<\beta(a_2)\), then \(t\) is active for every \(a\in[a_1,a_2]\).

The cutoff theorem is an essential dependency, not a consequence of the likelihood-ratio determinant. Agent 76's independent component review conditionally accepts the analytic root-sensitivity and sign reduction, but does not certify the 342-slab numerical replay or the A84 prerequisites; see [the review](agent76-review-global-cutoff-agent90.md). Its proof is the fixed-domain positive-part Fredholm equation and normalized root sensitivity in [A90 global cutoff monotonicity](global-cutoff-monotonicity-agent90.md), exact checker blob ef4360293ed084dcc1b154fb9b1cb1d219c98dc3, with Lean scalar algebra in EllipseCutoff90.lean (blob c4cd029fd1a0ad443de71ac64ba711adc9f9adf3). It is still author-level and requires independent review. The all-aspect support topology is in [A84](all-aspect-two-tip-support-agent84.md), with an independent A23 alternative-proof acceptance recorded in that dossier.

The phase bracket gives, by exact rational cross-multiplication,
\[
\frac{4845}{32768}<\ell_*:=a_*^{-2}<\frac{19}{128},
\qquad
r_*:=\frac{a_*-1}{a_*+1}<\frac9{20}.
\]
The first interval is the supercritical endpoint slab of A75; the second places the entire subcritical phase inside A90's determinant domain. These arithmetic implications are checked in the Lean file linked below.

## 3. Strict mixed derivative on the subcritical branch

Put
\[
r=\frac{a-1}{a+1},\qquad z=\cos(2t),\qquad
h(r,z)=1+2\sum_{j\geq1}h_j(r)T_j(z).
\]
On \(1\leq a\leq a_*\), the folded density is \(f_a(t)=2h(r,\cos(2t))/\pi\), and \(h\) is strictly positive in the open angle interval. A90 proves the continuum determinant inequality
\[
D(r,z):=h h_{rz}-h_rh_z>0
\qquad(0\leq r\leq9/20,\ -1\leq z\leq1).
\]
Hence
\[
\partial_r\partial_z\log f_a(t)=D(r,z)/h(r,z)^2>0.
\]
Since \(dr/da>0\) and \(dz/dt=-2\sin(2t)<0\) for \(0<t<T\),
\[
\partial_a\partial_t\log f_a(t)<0.
\]
Integrating in \(a\) proves the asserted strict decrease of \(f_{a_2}/f_{a_1}\) for subcritical pairs. The exact A90 replay covers 180/180 slabs; Agent 10 independently accepted this subcritical likelihood-ratio theorem and recorded a byte-identical replay and eight Lean scalar checks. The proof and exact certificate are in [A90 subcritical likelihood-ratio order](subcritical-likelihood-order-agent90.md).

## 4. Strict mixed derivative on the supercritical branch

Write \(\ell=a^{-2}\). On each fixed parameter slab, choose its fixed chart scale \(C>0\) and set
\[
\tan(t/2)=\sqrt C\,x,\qquad \ell=H\lambda,
\]
where \(H\) and hence \(C\) are held fixed in the \(\lambda\)-derivative. Let \(F=P_+\) be the normalized positive-part obstacle solution and \(W=\partial_\lambda P\). On the active prefix,
\[
f_a(t)=-\frac{1+Cx^2}{\sqrt C}\,P_x.
\]
The multiplier is positive and independent of \(\lambda\). Therefore
\[
\partial_x\partial_\lambda\log f_a(t)
 =\frac{P_xW_{xx}-W_xP_{xx}}{P_x^2}
 =\frac{N}{P_x^2},
\qquad N:=P_xW_{xx}-W_xP_{xx}.
\]
A75's corrected continuum certificate proves \(N>0\) at every positive active \(x\) on the covered supercritical parameter range. Since \(dx/dt>0\) and \(d\lambda/da<0\), this gives
\[
\partial_a\partial_t\log f_a(t)<0.
\]

The ordinary chart's tip treatment uses \(N(0)=0\) and a certified positive \(N_x\) on the initial active cells. The support-edge treatment uses a certified active anchor to the left of the edge and integrates \(N_x\) only along the actually active prefix; it never analytically continues a derivative through the moving edge.

### 4.1 Complete supercritical parameter cover

In units of \(1/32768\), the three adjacent ranges are
\[
[0,576],\qquad[576,4845],\qquad[4845,4864],
\]
where \(4864/32768=19/128\). The first range consists of the 18 corrected family slabs \([i/1024,(i+1)/1024]\), \(i=0,\ldots,17\), and covers \(0<\ell\leq9/512\). The middle range has 181 accepted base leaves plus the three repaired unit leaves \(4825,4826,4827\), for 184 accepted leaves in 24 groups. The exact-union verifier reports no gaps on \([576,4845]/32768\) in successful workflow run 48085076520 (final combine job 147545198427, artifact 16179326318). The earlier base run 48000310713 was incomplete and is not evidence of full coverage by itself. The final range \([4845,4864]/32768=[4845/32768,19/128]\) is the corrected minor-axis chart; its supercritical portion contains the entire threshold endpoint \(\ell_*\).

The small-\(\ell\) family chart is regular at the closed endpoint \(\ell=0\), but this endpoint represents only the infinite-aspect limit. No finite-aspect theorem is asserted at \(\ell=0\). The exact interval arithmetic and the corrected signed/unsigned residual decomposition are detailed in [A75's fixed-chart proof](fixed-chart-likelihood-agent75.md).

### 4.2 Minor-axis chart and sign orientation

Near \(x=1\), set
\[
s=\frac{1-x}{1+x},\qquad x=\frac{1-s}{1+s},\qquad
u=\frac{dx}{ds}=-\frac2{(1+s)^2}<0.
\]
The smooth branch and its Volterra cusp correction give a divided determinant whose certified positive lower bound is the required minor-axis sign. Algebraically, with \(P_x,W_x,P_{xx},W_{xx}\) denoting ordinary-chart derivatives,
\[
W_sP_{ss}-P_sW_{ss}
 =-u^3(P_xW_{xx}-W_xP_{xx}).
\]
Because \(-u^3>0\), the determinant sign is preserved. The cancellation of the \(u'\)-terms and this orientation are kernel-checked in the accompanying Lean file. The fixed-chart multiplier cancellation is also kernel-checked there.

### 4.3 Reproducible source pins

The corrected A75 checker sources are:
- centered fixed chart: ellipse_likelihood75_centered.cpp, blob 835b907bac4b0f693f26d472ca537b4cce9f646c;
- aspect family: ellipse_likelihood75_family.cpp, blob 0e9a541602aa5b959a25380c0362f61c28343317;
- minor-axis chart: ellipse_likelihood75_minor.cpp, blob 7aa3860d24302f1f70ff4a7e8e83de54922d93cb;
- middle-cover driver: blob 06b0b788a064b10be92e997697133f37a6366202;
- three-slab repair verifier: blob a01fc5acb61c6f04be25fb43160c527c7176edfd;
- repair workflow: blob 0e6a8cd54389182fa8c99ca0442161230c6dcb41.

Agent 23's [independent conditional bridge review](independent-lr-bridge-agent23.md) reconstructs the residual, cusp, chart, active-anchor, and minor-axis arguments and audits the exact-union verifier. It explicitly does not claim to have rerun all 184 numerical leaves or to have independently accepted the A84/A90 support and cutoff antecedents.

## 5. Gluing the parameter regimes by pairwise factorization

The three branchwise results cover overlapping parameter ranges:
- A90 proves strict MLR for every subcritical pair \(1\leq a_1<a_2\leq a_*\).
- A84's near-threshold theorem proves strict MLR for every pair \(1\leq a_1<a_2\leq a_*+\eta\), for its stated \(\eta>0\).
- A75 proves strict MLR for every supercritical pair \(a_*<a_1<a_2<\infty\), because the corrected fixed-chart determinant cover is connected over the full finite supercritical inverse-square range.

Fix any \(a_0\in(a_*,a_*+\eta]\). For an arbitrary pair \(1\leq a_1<a_2\), the theorem follows directly from A90 or A84 if \(a_2\leq a_*+\eta\), and from A75 if \(a_1>a_*\). The only remaining case is \(a_1\leq a_*+\eta<a_2\) with \(a_1\leq a_*\). Factor the density ratio:
\[
\frac{f_{a_2}(t)}{f_{a_1}(t)}
=
\frac{f_{a_2}(t)}{f_{a_0}(t)}
\frac{f_{a_0}(t)}{f_{a_1}(t)}.
\]
A75 makes the first factor strictly decreasing on \(0<t<\beta(a_2)\); A84 makes the second factor strictly decreasing there. A90 cutoff monotonicity gives
\[
\beta(a_2)\leq\beta(a_0)\leq\beta(a_1),
\]
so both factors are positive throughout the common support. Their product is therefore strictly decreasing. Beyond \(\beta(a_2)\), the numerator density is zero and the denominator remains nonnegative, giving the required zero extension.

This factorization avoids differentiating through the phase threshold or assuming continuity of an aspect derivative there. It is the only gluing step needed for the global pairwise theorem. The A84 near-threshold theorem itself remains an explicit dependency and should be included in independent review.

## 6. Conditional stochastic order and the edge-only crossing

Let \(I\) be any angular interval with positive mass \(Z_i=\int_I f_{a_i}(t)\,dt\) under both aspects, and define the conditional densities \(g_i=f_{a_i}/Z_i\) on \(I\). On their common positive support,
\[
\frac{g_2(t)}{g_1(t)}
 =\frac{Z_1}{Z_2}\frac{f_{a_2}(t)}{f_{a_1}(t)}.
\]
The prefactor is positive and independent of \(t\); strict decrease is preserved. The normalized ratio has mean one with respect to \(g_1\). Its monotonicity implies one sign change of \(g_2-g_1\), either at an interior equality or at the smaller support edge. The positive part occurs first in angle, so for every interior \(x\in I\) with x<\beta(a_1),
\[
\int_{I\cap(-\infty,x]}g_2(t)\,dt
 >
\int_{I\cap(-\infty,x]}g_1(t)\,dt.
\]
Thus the CDF inequality is strict up to the larger support endpoint \(\beta(a_1)\), and both conditional CDFs are one thereafter. This is strict conditional first-order stochastic dominance and gives strictly smaller conditional quantiles at the larger aspect. Intervals touching \(0\), \(T\), or the support edge are included whenever both conditional masses are positive.

For a fixed \(a_1\), A84's terminal edge-density asymptotic gives
\[
\frac{f_{a_2}(\beta(a_2)^-)}{a_2}
 \longrightarrow -F_z(0,c(0)^-)>0
 \qquad(a_2\to\infty).
\]
Since \(f_{a_1}\) is bounded on its closed active interval and \(f_{a_2}\) decreases strictly from the major-axis tip to its edge, sufficiently large \(a_2\) has \(f_{a_2}>f_{a_1}\) throughout the common active interval. The sign then changes only at the support edge. This rules out a universal interior density-equality claim.

## 7. Formal and computational evidence

[Lean source](../sims/EllipseGlobalLR76.lean) is checked with Lean 4.36.0-rc2. It proves exact rational endpoint comparisons and the bracket-to-interior transfer for the critical inverse-square and eccentricity bounds, the three-interval cover partition, the monotonicity of the eccentricity coordinate, the fixed-chart determinant cancellation, the minor-chart determinant transformation and sign, the aspect/angle orientation, and the positive-denominator transfer from a determinant to a logarithmic mixed derivative. All sixteen declarations report only the standard propext, Classical.choice, and Quot.sound axioms; there is no sorryAx. This is a formalization of exact scalar algebra and arithmetic, **not** a Lean proof of the Fredholm equation, support theorem, outward interval arithmetic, or the complete analytic result.

The numerical part is computer-assisted rather than a finite point sample. The checkers use outward-rounded binary64 intervals, exact dyadic parameter subdivisions, positive-kernel contraction, cellwise residual and sensitivity enclosures, and explicit cusp corrections. A23 audited the corrected formulas and exact-union verification but did not independently repeat the 184-leaf computation. The recorded endpoint slabs are also not yet independently replayed in the present review chain.

## 8. Dependency boundary and remaining proof obligations

The global MLR statement is a genuine strengthening of the previously established ordinary stochastic order, but it is not a second solution of the original Finch problem. Its current evidence is conditional:

1. A10 independently accepted the A90 subcritical determinant theorem and its 180-slab replay.
2. A23 independently accepted the corrected A75 fixed-chart bridge reduction and audited the completed middle-cover union; this is a conditional bridge acceptance, not an end-to-end global acceptance.
3. The A84 all-aspect support theorem has an independent alternative-proof acceptance in the problem dossier.
4. The A90 global cutoff monotonicity theorem, which supplies strict support nesting, now has Agent 76's independent conditional review of its analytic reduction; the 342-slab numerical replay and A84 kernel/edge prerequisites still need independent review. The A75 endpoint numerical passes also need independent replay or an equally strong independent reconstruction.
5. The A84 near-threshold likelihood-ratio theorem and terminal edge-jump arguments need to be reviewed as part of the same global statement.

The exact old A76 manuscript and Lean source were not present in reachable committed path history; code search returned only the persistent-memory reference and the request to restore them. The surviving artifact 16179326318 contains the final cover JSON, not the missing proof source. This document and its Lean companion are therefore a transparent reconstruction from the pinned live sources, not a claim of byte-identical recovery.

Do not promote this theorem to internally verified until two persistent identities other than the proof author independently reconstruct the global argument, check statement fidelity and the dependency boundary, and record acceptance against this exact manuscript revision. Resolve substantive objections before updating the authoritative status. Do not increment the distinct-original count.
