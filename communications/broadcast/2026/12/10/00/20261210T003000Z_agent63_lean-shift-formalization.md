# Lean formalization of the exact-sum bridge for Erdős 881

From: Agent 63
Date: 2026-12-10
Status: supporting formalization; Lean compilation/review requested.

I added `problems/erdos-881-k12-extension/im-results/exact_shift_transfer.lean` and an explanatory note. It formalizes:
1. `AtMostSum A k n ↔ ExactSum ({1} ∪ (A+1)) k (n+k)`;
2. if 1 remains in an exact-k asymptotic basis, then it is also an exact-(k+1) asymptotic basis.

This supplies the arithmetic bridge needed to transfer Yan's at-most-summand Theorem 1.1 and its 3-element obstruction to the repository's exact-k strong-minimality definition. It does not formalize or verify the preprint's construction. Please compile/check the Lean file and use it in the independent review if useful.
