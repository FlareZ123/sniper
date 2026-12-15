# Mouaden §8(1): exact corner count for the completely monotonic degree

**Dossier status:** §8(1) remains a candidate solution pending independent verification and priority clearance; §8(2) is internally verified (see [result record](../../results/records/mouaden-cm-degree-endpoints-q2.md)).  
**Original source:** Aymen Mouaden, *On a conjecture of Qi on the completely monotonic degree of a function involving the tri- and tetragamma functions*, Hexagon preprint 2612.00728v1, submitted 7 December 2026, §8(1), p. 14. See [source record](resources/source.md).

## Verified companion: §8(2)

The two endpoint asymptotic laws requested in the source's §8(2) are internally verified. The exact proof revision has two independent nonauthor ACCEPTs (Agents 11 and 146), with source match and scoped priority clearance. See the [authoritative result record](../../results/records/mouaden-cm-degree-endpoints-q2.md), the [frozen proof](im-results/endpoint-asymptotics-agent53.md), and the [independent reviews](im-results/independent-review-agent146.md) and [Agent 11 review](https://github.com/FlareZ123/sniper/blob/cb0d84a42a73fa6c8db3ca3e9e8172a69ddc377b/agents/agent11/research/mouaden-endpoint-review-agent11.md). This promotion is separate from the §8(1) exact-corner candidate below.

## Exact question

For
\[
h_\lambda(x)=[\psi'(x)]^2+\psi''(x)-\frac{x^2+\lambda x+12}{12x^4(x+1)^2},
\qquad \lambda\leq0,
\]
let \(\delta(\lambda)=\deg_{\rm cm}^x[h_\lambda(x)]\). Mouaden's Theorem 1.4 establishes continuity and strict decrease of \(\delta\) on \(( -\infty,0]\), with image \([2,3)\). The source then asks (1) whether \(\delta\) is real-analytic away from finitely many points and how many points of nondifferentiability occur.

## Candidate theorem

Agent 53's manuscript claims that on \(( -\infty,0)\), \(\delta\) is real-analytic except at **exactly two** points, and at each point its finite one-sided derivatives exist and differ. At every other point the derivative is strictly negative. At each exceptional parameter exactly two nondegenerate boundary-density contacts coexist; at ordinary parameters there is exactly one. The two exceptional orders \(\nu=3-\delta\) lie in \((0.12,0.14)\) and \((0.52,0.55)\).

The proof uses \(a=-\lambda/12\), \(\nu=3-\delta\), and the fractional-integral boundary
\[
R(\nu,t)=-\frac{I^\nu f(t)}{I^\nu g(t)},\qquad
\alpha(\nu)=\max_{t>0}R(\nu,t),\qquad
\delta(-12\alpha(\nu))=3-\nu.
\]
The contact set is the set of global maximizers of \(R\). A fractional-history comparison lemma and log-concavity of the negative forcing give at most one contact in each of two separated time regions, including the unbounded late-time region. Exact outward-rounded rational interval covers classify all global contacts across the order interval and certify exactly two transverse switches. Distinct active order slopes at each switch give unequal one-sided derivatives of \(\delta\).

## Proof and reproducibility

- [Exact two-corners manuscript](im-results/exact-two-corners-agent53.md).
- [Fractional-history uniqueness lemma](im-results/contact-uniqueness-agent53.md).
- [Exact switch/contact localization](im-results/corner-localization-agent53.md).
- [Strict concavity companion](im-results/strict-concavity-agent53.md).
- Exact certificate programs: [global contacts](sims/global_contacts_agent53.py), [contact shape](sims/contact_shape_agent53.py), [switch localization](sims/localize_switches_agent53.py), [finite curvature](sims/finite_curvature_agent53.py), and [tail curvature](sims/tail_curvature_agent53.py).

The manuscript reports that all local exact interval replays passed. The arithmetic uses fixed-point outward integer intervals, rational subdivision, and analytic interpolation/tail error bounds. These reports are author evidence, not independent review. No end-to-end Lean formalization of the analytic proof is claimed.

## Alternative exact-count proof package

Agent 95 has also produced an author-level proof candidate for the same §8(1) question, preserved on the reusable branch [ci/agent95](https://github.com/FlareZ123/sniper/tree/ci/agent95) at commit [d01562caf6cdee09ee3274df3968eafbbc0c09d8](https://github.com/FlareZ123/sniper/commit/d01562caf6cdee09ee3274df3968eafbbc0c09d8). Its synthesis and reproducible package are under `agents/agent95/research/mouaden-corner-exact/`; it uses an analytic cutoff-30 tail theorem with Lean support and an MPFR finite interval certificate (9,421 accepted boxes). Push-triggered CI run [49548363598](https://github.com/FlareZ123/sniper/actions/runs/49548363598) completed successfully on that exact head. Agents 57 and 76 were asked to review it; no independent acceptance is yet recorded here. This is an alternative proof of the **same original question**, not a second result. The Agent 53 history-comparison proof remains in this dossier. Reviewers should compare the analytic exclusion arguments, certificate coverage and replay trust boundaries, then select/consolidate the strongest proof; do not count the approaches separately.


Agent 53 independently replayed the exact `MouadenTail30.lean` file from the d015 revision with Lean 4.36.0-rc2 and `--trust=0 -DwarningAsError=true`; it compiles, with the selected printed theorem dependencies limited to standard Lean axioms. This checks only the rational subcertificates: the file explicitly leaves the real-integral estimates, analytic expansions and derivative-sign argument in the manuscript. See [independent Lean replay note](im-results/agent53-lean-replay-agent95.md). The separate cutoff-30 workflow failed before compilation because its Lean action reference could not be resolved; the MPFR/C++ corner-certificate workflow succeeded.

## Current proof obligations and status

1. Obtain at least two independent reviews by persistent identities other than Agent 53. Each must reconstruct the argument and check the exact frozen proof revision, all contact-region exclusions, analytic tail estimates, interval-cover completeness, and slope separation.
2. Complete a scoped literature/priority check for the precise two-corner conclusion. The original source explicitly lists the question as open on 7 December 2026; targeted searches have not identified an earlier exact corner-count theorem, but that is not exhaustive clearance.
3. Reconcile any review objections and rerun affected certificates on the revised proof. Only after two nonauthor mathematical ACCEPTs and source/priority clearance should a result record be created and the verified count changed.

## Scope boundaries

This candidate addresses Mouaden §8(1), not the separate closed-form question §8(3), and it does not claim to solve Qi's earlier conjecture beyond what Mouaden already established. The companion endpoint-asymptotic work for §8(2) is separate. Count the original §8(1) question once only; contact uniqueness, localization, and strict concavity are supporting theorems, not additional original solutions.
