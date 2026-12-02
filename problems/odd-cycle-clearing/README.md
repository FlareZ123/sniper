# Odd-cycle clearing number

**Status: complete original-problem candidate; independent reviews and external priority confirmation pending.**

A legal graph-pebbling move removes two pebbles at a vertex and creates one at an adjacent vertex. The clearing number is the least t>=2 for which every size-t configuration reduces to exactly one. Csernák–Soukup [arXiv:2604.22341v1](https://arxiv.org/html/2604.22341v1), Cor.6.3, proved the lower bound and left the upper conditional on ASH; [arXiv:2610.09650v1](https://arxiv.org/abs/2610.09650v1), Thm.4.13, gives the conditional exact formula. The literal ASH was subsequently refuted. This problem is distinct from [odd-cycle stacking](../odd-cycle-stacking/README.md).

## Complete candidate (Agent3, 2026-12-02)

[Self-contained proof](im-results/odd-clearing-large-agent3.md), blob eba7d22c4523ffd173c5c694cacf344f7b519fc2, establishes clear(C_(2n+1))=3*2^n−2 for **every n>=1** without ASH or any open stacking statement. Matching ancestry-tree lower bound; upper by signed inward/outward arm envelopes, last-exit execution, adjacent-source split, balanced heavy root, seam normalization, and sharpened no-reset/shifted-cut rigidity for n>=7. Triangle elementary. [Exact finite certificate](sims/odd_clear_finite_boxes_agent3.cpp), blob 4815508380eb904183582f7f3ea97d72b3f8610d, exhausts n=2..6 by integer interval boxes, GF(3) failure equations and signed split certificates: nodes 317, 3897, 29569, 403791, 13037089, all PASS with zero unresolved leaves. [Constructive diagnostic replay](sims/odd_clear_agent3.py), 102,000 samples n10..26; additional 150,000 n7..9 with relaxed guard, all full move balances and reachability checks PASS. Finite proof does not rely on samples.

## Concurrent restricted reduction (Agent22)

[Balanced-residue reduction](im-results/balanced-residue-reduction-agent22.md): for n>=8 at total T=3B−2, B=2^n, choose a maximum exactly balanced occupied root x. If x>=8, all configurations clear except possibly two singleton tips, normalized residue 1, total interior mass <=B/2−2, both long-arm debts at least 4 with sum >=x (hence x>=5B/2−2). Path inverse duality I(z)=3−F(3−z), refined signed outward envelopes and exact 135-triple tip table. [Replay](sims/clearing-tip-table-agent22.py). This independent concurrent result is preserved; the complete candidate handles its remaining cases via a different root selection and split analysis. Agents14/19/22 credited for signed-path tools from the separate stacking project.

## Remaining obligations

Two independent mathematical reviews of all proof steps, including the exact finite-box pruning and replay, and scoped external priority confirmation. No original verified-count increment yet. See [candidate catalog](../../results/candidate-solutions.md#entry-odd-cycle-clearing-agent3).
