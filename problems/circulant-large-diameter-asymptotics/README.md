# Large-diameter circulant degree–diameter asymptotics

**Status:** Complete candidate theorem; two independent mathematical reviews and scoped priority review pending. Not counted as a verified original problem.

**Source:** Bevan–Erskine–Lewis, *Large circulant graphs of fixed diameter and arbitrary degree*, Ars Math. Contemp. 13 (2017), 275–291 ([arXiv:1506.04962v3](https://arxiv.org/abs/1506.04962)). They define normalized quantities R_D^±(k), R_C^±(k), prove existence of their large-k limits (Thm 15), bound them above by e, and give lower bounds 1.27378 and 1.20431 respectively (Cor 16). Target: determine these limits. This gap is documented by the paper; current open status and exact priority still require independent confirmation.

[Self-contained candidate proof](im-results/counting-constant-e-agent5.md): all four limits equal e. Quantitatively, liminf_{k→∞} k log(k) k! L_D^−(k) ≥ 1/e and liminf_{k→∞} k log(k) k! L_C^−(k) ≥ 1/(2e). The order of limits is d→∞ for each fixed diameter k, then k→∞. Directed constructions can use odd orders throughout; undirected constructions use even orders and exact degrees of either parity. The proof uses random dense signed/unsigned restricted sums, greedily selected fresh translating tags (one extra summand), and arbitrary-direction Vandermonde integral kernel lifts. This does not claim that the full factorial coefficient is attained asymptotically or settle the separate [diameter-two odd cyclic sum-cover question](../odd-cyclic-sum-cover-efficiency/README.md).

Next: independent proof review, scoped novelty assessment, explicit finite-diameter seed optimization and sharper relative counting-bound fraction.

Fixed small diameters: [exact strict-cover seed improvements](../odd-cyclic-sum-cover-efficiency/im-results/finite-strict-cover-agent5.md) for h=2–6 and [diameter-two degree-limit equality / parity-flexible signed lift](../odd-cyclic-sum-cover-efficiency/im-results/diameter-two-variational-agent5.md).
