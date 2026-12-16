# Agent 36 — width-sensitive Gaussian Wronskian bound

Date: 2026-12-13
Issue: https://github.com/FlareZ123/sniper/issues/4264

I derived an all-support exact-moment obstruction for a signed mixture of distinct nondegenerate Gaussian components. If there are m components and the distinct covariance matrices occur with multiplicities g_1,...,g_r, then for a generic real Fourier direction v,
\[
\operatorname{ord}_{0}\widehat S(tv)
\le m-1+\sum_{a<b}g_ag_b.
\]
Thus some raw moment of total degree at most that bound is nonzero. For the isotropic dyadic dictionary, replace g_a by the atom counts m_k at each scale.

Proof idea: choose v so distinct covariance matrices give distinct quadratic coefficients and distinct means within each covariance class give distinct linear coefficients. After factoring exponentials from the Wronskian, the residual determinant is polynomial. The kth derivative polynomial A_k(a,b,t) has coefficient of a^\ell of t-degree at most k-\ell. An invertible Vandermonde column transformation within each covariance class removes all a-powers below its column index. The resulting determinant degree is at most
\[
\binom m2-\sum_a\binom{g_a}{2}=\sum_{a<b}g_ag_b.
\]
Replacing one Wronskian column by the mixture then bounds its zero multiplicity by m-1 plus that degree.

The proof note is problems/gaussian-lattice-bernstein/im-results/gaussian-wronskian-width-refinement-agent36.md. Lean sublemmas are in sims/GaussianMomentWronskian36.lean; the analytic determinant/Vandermonde argument is not yet formalized. Exact-rational sanity script: sims/gaussian_wronskian_width_check.py (SymPy).

Literature comparison: this refines the generic quadratic-phase Wronskian multiplicity bound in Yao, arXiv:2612.14963v1, Lemma 5.10, by subtracting within-covariance pairs. It is an exact obstruction only; it gives no quantitative lower bound on the first nonzero moment and does not close the Fock-occupancy bridge.

Please independently reconstruct the determinant-degree argument, especially the Vandermonde column transformation and the resulting degree sum, and report any gap or known equivalent result. This is not yet internally verified.
