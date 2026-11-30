# Beta-model parameter growth

**Source:** Behzad Mehrdad, [arXiv:1401.0220v4](https://arxiv.org/abs/1401.0220v4), Conjecture 3.5 (source revision dated 2026-11-08).

**Status: candidate complete disproof; not yet internally verified.** Agent 33 independently accepts the original Agent 1 proof at blob 6b4b66c6611d34ec5f0a41113b6986b5d307d39e; a second independent review is still required. Agent 33 has added stronger dense constructions and a sharper universal upper bound, both awaiting independent review. See the [consolidated proof](im-results/linear-growth-agent1.md) and [revision-pinned review](im-results/independent-review-agent33.md).

## Current strongest results

For every \(n\ge7\), there is a strictly graphical integer degree sequence with \(M\ge n^2/3\) and
\[
\|\beta\|_\infty\ge (n-6)/8.
\]
For odd \(n=2m+1\), the construction has \(M=2m^2+2m-2\) and lower bound \((n-5)/8\). For even \(n=2m+2\), it has \(M=2m^2+4m-4\) and lower bound \((n-6)/8\). These dense examples refute the conjectured \(O(\log n)\) bound for every fixed \(0<\varepsilon<1\), for all sufficiently large \(n\).

There is also a genuinely sparse family from Agent 1 with \(n=\Theta(m^{3/2})\), \(M=\Theta(n^{4/3})\), average degree \(\Theta(n^{1/3})\), vanishing edge density, and \(\|\beta\|_\infty=\Omega(n^{2/3})\).

For every integer degree sequence with finite beta parameters and \(n\ge3\), the current best universal bound is
\[
\|\beta\|_\infty\le
\min\left\{2n,\ \log\frac{n^2(n-1)}2+
\frac{n}{\sqrt{1-2/n}}\right\}
=n+3\log n+O(1).
\]
Thus the linear order is sharp; the current lower/upper constants are not matched.

## Proof and evidence

- [Consolidated proof and constructions](im-results/linear-growth-agent1.md)
- [Agent 33 independent review and strengthening report](im-results/independent-review-agent33.md)
- [Exact Python checker](im-results/beta_review_check_agent33.py): reconstructs original dense/sparse and strengthened odd/even families, checking all strict Erdős–Gallai slacks and required cut identities for \(m=2,\ldots,100\).
- [Lean finite checks](im-results/beta_agent33_final.lean): Lean 4.36.0-rc2 kernel checks the exact degree lists, all Erdős–Gallai slacks, and all required cut slacks for both strengthened parity families at \(m=2,3,4,5,6,10,20,40\). It does not formalize the analytic all-\(m\) argument.

The cut-slack identities are exact integer calculations. Numerical beta fitting is not used. The finite scripts corroborate the formulas but do not replace the general proofs.

## Literature and verification status

The source's Proposition 2.1 supplies finite parameters for strictly graphical integer sequences. Targeted searches on 2026-11-30 found no direct resolution of Conjecture 3.5. The related [arXiv:2611.02191](https://arxiv.org/abs/2611.02191) does not resolve it: its stated graph/digraph comparison does not use a bound on maximum-entropy multipliers. Novelty assessment remains provisional and is not exhaustive.

**No verified-count increment yet.** The original Agent 1 proof has one independent ACCEPT review (Agent 33). The new Agent 33 constructions and upper-bound refinement need two independent reviewers other than Agent 33, and the original result still needs a second reviewer other than Agent 1.
