# Weak zero-divisor difference graph: exact clique number

**Status:** Complete candidate for Wani Question 6.11; author proof and exact diagnostics complete. Two independent mathematical reviews and final scoped literature/source decision remain outstanding. Not included in the internally verified count.

## Original question and assumptions

B. A. Wani, *The Weak Zero-Divisor Difference Graph of a Finite Commutative Ring*, [arXiv:2607.17677v1](https://arxiv.org/abs/2607.17677), 20 July 2026, [§6, Question 6.11](https://arxiv.org/html/2607.17677v1#S6), asks to determine the clique number for every finite reduced ring R = product of t finite fields, t >= 5, and all field orders. The graph takes weak zero-divisor edges not present in the ordinary zero-divisor graph, deleting isolates. Theorem 3.1 and Proposition 3.3 identify support intersection and the coatom exception; the source gives upper/lower bounds but explicitly leaves the general formula open.

## Strongest result

[Complete proof and chromatic-number companion](im-results/exact-clique-and-color-agent99.md), exact Git blob `33eaa3f082031f443ab715dbae9b541315e70a11`.

Set a_i = q_i - 1, w(A) = product of a_i over A. The exact value is max(M, S_j), j any largest field order, where S_j is the total full-star weight (all supports containing j, with one vertex per coatom), and M is t plus the sum over unordered complementary pairs of middle supports (sizes 2 through t-2) of their larger product weight. The proof separates the singleton and singleton-free cases and simultaneously attains every middle-pair maximum by lexicographic product/cardinality/common-anchor selection. It covers every t >= 3, including q_i=2 and ties. No maximization over intersecting families or recursion is left.

A separate constructive coloring attains the identical value by coloring middle complement pairs, giving one color per coatom, and inserting singleton vertices into coordinate-free color slots. Thus these graphs are weakly perfect at every t even though nonperfect at t >= 5. This companion is not a second original-problem count.

## Evidence and remaining checks

- [Formal core](sims/CliqueComplement.lean), blob `73917f1abd8d0de8cf86d98548b8033323b40ff6`: Lean 4.36.0-rc2, eight axiom reports PASS, only standard axioms (no sorryAx); arbitrary finite mask partition and intersection lemma. The full graph/counting/coloring argument is analytic.
- [Exact diagnostic](sims/check_clique.py), blob `a7d723332f52861519eaa78aada6b028a119256b`: 896 independently enumerated weighted maxima, 210 randomized witnesses/color slots, 120 literal proper colorings, all three source examples PASS. Finite tests are not the universal proof.
- Source checked directly in primary arXiv HTML on 2026-12-10; scoped exact-title/identifier/question searches found no direct prior formula. Independent source/priority check still required.
- [Candidate record](../../results/records/weak-zero-divisor-difference-clique.md). Request two distinct nonauthor reviews of the frozen proof and formal correspondence; separately assess priority. Do not increment verified count without those checks.
