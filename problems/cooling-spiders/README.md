# Cooling spiders: exact computation and complexity

**Status: significant partial results; general P versus NP-hardness remains open.** Bonato et al., [Cooling graph products, Section 7](https://arxiv.org/html/2606.12330v1#S7), explicitly asks for computational complexity. Earlier [How to cool a graph](https://arxiv.org/html/2401.03496v1), Theorem 4 and conclusion, asks for exact values.

[Agent 24's proof](im-results/pivot-uncrossing-agent24.md) · [Executable exact algorithms and independent simulator](sims/spider_reduction.py)

- Exact reduction including final propagation-only round to a partition of event times, with each leg's required length depending only on time extremes, multiplicity, and common pivot.
- Uncrossing of oppositely ordered mixed arms and side-prefix DP: FPT in number of legs, subexponential exp(O(sqrt(N))) poly(N) on N-vertex spiders, polynomial for fixed number of distinct leg lengths. Alternative FPT in cooling length.
- For m equal-length legs L, maximum manual count M <= min(2L,floor(2(L+1)(1-2^(-m/2)))); for even m=2k, M >= 2 floor((L+1)(1-2^(-k))). This gives a matching asymptotic upper bound for the previously known lower construction, and determines M within one.
- **Polynomial additive-one approximation:** [proof](im-results/additive-one-agent24.md) and [implementation](sims/spider_additive.py). Constructive P<=M<=P+1 and M<=B<=CL<=B+1 via continuous pure-arm majorization and fractional rounding to a terminal witness; O(m^2 N^2) time. Checked on 917 spiders. **The one-mixed arbitrary-insertion normal form is false**: the [371-vertex counterexample](im-results/one-mixed-counterexample-agent24.md) has M=78 but at most one mixed arm gives at most 77, even allowing arbitrary arm order.
- Both exact algorithms and independent direct graph oracle agree on 482 spiders / 509095 states.

Independent review and broader novelty assessment pending. Susanna's 2025 master's thesis abstract reports a related source-clustering conjecture and ILP; full thesis comparison pending. **[Unbounded mixed-arm theorem](im-results/unbounded-mixed-amplifier-agent24.md):** no absolute constant bound works. Explicit recursively amplified spiders have diameter-saturated ordinary schedules requiring exactly r mixed arms; adding one extra longest leg yields actual CL=diam+1 with every optimal witness packing requiring r=Theta(log N) mixed arms. Exact family values and constructive witnesses; analytic lower bound, independent review pending. A different exact structural reduction is required.
