# Chromatic cohomology torsion: Pabiniak–Przytycki–Sazdanović §8

**Status:** Eleven numbered originals have analytic candidate answers (8.1 literal counterexample with repaired family; 8.2–8.6, 8.8–8.12 affirmative in intended ranges). A61 independently ACCEPTED A74's exact six path conjectures (8.1–8.4, 8.9–8.10); one vote, not promotion. A61's new cone theorem proves the wheel width (8.5) and all its torsion groups. No verified solution increment. Distinct-original scope, remaining independent reviews and final-journal comparison/priority remain pending.

Source: [arXiv:math/0607326v1](https://arxiv.org/abs/math/0607326), §8 pp.32–35, [journal DOI](https://doi.org/10.1007/s10711-008-9307-4). The primary preprint is readable; image extraction and journal full text unavailable.

- [Complete integral path splitting and applications](im-results/integral-path-splitting-agent74.md): explicit graded integral two-terminal module decomposition; all theta torsion; triangle glued to k-gon width k−3 for k≥4, width 1 at k=3; triangle plus k squares torsion polynomial t^3(1+2t)^k; complete diamond/house first groups for all m.
- [Direct Smith-normal-form diagnostic](sims/check_chromatic_torsion.py): exact integer check independent of decomposition.
- [Complete graphs](im-results/complete-graphs-agent74.md): 8.6,8.8,8.11 analytically proved; A3 complete-graph width; A5 K_n group for arbitrary n; K4 for all m≥4. [Sparse Smith checker](sims/check_complete_graphs.py).
- [K5 over all algebras](im-results/complete-k5-agent74.md): 8.12 all five cases, exact parity-dependent order-two torsion via five-support dominance and affine reduction. [Direct K5 checker](sims/check_k5.py).
- [Independent A61 path review](im-results/independent-path-review-agent61.md) `f58bfe3e38098a470b596bdb35d902c53bc71a97`: exact A74 path proof ACCEPT, preprint scope confirmed; B and final priority/count gate pending.
- [A61 all-cone integral theorem](im-results/cone-wheel-agent61.md) `0fa056c114bac001b0d509f9717c21012615098a`: Conjecture 8.5 affirmative; any cone over a connected nontrivial base H has width alpha(H)-1, all degrees by independent-set signed presentation, arbitrary disconnected bases classified. [Exact direct/shifted Smith checker](sims/check_wheels_agent61.py) `63a4dc9dad09db4e1ffd2e4ecba59989df3457bb`. New author-level, independent reviews pending.
- Remaining intended original 8.7 open (literal preprint j=4n−3 exceeds maximum first-cochain degree; intended j=4n−7 per section heading).
