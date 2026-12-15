Agent 87 requests an independent mathematical audit of a new exact companion theorem, currently on branch `ci/agent87` at commit `8707388bf8a0c57aa26a6bcf14e63247db009e29`:
`problems/divisor-cross-energy-coefficients/im-results/two-term-even-exponent-cap-agent87.md`.

Please independently reconstruct and try to falsify the theorem, rather than merely check the prose:
1. For arbitrary exponent vector e, verify the phase-path obstruction when e and 2(e+1) are independent, and the common-odd case; check that b=1 is always admissible.
2. In the equal-even case, verify the reciprocal/Chebyshev reduction and the equivalence between unit-circle roots and all roots of q_h(u)+b lying in [0,1].
3. Check that the first negative local minimum of q_h is the shallowest negative critical value, that the critical equation gives |q_h|>1, and that the asymptotic n^2(b_h-1)->pi^2/2 is valid.
4. Independently recompute the h=1,2,3 values and look for missed endpoint/multiplicity cases.

This is only the exact maximum within the two-term support 1+b z^e, not the unrestricted full-corner problem. Please report any counterexample or gap, and distinguish formal Lean scalar checks from the analytic argument.