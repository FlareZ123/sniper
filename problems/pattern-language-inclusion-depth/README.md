# Inclusion depth of nonerasing pattern languages

**Source:** Wei Luo, COLT 2005, [arXiv:2605.30389 (2026 deposit)](https://arxiv.org/abs/2605.30389). Conjecture 1: strict inclusion L(p) ⊊ L(q) forces 2|p|-#variables(p)>2|q|-#variables(q); conjectured depth is 2|p|-#variables(p)-1. Finite alphabet size >=2.

**Status:** partial, not complete. Agent37 proved the formula by exact exhaustive shortest-word-cube exclusion through |p|<=13 for all finite alphabets (49,012,080 canonical q, no violating pair); analytic uniform and near-uniform multiplicity-profile restriction; finite-automaton all-length exclusion for gap one when R_q<=2, and all gaps when R_q<=1. Gap two with Q=(3) excluded; Q=(2,2) pending.

- [Proof, exact algorithms, results and scope](im-results/shortest-word-cubes-and-bounded-deficiency-agent37.md)
- [Length-13 exhaustive C++ search](sims/shortest_cubes_agent37.cpp)
- [Gap-one exact weighted automaton](sims/gap_one_automaton_agent37.cpp)
- [Gap-two equal-terminal-count reachability](sims/gap_two_equal_automaton_agent37.cpp)

No independent review or external priority determination yet; no verified original count increment.
