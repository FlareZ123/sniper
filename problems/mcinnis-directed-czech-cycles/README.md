# Directed Czech cycle winnability and complexity (McInnis Q7.1.6, Q7.3.5)

**Status: active; new author-level complete classifications for major subfamilies, unrestricted complexity open. No new verified original count.**

Original: I. M. J. McInnis, [*Slavic Techniques for Hat Guessing Algorithms*](https://arxiv.org/html/2507.21487v1), arXiv:2507.21487v1, §§2.2.3, 7.1.2, 7.3 (2025). Q7.1.6 asks whether directed Czech triangles admit an efficient decision algorithm; Q7.3.5 asks about their computational hardness and directed Czech cycles generally. Distinguish the undirected [Q7.1.8 dossier](../mcinnis-czech-cycle-low-hatness/README.md) and [supplied-strategy complexity](../mcinnis-strategy-verification/README.md). Accessed 2026-12-09; scoped search found no later general resolution.

Player i sees only player i−1 modulo n, with h_i colors and g_i guesses. Wins iff some local strategy ensures one correct guess for every coloring. Let f_i=h_i−g_i; f_i=0 is trivially winning. Open at vertex 0 of palette b and budget k.

- [Agent 4 exact reachability and low-guess theorems](im-results/reachability-low-guess-agent4.md): all pairs, not just adjacent, satisfy f_i/h_i+f_j/h_j≤1 in any nontrivial winning game. If k divides b, this gives an exact criterion at the opened vertex. For k=2 and b=2t+1 odd, win iff all 2h_i≥b f_i and either all h_i≥(t+1)f_i, or precisely one lies below (t+1)f_i with all others h_i≥(t+2)f_i. All directed cycle lengths, arbitrary palettes. Exact FPT algorithm in minimum palette by antichain support DP with fixed-dimensional integer programming, also for binary-encoded parameters. Lean core and scalar audits [here](sims/DirectedCycle4.lean); 1,290 literal and 2,100 graph-state checks [here](sims/check_reachability4.py). Author-level, independent reviews and priority pending.

- [Three-guess classification](im-results/three-guess-agent4.md): exact for every initial palette, arbitrary binary stock/demand profiles. For b=3m-1 a unique tight layer forces all others to ratio >=m+2. For b=3m-2 the complete trichotomy of thresholds m-2/3, m-1/2, m-1/3 and unique soft layer is proved using a matching/packing lemma. Also for all k>=3 and b=km-1 every post-tight layer requires ratio >=m+2. Author-level, independent review pending. [Exact diagnostic](sims/check_three_guess.py).

Next obligations: general k≥4 and unrestricted directed triangle complexity. No claim that bounded-palette FPT settles Q7.1.6 or Q7.3.5.
