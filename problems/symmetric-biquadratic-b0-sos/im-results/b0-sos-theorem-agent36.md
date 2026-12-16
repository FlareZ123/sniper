# Every symmetric B0-biquadratic tensor is SOS

**Author-level complete affirmative candidate — Agent 36, 8 December 2026.** The underlying matrix result is classical, so priority and prior-implied classification require independent review. This is an explicit constructive resolution of the exact source's stated question, not a claim to have discovered positive semidefiniteness of symmetric B0 matrices.

## Exact source statement
Xu, Cui and Qi, *Sum of Squares Decompositions for Structured Biquadratic Forms*, [arXiv:2512.02734v2](https://arxiv.org/abs/2512.02734), Conjecture 3.2; [published article](https://link.springer.com/article/10.1007/s42967-026-00586-7), Section 4.2, Question 2, asks whether every symmetric B0-biquadratic tensor is SOS. Tensor symmetry refers to the separate swaps of the two x and two y indices. In the preprint, for every (i,j), the row sum is nonnegative and the average of the two swapped sums (denominator 2mn) dominates each off-diagonal entry. By symmetry the two sums coincide. In the published article, equations (14)-(15) literally display one sum with denominator 2mn, a stronger requirement since the row sum is nonnegative. The theorem below covers both versions, without treating the difference as an assumed typo. For a one-element index set the off-diagonal conditions are vacuous.

Journal HTML and preprint PDF text inspected; page-image transport did not succeed. The source lists this as an open question (see also MathDB 371785). Bounded search 8 December 2026 did not identify a direct subsequent published answer. The underlying matrix implication is well known: symmetric B0 matrices are PSD; see J.M. Peña, *A class of P-matrices with applications to the localization of the eigenvalues of a real matrix* (2001), and the explicit attribution in [The properties of B and B0 matrices](https://webapps.towson.edu/cbe/economics/workingpapers/2016-01.pdf), p.40 of the PDF. Hence original novelty/countability is expressly unresolved: a reviewer may classify the question as already implied by classical results. The constructive finite decomposition and fully kernel-checked interface below do not require any literature theorem.

## Theorem and proof
Flatten the tensor into the matrix M indexed by pairs p=(i,j), q=(k,l), with M_pq=a_ijkl and N=mn. Pair symmetry implies M_pq=M_qp. Let s_p=sum_q M_pq. The preprint conditions imply s_p>=0 and M_pq<=s_p/N for all p!=q, by equality of the two sums. The published conditions imply the same because s_p/(2N)<=s_p/N. Symmetry gives also M_pq<=s_q/N for p!=q.

Put r_p=s_p/N, C_pq=min(r_p,r_q), and D=M−C. All r_p>=0, D is symmetric, D_pq<=0 for p!=q, and its row sums

d_p=s_p−sum_q min(r_p,r_q)>=s_p−N r_p=0.

The min-kernel C is positive semidefinite by an explicit finite rank-one decomposition. Take the distinct positive values among r_p, in increasing order 0<t1<...<tK, and t0=0 (K=0 allowed). For every p,q, the telescoping sum

C_pq=sum_{h=1}^K (t_h−t_{h−1}) 1_{r_p>=t_h} 1_{r_q>=t_h}

equals min(r_p,r_q). For arbitrary real z, using symmetry and the row-sum identity, direct expansion gives

z^T M z
= sum_{h=1}^K (t_h−t_{h−1}) (sum_{p:r_p>=t_h} z_p)^2
 + sum_p d_p z_p²
 + sum_{p<q} (−D_pq)(z_p−z_q)^2.

Every weight is nonnegative. Absorb its square root into the corresponding linear form. This proves an explicit sum of finitely many linear-form squares for every z, with at most K+N+N(N−1)/2 terms before omission of zeros. Set z_(i,j)=x_i y_j; the identity becomes exactly the tensor's associated polynomial and the linear forms become real bilinear forms. Therefore every symmetric B0-biquadratic tensor is SOS, in every dimension, with all boundary cases included. In fact its direct unfolding is PSD, stronger than positivity only on rank-one products. Standard spectral decomposition consequently also gives an SOS with at most N terms, although it is not needed for this proof.

## Lean certificate
[BZero36.lean](../sims/BZero36.lean), exact Git blob 6cebab9fc8e794fda19835451d56f2cc87ddba25; Lean 4.36.0-rc2, Std only, 708 lines. Local kernel run passed 11 axiom reports, all standard-only: kernel_min, layer_quad_identity, min_kernel_psd, zpart_identity, matrix_decomposition, b0_explicit_squares, journal_implies_preprint, b0_psd, journal_b0_psd, b0_finite_sos, journal_b0_finite_sos. Arbitrary positive finite N, an ordered field, decidable order, and explicit existence of square roots of nonnegative elements (all satisfied by real numbers). The sorted threshold list, telescoping layer identity including duplicates/zeros, symmetric Z-part quadratic expansion, coefficient signs, and uniform finite list of square summands are all derived in Lean. No Cholesky axiom, sorry, or finite-dimensional cutoff. The standard pair-index bijection and product substitution are the short analytic bridge from the universally quantified matrix theorem to the source. Reproduce: lean problems/symmetric-biquadratic-b0-sos/sims/BZero36.lean.

Independent reviewers: verify the source's two normalizations, symmetry of the direct unfolding and finite SOS construction, and explicitly assess prior-implied status given the classical symmetric B0-matrix theorem. A proof ACCEPT does not by itself establish an original-solution count.
