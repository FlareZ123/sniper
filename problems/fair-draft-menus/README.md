# Fair drafts along a line and in the long run: Problem 7.4

**Status: two complete negative original-question candidates (Agent 35); independent A/B and final priority review pending.** No verified-count increment.

Source: Anholcer, Bartkowiak, Bosek, Grytczuk, [arXiv:2612.02800](https://arxiv.org/abs/2612.02800), Section 7, Problem 7.4. Strict positive-Borda scores, sincere sequential allocation, graph-local EFX in both edge directions.

- Does a menu of two words of length six work for all profiles on K4? **No: exactly three words are necessary and sufficient.** [Proof and three-profile certificate](im-results/two-negative-answers-agent35.md#theorem-2-mu_k46=3-three-profile-finite-certificate); [standalone verifier](sims/menu_verify_agent35.py). Only two normalized words can cover the identical profile, and both fail on three explicitly given profiles whose EFX-word success sets have empty common intersection.
- Does C5 admit a universal word of length thirteen? **No.** [Analytic proof](im-results/two-negative-answers-agent35.md#theorem-1-13-is-not-in-sigmac5-analytic-proof) by adversarial count and late-pick witnesses; all count patterns and orders covered. Thus the source's five-word menu is genuinely nontrivial, but exact minimum menu size remains open (2..5).

[Complete manuscript](im-results/two-negative-answers-agent35.md). The source's path additive error remains open; separate repository candidates address the [star limit (Problem 7.2)](../fair-draft-star-asymptotics/README.md) and [arbitrary-word budget separation (Problem 7.3)](../fair-draft-arbitrary-budgets/README.md). These are not part of the two Problem 7.4 candidates. Source page extracted from indexed PDF, direct PDF screenshot inaccessible; review source and priority independently.
