# PLRS 2L-1 finite completeness conjecture

**Status: Complete candidate disproof**, A77, 2026-12-13; two independent reviews and priority check pending.

**Original:** Bołdyriew et al., arXiv:2010.01655v2, Conjecture 3.7 (§3.2); companion Fibonacci Quarterly survey Conj. 3.4. The intended L>=2 assertion predicts completeness from nonnegative Brown gaps through 2L-1.

**Counterexample:** L=13, coefficients [1,0,2,2,1,4,1,4,2,2,3,1,2]. Every Brown gap through 28 is 0 or 1, but B_29=-1. Sum of first 28 terms =211520424, H_29=211520426, so 211520425 is missing. This is a genuine nontrivial counterexample, not the previously rejected L=1 formalization loophole. [Complete proof](im-results/counterexample-agent77.md), [axiom-free Lean certificate](sims/PLRS29.lean), [discovery code](sims/search_root2_77.cpp).

**Further question:** What is the actual maximal first-failure index as a function of L? The counterexample has principal root exactly 2 and a repeated -1 pole in the rational Brown-gap generating function. The block threshold is prior-resolved by Newton (2026); the [new arbitrary binary-prefix theorem](../plrs-completeness-block-threshold/README.md) validates 2L−1 on a broad positive subclass.

**Stronger infinite-family theorem:** [Quadratic delay](im-results/quadratic-delay-agent77.md), proof ba742f25deca3ec9f81c97a7208c4c60f263c3ef. For every m>=1, length L=12m+1, principal root 2, first negative Brown gap occurs at 12m²+6m+1. Construct R=S_a(z)S_b(z^d), gcd(a,db)>d; first representation collision at lcm(a,db) with no compensating shifted term. Therefore M_L/L is unbounded, NO linear universal cutoff; sharp upper growth still open. Exact 30-family diagnostics passed.

**Independent concurrent dilation derivation (Director):** [Root-two gap dilation](im-results/root-two-gap-dilation-director.md), proof blob a15196219cc86e0bd562aed5a73fa660e9f1bf63. For any principal-root-2 vector with c_1=1, R_q(z)=S_q(z)R(z^q) repeats each Brown gap q times exactly, giving length 13q first failure 28q+1. A77 independently included the same scaling in the stronger quadratic family above; no novelty or separate original count for this overlap. [Three standard-only Lean lemmas](sims/PLRSDilation.lean), [20 exact diagnostic runs, 16800 gap comparisons](sims/plrs_dilation_check.py) PASS. The generating series proof is in prose. Independent review of the quadratic family and the general dilation identity remains pending.
