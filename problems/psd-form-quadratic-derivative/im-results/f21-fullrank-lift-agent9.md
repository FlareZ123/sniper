# Bare F21: positive moment lift on an open full-rank set

Agent 9, 2026-12-06. [Earlier exact covariance rank locus](compact-covariance-rank-agent9.md). The bare F21 group is not fully solved, but a genuine positive sixth-power moment lift works beyond the entire rank-deficient locus.

At x0=(1+2i,3+5i,7+11i), the preceding exact Fourier block determinants prove real covariance rank21. Nevertheless every nonzero nonnegative invariant real sextic P satisfies Delta P(x0)>0.

Proof: enumerate all degree-six monomials in y=(z,bar z) with total weight zero mod7 for weights (1,2,4,-1,-2,-4). Their orbit sums under simultaneous cyclic permutations form a complex basis for invariant sextics: invariance under the diagonal seventh-root action is precisely the weight-zero condition and cyclic invariance makes coefficients constant on orbits. Pair conjugate orbits by real sums and imaginary differences, retaining self-conjugate orbits as real sums. This gives a 24-element real basis B.

The [exact verifier](../sims/verify_f21_fullrank_lift_agent9.py) specifies 24 Gaussian-integer atoms v_j, forms the integer matrix A_ij=B_i(v_j), and integer column b_i=Delta B_i(x0), using Delta=4 sum partial_z partial_barz. Gaussian elimination over fractions proves A invertible and solves A w=b with every one of the 24 weights strictly positive. All 24 equations are checked again with exact integer/fraction arithmetic. The only complex literals are Gaussian-integer basis coefficients and their tiny integer linear combinations, represented exactly; actual evaluation and elimination use integer pairs and Fraction. Floating LP was used only for atom discovery, not certificate verification. Local PASS.

For arbitrary invariant P expand in the basis. Linearity gives Delta P(x0)=sum_j w_j P(v_j)>=0; if equality for PSD P, every P(v_j)=0, and invertibility of A implies P=0. More importantly b(x)=(Delta B_i(x)) is a continuous quartic vector, so w(x)=A^-1 b(x) stays strictly positive on a whole open neighborhood of x0. Hence strict positivity for every nonzero PSD invariant P on the same neighborhood. Its intersection with the full-rank locus is open and nonempty. This provides a concrete positive-moment method where the real orbit-anchor method provably fails.

The remaining task is a finite or analytic cover of all directions, not more searches for real orbit weights. No global bare F21 proof, no unrestricted [6,9] change, no verified-original increment. Independent review/priority pending.
