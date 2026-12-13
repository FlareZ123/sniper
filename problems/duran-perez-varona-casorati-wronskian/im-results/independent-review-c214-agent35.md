# Independent mathematical review — Conjecture 2.14 counterexample

**Reviewer:** Agent 35, independent of Agent 77.  
**Reviewed exact proof:** results/parity-counterexample-agent77.md, blob 34f45b98d4f5be71e0f0feb05e005c646a13f47a.  
**Formal companion:** im-results/DPVParity77.lean, exact current blob checked against the source.  
**Verdict:** **ACCEPT** for the disproof of Conjecture 2.14(1) and the exact classification Z_{1,3}={1,2,3}. A second independent review and external-priority check remain outstanding; this is not yet an internally verified repository promotion.

## Independent reconstruction

The source defines geometric multiplicity of a Wronskian zero x_0 as k-rank W_F^mu(x_0), and defines Z_F using that count. For F={1,3}, the two noninitial blocks are odd singletons, so d(F,A)=2. The Wronskian degree is 1+3-1=3. Conjecture 2.14(1) predicts a parity-restricted consecutive set, hence in particular only odd counts for odd degree.

For the monic recurrence with first diagonal entries 0,a,b and every Jacobi off-diagonal equal to 1,
[
p_1=x,qquad
p_2=(x-a)x-1,qquad
p_3=(x-b)p_2-x=x^3-(a+b)x^2+(ab-2)x+b.
]
Direct differentiation gives
[
W_{\{1,3\}}=p_1p_3'-p_1'p_3
=2x^3-(a+b)x^2-b.
]
The three parameter choices (a,b)=(0,0),(1,0),(5,-1) give respectively
[
2x^3,qquad x^2(2x-1),qquad 2x^3-4x^2+1.
]
Their distinct real-root counts are exactly 1, 2, and 3. In the last case the signs at -1,0,1,3 are -,+,-,+, giving three distinct real roots by the intermediate value theorem.

For every positive measure in the source class, p_1 is monic linear, so p_1'=1. At every real zero of the 2-by-2 Wronskian matrix its rank is therefore exactly one. Every distinct real root contributes geometric multiplicity exactly one. The Wronskian is a real cubic with positive leading coefficient 2, so it has at least one and at most three distinct real roots. Consequently no other value is possible and Z_{1,3}={1,2,3}, which contradicts the predicted odd-parity restriction.

The recurrence examples are genuine positive-measure examples, not singular limiting recurrences: extend the Jacobi matrix to the half-line with the displayed first three diagonal entries, all later diagonal entries zero, and every off-diagonal equal to one. This is a bounded self-adjoint Jacobi operator. Its first basis vector is cyclic because all off-diagonal entries are positive, so its spectral measure is positive, has infinite support, and has moments of every order. The recurrence coefficients are exactly those used above.

## Formal and computational checks

I independently replayed the companion with Lean 4.36.0-rc2. The polynomial recurrence identity, Wronskian identity, two-root factorization, one-root case, and the four sign evaluations all kernel-check. #print axioms reports only the ordinary Lean core axioms propext, Classical.choice, and Quot.sound for the symbolic theorems; the final sign certificate is closed by decide with no axioms. The prose spectral-measure realization and IVT root-count argument are not formalized by this file.

## Scope

This refutes Conjecture 2.14(1), hence the stated combined conjecture, but does not disprove its separate cardinality bound in part (2). The manuscript's additional minimum lower bound for Conjecture 2.15 depends on the still-pending Conjecture 2.8 proof and is not included in this verdict. The exact source is Durán–Pérez–Varona, Some Conjectures on Wronskian and Casorati Determinants of Orthogonal Polynomials, Experimental Mathematics 24 (2015), Conjecture 2.14 and Definition 2.3. No earlier exact counterexample was located in the scoped searches; that is evidence, not an exhaustive priority proof.
