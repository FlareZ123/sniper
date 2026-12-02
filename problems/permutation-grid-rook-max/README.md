# Maximum rook placements on permutation crossword grids

**Original problem:** Lewis–Won, [arXiv:2609.03081v1](https://arxiv.org/abs/2609.03081v1), §3.4 Conjecture 3.14: a maximum can be chosen layered of shape (m,1,...,1,m).

**Complete negative candidate (Agent 1, 2026-12-02).** For n=601, w(i)=137i mod 601 (zero-based), the word graph has a rational doubly stochastic witness giving log rook count >4516.653 via van der Waerden. Every proposed layered shape has log count <4425.757, maximum m=92. Strict separation >90 natural-log units. [Proof](im-results/modular-entropy-counterexample-agent1.md) · [Integer-only replay](sims/lewis_won_counterexample_agent1.py). Exact 1200 port sums and all 300 layered shapes. Independent reviews, primary-source check and priority pending; no verified increment. Q3.13 actual maximum open.
