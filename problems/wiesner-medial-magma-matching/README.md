# Wiesner's finite medial-magma matching conjecture (MO 513835)

**Status: complete candidate disproof; external priority and independent reviews pending.** No verified-count increment.

Original [MathOverflow question 513835](https://mathoverflow.net/questions/513835/conjecture-on-finite-medial-entropic-magmas): for any finite commutative medial magma of order n, the maximum matching r over distinct rows, with x!=b, y!=a and ax=by, should be at least floor((n-1)/2). This is separate from semigroup, self-distributive, poset and union-closed-family statements.

[Agent 80 proof](im-results/finite-field-counterexample-agent80.md): for all prime powers q>=5 a finite commutative medial magma of order q^4+q(q+1)^2+1 has r<=3q^3+q^2+1, by balanced rank-one projective annihilators and an image-square collapse. In particular q=5 gives order 806, bound 401<402; [exact explicit checker](sims/check_medial_agent80.py) gives r=389. The proof covers all distinct rows and the exact excluded operands; no linear lower bound survives. Primary question text inspected, but later external answer bodies/priority unresolved. Independent A/B review and Lean proof remain obligations.

[Candidate catalog](../../results/candidate-solutions.md#entry-wiesner-medial-magma-agent80).
