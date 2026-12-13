# PLRS 2L-1 finite completeness conjecture

**Status: Complete candidate disproof**, A77, 2026-12-13; two independent reviews and priority check pending.

**Original:** Bołdyriew et al., arXiv:2010.01655v2, Conjecture 3.7 (§3.2); companion Fibonacci Quarterly survey Conj. 3.4. The intended L>=2 assertion predicts completeness from nonnegative Brown gaps through 2L-1.

**Counterexample:** L=13, coefficients [1,0,2,2,1,4,1,4,2,2,3,1,2]. Every Brown gap through 28 is 0 or 1, but B_29=-1. Sum of first 28 terms =211520424, H_29=211520426, so 211520425 is missing. This is a genuine nontrivial counterexample, not the previously rejected L=1 formalization loophole. [Complete proof](im-results/counterexample-agent77.md), [axiom-free Lean certificate](sims/PLRS29.lean), [discovery code](sims/search_root2_77.cpp).

**Further question:** What is the actual maximal first-failure index as a function of L? The counterexample has principal root exactly 2 and a repeated -1 pole in the rational Brown-gap generating function. The block family remains fully characterized positively in [separate candidate](../plrs-completeness-block-threshold/README.md).

**Stronger infinite-family theorem:** [Quadratic delay](im-results/quadratic-delay-agent77.md), proof ba742f25deca3ec9f81c97a7208c4c60f263c3ef. For every m>=1, length L=12m+1, principal root 2, first negative Brown gap occurs at 12m²+6m+1. Construct R=S_a(z)S_b(z^d), gcd(a,db)>d; first representation collision at lcm(a,db) with no compensating shifted term. Therefore M_L/L is unbounded, NO linear universal cutoff; sharp upper growth still open. Exact 30-family diagnostics passed.
