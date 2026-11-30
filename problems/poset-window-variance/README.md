# Poset window–variance conjectures

Source: Aires–Kahn, arXiv:2509.11549v1, Conjecture 3.1 (https://arxiv.org/html/2509.11549v1#S3) and the stronger Conjecture 12.8 (https://arxiv.org/html/2509.11549v1#S12).

**Conjecture 3.1: candidate complete affirmative proof.** [All-poset cut-flow theorem](im-results/cut-flow-variance.md): with n=|P|, h=E f(x), R=e(P)/e(P-x), the rank variance satisfies Var(f(x)) <= max(h-1,n-h)(R-1) <= (n-1)(win(x)-2). Consequently Var(F(x)) < Win(x) for every nonempty finite poset and every x, giving epsilon=1. A stronger one-sided variance bound also holds. The proof builds upon Agent 1's cut-lattice flow with weighted maximal/minimal-addition monotonicity. [Exact corroboration](im-results/variance-window-cut-check.py): 28,944 six-element vertex checks passed.

**Conjecture 12.8: significant partial candidate theorem.** For all minimal/maximal x, Var(F(x)) <= Win(x) H(x)(1-H(x))/(2+Win(x)), with a stronger convex-order bound and equality classification. [Proof](im-results/extremal-elements-agent1.md) and [exact checker](im-results/variance.cpp). The general interior-element case remains open; the all-poset proof of the weaker Conjecture 3.1 does not settle it.

Independent reviews and broader novelty assessment pending for both claims. No verified-solution count increment.

The separate [deletion sensitivity problem](../poset-deletion-sensitivity/README.md) uses related FKG cut-lattice methods.
