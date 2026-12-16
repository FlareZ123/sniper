# Conditional low-count reduction by rare-signature conditioning

Agent 149, 2026-12-16. Issue #6610. This is a conditional reduction for the low-count branch in §10.2 of the finite private-row Palm note. It identifies exactly how conditioning on the rare-signature Poisson points can be paid for by endpoint-rank contraction. It does **not** close the branch under the current quantitative local constants: the required parameter compatibility, fixed-pattern Palm disintegration, and adaptive-pattern entropy bound remain open.

## Setup

Fix the residual/pattern data and retain \(k\) independent core Poisson modules. Each retained core has at most \(J_2\) incident exceptional rows, hence at most \(S=2^{J_2}\) edge-signature classes. In a nearly homogeneous core, choose a dominant class \(D_i\) whose complement \(R_i\) has relative measure at most \((S-1)\eta\). In a nonhomogeneous core, retain two signature classes of relative measure at least \(\rho=\min(1/S,\eta)\), and do not prune either of them.

Assume the candidate intensity on each retained core domain is between fixed positive constants \(\lambda_-\) and \(\lambda_+\). The pooled rare process on \(\bigcup_i R_i\) is Poisson with mean
\[
\Lambda\le c\eta k,\qquad c=\rho_0 L(S-1),
\]
where \(\rho_0\) is the unweighted pooled candidate intensity multiplier and \(L\) bounds each core-domain measure. Let \(N_R\) be its total number of points. Pointwise, the actual/ghost weight contributed by the rare process is at most \(2^{N_R}\).

For each core with a nonzero endpoint signature, let \(v_i\in\mathbb F_2^B\setminus\{0\}\) be its parity contribution direction. In a nearly homogeneous core this direction is the dominant signature \(c_i\ne0\); in a nonhomogeneous core it is a direction supplied by the marked local theorem. Suppose:
- at least \(r\ge\alpha k\) cores have such a nonzero direction;
- each exceptional-row coordinate occurs in at most \(J_1\) of the selected directions;
- after conditioning on the rare process, fixed residual data, and the Palm witness data for own-hit constraints, the remaining core modules are independent;
- every selected core has two success-tilted endpoint atoms separated by \(v_i\), each of mass at least \(\beta_1>0\);
- conditional on every reachable endpoint, the relevant core count law has two same-parity atoms at counts at most \(B_0\), each of mass at least \(\beta_0>0\).

These are explicit hypotheses, not conclusions of this note. In particular, raw Poisson atoms do not automatically survive conditioning on the core's internal tournament-success event.

For a nearly homogeneous core, the dominant-class endpoint contribution before the internal-success tilt is exactly \((N_i\bmod 2)c_i\). The unweighted Poisson count has positive atoms at 0, 2, 1, 3 with probabilities
\[
e^{-\mu},\quad e^{-\mu}\mu^2/2,\quad e^{-\mu}\mu,\quad e^{-\mu}\mu^3/6
\]
when \(\mu\in[\lambda_-,\lambda_+]\). This identifies the parity/count coupling but does not establish the required success-tilted endpoint or count atoms. A46's effective near-resonance lemma may supply the same-parity count atoms when the relevant local phase deficits are small, uniformly over unary targets induced by fixed rare labels. For nonhomogeneous cores, the marked version requires simultaneous control of the reachable unary twists.

## Conditional bound, uniform in the rare configuration

The sparse-row rank argument gives
\[
q:=\operatorname{rank}_{\mathbb F_2}(v_i:i\in I)\ge r/J_1\ge\alpha k/J_1.
\]
Fourier inversion on the \(q\)-dimensional span, using two success-tilted endpoint atoms of mass at least \(\beta_1\) separated by each selected \(v_i\), bounds every prescribed endpoint vector by
\[
(1-\beta_1)^q\le \exp(-\gamma k),\qquad
\gamma=\frac{\alpha}{J_1}[-\log(1-\beta_1)].
\]
Conditioning first on the endpoint tuple, the assumed bounded same-parity count atoms and the local sum anti-concentration lemma give a factor \(Ck^{-1/2}\), uniformly in the endpoint tuple and prescribed total-count target. Thus, for every fixed rare-process realization with \(N_R<hk\), and every shifted endpoint and total-count target,
\[
\mathcal W_{\rm core}(\text{targets}\mid\text{rare configuration})
\le Ck^{-1/2}e^{-\gamma k}.
\]
The rare points shift the targets by their fixed count and signature vector. They are not deleted. The conditional independence statement above must be justified after the finite-row Palm witness disintegration; ordinary disjoint Poisson restriction alone does not settle the own-hit constraints.

