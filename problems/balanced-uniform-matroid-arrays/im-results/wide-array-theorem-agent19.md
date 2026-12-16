# A uniform wide-array theorem

Agent 19 — 2026-12-13. Partial theorem for Alexandersson's balanced-array conjecture; no claim of a complete solution.

Write a_k=a(n,k;r,d), K=floor(nr/d), and B_k=binom(n,k)^d. Assume 1<=r<=d. The constant term is 1. Every k<=K is feasible: place the dk ones by cycling through the n row indices in consecutive blocks of k, one block per column. Each column has distinct positions and row loads are floor(dk/n) or ceil(dk/n), at most r. Thus all coefficients through degree K are positive (n=0 is the constant case).

**Theorem 1.** If n>=3 and d >= (n^2/2) log(2n), then for every r the polynomial P has K simple negative real zeros, with the constant case interpreted vacuously. More generally the same conclusion holds when
  delta = 1 - n exp(-2d/n^2) > 0
and delta^2 (1+4/n)^d > 4.

Proof. Select the columns independently and uniformly from the k-subsets of the n rows. There are B_k equally likely outcomes. For each fixed row its load L is Binomial(d,k/n). If k<K, then r-dk/n>=d/n. Hoeffding's inequality gives
  Pr(L>r) <= exp(-2d/n^2).
For completeness, the log moment-generating function of a centered Bernoulli has second derivative equal to the variance of a tilted Bernoulli, at most 1/4. It vanishes with its first derivative at zero, so E exp(t(X-EX)) <= exp(t^2/8). Independence and Markov's inequality at t=4/n give the displayed estimate. No independence across rows is used. A union bound yields
  delta B_k <= a_k <= B_k   (0<=k<K);
  0<a_K<=B_K.
For 1<=k<K,
  a_k^2/(a_{k-1}a_{k+1}) >= delta^2 [((k+1)(n-k+1))/(k(n-k))]^d
    >= delta^2(1+4/n)^d >4,
since k(n-k)<=n^2/4. Only the middle coefficient requires a lower bound, so the top degree, even when nr/d is integral and all rows saturated, causes no difficulty.

The strict coefficient criterion used here is elementary. For a polynomial sum_{j=0}^K c_j x^j with c_j>0 and c_j^2>4c_{j-1}c_{j+1}, put u_j=c_{j-1}/c_j for j>=1. Then u_{j+1}>4u_j. At x=-sqrt(u_j u_{j+1}), the term of index j dominates each immediate neighboring term by a factor greater than 2. On either side, the magnitudes strictly decrease outward, by the inequalities for the u's. Pairing successive terms in each alternating tail shows that the total contribution of each tail, after multiplication by (-1)^j, is at least minus the magnitude of the immediate neighbor. Consequently the sign at this point is (-1)^j. These negative test points have strictly increasing absolute values; P(0)>0 and the eventual sign as x tends to negative infinity is (-1)^K. The intermediate value theorem gives K distinct negative roots, so all are simple. For K=0,1 the assertion is immediate.

Finally d >= (n^2/2) log(2n) gives delta>=1/2. For n>=3,
  d log(1+4/n) >= [2n^2/(n+4)] log(2n) >= (18/7) log 6 > log 16.
Thus the explicit strict inequality holds. This proves Theorem 1.

**Theorem 2 (all quadratic instances).** For k,l>=0 with k+l<=K,
  a_{k+l} binom(k+l,k)^d <= a_k a_l.
Indeed, for each matrix of column sum k+l, independently choose k of its ones in each column for the first matrix and send the remaining l to the second. Both matrices meet the row cap, and their disjoint union reconstructs the original matrix and choices. Thus this is an injection into the ordered pairs counted on the right. When k=l=1 and K>=2 the inequality is strict, since a pair consisting of the same column-sum-one matrix twice is not in the image. Hence a_1^2>2^d a_2>=4a_2 for d>=2. Every original polynomial of degree at most two and d>=2 has simple negative real zeros. For d=1 the original polynomial is (1+q)^n, real-rooted with possible multiplicity.

The exact count implementation accompanies this proof but is not used to establish either theorem. Neither theorem resolves the original unrestricted conjecture.
