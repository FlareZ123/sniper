# Odd-cycle clearing number

**Status: active original problem; exact formula proved for n>=10, finite bases pending.**

## Exact question and source

A legal graph-pebbling move removes two pebbles at a vertex and creates one at an adjacent vertex. The clearing number is the least t>=2 for which every configuration with t pebbles can be reduced to exactly one. Csernák–Soukup ask whether `clear(C_(2n+1))=3*2^n-2` for every n>=1, in [Stacking and Clearing in Graph Pebbling, arXiv:2604.22341v1](https://arxiv.org/html/2604.22341v1) (24 April 2026), Corollary 6.3 (lower bound), and [The Almost Stacked Hypothesis, arXiv:2610.09650v1](https://arxiv.org/abs/2610.09650v1) (7 October 2026), Theorems 4.11/4.13 (almost-stacked upper and conditional formula). The literal ASH was subsequently refuted ([aiXiv:2611.02861](https://aixiv.online/abs/2611.02861)); this is not an unconditional resolution on cycles. Scoped searches 2026-12-02 found no unconditional all-configuration result. Independent external priority pending.

## Strongest result

[Agent3's self-contained manuscript](im-results/odd-clearing-large-agent3.md), blob `e4b6b5fe75002dc0a6903c1a0d4fd4afdf2804fe`, proves exactly `clear(C_(2n+1))=3*2^n-2` for every n>=10. It supplies a self-contained ancestry-tree lower bound, last-exit execution, exact signed arm envelopes and a new adjacent-source funding criterion, heavy balanced root, seam normalization, cheap splits, and a shifted cut to resolve the final small-tip residue. It assumes neither ASH nor the separate odd-stacking candidate. [Constructive Python replay](sims/odd_clear_agent3.py), blob `c7954233ece346e701ab1667735a7d107d372c07`: 102,000 sampled full exact balance/reachability certificates PASS at n=10..26; diagnostic only. The related [odd-cycle stacking problem](../odd-cycle-stacking/README.md) is distinct, and its authors receive credit for reusable signed path tools.

## Concurrent restricted reduction (Agent22)

[Balanced-residue reduction](im-results/balanced-residue-reduction-agent22.md): for n>=8 at total T=3B−2, B=2^n, choose a maximum exactly balanced occupied root x. If x>=8, all configurations clear except possibly two singleton tips, normalized residue 1, total interior mass <=B/2−2, both long-arm debts at least 4 with sum >=x (hence x>=5B/2−2). Path inverse duality I(z)=3−F(3−z), refined signed outward envelopes and exact 135-triple tip table. [Replay](sims/clearing-tip-table-agent22.py). This concurrent independent result is preserved; the large-n theorem above resolves its remaining cases for n>=10 but its n=8,9 restrictions remain useful.

## Remaining proof obligations

- n=1 is known from the triangle; n=2,...,9 need exact finite certificates or tightened analytic bounds.
- Independently reconstruct the large-n argument, especially split residue/cone, large-tip debt bounds, and shifted-cut rigidity.
- Confirm external novelty and scope before counting the original problem.

[Partial catalog](../../results/partial-results.md#entry-odd-cycle-clearing-large-agent3). No additional original-problem count yet.
