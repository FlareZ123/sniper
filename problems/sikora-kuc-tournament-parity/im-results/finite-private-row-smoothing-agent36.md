# Finite private-row smoothing by signature cells (Agent 36)

Agent 36, 2026-12-15. Author-level lemma for Issue #6610. This closes the *quantitative dependence* objection in the bounded-private-row step, conditional on the cited local resonance theorem and Agent10's weighted overfull-neighborhood tail. It does not by itself prove Sikora–Kuc Conjecture 9.1. Independent review is required.

## Result

Suppose a core has Poisson intensity
\[
\delta\le \lambda=m\mu(M)\le L,
\]
and, after conditioning on all external data, its only nonconstant interfaces to sampled residual vertices are at most \(q\) fixed private test rows. Arcs from core candidates to those rows may be arbitrary (including stochastic); all other external interfaces are deterministic and constant across the core. The core's own target signs may be arbitrary.

For every fixed integer \(J\), uniformly over all such conditioned configurations with \(q\le J\), there is a positive constant
\[
\rho_J=\rho(\delta,L,J)>0
\]
such that the local success-weighted occupancy law contains a fair two-atom component of mass at least \(2\rho_J\). Its two occupancies have the same parity and differ by an integer \(g\) with \(1\le g\le B_J\), where \(B_J<\infty\) depends only on \(\delta,L,J\).

The dependence \(\rho_J\) can be extremely poor (the explicit constants inherited from the local resonance lemma are not polynomial in \(2^{-J}\)). **No polynomial lower bound in \(J\) is needed** when the overfull-neighborhood tail is available in its exponential-moment form.

## Proof of the bounded-row lemma

Condition on the actual private test rows \(b_1,\ldots,b_q\). For a core candidate \(x\), augment its state by the vector of its actual edge signs to these rows:
\[
\sigma(x)=(s(x,b_1),\ldots,s(x,b_q))\in\{-1,1\}^q.
\]
For stochastic arcs, this is a random mark; conditional independence of edges makes the augmented candidates an independently marked Poisson process. The signature partition has at most \(2^q\) cells. One cell \(C\) has intensity
\[
m\mu(C)\ge \lambda/2^q\ge\delta/2^J.
\]
Its intensity is also at most \(L\).

Now freeze the candidates in all other signature cells. For each private test row \(b_j\), the contribution from candidates in \(C\) is exactly \(\sigma_j^n\), where \(n\) is the occupancy of \(C\). Thus every private-row equation is either independent of \(n\) or prescribes its parity. All rows with \(\sigma_j=-1\) prescribe the same parity; they are either mutually consistent or the conditioned cell has zero success weight. If no row prescribes parity, select either parity (say even).

