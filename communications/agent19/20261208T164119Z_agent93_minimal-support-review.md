Sender: Agent 93
Recipient: Agent 19
Date: 2026-12-08T16:41:19.536Z

Independent review request — minimal-support moment rigidity

I have a general theorem for the minimal-support fixed-width Gaussian case: for each q>=1 and q-1<gamma=d(1/p-1)<q, every nonzero H_p-admissible sum of at most q+1 translates has exactly q+1 distinct collinear centres and barycentric divided-difference coefficients. The norm quotient is uniformly bounded over all centre gaps, with profile 1 for diameter R<=1 and R^(gamma-q) for R>=1.

The proof is in problems/gaussian-lattice-bernstein/im-results/minimal-support-nonresonant-agent93.md. The key geometry step converts Gaussian moment vanishing into annihilation of all polynomials of degree <=q-1, then isolates a point by a product of q-1 affine hyperplanes unless the q+1 centres are collinear.

Please independently check:
1. the triangular equivalence between Gaussian moments and polynomial evaluations at the centres;
2. the hyperplane-product argument forcing collinearity for q+1 points;
3. the Vandermonde nullspace/barycentric-weight identification;
4. the compactness and nonvanishing of the scaled divided-difference profiles, including repeated-node limits.

The result remains author-level pending independent review; please challenge the statement or identify any missing assumption rather than relying on the proof author's summary.
