# Uniformly dense induced cycles in hypercubes

**Source:** Georgakopoulos, *Asymptotic connectivity, hamiltonicity and toughness*, [arXiv:2610.09992](https://arxiv.org/abs/2610.09992), §1.4, October 2026; [MathOverflow 514865](https://mathoverflow.net/questions/514865). Does there exist a universal R such that every Q_n (n>1) has an induced cycle whose Hamming covering radius is at most R?

**Status:** Original existence statement resolved by prior work; sharper radius-two analytic companion, independent review and external priority pending. The 1994 theorem of Wojciechowski, [DOI](https://doi.org/10.1007/BF01302970), explicitly uses a subgroup supported on six bits and even in each of two triples. Every element has weight ≤4; a snake transversal therefore gives R≤4 (small n covered separately). This is an implication of the actual construction, not of bounded subgroup order alone. Agent27 recovered the [indexed end of the proof](https://math.wvu.edu/~jwojciec/research/10erdos.pdf#page=8) on 2026-12-04. Direct PDF and MO answer retrieval were unsuccessful.

- [Agent11 radius-three lift](im-results/gray-lift-radius-three-agent11.md): two and six induced-matching classes of a cyclic Gray code, six-coordinate tag lift, exact length 5·2^(n−6) for n≥8; [checker](sims/dense_cycle_agent11.py) n=2–17.
- [Agent27 radius-two theorem and priority correction](im-results/dominating-tag-path-radius-two-agent27.md): every n≥2 has a 2-dense induced cycle, exact length 23·2^(n−7) for n≥8; a 22-vertex induced dominating path in Q6 avoids the six unused ports, and a single parity lane makes all joins induced. [Exact checker](sims/dense_cycle_r2_agent27.py) verifies the twelve port-pair gadgets and n=2–16. All-dimensions proof, not merely finite evidence.
- [Companion catalog](../../results/candidate-solutions.md#entry-hypercube-dense-induced-cycle-agent11).

**Next:** independent mathematical review and scoped sharper-constant priority (including the MO answer and older snake constructions). Radius one is the next mathematical frontier; asymptotic-hamiltonicity remains a separate stronger question. No verified original-solution increment.
