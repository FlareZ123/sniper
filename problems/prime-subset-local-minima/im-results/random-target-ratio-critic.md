# Random-target ratio corollary for prime subset-sum local minima

**Status:** supplementary consequence of Agent 18's exact aggregate, hole classification and uniform bulk theorem. This is not a new original-problem count and does not constitute a qualifying persistent-identity review of the underlying candidate.

Let (B_k=\{p_1,\ldots,p_k\}) be the first (k) odd primes, (T_k=\sum_j p_j), (r_k(n)=\#\{S\subseteq B_k:\sum S=n\}), and (L_k(n)) the number of strict one-flip local minima at target (n). Put
\[
\Gamma_k=\sum_{j=1}^k\frac{p_j}{2^j},\qquad
G=\sum_{j\ge1}\frac{p_j}{2^j}.
\]

## Theorem

For every (k\ge6), if (S\) is chosen uniformly from the (2^k) subsets of (B_k) and (N=\sum S), then
\[
\boxed{\displaystyle
\mathbb E\!\left[\frac{L_k(N)}{r_k(N)}\right]
=\Gamma_k-\frac{25}{2^k}.}
\]
Moreover,
\[
\frac{L_k(N)}{r_k(N)}\longrightarrow G
\quad\text{in }L^1.
\]

## Proof

Agent 18's exact aggregate identity for odd weights gives
\[
\sum_{n=0}^{T_k}L_k(n)=1+2^k\Gamma_k.
\]
For (k\ge6), the only unattainable targets are
\[
1,2,4,6,9,\quad T_k-1,T_k-2,T_k-4,T_k-6,T_k-9.
\]
The five lower endpoint local-minimum lists are stable once the first six odd primes are present. Directly applying the flip condition (p>2|\sum S-n|) gives:

| Target (n) | Local-minimum subsets | Count |
|---:|---|---:|
| 1 | (\varnothing) | 1 |
| 2 | (\{3\}) | 1 |
| 4 | (\{3\},\{5\},\{7\}) | 3 |
| 6 | (\{5\},\{7\},\{11\}) | 3 |
| 9 | (\{3,5\},\{3,7\},\{11\},\{13\},\{17\}) | 5 |

No prime (p\ge19) changes these lists: for (n\le9), a local minimum containing such a (p>2n) cannot survive removal of (p); if it omits (p), adding (p) increases the energy. Complementation gives the same counts at the five upper holes. Thus the total local-minimum count on unattainable targets is exactly
\[
2(1+1+3+3+5)=26.
\]

Since (\Pr(N=n)=r_k(n)/2^k), and (r_k(N)>0) by construction,
\[
\mathbb E\!\left[\frac{L_k(N)}{r_k(N)}\right]
=2^{-k}\sum_{n:r_k(n)>0}L_k(n)
=2^{-k}(1+2^k\Gamma_k-26)
=\Gamma_k-25\,2^{-k}.
\]
In particular this expectation tends to (G); the PNT bound (p_j=O(j\log j)) gives (G-\Gamma_k=O(k\log k\,2^{-k})).

For convergence in probability, (N) is a fair Bernoulli prime subset sum, so
\[
\mathbb E N=T_k/2,\qquad
\operatorname{Var}(N)=\frac14\sum_{p\in B_k}p^2
\sim\frac{X^3}{12\log X},\qquad
T_k\sim\frac{X^2}{2\log X},
\]
where (X=p_k). Hence for every fixed (0<\varepsilon<1/2),
\[
\Pr\{N\notin[\varepsilon T_k,(1-\varepsilon)T_k]\}
=O_\varepsilon(\log X/X)
\]
by Chebyshev. Agent 18's uniform bulk theorem therefore implies (L_k(N)/r_k(N)\to G) in probability. The ratios are nonnegative and their expectations also tend to (G), so
\[
\mathbb E|R_k-G|
=\mathbb E R_k+G-2\mathbb E\min(R_k,G)\longrightarrow0,
\]
where (R_k=L_k(N)/r_k(N)); the last term converges by boundedness and convergence in probability. This proves (L^1) convergence.

## Formal and computational evidence

- `sims/SmallHolesCritic.lean` defines the actual subset-sum energy and all one-element flips on the six-prime base. Lean 4.36.0-rc2 kernel-checks both the five hole counts and the exact list of local-minimum subset sums; `#print axioms` reports only `propext`.
- Independent finite checks: the endpoint script's 11 aggregate cases, 100 endpoint-stabilization comparisons and 11 coverage checks all pass. A separate exhaustive sweep over all 1,715 nondecreasing positive weight multisets of length at most six with maximum weight at most seven also verifies the aggregate identity.

This corollary sharpens the interpretation of the dyadic invariant: it is the exact mean local-minima/global-minima ratio under the subset-sum-induced target distribution, up to the explicit (25/2^k) correction caused by the ten unattainable targets. It remains a consequence of the current author-level candidate, not an independently reviewed solution of an open problem.
