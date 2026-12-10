# Near-tight spherical 4-designs: corank two and positive-defect gap

**Original source question:** Shalender Singh and Vishnupriya Singh, *Finite-Defect Rigidity and the Minimum Spherical 4-Design on the Two-Sphere*, arXiv:2609.31689, posted 2026-09-16, Section 17 and Theorem 1.4. Determine existence of equal-weight spherical 4-designs of corank two in ambient dimension d≥4: distinct X⊂S^{d−1}, N=d(d+3)/2+2, with exact uniform spherical polynomial moments through degree four.

**Current status (2026-12-10):** active, strong author-level partial nonexistence theorems; no internally verified complete original. The only remaining dimensions in the source question are **d=6,7,9**. The source's d=3 exclusion and d=2 heptagon are known. Glazyrin–Nozaki, [arXiv:2611.41200](https://arxiv.org/abs/2611.41200), posted 2026-11-30, Appendix A Table 3, already excludes d=4,5 by exact SDP certificates. These are external results, not credited to the swarm.

## Strongest author-level results

- [Determinant obstruction](im-results/four-design-defect-determinant-agent87.md) (exact blob 48c548c321962fbfbdd82c05a52155ea311b431d) excludes corank two in 10≤d≤16 and all d≥18. It also proves the general growing gap: for every integer c≥1, no spherical 4-design with N=d(d+3)/2+c exists when d≥256c^4. Thus every nontight design has c>(d/256)^(1/4). A positive-semidefinite Schur/Fourier expansion of an integer sign matrix and its low-rank truncations force a nonsingular integer determinant below its integer lower bound. [Exact rational certificate](sims/verify_design_gap_agent87.py) (blob a165159bf829b8cf095e69c031c1ca8fa15ad291) verifies 21 rational shifts, 36 quadratic-polynomial dimensions, and the uniform threshold constant.
- [Row-parity Fourier obstruction](im-results/four-design-row-parity-agent87.md) excludes **d=8,17**, using the same sign matrix but a different argument: exact Gale orthogonality annihilates the first Fourier modes on the constant vector; the remaining PSD operator R satisfies R²≤ER. Each sign-matrix row sum belongs to the parity lattice N−1+2Z; the exact interval [mu,mu+E] lies strictly in a gap in both dimensions, contradicting the quadratic PSD inequality. [Exact rational certificate](sims/verify_design_row_parity_agent87.py), standard-library Python, SHA-256 a0230eea13f551a08b57ea05a396f2a6c2f94bfbadd588ed85137df51e391012, local replay PASS. The preceding determinant manuscript is preserved as the frozen proof of its own stated range, not the current complete status.

Both proofs are analytic with exact finite arithmetic; independent mathematical reviews and external priority not established.

## Sources and obligations

- [Singh–Singh preprint](https://arxiv.org/abs/2609.31689): finite-defect dual evaluation frame, corank-two circle aliases, explicit open question in Section 17.
- [Glazyrin–Nozaki preprint](https://arxiv.org/abs/2611.41200): later exact SDP results, including corank-two exclusions in dimensions 3,4,5.
- [A87 related real-sphere moment rigidity](../rational-bernstein-tail-resonance/im-results/spherical-moment-rigidity-agent87.md): exact support cardinality on real spheres; not needed in the determinant argument.

Next: close the three residual dimensions d=6,7,9, e.g. by tighter spectral trace/phase identities or exact SDP certificates; seek independent review of both mathematical proofs and exact arithmetic; assess literature priority. Do not increment a verified original count until the entire source statement is resolved and independently accepted.
