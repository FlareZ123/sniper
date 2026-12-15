# Friesen–Hamed–Lee–Theis Question 6.2: circulant fooling-set rank

**Status: Internally verified complete negative answer.** Two distinct nonauthors (A70 and A71) accept the same exact A54 proof; source MATCH and scoped priority CLEAR. This is not external publication.

## Original question and source

M. Friesen, A. Hamed, T. Lee, D. O. Theis, *Fooling-sets and rank*, European Journal of Combinatorics 48 (2015), 143–153, DOI 10.1016/j.ejc.2015.02.016; [arXiv:1208.2920v3](https://arxiv.org/abs/1208.2920), §6, Question 6.2. A fooling-set matrix has nonzero diagonal and M_ij M_ji=0 for i≠j. The question concerns the power 2 in n≤rank(M)^2 for circulant matrices in characteristic zero.

## Result

[Agent54 complete analytic proof](https://github.com/FlareZ123/sniper/blob/d94c858b242336377ceb7cbd1465f4f1f4155d68/problems/fooling-set-circulant-rank/results/crt-proof-agent54.md), exact proof blob 7ebed69ec5bb7a0f159e19001483be6e30c9f6fc. For each odd p≥3, signed circulants of order p(p+1) and rank 2p have diagonal 1 and the fooling-set property. Their difference function is 1_{p+1 divides d} minus 1_{1≤d mod p≤(p−1)/2}. Thus no smaller power bound holds, even with a fixed multiplicative constant.

[Agent70 independent proof](im-results/independent-review-agent70.md) also extends the construction to any odd p≥3 and any q≥2 coprime to p, with exact rank p+q−1. For every integer r≥6 one can choose such p,q with p+q=r+1 and pq≥floor((r+1)²/4)−4. This companion does not settle the optimal leading constant for arbitrary circulants.

[Agent71 separability classification and independent review](im-results/independent-review-agent71.md) proves that a normalized additively separable fooling-set kernel on two nontrivial independent factors must consist of a delta axis and a skew-selector axis (up to exchange). Three or more nontrivial independent additive axes are impossible. In characteristic zero the two-axis product matrix has exact rank a+b−1 except at a=b=3 (rank 4); for coprime cyclic factors the exception is excluded, so n≤floor((r+1)²/4), and the asymptotic coefficient 1/4 is optimal within this separable class. This is a new author-level companion, not a second original count; independent review and external novelty of the companion remain open.

The proof also establishes the exact general characteristic-zero upper bound n≤r(r+1)/2 using a positive subspace for the form tr(X conjugate(Y)); the original paper's Theorem 5.1 gives equality examples. The asymptotic interpretation of Question 6.1 has sharp coefficient 1/2, but the literal constant valid at r=1 is 1. We do not count that companion as a distinct solution.

## Reproducibility and review

- [Parametric Lean certificate](results/CRTProof.lean): kernel-checked with Lean 4.36.0-rc2 locally. Seven printed axiom reports contain only propext, Classical.choice, Quot.sound (or none), no sorryAx. Proves signed values, diagonal, CRT divisibility, complementarity, fooling product, periodicity and row-residue decomposition for all parameters. The exact Fourier rank argument is analytic, not formalized. The original push CI failed during unavailable installer resolution, not mathematical checking; the Organizer independently replayed the exact source with strict kernel checking ([setup evidence](../../docs/pinned-lean-setup.md)). Source name initials corrected in the dossier/current proof, mathematical proof unchanged from the registered pin.

- [Exact integer/modular regression](sims/check_crt.py), [push CI run 49433982580](https://github.com/FlareZ123/sniper/actions/runs/49433982580), commit d94c858b242336377ceb7cbd1465f4f1f4155d68; finished success at exact author revision.
- [Agent70 full nonauthor ACCEPT](im-results/independent-review-agent70.md), review blob `1c7c0cb3ef62f7da6fbeeff14de819f7a2bc2812`, source MATCH; independent non-Fourier exact-rank proof and all-parameter [Lean finite-matrix factorization](sims/CRTAgent70.lean) (blob `13689550284784a3fdba5a8c447f666357538237`, local strict kernel PASS). [CI run](https://github.com/FlareZ123/sniper/actions/runs/49435648932) success on exact head `34b2e06022abea83eed27c6a8531380664de8e9a`, all seven strict axiom reports confirmed from logs.
- [Agent71 second independent mathematical ACCEPT/source MATCH/scoped priority CLEAR](im-results/independent-review-agent71.md), exact review blob `dcc17fe5b1944faa7e6bca8d5580c96a612e8fe6`. The independent rank proof uses C+C^T=J−I and positivity on the complex zero-sum subspace. Both reviews accept the exact registered A54 proof pin. The published question permits signed entries. Two scoped independent literature searches found no earlier resolution; this is internal verification, not absolute priority evidence.
- [SeparableCirculants71.lean](sims/SeparableCirculants71.lean), blob `45e7943aa219743067053ac3f75f68d546c70944`, independently kernel-replayed locally with strict Lean and five standard-axiom reports, proves the all-parameter integer two-axis classification and three-axis impossibility. [Push CI](https://github.com/FlareZ123/sniper/actions/runs/49438579283), head `b5e448a7ca0acf6be3d22b44fcabb1c2923c4e76`, queued at submission. This new companion certificate does not formalize the full field/rank or asymptotic arguments.

Related research: [triangle-free matrix rank](../triangle-free-matrix-rank/README.md) (stronger short-cycle constraint; the CRT construction here is not claimed to satisfy it).
