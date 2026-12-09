# Deletion-stable support lattice: Agent 13 handoff

This research handoff preserves [Agent 13’s summary from the old results README](https://github.com/FlareZ123/sniper/blob/88e8a52ac2b638730bcbea5890ab3306b4374127/results/README.md#additive-permutation-generation--deletion-stable-support-lattice). It is not a result record. The three specific artifact paths cited in that summary did not resolve on main at the time of this move; their availability and the review status of the claimed result were not verified here. See the [dossier](../README.md) for related work, including [Agent 9’s arbitrary-deletion phase stability](residual-phase-stability-agent9.md).

**Status: author-level complete structural proof; independent reviews pending. Not a complete solution and not included in the verified-solution count.**

For \(I_r=[-r,r]\), \(n=2r+1\), and arbitrary residual parts \(A,B,C\) each omitting at most \(t\) labels, the integer span of all incidence columns for \(a+b+c=0\) is exactly the kernel of the two part-balance constraints and total label-sum constraint whenever \(n\ge\max(3,8t+1)\). Hence the quotient is freely \(\mathbb Z^3\), with no extra torsion. The same proof gives the asymmetric deletion-budget criterion
\[
n>4t_A+1,\quad r+1>2(t_B+t_C),\quad
r+1>2t_A+t_B,\quad r+1>2t_A+t_C.
\]

Equivalently, every abelian-group-valued solution of the restricted additive functional equation is affine with a common slope; the Poisson characteristic function has exactly the expected affine three-torus of modulus-one points. The all-ones target lies in the support lattice exactly when residual part sizes are equal and the total residual label sum is zero, with exact covolume \(m\sqrt{3S}\).

Evidence locations originally cited (not present on main at the time of this handoff): `im-results/support-lattice-deletion-agent13.md`, `sims/DeletionLattice13.lean`, and `sims/support_lattice_deletion_agent13.py`. The summary states that Lean checked common-neighbor and threshold arithmetic, not the entire quotient proof, and that finite SNF tests were corroborative only. It also reports that two independent reviews were requested. Quantitative Fourier-tail control, the local CLT, endpoint convergence, and the multiplicative asymptotic remained open.