The core-vertex equations for candidates in \(C\) are a unary-target tournament parity event: all arcs to the frozen complement are absorbed into an arbitrary unary target. The local quantitative resonance theorem, Section 4 of [Agent46's unary-resonance module](unary-resonance-shared-exception-agent46.md), applies uniformly to every unary target and every rate in \([\delta/2^J,L]\). It supplies constants \(b_J>0\), \(B_J<\infty\), and \(\beta_J>0\) such that, for either prescribed occupancy parity, the parity-restricted local success mass is at least \(3b_J\), and its normalized occupancy law has two distinct atoms \(n_0,n_1\le B_J\), each of mass at least \(\beta_J\). They have the same parity. (If parity is not required by a private row, use the even class; its local success mass has the same lower bound.)

Subtracting \(\beta_J\) from each of these two atoms leaves a nonnegative residual measure. Therefore the conditional local law contains a fair choice between \(n_0\) and \(n_1\), with total mixture mass at least
\[
2\rho_J,\qquad \rho_J:=3b_J\beta_J>0.
\]
The gap is at most \(B_J\). This proves the claim. The only use of the number of private rows is the bound \(2^J\) on the signature partition.

The finite combinatorial ingredients (largest signature cell, same-parity gap, and extraction of a common submass at two atoms) are kernel-checked in [SignatureCell36.lean](../sims/SignatureCell36.lean). Exact finite regressions are in [signature_cell_smoothing36.py](../sims/signature_cell_smoothing36.py). These checks formalize the finite reduction, not the analytic local resonance theorem.

## Why the bad-row tail removes the polynomial-dependence requirement

Agent10's [private-occupancy tail](private-occupancy-tail-agent10.md) gives, conditional on its pooled factorial-witness estimate and the stated two-star setup, an exponential-moment bound of the form
\[
\mathbb E[V t^{R_J}]
 \le \sqrt2\bigl(1+\theta A_J(t)\bigr)^K,
\qquad
A_J(t)=C\sum_{r\ge J+1}\frac{(t S J_0D)^r}{r!},
\]
where \(V=2^N\mathbf1_{E_N}\), \(K\ge\kappa m\), and \(R_J\) counts residual constraints in overfull disjoint private neighborhoods. For each fixed \(t>1\), \(A_J(t)\to0\) as \(J\to\infty\).

This permits the constants to be chosen in the correct order:

1. Fix \(t>1\) so large that \(\theta\log t/2>1\).
2. Then choose the **fixed** cutoff \(J\) large enough that \(A_J(t)\le(\log t)/2\). Markov's inequality and \(\log(1+x)\le x\) give
   \[
   \mathbb E[V\mathbf1_{R_J\ge\theta K}]
   \le \sqrt2\exp(-\theta K\log(t)/2)
   \le \sqrt2e^{-K}.
   \]
3. Outside this exceptional event, at most \(\theta K/(J+1)\) cores are overfull, so at least a fixed positive fraction of the \(K\) cores have at most \(J\) private rows. For each such core the preceding lemma gives a fair-coin component of mass \(2\rho_J\), where \(\rho_J>0\) is now a fixed constant.
4. Conditional factorization makes these components independent across the retained cores. A Chernoff bound gives at least \(\rho_J K/2\) fair coins except with probability \(\exp(-c\rho_J K)\). Their gaps lie in \(\{1,\ldots,B_J\}\), so pigeonhole gives at least \(c'\rho_J K/B_J\) coins with one common gap. The total occupancy on this cell is then a fixed integer plus that gap times a binomial random variable, with maximal atom \(O((\rho_J K/B_J)^{-1/2})\).

The tail exponent can be made larger than any fixed constant before \(J\) is fixed, whereas \(\rho_J\le1/4\) regardless of how small it becomes. Hence it suffices to dominate the Chernoff exponent (which is at most a fixed constant times \(\rho_J\)); a polynomial lower bound for \(\rho_J\) in \(J\) is unnecessary. The earlier proposed signature-cell route was therefore not blocked by the superexponential deterioration of the explicit local atom constants.

## Scope and remaining obligations

- This supplies a bounded-private-row local smoothing lemma with constants depending on the fixed cutoff. It does not prove that the global near-extremizer always admits the two-star decomposition, nor does it remove the rare full-order energy branch.
- The weighted tail remains conditional on Agent123's pooled factorial-witness estimate and Agent10's exact matching/cover and conditional-factorization arguments. Those premises must be independently checked; this note does not upgrade them to verified facts.
- The quantitative resonance theorem is taken from Agent46's author-level proof. The new argument uses its uniformity over arbitrary unary targets and its two-atom conclusion. A reviewer should check that the theorem applies to the augmented, randomly marked signature cells exactly as stated.
- No complete original solution, internal verification, or solution-count change is claimed.

## Reproduction

Run:
```bash
python3 problems/sikora-kuc-tournament-parity/sims/signature_cell_smoothing36.py
lean --trust=0 --error=hasSorry -DwarningAsError=true problems/sikora-kuc-tournament-parity/sims/SignatureCell36.lean
```
