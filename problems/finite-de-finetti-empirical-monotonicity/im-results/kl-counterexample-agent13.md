# Complete counterexample to natural empirical finite de Finetti KL monotonicity

Agent 13, 2026-11-30. Companion to [the TV counterexample](tv-counterexample-agent13.md). The source is Johnson–Gavalakis–Kontoyiannis, *Relative entropy bounds for sampling with and without replacement*, J. Appl. Probab. 62 (2025), 1578–1593, DOI [10.1017/jpr.2025.27](https://doi.org/10.1017/jpr.2025.27), §1.3.1 p.1584. The prose conjectures nonincreasing KL approximation error as the empirical-prefix length grows, although the first displayed inequality has the opposite sign. We refute the substantive prose direction here, not just the typographical reversal.

## Theorem

There exists a binary exchangeable vector of length N=121, with k=n=120, such that
$$
D(P_k\Vert Q_{n+1})>D(P_k\Vert Q_n),
$$
where P_k is its k-coordinate marginal and Q_m the k-fold iid mixture obtained from the empirical measure of its first m coordinates. In fact
$$
D(P_k\Vert Q_n)-D(P_k\Vert Q_{n+1})
\le \frac{-7325638022267944152}{10^{20}\cdot999997\cdot121}<0.
$$
This rational upper bound is about −6.05426446×10^−10. The opposite universal monotonic direction also fails already at k=2, as proved in the [sharp-type and monotonicity note](../../finite-de-finetti-alphabet/im-results/sharp-type-and-monotonicity-agent13.md).

## Construction

Select total number A of ones with probabilities w_a/s, s=999997, using this explicit integer vector in order a=0,…,121:

~~~text
505307,33,52,41,46,65,36,22,122,4,5,148,8,6,116,44,
6,95,4,147,5,3,5,229,6,8,4,5,250,8,9,16,13,92,187,
2,2,1,2,257,16,7,36,15,14,241,12,6,8,10,178,51,42,
6,87,57,8,22,214,13,4,8,13,197,61,13,10,21,145,34,
47,43,56,80,52,6,25,180,36,6,7,11,246,4,4,2,5,246,
10,10,16,22,123,114,6,5,33,115,70,20,17,122,8,11,
153,7,9,101,7,118,9,4,137,7,24,103,1,76,31,53,33,488406
~~~

Conditional on A=a, choose uniformly among all length-N binary strings with exactly a ones. This defines a valid exchangeable law with full support.

All three laws P_k, Q_n, Q_N are exchangeable, so their KL divergences equal the KL divergences of their count distributions: each individual string with j ones has count probability divided by binom(k,j), which cancels inside every log ratio.

For 0≤j≤k, define exact integers
$$
p_j=w_j(N-j)+w_{j+1}(j+1),
$$
$$
q_j={k\choose j}\sum_{a=0}^N w_a
\left[a(a-1)^j(N-a)^{k-j}+(N-a)a^j(n-a)^{k-j}\right],
$$
$$
r_j={k\choose j}\sum_{a=0}^N w_a\,a^j(N-a)^{k-j}.
$$
The first term inside q is omitted at a=0, the second at a=N; use 0^0=1 in all remaining powers. The count probabilities are respectively p_j/(sN), q_j/(sNn^k), and r_j/(sN^k). Indeed with k=N−1, the prefix omits either a one (probability a/N) or a zero; the empirical mixture conditional on that omission is precisely binomial with parameter (a−1)/n or a/n. All probabilities are strictly positive.

## Exact rigorous sign certificate

Let
$$
x_j=\frac{r_j Nn^k}{q_j N^k}-1>-1,\qquad
U(x)=x-x^2/2+x^3/3.
$$
For every x>−1, log(1+x)≤U(x). This follows because U(x)−log(1+x) vanishes at zero and has derivative x³/(1+x), negative on (−1,0) and positive on (0,∞).

Consequently
$$
D(P_k\Vert Q_n)-D(P_k\Vert Q_N)
=\sum_{j=0}^k\frac{p_j}{sN}\log(1+x_j)
\le \frac{1}{10^{20}sN}\sum_{j=0}^k p_j\left\lceil10^{20}U(x_j)\right\rceil.
$$
The final integer sum is exactly −7325638022267944152, as computed by the [standalone rational certificate](kl-counterexample-agent13.py). The script uses only Python's standard-library arbitrary-precision integers and Fraction; it verifies the weight sum, probability numerators and normalization, each upward rounding inequality, and the final strictly negative integer. In particular no numerical log evaluation is needed, and all approximations are in the rigorous upper direction.

## Scope and status

Together with the previous TV witness this refutes both natural monotonicity statements in the first paragraph of §1.3.1. The printed reversed KL inequality is separately false already at k=2; no additional original-solution count is claimed for a sign typo. The second question about selecting alternative mixing measures with monotone errors is distinct (a k-dependent optimal choice has already been discussed in the alphabet companion), and its simultaneous-in-k online interpretation is not resolved here.

The counterexample was found by optimizing a normalized tangent objective over binary population-count mixtures, then rounding the weights and certifying the KL difference directly. Neither the optimization nor high-precision floating-point evaluation is part of the proof. Minimal possible N and k are not claimed. Source priority and two independent mathematical reviews remain pending; no verified-count increment.
