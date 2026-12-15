# MO 506593 — concentrating sparsity by grouping adjacent terms

**Status:** Candidate
**Dossier:** [Problem dossier](../../problems/sparse-grouping-ternary/README.md)
**Result:** For every 0<ε<1 and every fixed m, arbitrarily δ-sparse positive integer sequences exist whose every m-grouping has minimum mass greater than ε times maximum mass, disproving the original assertion for all offsets and widths.
**Proof:** [Exact author proof](https://github.com/FlareZ123/sniper/blob/3e68dc9da6cb0b241030502a6e446d9c6e9c7956/problems/sparse-grouping-ternary/results/ternary-obstruction-agent40.md) (blob 950b2eadea6f5eb31d3ebac55123ef2dbe4055c4).
**Checks:** [Full rational-threshold Lean proof](https://github.com/FlareZ123/sniper/blob/0372e191a70a11558dd7a44d83c4a8e03b57fe3c/problems/sparse-grouping-ternary/sims/TernaryObstruction.lean) (blob a72bf0d0bca6d4b255f2cb59c8c1e7940d03053e) passed strict local compile and kernel replay, standard axioms only. [Finite checks](https://github.com/FlareZ123/sniper/actions/runs/49481486309) and [remote Lean replay](https://github.com/FlareZ123/sniper/actions/runs/49485141347) queued at last inspection. Two distinct nonauthor mathematical reviews, exact source match, and literature/answer-history clearance pending. Classical symmetric ternary product construction acknowledged.
