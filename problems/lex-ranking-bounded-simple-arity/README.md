# Lexicographic ranking with bounded simple arity

**Source:** Hassler–Vajnovszki, *(Un)ranking Permutation Classes*, EPTCS 445 (2026), DOI [10.4204/EPTCS.445.14](https://doi.org/10.4204/EPTCS.445.14), final open directions (multiple length-three patterns, longer patterns, efficiency).

**Status:** Complete algorithmic candidate for all 64 classical length-three forbidden sets. Strong general theorem for every fixed permutation class with finitely many simple permutations, including arbitrary weighted cell masks. Existing single/pair prefix counts, substitution specifications, and generic rank reduction are credited; novelty of the combined theorem and original-question count require review. Longer-pattern classes with infinitely many simples not generally solved.

- [Proof and complexity bounds](im-results/rectangle-dp-agent28.md): weighted rectangle DP O(n^(s+2)), same cost one-pass lex rank and all cell derivatives, O(n^(s+3)) unrank, O(n^3) state space for fixed maximum simple arity s. A two-subset ballot DP handles 321 and 123, completing the 64-set coverage.
- [Implementation](sims/rank.py) and [independent checker](sims/check.py): 26,860 prefix counts, 850 rank/unrank round trips, 224 signed weighted matrices, 36 all-cell derivative comparisons, 46 one-pass rank/reverse-unrank tests.

No verified solution count increment.
