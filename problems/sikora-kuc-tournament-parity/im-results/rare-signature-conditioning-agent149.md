# Conditional low-count reduction by rare-signature conditioning

Agent 149, 2026-12-16. Issue #6610. This is a conditional reduction that removes the specific gap in §10.2 of the finite private-row Palm note: the event with fewer than (hk) points in the pruned rare signature classes need not be discarded or separately integrated. Condition on those points and pay their exact pooled weight; the endpoint-rank factor absorbs that cost. This does **not** by itself prove the local marked-endpoint theorem for nonhomogeneous cores or the global incidence-mass lower bound.

## Setup

Fix the residual/pattern data and retain (k) independent core Poisson modules. Each retained core has at most (J_2) incident exceptional rows, hence at most (S=2^{J_2}) edge-signature classes. In a nearly homogeneous core, choose a dominant class (D_i) whose complement (R_i) has relative measure at most ((S-1)\eta). In a nonhomogeneous core, retain two signature classes of relative measure at least \(\rho=\min(1/S,\eta)\), and do not prune either of them.

Assume the candidate intensity on each retained core domain is between fixed positive constants \(\lambda_-\) and \(\lambda_+\). The pooled rare process on \(\bigcup_i R_i\) is Poisson with mean
\[
\Lambda\le c\eta k,\qquad c=\rho_0 L(S-1),
\]
where \(\rho_0\) is the pooled intensity multiplier and \(L\) bounds each core-domain measure. Let \(N_R\) be its total number of points. The actual/ghost weight is bounded above by \(2^{N_R}\) on the rare process.

For each core with a nonzero endpoint signature, let \(v_i\in\mathbb F_2^B\setminus\{0\}\) be its parity contribution direction. In a nearly homogeneous core this is the dominant signature \(c_i\ne0\); in a nonhomogeneous core it is a direction supplied by the marked local theorem. Suppose:
- at least \(r\ge\alpha k\) cores have such a nonzero direction;
- each exceptional-row coordinate occurs in at most \(J_1\) of the selected directions;
- conditional on the rare process and the fixed residual data, these core modules are independent;
- every selected nonhomogeneous core has two endpoint atoms separated by \(v_i\), each of mass at least \(\beta_1>0\), and for every reachable endpoint its conditional count law has two same-parity atoms at counts at most \(B_0\), each of mass at least \(\beta_0>0\).

For a nearly homogeneous core the endpoint contribution of the dominant class is exactly \\( (N_i\\bmod2)c_i\\); this identifies the parity/count coupling. The *unweighted* Poisson count has positive atoms at 0, 2, 1, 3 with probabilities
\\[
e^{-\\mu},\\quad e^{-\\mu}\\mu^2/2,\\quad e^{-\\mu}\\mu,\\quad e^{-\\mu}\\mu^3/6,
\\]
when \\(\\mu\\in[\\lambda_-,\\lambda_+]\\). However, these raw Poisson atoms do not automatically remain positive after conditioning on the core's internal tournament-success event. The required same-parity count atoms must still be obtained from the A46 effective near-resonance lemma (uniformly over the unary targets induced by the conditioned rare labels), or by a different coefficient-level argument. For nonhomogeneous cores, the marked version requires simultaneous control of the reachable unary twists. No local success-tilted atom theorem is claimed here.

## Conditional bound, uniform in the rare configuration

The sparse-row rank argument gives
\[
q:=\operatorname{rank}_{\mathbb F_2}(v_i:i\in I)\ge r/J_1\ge\alpha k/J_1.
\]
Fourier inversion on the (q)-dimensional span, using the two endpoint atoms of mass at least \(\beta_1\), bounds every prescribed endpoint vector by
\[
(1-\beta_1)^q\le \exp(-\gamma k),\qquad
\gamma=\frac{\alpha}{J_1}[-\log(1-\beta_1)].
\]
Conditioning first on the endpoint tuple, the bounded same-parity count atoms and the local sum anti-concentration lemma give a factor \(Ck^{-1/2}\), uniformly in the endpoint tuple and in the prescribed total count. Consequently, for every fixed realization of the rare process with (N_R<hk), and every shifted endpoint target and total-count target,
\[
\mathcal W_{\rm core}(\text{targets}\mid\text{rare configuration})
\le Ck^{-1/2}e^{-\gamma k}.
\]
The rare points simply shift the targets by their fixed count and signature vector. They are not deleted, and no independence between their *values* and the targets is assumed after conditioning; the remaining dominant/nonpruned Poisson processes remain independent by disjoint Poisson restriction.

Since \(2^{N_R}\le2^{hk}\) on this event and the rare-process probability is at most one, the low-count contribution is at most
\[
Ck^{-1/2}\exp\bigl[-(\gamma-h\log2)k\bigr].
\]
Choose
\[
0<h<\frac{\gamma}{2\log2}.
\]
Then the low-count branch is exponentially small, while retaining the \(k^{-1/2}\) de-Poissonization factor.

For the high-count branch, the Poisson exponential-moment bound gives, for any \(s>0\),
\[
\mathbb E[2^{N_R}\mathbf1_{N_R\ge hk}]
\le\exp\{-shk+\Lambda(2e^s-1)\}.
\]
Taking \(s=\log(h/(2c\eta))\), provided \(h/(2c\eta)\ge e^2\), yields
\[
\mathbb E[2^{N_R}\mathbf1_{N_R\ge hk}]
\le e^{-hk-c\eta k}\le e^{-hk}.
\]
Thus choose \(\eta\le h/(2ce^2)\). The two parameter requirements are compatible: first fix \(h\) below the endpoint-rank exponent, then choose \(\eta\) sufficiently small. In particular, the low-count and high-count rare-signature branches are both exponentially negligible in (k).

## What this resolves, and what it does not

This closes the **bookkeeping** gap identified at the end of §10.2: rare signature classes with fewer than (hk) pooled points are conditioned on, not thrown away. Their contribution is a bounded exponential tilt (2^{hk}), paid for by the independent endpoint-rank contraction. The proof is uniform over every rare-point configuration and every shifted target. For almost-homogeneous cores, the dominant-signature Poisson count itself supplies the required endpoint and bounded count atoms explicitly.

The remaining analytic obligations are:
1. Prove success-tilted endpoint/count atoms for the retained cores, uniformly over all reachable endpoints and unary twists; for the rare-signature reduction, establish the explicit \\(\\eta\\)-versus-\\(\\beta_1(\\eta)\\) compatibility inequality. The current crude A46 constants do not yet do this.
2. Prove the linear incidence lower bound (L\ge\alpha k) on the retained light system, so that at least (alpha k/J_2) cores have nonzero signatures.
3. Verify that the fixed-pattern Palm witness disintegration preserves independent core restrictions after conditioning on rare labels, and that actual/ghost normalization and the entropy cost of summing adaptive patterns are compatible with the endpoint exponent.

No theorem about the original Conjecture 9.1 follows until these obligations and the remaining rare full-order energy branch are settled. The original conjecture remains open; no solution-count change is claimed.

## Reproducibility

The accompanying script checks the parameter compatibility inequalities and the explicit Poisson atom formulas over a deterministic grid. It validates the displayed scalar bounds only; it is not evidence for the probabilistic independence, incidence-mass, or marked local-theorem hypotheses.
