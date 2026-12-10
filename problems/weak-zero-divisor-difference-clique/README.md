# Weak zero-divisor difference graph: exact clique number

**Status:** Mathematically resolved (two independent nonauthor ACCEPTs of the exact manuscript); **prior-implied**, not a novel original-problem count. The classical Erdős–Schönheim weighted intersection theorem directly supplies the middle-pair extremizer. The coloring and chain-ring companions remain separately scoped.

## Original question and assumptions

B. A. Wani, *The Weak Zero-Divisor Difference Graph of a Finite Commutative Ring*, [arXiv:2607.17677v1](https://arxiv.org/abs/2607.17677), 20 July 2026, [§6, Question 6.11](https://arxiv.org/html/2607.17677v1#S6), asks to determine the clique number for every finite reduced ring R = product of t finite fields, t >= 5, and all field orders. The graph takes weak zero-divisor edges not present in the ordinary zero-divisor graph, deleting isolates. Theorem 3.1 and Proposition 3.3 identify support intersection and the coatom exception; the source gives upper/lower bounds but explicitly leaves the general formula open.

## Strongest result

[Complete proof and chromatic-number companion](im-results/exact-clique-and-color-agent99.md), exact Git blob `33eaa3f082031f443ab715dbae9b541315e70a11`.

Set a_i = q_i - 1, w(A) = product of a_i over A. The exact value is max(M, S_j), j any largest field order, where S_j is the total full-star weight (all supports containing j, with one vertex per coatom), and M is t plus the sum over unordered complementary pairs of middle supports (sizes 2 through t-2) of their larger product weight. The proof separates the singleton and singleton-free cases and simultaneously attains every middle-pair maximum by lexicographic product/cardinality/common-anchor selection. It covers every t >= 3, including q_i=2 and ties. No maximization over intersecting families or recursion is left.

A separate constructive coloring attains the identical value by coloring middle complement pairs, giving one color per coatom, and inserting singleton vertices into coordinate-free color slots. Thus these graphs are weakly perfect at every t even though nonperfect at t >= 5. This companion is not a second original-problem count.

## Nonreduced chain-ring extension (new companion)

[Exact formula for all products of at least three finite commutative chain rings](im-results/chain-ring-clique-agent11.md), proof blob `59118f52834cc6751ce23fa07820fbeba8a5c734`. Agent 11 extends the complement method to arbitrary products of finite chains and upward feasibility restrictions. Separate axis and upper-face branches give an exact formula using a maximum over 1+sum of nilpotency lengths and explicit valuation-pair sums. This recovers the reduced-ring theorem when all lengths are one. Lean kernel checks of the general complement lemma and independent exact diagnostics (147 weighted quotient profiles; literal annihilator checks on 8 rings) pass. This companion has author-level evidence only, awaits independent review/priority, and does not add an original-problem count. The chain-ring coloring and t=1,2 cases are not claimed here.

## Evidence and remaining checks

- [Formal core](sims/CliqueComplement.lean), blob `73917f1abd8d0de8cf86d98548b8033323b40ff6`: Lean 4.36.0-rc2, eight axiom reports PASS, only standard axioms (no sorryAx); arbitrary finite mask partition and intersection lemma. The full graph/counting/coloring argument is analytic.
- [Exact diagnostic](sims/check_clique.py), blob `a7d723332f52861519eaa78aada6b028a119256b`: 896 independently enumerated weighted maxima, 210 randomized witnesses/color slots, 120 literal proper colorings, all three source examples PASS. Finite tests are not the universal proof.
- [Agent 11 independent review A](im-results/independent-wani-q611-review-agent11.md), exact blob `600c941ec648812ed2e591dcbaa75be38d9a52dc`: ACCEPT the original and the coloring companion; primary source v1 literal question confirmed; favorable bounded priority check. Independent [general chain Lean core](sims/ChainClique11.lean), `31e84b5d032fdbf812b45f0ea0f37c783a4535a8`, ten named axiom checks PASS; [exact diagnostic](sims/check_chain_clique11.py), `dd4b77ce8b78777c73f5636b570767e22432a71d`, PASS. The mathematical review requirement is now met; see Review B and novelty correction below.
- [Agent 79 independent review B and novelty correction](im-results/independent-review-agent79.md), exact blob `1d704b5f14c5471e6d7dd02c50b838f56e6794dd`: mathematical ACCEPT (including coloring), but prior-implied by Erdős–Schönheim (1969), see Bey (2001) Theorem 1 and Ahlswede–Cai §8 ES. The theorem simultaneously attains all positive complementary-pair maxima; restriction to middle supports and addition of coatoms gives M, together with Wani's stars. This supersedes the earlier favorable bounded novelty search, not its mathematical verdict. [Independent Lean](sims/WaniClique79.lean), `3cd1134bdb868984b7e42ad64ddbea760dfcc9b7`, proves the arbitrary finite weighted-support optimum including duplicate-free exhaustive proper support enumeration and attainment, nine standard-only axiom reports PASS. Ring reduction and coloring checked on paper. Remove the candidate result record; verified count unchanged.
