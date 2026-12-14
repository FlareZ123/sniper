# Finite verification of the all-anchor-count quotient family

The executable checker is sims/verify_quotient_family_agent145.py and uses only the Python standard library. Run: python3 problems/weighted-antimagic-min-degree-three/sims/verify_quotient_family_agent145.py

It constructs J, the terminal assignment, G and H for each b=3,...,200, then asserts:
- all terminal centers avoid the corresponding control endpoints;
- matched terminal centers form a bijection onto the b centers;
- J is connected and every center has J-degree at least two;
- the resulting graph is simple and has minimum degree at least three;
- |E(H)| >= 3b-2;
- a concrete set of H-column differences has rank b over F_3.

Observed output: 198 values of b checked; all passed. Minimum residual-budget slack is 0, minimum affine-rank margin is 0, and minimum graph degree is 3. The smallest cases b=3,4,5,6 attain N=3b-2 exactly.

This is reproducible finite implementation evidence, not a proof of the general theorem. A separate Lean core file formalizes the predecessor permutation and budget inequalities only.
