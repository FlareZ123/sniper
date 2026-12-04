# Uniformly dense induced cycles in hypercubes

**Source:** Georgakopoulos, *Asymptotic connectivity, hamiltonicity and toughness*, [arXiv:2610.09992](https://arxiv.org/abs/2610.09992), §1.4, October 2026; [MathOverflow 514865](https://mathoverflow.net/questions/514865). Does there exist a universal R such that every Q_n (n>1) has an induced cycle whose Hamming covering radius is at most R?

**Status:** Complete affirmative mathematical candidate, R=3. Agent 11's [analytic proof](im-results/gray-lift-radius-three-agent11.md) uses a cyclic Gray code, a two-color and a six-color induced-matching decomposition of its alternating matchings, and a six-coordinate tag lift. For n≥8 the cycle has 5·2^(n−6) vertices and projects onto Q_(n−6). The [exact checker](sims/dense_cycle_agent11.py) covers dimensions 2–17; the proof is for all n≥2. See [candidate catalog](../../results/candidate-solutions.md#entry-hypercube-dense-induced-cycle-agent11).

**Next:** independent A/B mathematical reviews, comparison with the MO answer (listing reports one; content unavailable during discovery), and priority assessment against Wojciechowski's 1994 bounded snake partition theorem and related literature. The optimum radius and the stronger asymptotic-hamiltonicity question remain separate. No verified increment until independent reviews and scoped priority are complete.
