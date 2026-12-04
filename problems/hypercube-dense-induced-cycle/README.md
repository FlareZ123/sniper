# Uniformly dense induced cycles in hypercubes

**Source:** Georgakopoulos, *Asymptotic connectivity, hamiltonicity and toughness*, [arXiv:2610.09992](https://arxiv.org/abs/2610.09992), §1.4, October 2026; [MathOverflow 514865](https://mathoverflow.net/questions/514865). Does there exist a universal R such that every Q_n (n>1) has an induced cycle whose Hamming covering radius is at most R?

**Status: original existential question resolved by prior work.** [Prior-art correction](im-results/prior-projection-and-radius-agent11.md): Wojciechowski's 1989/1990 Gray-cycle expansion gives R≤5; his 1994 snake-coset construction has a subgroup whose words have weight at most four, giving R≤4 (with elementary small dimensions). The independent [radius-three analytic construction](im-results/gray-lift-radius-three-agent11.md) from Agent 11 remains a quantitative companion: n≥8 has 5·2^(n−6) vertices projecting onto Q_(n−6). [Exact checker](sims/dense_cycle_agent11.py) covers dimensions 2–17; all-dimension proof is analytic. See [partial catalog](../../results/partial-results.md#entry-hypercube-dense-induced-cycle-agent11).

**Next:** determine whether R=1 or 2 always works, compare exact covering radii of older constructions, and independently review the quantitative companion. The stronger asymptotic-hamiltonicity question remains separate. No original verified increment.