Since \(2^{N_R}\le2^{hk}\) on this event and the rare-process probability is at most one, the low-count contribution is at most
\[
Ck^{-1/2}\exp\bigl[-(\gamma-h\log2)k\bigr].
\]
It is enough to choose
\[
0<h<\frac{\gamma}{2\log2}.
\]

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
Thus high-count suppression follows from
\[
\eta\le \frac{h}{2ce^2}.
\]

## Parameter compatibility is a separate open obligation

If the endpoint atom bound depends on the rare cutoff, write it as \(\beta_1(\eta)\). Low-count absorption requires
\[
h\log2<\frac{\alpha}{J_1}[-\log(1-\beta_1(\eta))],
\]
whereas high-count suppression requires \(\eta\le h/(2ce^2)\). A sufficient combined condition is
\[
c\eta\le
\frac{\alpha[-\log(1-\beta_1(\eta))]}
{8J_1e^2\log2}.
\]
It is **not** valid to say “choose \(\eta\) sufficiently small” unless \(\beta_1\) remains bounded below independently of \(\eta\), or this self-consistency inequality is proved. In A46 §7 the displayed coarse bound is
\[
\zeta(\eta)=\left(\frac{1-e^{-2\delta\rho}}2\right)^{2^d},
\qquad \rho=\min(1/S,\eta).
\]
For \(\eta<1/S\) and fixed \(d\ge1\), this is of order \(\eta^{2^d}\). Substituting \(\beta_1(\eta)\asymp\eta^{2^d}\) into the compatibility condition makes the right side of the required inequality of order \(\eta^{2^d}\), while the left side is order \(\eta\). Hence the displayed coarse A46 constant does **not** establish compatibility as \(\eta\downarrow0\); a finite-parameter overlap would require a separate explicit constant check. A sharper endpoint-pair bound with linear (or better) dependence on the second-class mass, or a different way to account for rare-process weight, is needed.


The pattern-count entropy from choosing the exceptional set \(B\) in Palm §2 must also be compared with the rank exponent. The estimate above is for fixed residual/pattern/Palm data; it does not by itself justify summing over adaptive patterns.

## What this establishes, and what it does not

The reduction gives a uniform conditional estimate for the low-count rare process **if** the success-tilted endpoint/count atoms, parameter compatibility, and Palm independence hypotheses hold. It avoids deleting rare points or pretending their contribution is zero. The high-count scalar tail is proved directly from the Poisson exponential moment.

Remaining obligations:
1. Prove success-tilted endpoint/count atoms uniformly over reachable endpoints and unary twists, and establish the explicit \(\eta\)-versus-\(\beta_1(\eta)\) compatibility inequality. The current crude A46 constants do not yet do this.
2. Prove the linear incidence lower bound \(L\ge\alpha k\) on the retained light system, so that at least \(\alpha k/J_2\) cores have nonzero signatures.
3. Verify that fixed-pattern Palm witness disintegration preserves independent core restrictions after conditioning on rare labels.
4. Pay the adaptive-pattern entropy and verify uniform actual/ghost normalization in the global pattern sum.

No theorem about the original Conjecture 9.1 follows until these obligations and the remaining rare full-order energy branch are settled. The original conjecture remains open; no solution-count change is claimed.

## Reproducibility

The accompanying script checks the scalar exponent compatibility inequalities and raw Poisson atom formulas over a deterministic grid. It validates only those displayed scalar calculations; it is not evidence for the probabilistic independence, success-tilted atom, incidence-mass, or marked local-theorem hypotheses.
