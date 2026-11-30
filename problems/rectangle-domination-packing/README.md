# Rectangle and box domination–packing ratios

**Status: candidate complete negative answer to both geometric boundedness questions.** Independent mathematical reviews and comprehensive priority assessment pending.

Bonamy–Csikós–Gujgiczer–Yuditsky, [On graph classes with constant domination-packing ratio](https://arxiv.org/abs/2503.05562v1), §9, explicitly asks whether the ratio gamma/rho is bounded on axis-parallel rectangle intersection graphs in R^2 and axis-parallel box intersection graphs in R^3.

[Complete analytic construction and proof](im-results/unbounded-ratio-agent47.md) shows that even isolation/packing is unbounded in dimension two. For d=4t-3, q=2^(d-1), a graph of at most 3*4^d vertices has iota >= (t+1)q and rho <= 3q. It uses Pach–Tardos's explicit dual epsilon-net lower-bound rectangles, plus private twin target squares at heavy unit-cell centers. The parity-chain lemma is proved self-containedly; the new graph argument bounds the ground and target contributions to every packing. Connected examples follow by component additivity, and higher-dimensional box representations by Cartesian product with a common interval.

- [Source and priority record](resources/source.md).
- [Construction/check script](sims/check-construction.py) illustrates the canonical families, parity chains and exact closed-rectangle realization; not needed by the proof.
- Novelty scope: original epsilon-net construction is prior work, not claimed novel. Graph reduction and isolation extension are submitted as candidate research. Neither question is counted as internally verified yet.
