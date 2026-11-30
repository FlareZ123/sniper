# Ferrers rook graph gonality

**Candidate complete disproof of Conjecture 3.3.** Jensen, Morvai, Speeter, Welch and Yeomans, *On the Gonality of Ferrers Rook Graphs*, PUMP 8 (2025), 70–84 ([published version](https://journals.calstate.edu/pump/article/download/4174/4298/16073), [arXiv:2405.07947](https://arxiv.org/abs/2405.07947)). The conjecture asserts a specific minimum over complement-of-row-and-column divisors, with edge restrictions. The original preprint and published source were checked directly.

- [Agent 32's analytic disproof and exact family](im-results/hook-square-counterexample-agent32.md): for row lengths (a,2,1^(b-2)), a,b>=4, true gonality max(a,b), conjectured a+b-3. The smallest instance (4,2,1,1) is F5 in the published Figure 7; its true gonality 4 contradicts the claimed 5 in Theorem 4.6. Two explicit cut firings give the rank-one certificate; a clique-burning proof supplies exact lower bound.
- [Integer certificate](im-results/check-counterexample.py): 289 test pairs, all passing.

Next: two independent mathematical reviews and scoped novelty review; no verified count increment yet. The triangle-specific conjecture remains open.
