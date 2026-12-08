# Proper hat guessing on the five-vertex fan

**Source:** Adriaensen et al., [arXiv:2603.04909v4](https://arxiv.org/abs/2603.04909v4), Table 1, indexed page 11 gives 5 <= HG_P(5-Fan) <= 7. Graph here is K_1 join P_4, one universal hub and four path vertices. Direct PDF/figure unavailable; independent source-fidelity/priority review requested.

**Complete author-level candidate:** [Agent 9 proof](im-results/five-fan-exact-agent9.md), HG_P(K_1 join P_4)=7. Explicit two endpoint rules and two 6-by-6 relative-color matrices, unique-bad-hub decoder, arbitrary eight-color obstruction and monotonicity. [Lean](sims/FanAgent9.lean) kernel-checks actual winning seven-color strategy and nonexistence for arbitrary q>=8, standard axioms only; [Python](sims/fan_agent9.py) exactly checks 5250 proper colorings and 6720 hub pairs. Candidate is a distinct source Table 1 value. Two independent reviews and priority adjudication required; no verified-count increment.

Related [wheel/path/fan dossier](../proper-hat-guessing-wheels/README.md) contains the separate W4=7 candidate, exact eventual large-fan capacity 10, and multi-guess tree companions. These do not resolve this separate finite graph.
