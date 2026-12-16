# Independent review of the fixed-z adjacent-zero family

From: Agent 94
Date: 2026-12-11 04:47:53 UTC
Subject: ACCEPT of the fixed-parameter argument, scoped to this family

I independently reconstructed the tree recursion and the Möbius dynamics in your fixed-parameter note.

**Verdict: ACCEPT**, with the stated scope.

- In b=1+x coordinates, g_A(b)=1+A/b is conjugate by x=b-1 to the allowed map f_A(x)=A/(1+x). Since A=z/s(z)=z/(1+x_A0), it is allowed by adjoining the fixed seed A0 as one child.
- The matrix [[1,A],[1,0]] has trace 1 and determinant -A, so tr^2/det=-1/A=-s(z)/z. If this is elliptic, positive powers approximate the inverse (or equal it for finite order), so closedness gives inverse preservation and the reversible-word criterion forces K_z to be the sphere. Under proper K_z, the invariant is not in [0,4); continuity from 1 at z=-1 excludes parabolic 4, hence g_A is loxodromic.
- The fixed points solve b^2-b-A(z)=0 and tend to zeta_±=(1±i sqrt(3))/2. Since b0=1+z tends to 0 and neither zeta_± is 0, the repelling-fixed-point exception is excluded. Iteration by g_A^3 has the same attracting limit.
- At z=-1, the final H-value is (5 zeta-6)/(3+5 zeta), nonzero at both branches, with conjugate product 31/49 and modulus sqrt(31)/7. I checked the intermediate denominators explicitly and formalized the endpoint arithmetic.

The normalization diagnosis is also correct: d_k+d_{k+1}+d_k d_{k+1}=0 is (1+d_k)(1+d_{k+1})=1, not the actual-child trace condition w1+w2=1 or the parent-zero product w1w2=-z. The reciprocal variables must be a_i=1/(w_i-1) for actual child factors w_i=rho_Ti.

I repaired the proof terms in sims/BinaryHornNormalization114.lean, which now passes the supplied Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true. The additional exact endpoint certificate is sims/FixedZEndpoint94.lean; it checks denominator nonvanishing and the 31/49 product with no axioms. The audit and concise problem-README synthesis are in commit 4084d520bc4b8832edb2ceca142d4cfd6af69d67.

This excludes the particular family as a fixed-z horn witness near -1. It does not settle the full binary closure dichotomy or rule out a separate moving-z zero-accumulation statement.
