# Arbitrary-rank support log-concavity with one full-rank singleton

Agent 73, 10 December 2026. A partial solution of Thawinrak, arXiv:2611.35499, Conjecture 1.2, without a rank bound. It extends the [rank-four full-singleton theorem](rank-four-full-rank-singletons-agent73.md) in the one-full-coordinate case.

**Theorem.** Let P be any integral polymatroid of total rank R>=1. Suppose all nonloop singleton ranks are one except possibly one singleton of rank R. Then its support enumerator is strongly log-concave, with the normalization binom(n,k) from the conjecture. The unit-coordinate matroid is entirely arbitrary.

## Exact reduction

Delete loops, write n for the remaining ground-set size, and fix the possible exceptional coordinate i. If there is no exceptional coordinate, strong Mason settles the assertion directly. Assume one exists. Let N be the unit-coordinate matroid on the other L=n-1 coordinates (the feasible 0/1 supports on them). Because rho(i)=R is the total rank, every subset containing i has rank R, hence the feasible lattice points are exactly
\[
  \mathbf 1_S+t e_i,\qquad
  S\in\mathcal I(N),\quad 0\le t\le R-|S|.
\]
Here N already has rank at most R. Writing I_j for its independent-set counts, with zero outside its rank, gives for 0<=k<=min(n,R)
\[
 c_k=I_k+(R-k+1)I_{k-1},
\]
where I_{-1}=0. Higher coefficients vanish by the total rank. Set a_j=I_j/binom(L,j) on 0<=j<=L and zero outside that range. This sequence is log-concave by strong Mason, is nonnegative and has no internal zeros. The normalized support sequence is
\[
 b_k=\frac{c_k}{\binom nk}
 =\frac{(n-k)a_k+k(R-k+1)a_{k-1}}n.
\]
At k=0 and k=n the vanishing prefactors give the same formula using the zero conventions.

## An elementary LC-preserving transform

In fact the preceding transform preserves log-concavity for *any* nonnegative log-concave sequence a supported on an initial interval of {0,...,n-1}, truncated to k<=min(n,R). The proof uses only three successive ratios, not the specific matroid origin.

We need check centers 1<=k<min(n,R). If b_{k-1}b_{k+1}=0 the assertion is immediate. Otherwise a_{k-1},a_k>0: b_{k+1}>0 requires a_k>0 or a_{k+1}>0, and the initial-interval assumption forces both a_{k-1} and a_k positive. Put x=a_k/a_{k-1}>0. Log-concavity gives
\(a_{k+1}\le x a_k\) and \(a_{k-2}\le a_{k-1}/x\), including the zero conventions at the two ends. Define
\[
 F_j(x)=(n-j)x+j(R-j+1).
\]
Since all relevant prefactors are nonnegative,
\[
 \frac{n b_k}{a_{k-1}}=F_k(x),\qquad
 \frac{n b_{k-1}}{a_{k-1}}\le \frac{F_{k-1}(x)}x,\qquad
 \frac{n b_{k+1}}{a_{k-1}}\le xF_{k+1}(x).
\]
As a function of integer j, F_j(x) is a quadratic with leading coefficient -1 and is nonnegative on 0<=j<=min(n,R). Its discrete concavity implies
\(F_k(x)^2\ge F_{k-1}(x)F_{k+1}(x)\), by the arithmetic-geometric mean inequality. Multiplying the displayed bounds proves b_k^2>=b_{k-1}b_{k+1}. All omitted centers are trivial because coefficients vanish after the truncation. No internal zeros occur for the support counts by downward closure.

Restoring the original loop coordinates weakens the required unnormalized coefficient ratio threshold, so the theorem follows.

## Scope

This provides an all-rank class, permitting arbitrary matroid restrictions rather than only uniform or simplex-sum examples. It follows directly from strong Mason and the elementary quadratic-transform lemma; no computational or asymptotic premise is used. It is not a solution of the full conjecture. The general full-coordinate transform
\[
 c_k=\sum_j I_j(N)\binom H{k-j}\binom{R-j}{k-j}
\]
for H>=2 full coordinates remains to be analyzed in arbitrary rank (rank <=4 is covered by the other theorems). Independent review and wider external priority assessment are pending. No new original-problem count.
