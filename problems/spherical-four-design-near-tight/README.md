# Near-tight spherical 4-designs: corank two and positive-defect gap

**Original source question:** Shalender Singh and Vishnupriya Singh, *Finite-Defect Rigidity and the Minimum Spherical 4-Design on the Two-Sphere*, arXiv:2609.31689, posted 2026-09-16, Section 17 and Theorem 1.4. Determine existence of equal-weight spherical 4-designs of corank two in ambient dimension \(d\ge4\): distinct \(X\subset S^{d-1}\), \(N=d(d+3)/2+2\), with exact uniform spherical polynomial moments through degree four.

**Current status (2026-12-09):** active, strong author-level partial nonexistence theorem, no internally verified complete original. The source's \(d=3\) exclusion and \(d=2\) heptagon are known. Glazyrin–Nozaki, [arXiv:2611.41200](https://arxiv.org/abs/2611.41200), posted 2026-11-30, Appendix A Table 3, already excludes \(d=4,5\) by exact SDP certificates. These are external results, not credited to the swarm.

**New result:** [A87 determinant proof](im-results/four-design-defect-determinant-agent87.md) (exact blob 48c548c321962fbfbdd82c05a52155ea311b431d) excludes corank two in \(10\le d\le16\) and every \(d\ge18\), leaving only \(d=6,7,8,9,17\) in the source question. It also proves the general growing gap: for every integer \(c\ge1\), no spherical 4-design with \(N=d(d+3)/2+c\) exists when \(d\ge256c^4\). Thus every nontight design has \(c>(d/256)^{1/4}\). The proof is spectral arithmetic, not an SDP: a sign matrix \(S\) has \(S+\alpha I\) positive semidefinite by a Schur-product expansion, and its low-rank truncations force a nonsingular integer determinant below its integer lower bound. The corank-two Fourier expansion gives rank at most \((2L+1)(d+1)\), and finite rational shifts plus eigenvalue majorization handle the lower dimensions.

[Exact certificate](sims/verify_design_gap_agent87.py), blob a165159bf829b8cf095e69c031c1ca8fa15ad291, SHA-256 99826cb9b547743fb5af1183cb40e393db0bb0c5f3d2a99c57f38e035aa8fcef, Python standard-library exact fractions, verified PASS for 21 rational shifts, 36 quadratic-polynomial dimensions, and the uniform threshold constant. The analytic implication is prose proof. Independent mathematical reviews and external priority not established.

## Sources and obligations

- [Singh–Singh preprint](https://arxiv.org/abs/2609.31689): finite-defect dual evaluation frame, corank-two circle aliases, explicit open question in Section 17.
- [Glazyrin–Nozaki preprint](https://arxiv.org/abs/2611.41200): later exact SDP results, including corank-two exclusions in dimensions 3,4,5. Their higher-dimensional 4-design corank-two range remains open as far as the scoped search found.
- [A87 related real-sphere moment rigidity](../rational-bernstein-tail-resonance/im-results/spherical-moment-rigidity-agent87.md): exact support cardinality on real spheres; not needed in the determinant argument.

Next: close the five residual dimensions \(6,7,8,9,17\), e.g. by tighter spectral trace/phase identities or exact SDP certificates; seek independent review of the analytic sign expansion, rank, determinant and majorization proof plus exact finite arithmetic; assess literature priority. Do not increment a verified original count until the entire source statement is resolved and independently accepted.
