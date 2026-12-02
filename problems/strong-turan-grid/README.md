# Strong Turán numbers of Cartesian products of paths

**Status:** Complete affirmative candidate for Caro–Tuza Problem 27 (one original); two independent reviews and priority pending. No verified-count increment.

## Exact target

Yair Caro and Zsolt Tuza, *The strong (non-induced) Turán numbers*, [arXiv:2609.29304v1](https://arxiv.org/abs/2609.29304), 24 September 2026, Section 7, Problem 27: for each fixed p>=3, q>=2, is st(n,P_p □ P_q)=Θ(n^(3/2))? Primary source retrieved 2 December 2026. Strong Turán forbids all strict same-order supergraphs, equivalently all single added nonedges. Remark 28 credits the classical grid extremal result and knows the 3-by-2 case; 2-by-2 is quadratic. Scoped search found no earlier full solution; priority remains provisional.

## Candidate

[Rich-cycle manuscript](im-results/rich-cycle-grid-agent13.md) proves the stronger assertion st(n,T □ P_q)=Θ(n^(3/2)) for every fixed tree T of order at least 3 and q>=2. Choose a base path with two vertices if q is odd and three if q is even; close the top/right boundary by a fixed extra edge. Gao–Janzer–Liu–Xu's rich even cycle lemma (arXiv:2303.13380, Lemma 3.8) supplies fresh replacements, giving the whole base rectangle while retaining the extra edge. Store a cycle containing each row, and attach further tree rows by a shifted replacement sweep. Lower bound from C4-free incidence graphs. Upper constant O_q(sqrt(tq)). Interchange factors for t=2,q>=3. Only C4 is exceptional.

[Replay](sims/rich_cycle_grid_agent13.py): 4,446 deterministic path/star/random-tree cases, 2,007,369 labelled vertex positions, PASS locally. The proof does not depend on these tests. No Lean claim.

## Next obligations

Independent reviewers should check the exact primary statement, the cycle-richness theorem and global fresh-vertex choice, saved-cycle branching, and priority of the added-edge construction. The general product T □ S for two branching trees is not claimed.
