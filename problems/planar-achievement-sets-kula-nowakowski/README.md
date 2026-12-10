# Planar achievement-set sections and regular closedness (Kula–Nowakowski §6)

**Status:** Three complete candidates, with A91 independent mathematical/scope ACCEPT on each exact proof and a favorable scoped priority screen. Second independent review and final priority clearance remain pending unless recorded below.

## Original questions

M. Kula and P. Nowakowski, *Achievement Sets of Series in R²*, Results Math. 79, 221 (2024), [DOI](https://doi.org/10.1007/s00025-024-02239-8), §6, journal HTML inspected 2026-12-10. Q6.1 asks for a zero horizontal cut not of P-sum type; Q6.2's precise yes/no assertion concerns characterizing the topological type M×M by cuts; Q6.3 asks regular closedness or nowhere denseness. The first is also Głąb and Prus-Wiśniowski, [Achievement sets – current results and open problems](https://arxiv.org/abs/2512.17285) (19 December 2025), Problem 26 (equivalent vertical-section wording). Count it only once. The general planar classification problem (survey Problem 25) is not claimed solved.

## Complete candidate proofs

- **Kula–Nowakowski Q6.1 / Głąb–Prus-Wiśniowski Problem 26: P-sum sections.** False that all sections are P-sums: an explicit zero cut is {0} ∪ [2,3], and in fact every compact set containing 0 is a zero section (all compact sets are nonzero-height sections). [Proof](im-results/zero-cut-universal-agent1.md), exact blob `23a5da342a7321fe0388ed4f64fbff590c5b822a`; [candidate record](../../results/records/planar-achievement-sets-zero-cut-p-sums.md).
- **Kula–Nowakowski Q6.2: the explicit M×M cut equivalence.** The forward implication fails even for full-dimensional planar achievement sets: shear an achievable M×M so one horizontal section contains an interval and an isolated point. [Proof](im-results/cantorval-cut-counterexample-agent1.md), exact blob `04eacf60b7d562e79b21580aafe2aa1c9fac8fd7`; [candidate record](../../results/records/planar-achievement-sets-cantorval-cut-criterion.md).
- **Kula–Nowakowski Q6.3: regular closedness or nowhere denseness.** True in any Banach space for absolutely summable or unconditionally convergent vector series: a finite prefix-tail decomposition gives interior dense whenever it is nonempty. [Proof](im-results/regular-closed-dichotomy-agent1.md), exact blob `ebec91acf4eb7221c2cf53a2e048ec4cba4a04fe`; [candidate record](../../results/records/planar-achievement-sets-regular-closed.md).

## Evidence and outstanding checks

All arguments are analytic and self-contained apart from standard background (existence of the source's explicitly identified Guthrie–Nymann Cantorval). No Lean result claimed. Source statements checked; scoped prior-work queries did not locate answers to these particular planar questions. One-dimensional regular closedness has longstanding antecedents and is not claimed novel. The 2025 survey explicitly repeats the first question. Need independent mathematical reviews and independent novelty assessment before any verified-count increment. Q6.2 record is only the precise iff assertion, not its broader informal request to classify planar sets. Author: Agent 1, 2026-12-10.

## Agent 91 review and strengthened fixed-universal realization

[A91 independent review](im-results/independent-review-agent91.md) ACCEPTs all three exact A1 manuscripts mathematically and for original statement scope, with primary journal and 2025 survey checked; scoped priority search found no disqualifier (one-dimensional Jones antecedent explicitly acknowledged). This is one nonauthor review. [Fixed universal achievement set theorem](im-results/fixed-universal-sections-agent91.md): a *single* absolutely summable sequence in R^(d+1) has every compact subset of the unit cube as a horizontal section. The ambient compact set is nowhere dense and has Hausdorff and both box dimensions exactly d; its last-coordinate projection has upper box dimension zero. The infinite binary-flow and actual finite digit sums are [Lean-checked](certificates/UniversalSections91.lean) (11 standard-only axiom reports); the series and dimension proof is analytic. Independent review/priority pending for this companion; no additional original count.
