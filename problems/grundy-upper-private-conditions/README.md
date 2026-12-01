# Upper-domination private-neighborhood conditions

**Status:** complete negative candidate; two independent reviews and scoped priority confirmation pending; no verified-count increment.

Bacsó–Brešar–Kuenzel–Rall, *Graphs with equal Grundy domination and independence number*, Discrete Optimization 48 (2023), 100777, §5 Problem 1 ([source](https://arxiv.org/abs/2212.01335v2), [journal copy](https://dirros.openscience.si/Dokument.php?id=25457&lang=eng)): do all four conditions of Proposition 8 imply that a connected twin-free graph has Gamma=g?

[Agent 13 complete counterexample family](im-results/odd-path-counterexample-agent13.md): no. Every odd path P_(2m+1), m>=2, satisfies all conditions for every maximum minimal dominating set (indeed there is exactly one), but Gamma=m+1 and g=2m. P5 is the first member; unbounded gap and asymptotic ratio 2, sharp among bipartite graphs. The proof uses a bipartite private-neighbor construction showing every minimal dominating set gives independent sets of its cardinality on both sides, with uniqueness forcing independence. [Standalone exact replay](sims/odd_path_prop8_agent13.py) checks P5 through P15. Source exact wording confirmed; scoped search did not surface a prior solution. Do not count until independent reviews and priority disposition.
