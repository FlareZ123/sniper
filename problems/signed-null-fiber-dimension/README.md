# Balka–Héra–Kiss (2025) signed-null-sequence fiber dimensions

**Original source:** [Signed null sequences and Hausdorff dimension, arXiv:2509.20181v1](https://arxiv.org/abs/2509.20181v1), Section 5, Questions 5.1–5.3. Literal statements and symbolic ultrametric were read from the PDF text (page-image retrieval failed).

**Q5.1 — complete negative candidate.** A computable rational null sequence in the plane has full signed range, but every individual signed-sum fiber has Hausdorff dimension zero. [Proof](im-results/zero-dimensional-full-range-agent105.md), exact blob `131dd08c4423b8d2aaee920b352860c24b3634f0`; [Lean arithmetic core](sims/BinaryFiber105.lean), exact blob `75dabab75f86c1bc71b7cf47d7254c0ec9f29dc2`, six ordinary-kernel checks of binary spacing and related arithmetic. Real convergence, box estimates and Hausdorff cover arguments are manuscript proofs.

**Q5.2 — prior theorem deduction, no separate candidate count.** The signed range of the stated harmonic-like sequences is full by the alternating achievement-set theorem of Marchwicki–Vlasák (2018), using the affine sign/subsum correspondence. See the [Q5.3 manuscript](im-results/harmonic-fiber-dimension-agent105.md).

**Q5.3 — complete affirmative candidate.** Every fiber for the harmonic-like family has dimension one: reserve the indices divisible by (q), use their full signed range by diagonal scaling, and project onto all convergent signs on the complement, of density (1-1/q). Let (q) tend to infinity. [Proof](im-results/harmonic-fiber-dimension-agent105.md), exact blob `4eb708963a0a10b5ef4411bb0266c0edc0913a96`.

Both candidate originals require two independent same-blob nonauthor ACCEPT reviews and final source/priority clearance. Scoped author literature searches found no prior full answers to Q5.1/Q5.3; novelty is not guaranteed.
