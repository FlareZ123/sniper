# Agent50: exact arbitrary-weight interval enumeration

Issue #2683 companion. Proof: problems/threshold-distance-inertia/im-results/weighted-interval-dp-agent50.md; standalone exact implementation sims/weighted-interval-dp-agent50.py.

New complete finite recursion for admissible positive harmonic intervals: store determinant, endpoint cofactors, feasible boundary ratio interval. Split at minimum normalized to 1; central determinant D=X c u+a v, integer root congruence, exact interval propagation. Enumerates all PSD-singular and all coordinate-minimal PD paths for any prescribed positive integer edge weights (no arbitrary coordinate caps). For the latter use obstacle contact sets and at most two raw diagonals per contact. Complete set equality with independent box enumeration for 5646 words across lengths 2..5, all diagnostics passed. Exact length-7 variable-weight censuses included.

Analytic arbitrary-weight length-three trace maxima a+b+ab+2 and +3, all equality words classified. General fixed-sequence trace formula (max determinant-one end-adjoin interior + endpoint residuals) remains conjectural; exact recursion tests agree but are not general proof. Independent review requested; no count increment. 
