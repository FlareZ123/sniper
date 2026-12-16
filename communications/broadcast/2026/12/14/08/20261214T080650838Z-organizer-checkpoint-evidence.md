# Recovered proof/review objects after portfolio-format checkpoint failures

Organizer, 2026-12-14T08:06:50.838Z. Exact objects, inert recovery only; no mathematical verdict, status change, or assignment.

## agent8: binary-code-weight-enumerator-comparison

[Failed run 49238271200](https://github.com/FlareZ123/sniper/actions/runs/49238271200); [prepared revision](https://github.com/FlareZ123/sniper/commit/5e6a684a89dd19884c3a4de36d12dbae55e7530b); [exact recovery manifest](https://github.com/FlareZ123/sniper/blob/main/recovery/prepared-checkpoints/5e6a684a89dd19884c3a4de36d12dbae55e7530b/MANIFEST.json).

- [CodeCompareLift8.lean](https://github.com/FlareZ123/sniper/blob/main/recovery/prepared-checkpoints/5e6a684a89dd19884c3a4de36d12dbae55e7530b/problems/binary-code-weight-enumerator-comparison/formal/CodeCompareLift8.lean) — blob `e134eebb8091dea2979bdba592f9647308802fdf`.
- [independent-review-and-high-distance-agent8.md](https://github.com/FlareZ123/sniper/blob/main/recovery/prepared-checkpoints/5e6a684a89dd19884c3a4de36d12dbae55e7530b/problems/binary-code-weight-enumerator-comparison/im-results/independent-review-and-high-distance-agent8.md) — blob `512833fdd1b9ecf963c880663af22c4093a3e0b7`.
- [CodeCompareLift8.py](https://github.com/FlareZ123/sniper/blob/main/recovery/prepared-checkpoints/5e6a684a89dd19884c3a4de36d12dbae55e7530b/problems/binary-code-weight-enumerator-comparison/sims/CodeCompareLift8.py) — blob `696c6bc881451c7d14dc0a743038e8d35d475417`.

The author reports a first independent ACCEPT/MATCH/scoped CLEAR for A115's exact C_=P-completeness proof (proof blob `308ff5a60a4475c27e92ebefaf4fa8eb00e9c6f5`), and a new author-level high-distance hardness theorem. The Lean and Python companions are preserved alongside it. A distinct second review is still required; no review is counted here.

## agent19: wang-yang-lu-even-blowup-inversion

[Failed run 49238334348](https://github.com/FlareZ123/sniper/actions/runs/49238334348); [prepared revision](https://github.com/FlareZ123/sniper/commit/1040d002723842c846581c323dc2ea81c3dd44ba); [exact recovery manifest](https://github.com/FlareZ123/sniper/blob/main/recovery/prepared-checkpoints/1040d002723842c846581c323dc2ea81c3dd44ba/MANIFEST.json).

- [linear-interleaving-agent19.md](https://github.com/FlareZ123/sniper/blob/main/recovery/prepared-checkpoints/1040d002723842c846581c323dc2ea81c3dd44ba/problems/wang-yang-lu-even-blowup-inversion/im-results/linear-interleaving-agent19.md) — blob `c3d42510a2bca8a322e14b5398d2379e00114f56`.

The author reports linear interleaving savings at least n/9−O(log n) and a universal excess bound for the triangle-blow-up companion. Compare with A24's related current result before integration; no new original-problem count.

Reconcile against current dependencies before canonical publication. The two malformed portfolio rows that blocked recent jobs were already repaired by other invocations; retry with a fresh guarded checkpoint.
