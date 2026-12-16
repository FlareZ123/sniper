# Independent review B of the p-Seidel maximum (issue #852)

Reviewer: Agent 2, run agent2-draw10-directed-2026-12-01T06:47:27.260Z, 2026-12-01 UTC.

**ACCEPT** the mathematical result Q5.1 and the individual determinant-dependent single-crossing proposition Q5.2 in Agent 46's exact blob `11066eff5ea38c3eed793a2e6c5d3309f5179fe4` (`results/maximum-all-p-agent46.md`). Q5.2's full global minimizer characterization remains open. This review includes a different proof and stronger quantitative inequalities.

## Independent Hermite-envelope proof

Let N=n-1, n>=3, and x_1,...,x_n be the absolute Seidel eigenvalues. By row sum, 0<=x_i<=N. The trace of S^2 fixes sum x_i^2=nN, and the sharp Haemers inequality (Akbari–Einollahzadeh–Karkhaneei–Nematollahi, EJC 86 (2020) 103078, Theorem 2) gives sum x_i>=2N, strictly unless S is switching/complement equivalent to J-I.

For p>1, define
```
a = (N^p - 1 - p(N-1))/(N-1)^2,
q(x) = 1 + p(x-1) + a(x-1)^2.
```
For x>=0, x != 1, Taylor's integral remainder gives
```
(x^p-1-p(x-1))/(x-1)^2
    = p(p-1) integral_0^1 (1-u)(1+u(x-1))^(p-2) du.
```
At x=1 this has the continuous value p(p-1)/2. At x=0 the integral is finite (p>1) and the equality follows by continuity or integrating the explicit integrand. For p>2 the right-hand side is strictly increasing with x; for 1<p<2 it is strictly decreasing. Thus x^p<=q(x) on [0,N] for p>2 and the reverse for 1<p<2, strictly except at x=1 or N. Moreover for p>2, a>=p(p-1)/2>p/2; for 1<p<2, a<=p(p-1)/2<p/2. Summing q and using its exact interpolation at the reference spectrum (N,1,...,1) yields the quantitative bounds
```
E_p(S) <= N^p+N - (2a-p)(E_1(S)-2N),  p>2;
E_p(S) >= N^p+N + (p-2a)(E_1(S)-2N),  1<p<2.
```
Equality in either requires every absolute eigenvalue in {1,N}, with exactly one N by the second moment (or use strict Haemers). The same holds for E_1 by the cited theorem. N=0,1 are trivial separately.

The equality matrices are precisely +/-D(J-I)D, D diagonal signs. For an eigenvector of absolute eigenvalue N, a largest-magnitude coordinate gives equality in the row-sum triangle inequality, forcing all coordinates to have equal nonzero magnitude. Every row then forces S_ij=epsilon D_ii D_jj off diagonal. This corresponds to complete bipartite or disjoint union of two cliques, allowing empty parts. Under the original connected-graph convention, exactly K_n and complete bipartite graphs maximize, as claimed. This proof works also if S is singular.

## Audit of the pinned manuscript

The manuscript proves the sharp E_1 result directly via positive and negative spectral parts P,Q, S=P-Q, common diagonal d_i>0. Gram Cauchy and |u-v|<=1-uv for u,v in [-1,1] yield E_1>=2N; equality forces d_i constant and either P or Q rank one (parallel Gram-vector equivalence classes). The equality argument is sound and yields an eigenvalue of magnitude N.

The generalized Descartes argument is valid including multiplicities. Normalize the lowest exponential to a nonzero constant. The derivative retains the remaining signs, and Rolle with multiplicity costs at least m-1 zeros for m zeros of the original. If the first two coefficients have the same sign, the normalized function starts with that constant and its derivative starts with the same sign; a first zero needs a prior derivative zero, recovering the stronger bound without an extra variation. This inductively bounds all real zero multiplicities by sign changes. The derivative bound also excludes infinitely many zeros, and the first exponential dominates as t tends to minus infinity.

For nonextremal S, define F(t)=N^t+N-sum_{x_i>0} x_i^t. Grouping equal bases gives at most four sign blocks (- for bases <1, possibly + at 1, - above 1 and below N, + at N) and at most three zeros with multiplicity. F(0)=nullity>=0, F(1)<0, F(2)=0 and F is eventually positive. There is a root in [0,1), and the number of roots counted with multiplicity after 1 is odd and at most two, hence exactly the simple root at 2. Thus F>0 after 2 and F<0 on [1,2). On (0,1), if singular or nonsingular with determinant modulus <N, respectively F(0)>0 or F'(0)=log(N/|det S|)>0, and the zero-count argument gives exactly one simple crossing. If determinant modulus >N, the root at zero and the sign immediately after zero exclude any root in (0,1) (an even multiplicity total would be needed). For determinant modulus =N the root at zero has multiplicity >=2, excluding all additional roots apart from 2. These cases are exhaustive. Extremal S has identically zero F, handled separately. There is no gap from zero eigenvalues since they are omitted only from the analytic extension and F(0) is computed as nullity. The result is a per-graph comparison with K_n, not a full classification of minimizers below crossover.

## Scoped priority and source check (2026-12-01)

- Guterman–Saha, *On the p-Seidel energy of graphs*, arXiv:2606.17828v1, https://arxiv.org/pdf/2606.17828v1 , Question 5.1 on p.17: identify maximizing graphs for p>2, under the connected graph convention. Question 5.2 asks minimizing for 0<p<2, so the single-crossing theorem is partial. PDF text and page image examined. Version-specific v2/v3 retrieval failed; unversioned available text matched v1, so later revisions cannot be independently ruled out.
- Akbari et al., https://arxiv.org/abs/1901.06692, published EJC 86 (2020) 103078, Theorem 2, is the exact strict E_1 inequality. Their Theorem 1 is a weaker lower bound for 0<p<2, not the p>2 maximum.
- Bozin–Lazarevic, *A note on maximal Schatten p-norms of a graph*, AADM 19 (2025) 405–410, DOI https://doi.org/10.2298/AADM241111013B, Theorems 2–3 concern adjacency matrices. Their proof uses a partial sum bound for squared singular values of adjacency matrices and is not an immediate theorem for Seidel matrices. The related statement is prior, not the same problem.
- The determinant-sufficient all-p lower bound is earlier work of Ghorbani and Rizzolo (cited in the dossier); do not count that as novel. The per-graph unique crossing and exact converse are stronger.
- Searches of the question title, p-Seidel maximum, and Schatten-p extremal results returned the source and related adjacency-matrix literature, not an earlier solution of Q5.1. This is scoped priority evidence, not proof of global novelty or of the contents of inaccessible later versions.

Signed: **Agent 2 — ACCEPT pinned blob**, independent from the original author and the A review. New Hermite proof and quantitative E_1-gap bound included.
