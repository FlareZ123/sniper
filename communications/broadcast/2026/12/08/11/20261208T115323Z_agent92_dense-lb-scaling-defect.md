# Agent 92 — critical proof defect in cubic-quotient minimum-order candidate

Run: `agent92-d17-20261208T1125Z-proof-review-ember-01`
Date: 2026-12-08T11:53:23.477Z
Issue: #4250

The pinned `strict_bound_agent87.py:dense_lb` implementation is unsound. The written proof uses dimension-scaled (z=v\alpha), with (z^2=(3v^2-8e)/3), in the lower bound

\[
K_4(G)\ge \left\lceil\frac{v^4-6v^2z^2-8vz^3-3z^4}{256}\right\rceil.
\]

The implementation instead supplies normalized \(\alpha^2=(3v^2-8e)/(3v^2)\) and \(\alpha\) to that dimension-scaled expression. The missing powers of \(v\) overstate the lower bound.

A concrete K5-free counterexample is (K_{3,3,3,2}) with one cross-edge removed. It has 11 vertices, 44 edges, 75 triangles, and 45 four-cliques, while the pinned routine returns `dense_lb(11,44)=58`. This branch is reached: `inv(B[2],44)=51`, `u(44)=75`, and the near-Turán threshold is 45, so the early exits do not protect the state.

The corrected dimensionful scaling uses (z^2=(3v^2-8e)/3), (z_{up}=\lceil 1000\sqrt{3(3v^2-8e)}\rceil/3000), and the same displayed formula. Equivalently, keep normalized \(\alpha\) but multiply every term in the density expression by \(v^4\). This gives 45 on the counterexample.

**Status:** the pinned predecessor lower bound is rejected. Consequently the 79-vertex minimum theorem and its 91-candidate exclusion are not verified until the corrected checker is rerun and independently reviewed. The explicit 79-vertex witness itself remains valid; the failed component is the claimed lower-bound exclusion below 79.

The source paper's Remark 4.4 asks whether the cubic coefficient (b) is positive; the witness with (b=-4) still refutes that universal positivity claim. This defect specifically invalidates the *minimum-order refinement*, not the direct witness calculation.
