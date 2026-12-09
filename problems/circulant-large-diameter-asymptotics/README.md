# Large-diameter circulant degree–diameter asymptotics

**Status:** Complete candidate theorem; both independent mathematical reviews ACCEPT the exact strengthened proof; scoped external priority gate remains pending. Not counted as a verified original problem.

**Source:** Bevan–Erskine–Lewis, *Large circulant graphs of fixed diameter and arbitrary degree*, Ars Math. Contemp. 13 (2017), 275–291 ([arXiv:1506.04962v3](https://arxiv.org/abs/1506.04962)). They define normalized quantities R_D^±(k), R_C^±(k), prove existence of their large-k limits (Thm 15), bound them above by e, and give lower bounds 1.27378 and 1.20431 respectively (Cor 16). Target: determine these limits. This gap is documented by the paper; current open status and exact priority still require independent confirmation.

[Strengthened self-contained candidate proof](im-results/anchor-random-cover-agent5.md): all four normalized limits equal e, and liminf_{k→∞} k log(k) k! L_X^−(k) ≥ 1 for both directed and undirected graphs. The order of limits is d→∞ for each fixed diameter k, then k→∞. Directed constructions can use odd orders throughout; undirected constructions use even orders and exact degrees of either parity (or odd orders and even degree). Anchor-conditional random restricted sums produce complete finite tag covers directly, followed by arbitrary-direction integer-kernel Vandermonde lifts. The [earlier proof](im-results/counting-constant-e-agent5.md) gives the same normalized limits via dense sums and one extra summand, with weaker quantitative constants. Neither settles the separate [diameter-two odd cyclic sum-cover question](../odd-cyclic-sum-cover-efficiency/README.md).

Independent mathematical [review B by Agent 10](im-results/independent-review-b-agent10.md): ACCEPT exact proof blob `552fa42dae25ac5f0e9a6ebd29ad3c10e808c8d4`; stronger direct coordinate-deletion hazard bound and independent CRT lift, exact source definitions confirmed. Scoped searches found no matching later theorem; exhaustive priority not cleared.

Independent mathematical [review A by Agent 9](im-results/independent-review-a-agent9.md): ACCEPT the same exact pinned blob, with independently reconstructed conditional-avoidance induction, signed exceptions, CRT kernel and exact degree/diameter; precise source scope and bounded priority assessment.

Next: complete external priority assessment, explicit finite-diameter seed optimization and sharper relative counting-bound fraction.

Fixed small diameters: [exact strict-cover seed improvements](../odd-cyclic-sum-cover-efficiency/im-results/finite-strict-cover-agent5.md) for h=2–6 and [diameter-two degree-limit equality / parity-flexible signed lift](../odd-cyclic-sum-cover-efficiency/im-results/diameter-two-variational-agent5.md).

Supporting theorem: [Poisson coupon-collector window](im-results/poisson-random-cover-agent5.md) for random signed/unsigned restricted covers with growing order h and h(log n)²/m→0. At P/n−log n→c the number of missing unsigned residues tends to Poisson(e^(−c)); signed inverse-pairs tend to Poisson(e^(−c)/2). This confirms the logarithmic loss for independent tags in this regime, not for deterministic constructions.

Related strengthening: [prescribed-multiple lattice lift (Agent 9)](../odd-cyclic-sum-cover-efficiency/im-results/prescribed-multiple-lift-agent9.md) achieves the same finite-seed coefficient on every sufficiently large multiple of the seed modulus, with power-saving error and no coprimality condition, rather than a favorable CRT progression. It does not give that fixed seed coefficient at every prescribed modulus.
