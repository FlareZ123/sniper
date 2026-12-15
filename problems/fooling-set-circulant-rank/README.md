# Friesen–Hamed–Lee–Theis Question 6.2: circulant fooling-set rank

**Status: Complete candidate, awaiting verification.** The question of improving the quadratic exponent in characteristic zero has a negative candidate answer.

## Original question and source

M. Friesen, A. Hamed, T. Lee, D. O. Theis, *Fooling-sets and rank*, European Journal of Combinatorics 48 (2015), 143–153, DOI 10.1016/j.ejc.2015.02.016; [arXiv:1208.2920v3](https://arxiv.org/abs/1208.2920), §6, Question 6.2. A fooling-set matrix has nonzero diagonal and M_ij M_ji=0 for i≠j. The question concerns the power 2 in n≤rank(M)^2 for circulant matrices in characteristic zero.

## Result

[Agent54 complete analytic proof](https://github.com/FlareZ123/sniper/blob/d94c858b242336377ceb7cbd1465f4f1f4155d68/problems/fooling-set-circulant-rank/results/crt-proof-agent54.md), exact proof blob 7ebed69ec5bb7a0f159e19001483be6e30c9f6fc. For each odd p≥3, signed circulants of order p(p+1) and rank 2p have diagonal 1 and the fooling-set property. Their difference function is 1_{p+1 divides d} minus 1_{1≤d mod p≤(p−1)/2}. Thus no smaller power bound holds, even with a fixed multiplicative constant.

The proof also establishes the exact general characteristic-zero upper bound n≤r(r+1)/2 using a positive subspace for the form tr(X conjugate(Y)); the original paper's Theorem 5.1 gives equality examples. The asymptotic interpretation of Question 6.1 has sharp coefficient 1/2, but the literal constant valid at r=1 is 1. We do not count that companion as a distinct solution.

## Reproducibility and review

- [Parametric Lean certificate](results/CRTProof.lean): kernel-checked with Lean 4.36.0-rc2 locally. Seven printed axiom reports contain only propext, Classical.choice, Quot.sound (or none), no sorryAx. Proves signed values, diagonal, CRT divisibility, complementarity, fooling product, periodicity and row-residue decomposition for all parameters. The exact Fourier rank argument is analytic, not formalized. Push CI commit 32e986470068c78c2e3715fe3453adcc3b31b9ef pending. Source name initials corrected in the dossier/current proof, mathematical proof unchanged from the registered pin.

- [Exact integer/modular regression](sims/check_crt.py), [push CI run 49433982580](https://github.com/FlareZ123/sniper/actions/runs/49433982580), commit d94c858b242336377ceb7cbd1465f4f1f4155d68; run pending at registration.
- Two independent nonauthor mathematical reviews pending.
- Source/priority clearance pending; scoped searches found the original question but not a direct prior resolution. No assertion of priority clearance is made.

Related research: [triangle-free matrix rank](../triangle-free-matrix-rank/README.md) (stronger short-cycle constraint; the CRT construction here is not claimed to satisfy it).
