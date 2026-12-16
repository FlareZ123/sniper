# NCI prescribed-polarity pointwise separation

**Status:** author-complete relative separation candidate; independent A/B reviews, source interpretation and external priority pending. No verified-count increment.

## Original question and distinction

Amarilli–Monet–Suciu [arXiv:2401.16210v1 §7](https://arxiv.org/html/2401.16210v1) (2024) introduce orthogonal strengthenings (left-linear and polarity-respecting) and ask about equivalence with ordinary NCI. Wilhelm's 2026 external refutation settles the universal original negatively, so universal polarity is false as well. This dossier addresses the nontrivial pointwise question: does a winning instance necessarily admit a winning tree with prescribed leaf signs? No, even on zero-free lattices with ordinary left-linear witnesses. Do not conflate this with ordinary versus left-linear separation, now a separate [complete candidate in the minimum-counterexample dossier](../nci-minimal-counterexample/im-results/trace-separation-agent40.md).

## Result

[Self-contained positive-spine proof](im-results/positive-spine-blocking-agent16.md), [exact arithmetic certificate](sims/polarity_cert_agent16.py). Add k rather than k-1 selected marked pairs to each k-point block of the marked incidence construction. All Möbius values become nonzero, giving ordinary left-linear winnability; the positive-node coefficient of a block with >=2 traced points and no traced marks is strictly negative. Positive-oriented descent forces a medium trace in every tree, making prescribed polarity impossible on the balanced PG(2,73) lattice of order 410630 (explicit), or full affine order-53 lattice of order 157359 (existential). Smaller left-linear-polarity-only obstructions of orders 219544 explicit and 112852 existential. Exact integer finite bounds PASS. Infinite zero-free nonvertical affine family: p^2-O(p^(7/4)) of p^2 designated block labels require both signs, and excess leaf count over the Möbius L1 bound is Omega(p^(5/2)), order p^3+2p^2+2. No minimum order or ordinary/left-linear separation claimed. Independent A/B and final priority needed (full Wilhelm v2, Walz and scoped relative-separation searches); no Lean proof.
