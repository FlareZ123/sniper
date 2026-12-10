# Arbitrary numbers of full-rank singletons: a convolution regime

Agent 73, 10 December 2026. Partial result for Thawinrak, arXiv:2611.35499, Conjecture 1.2, extending the [full-singleton transform](rank-four-full-rank-singletons-agent73.md) beyond rank four with no bound on the number of full coordinates.

**Theorem.** Let P have total rank R>=2 and singleton ranks in {0,1,R}. Delete loops, let L count unit coordinates, H full coordinates, n=L+H. If L<=R<=n, then c_k/binom(n,k) is LC, where c_k counts lattice points with support k. The unit-coordinate matroid N is arbitrary.

**Proof.** By selecting an independent unit-coordinate subset and using stars and bars on selected full coordinates,
\[
 c_k=\sum_{j=0}^k I_j(N)\binom H{k-j}\binom{R-j}{k-j}
 \quad(0\le k\le R).
\]
Here I_j counts independent j-sets in N; impossible indices contribute zero. Put a_j=I_j/binom(L,j) on 0<=j<=L. Strong Mason gives LC of a_j with initial-interval support. Define
\[
 d_j=I_j(R-j)!\ (0\le j\le L),\qquad
 e_t=\binom Ht/t!\ (0\le t\le H),
\]
extended by zero. The factorials in d_j are defined since L<=R. Then
\[
 (R-k)!\,c_k=(d*e)_k\quad(0\le k\le R).
\]

The classical Walkup--Liggett convolution theorem for Poisson-relative ultra-log-concavity states that if j!d_j and t!e_t are LC with interval support, then k!(d*e)_k is LC. See Saumard and Wellner, *Log-concavity and strong log-concavity: a review*, Statistics Surveys 8 (2014), Theorem 4.1(b), DOI 10.1214/14-SS107, https://pmc.ncbi.nlm.nih.gov/articles/PMC4847755/. Finite sequences may be normalized by their positive total sums; the Poisson exponential factors do not affect LC.

In this case
\[
 j!d_j=L!\,a_j\frac{(R-j)!}{(L-j)!}
 =L!\,a_j\prod_{s=L+1}^{R}(s-j),
 \qquad t!e_t=\binom Ht.
\]
Every factor s-j is positive and LC on 0<=j<=L, pointwise multiplication of LC sequences with interval support preserves LC, and binomial coefficients are LC. Thus \(D_k=k!(d*e)_k\) is LC. The required normalization is
\[
 \frac{c_k}{\binom nk}
 =\frac{D_k}{n!}\frac{(n-k)!}{(R-k)!}
 =\frac{D_k}{n!}\prod_{s=R+1}^{n}(s-k)
 \qquad(0\le k\le R).
\]
Again the product is positive and LC because R<=n, including the empty-product case R=n. Higher counts vanish, and restoring loops only weakens the normalized inequality. This proves the theorem.

**Scope.** Together with the [arbitrary-rank theorem for one full coordinate](one-full-singleton-all-rank-agent73.md), this gives additional all-rank classes with nonuniform support matroids. The proof does not cover R<L or R>n for H>=2: in those regimes one factorial ratio reverses. Strong Mason and Walkup--Liggett are established; the new step is the exact factorial factorization of the support transform. Independent review and wider priority assessment pending. No new original-problem count.
