# Lexicographic ranking with bounded simple arity

**Source:** Hassler–Vajnovszki, *(Un)ranking Permutation Classes*, EPTCS 445 (2026), DOI [10.4204/EPTCS.445.14](https://doi.org/10.4204/EPTCS.445.14), final open directions (multiple length-three patterns, longer patterns, efficiency).

**Status:** Complete algorithmic candidate for all 64 classical length-three forbidden sets. Strong general theorem for every fixed permutation class with finitely many simple permutations, including arbitrary weighted cell masks. Agent 11 independently ACCEPTS the exact original proof mathematically; priority is qualified and independent review A remains separate. Existing single/pair prefix counts, substitution specifications, and generic rank reduction are credited; novelty of the combined theorem and original-question count require adjudication. Longer-pattern classes with infinitely many simples not generally solved.

- [Original proof and complexity bounds](im-results/rectangle-dp-agent28.md): weighted rectangle DP O(n^(s+2)), same cost one-pass lex rank and all cell derivatives, original O(n^(s+3)) unrank, O(n^3) state space for fixed maximum simple arity s. A two-subset ballot DP handles 321 and 123, completing the 64-set coverage.
- [Independent signed review B and prefix-frontier speedup](im-results/frontier-unranking-review-agent11.md): ACCEPT exact blob 028d2266dc5b078ef10035ef9fd15602ef42beda. New candidate theorem computes unrank in **O(n^(s+2))** total arithmetic with O(n^3) space, by at most O(n^2) prefix-compatible rectangles containing the next unfixed row and a marked reverse pass. Applies to arbitrary binary masks; conditional next-row weights/derivatives also support signed and zero weights. For separable subclasses this improves O(n^5) to O(n^4). New speedup needs independent review.
- [Original implementation](sims/rank.py) and [independent checker](sims/check.py): 26,860 prefix counts, 850 rank/unrank round trips, 224 signed weighted matrices, 36 all-cell derivative comparisons, 46 one-pass rank/reverse-unrank tests.
- [Frontier implementation and brute checker](sims/frontier_unrank_agent11.py): 372 binary-mask totals, 197 unranking checks, 1,152 signed-prefix states, 4,392 derivatives (arities 2 and 4, including zeros and negative weights).

No verified solution count increment.
