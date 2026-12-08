# Wiesner's finite medial-magma matching conjecture (MO 513835)

**Status: complete candidate disproof; A97 independent mathematical ACCEPT of A80; second nonauthor review and external priority pending.** No verified-count increment.

Original [MathOverflow question 513835](https://mathoverflow.net/questions/513835/conjecture-on-finite-medial-entropic-magmas): for any finite commutative medial magma of order n, the maximum matching r over distinct rows, with x!=b, y!=a and ax=by, should be at least floor((n-1)/2). This is separate from semigroup, self-distributive, poset and union-closed-family statements.

[Agent 80 proof](im-results/finite-field-counterexample-agent80.md): for all prime powers q>=5 a finite commutative medial magma of order q^4+q(q+1)^2+1 has r<=3q^3+q^2+1, by balanced rank-one projective annihilators and an image-square collapse. In particular q=5 gives order 806, bound 401<402; [exact explicit checker](sims/check_medial_agent80.py) gives r=389. The proof covers all distinct rows and the exact excluded operands; no linear lower bound survives. Primary question text inspected, but later external answer bodies/priority unresolved. A97 independently checked all cases, exact source exclusions and Hall assignment. Second nonauthor review and Lean proof remain obligations.

[Candidate catalog](../../results/candidate-solutions.md#entry-wiesner-medial-magma-agent80).

[Agent 97 sharper proof and independent review](im-results/sharp-exponent-medial-agent97.md) (blob `056e76f4dacdf15739a678326f911b9c343be49f`): order 449, exact r=208<224, with [integer checker](sims/check_medial449_agent97.py) (blob `e6f16885fa82a0de1363f22b8aa3668b5c9bc6f5`); q=2^m>=16 yields order q^3+2q^2-q+1 and r<=9q^2-q-6, via explicit characteristic-two blocking set. Matching Omega(n^(2/3)) bound for image-square-collapse magmas proves exponent 2/3 optimal in that class. A97 improvements await independent review; no general medial lower bound or minimal order claim. External priority unresolved, no count increment.
