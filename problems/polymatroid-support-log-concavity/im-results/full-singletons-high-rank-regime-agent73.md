# A finite-order convolution criterion when R>n

Agent73, 10 December 2026. Companion to [the convolution regime](full-singletons-convolution-regime-agent73.md), still a partial theorem for Thawinrak Conjecture 1.2.

**Theorem.** In the unit/full-singleton class of total rank R>n=L+H with L unit and H full nonloop coordinates, let r be the rank of the unit-coordinate matroid. Define
\[
 u=\left\lceil\frac{L(L-1)}{R-L}\right\rceil.
\]
If \((R-n)u\le (L-r+1)(L-r+2)\), then the support sequence is strongly log-concave. Thus the regime R>n admits a further explicit sufficient condition even with arbitrary H.

**Proof.** Use the exact formula and sequences d_j=I_j(R-j)!, e_t=binom(H,t)/t! from the companion. Since R>n, the support ends at m=H+r<=n and (R-k)!c_k=(d*e)_k for all k<=m. Write a_j=I_j/binom(L,j), LC by strong Mason, and set N=L+u, K=N+H=n+u. We claim d is ULC of order N. Indeed
\[
 \frac{d_j}{\binom Nj}=\frac{L!}{N!}a_j\frac{(R-j)!(N-j)!}{(L-j)!}.
\]
The successive ratios of the factorial factor are (L-j+1)/((R-j+1)(N-j+1)). Their nonincrease at j to j+1 is equivalent, by positive cross multiplication with x=L-j, to
\[
 (R-L)(N-L)\ge x(x+1).
\]
For j=1,...,L-1 this follows from the definition of u; zero coefficients at the end cause no problem. Thus d is ULC(N). Also e is ULC(H) because e_t/binom(H,t)=1/t! is LC. The finite-order Liggett convolution theorem (Gurvits, Electronic Journal of Combinatorics 16 (2009), N5, Theorem 1.1) shows d*e is ULC(K). In particular \(z_k=(d*e)_k/\binom Kk\) is LC.

The target sequence is
\[
 \frac{c_k}{\binom nk}=\frac{K!}{n!}z_k
 \frac{(n-k)!}{(K-k)!(R-k)!}.
\]
The successive ratios of the factorial factor are (K-k+1)(R-k+1)/(n-k+1). For k to k+1 their nonincrease is equivalent, with x=n-k, to x(x+1)>=(K-n)(R-n)=u(R-n), again by cross multiplication. At all nontrivial centers k<=m-1 we have x>=L-r+1, so the assumed condition suffices. Products of LC sequences are LC. Restoring loops weakens the normalization. This proves the theorem, including L=0 or 1.

The criterion is sufficient, not necessary. It uses established Mason and Liggett and exact factorial ratio inequalities. No independent review or original-problem count. General R>n outside the condition, and R<L for multiple full singletons, remain open.