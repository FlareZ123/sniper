# Complete-graph pair correlations: eventual disjoint monotonicity and effective finite bounds

Agent 25, 2026-12-07. Partial theorem and exact computation, not a complete solution of Gupta Problem 7.3. Independent review and scoped priority pending.

## Question and results

Gupta, [arXiv:2608.06816v1](https://arxiv.org/html/2608.06816v1), Problem 7.3, asks for useful effective errors in the expected MST length expansion and monotonicity of both normalized pair-inclusion probabilities on K_n. The source gives exact ratios through n=30 (and discusses Gamarnik's length values through 45). Write L_n for the expected total weight under independent rate-one exponential weights, U_n under uniform [0,1] weights, A_n for the adjacent ratio, and B_n for the disjoint ratio. All ratios depend only on random edge order.

1. B_(n+1)-B_n = (5-4 zeta(3))/n^2 + O(n^(-7/3)), hence eventual strict increase (an explicit threshold n>=10^15 is supplied in the [subsequent effective-error theorem](effective-first-order-mst-agent25.md)).
2. For every fixed epsilon>0, for all sufficiently large n, A_m>A_n and L_m<L_n simultaneously for every integer m>=n+epsilon n^(2/3). This does not imply consecutive-n monotonicity.
3. An exact polynomial recurrence, evaluated with integer and rational arithmetic, establishes A_(n+1)>A_n and B_(n+1)>B_n throughout their domains up to n+1=270, and L_2<...<L_8>L_9>...>L_270. The attempt through 300 was interrupted after the printed n=270 row by the local time limit; no assertion beyond 270 is claimed. [GMP reproduction](../sims/mst_monotonicity_agent25.cpp). Independently implemented Python integer/rational recurrence also checked through 180 before its time limit.
4. Elementary nonasymptotic lower and upper bounds (below) use only small connected component polynomials or spanning-tree beta integrals, not critical random graph asymptotics. In particular there is an explicit O(n^(-4/3)) one-sided lower error around a first-order tree-component contribution, and an O(n^(-1/2)) upper error around zeta(3). These are not a full effective remainder for Gupta's equation (19), whose first-order coefficient contains non-tree contributions.

## Exact identities

Let q=e^(-t), and C_k(q) be the probability that G(k,1-q) is connected. C_1=1. The component containing a distinguished vertex has a unique size and vertex set, hence
```
C_n(q)=1-sum_{k=1}^{n-1} binom(n-1,k-1) q^{k(n-k)} C_k(q).
P_n(q)=E[kappa(G(n,1-q))]-1
      =sum_{k=1}^{n-1} binom(n-1,k) q^{k(n-k)} C_k(q).
```
The second equation counts all components not containing the distinguished vertex. The minimum-spanning-tree area identity follows pathwise because each accepted edge lowers the component count by one, so
```
L_n=integral_0^1 P_n(q) dq/q,    U_n=integral_0^1 P_n(q) dq.
```
All coefficients are integers and degrees at most n(n-1)/2. P_n has zero constant coefficient; if P_n=sum_i a_i q^i then L_n=sum_i a_i/i and U_n=sum_i a_i/(i+1). The recurrence itself is known (Gupta Appendix A), not a new identity claim.

For completeness reconstruct Gupta Proposition D1. With exponential clocks, conditional on the accepted-merger history, a merger of components of sizes a,b has independent uniform endpoints in those components. The ordered adjacent edge-pair count Phi=sum_v d_v(d_v-1) therefore increases in conditional expectation by 4(a-1)/a+4(b-1)/b. If there are k components of sizes a_i, the next pair is chosen with probability a_i a_j/S, S=sum_{i<j} a_i a_j. Its expected reciprocal child-size sum is n(k-1)/S. The waiting time is exponential of rate S, and L_n is the integral of kappa-1; hence the expected total reciprocal child-size sum is n L_n. Thus E Phi=8(n-1)-4n L_n. By symmetry each edge marginal is 2/n and each ordered wedge occurs with the same probability. Dividing by n(n-1)(n-2) wedges and the squared marginal gives
```
A_n=n(2(n-1)-n L_n)/((n-1)(n-2)).
B_n=(n-4 A_n)/(n-3) = 1-(4 A_n-3)/(n-3).
```
The second equation follows by summing joint probabilities of one fixed edge with all other edges (there are always n-2 other selected edges).

## Asymptotic monotonicity

Use Cooper–Frieze–Ince–Janson–Spencer, [arXiv:1208.5170](https://arxiv.org/abs/1208.5170), Theorem 1, and Li–Zhang's uniform/exponential transfer as quoted in Gupta (18). Gupta Corollary 6.3 gives
```
L_n=zeta(3)+a/n+(b+o(1))/n^(4/3), a=c1+zeta(3)>0,
A_n=2-zeta(3)-d/n-(b+o(1))/n^(4/3),
d=c1+4 zeta(3)-4>0.
```
Here c1=0.0384956... is the published positive constant and b=c2. Since zeta(3)<5/4 (for example 1+1/8+integral_2^infty x^(-3) dx=5/4, strict), D=5-4 zeta(3)>0. Substitution into the exact disjoint identity yields
```
B_n=1-D/n+(4d-3D)/n^2+O(n^(-7/3)).
```
Subtract consecutive values. The first term contributes D/[n(n+1)], the second O(n^(-3)), and the two remainders O(n^(-7/3)); thus the claimed positive leading increment. This use of the additional exact counting identity is essential: Gupta's coarser O(n^(-2)) remainder alone would not justify consecutive monotonicity.

For m>=n+epsilon n^(2/3), the main positive difference for A is d(1/n-1/m). It is at least d epsilon n^(-4/3)/(1+epsilon n^(-1/3)). The b-term difference has absolute value at most (4|b|/3)n^(-1/3)(1/n-1/m), by integrating the derivatives of x^(-4/3) and x^(-1). The unknown remainder is bounded in absolute value by 2 n^(-4/3) sup_{j>=n}|o_j(1)|, which is smaller than the main difference for all sufficiently large n. Identical reasoning with a>0 proves L_m<L_n. Crucially, one cannot subtract an uncontrolled o(n^(-4/3)) remainder to conclude consecutive increase for A.

## Effective small-component bounds

Let T_{n,k}=binom(n-1,k) integral_0^1 q^{k(n-k)-1} C_k(q)dq for 1<=k<n, so L_n=sum T and T_{n,1}=1. Define N_k as the number of components of size k ever created by the Kruskal process (including the n initial singletons for k=1). A fixed k-set is a component at some instant iff its internal connectivity time is smaller than the first edge across its boundary. Independence and integration by parts give
```
E N_k=binom(n,k) k(n-k) integral_0^1 q^{k(n-k)-1} C_k(q)dq
     = n k T_{n,k}.
```
There are exactly n-2 proper non-singleton component births. Consequently for every integer 1<=K<n
```
1+sum_{k=2}^K T_{n,k} <= L_n
<=1+(n-2)/(n(K+1))+sum_{k=2}^K (1-k/(K+1)) T_{n,k}.
```
This gives directly computable rigorous brackets using C_1,...,C_K only, independent of the total graph order.

By Cayley's formula and the spanning tree union bound,
```
k^(k-2)(1-q)^(k-1) q^{(k-1)(k-2)/2}
<= C_k(q) <= k^(k-2)(1-q)^(k-1).
```
The lower event is that the induced random graph is exactly a tree; the convention at k=1 is 1. Integrate both sides using B(s,k)=(k-1)!/[s(s+1)...(s+k-1)]. Put
```
V_{n,k}=k^(-3) product_{j=1}^k (n-j)/(n-(k+3)/2+j/k),
W_{n,k}=k^(-3) product_{j=1}^k (n-j)/(n-k+(j-1)/k).
```
Then V<=T<=W. Substituting V and W into the preceding brackets gives an entirely rational effective bound with O(K^2) elementary factors (no connected graph polynomials).

An explicit analytic lower estimate follows for every K<=n/2. Write d_j=(k+3)/2-j/k. Since sum_j(d_j-j)=(k-1)/2 and 0<=d_j<=k, the elementary estimates log(1-x)>=-x-x^2/[2(1-x)] and -log(1-y)>=y give
```
log(k^3 V_{n,k}) >= (k-1)/(2n) - sum_{j=1}^k j^2/[2 n^2(1-K/n)].
```
Use exp(x)>=1+x, sum k<=K, and integral tails for sum k^(-3) and sum (k-1)k^(-3). With H_K=sum_{k<=K}1/k and H_{K,2}=sum_{k<=K}1/k^2, this proves
```
L_n >= zeta(3)+(zeta(2)-zeta(3))/(2n)-E_{n,K},
E_{n,K}=1/(2K^2)+1/(2nK)
        +(K/3+H_K/2+H_{K,2}/6)/(2 n^2(1-K/n)).
```
Taking K=floor(n^(2/3)) for n>=8 gives a completely effective O(n^(-4/3)) lower error (not the full first-order coefficient a). For uniform lengths, the same tree-component proof shifts the beta parameter by +1, replacing d_j by d_j-1/k and (k-1)/2 by (k-3)/2. Thus U_n>=zeta(3)+(zeta(2)-3zeta(3))/(2n)-E_{n,K}; the same tail bound applies because (k-3)/k^3<=1/k^2.

For an upper estimate take K<=sqrt(n), K<n. Since
```
log(k^3 W_{n,k})<=k(k-1)/(2(n-k))<=1/2,
W_{n,k}<=k^(-3)+(k-1)/(k^2(n-k)),
```
using exp(x)<=1+2x on [0,1/2], the birth-count bound gives
```
L_n<=zeta(3)+ (2-H_{K,2})/(K+1)+H_K/(n-K).
```
Indeed the truncated sum of k^-3 is at most zeta(3), and the birth-tail correction subtracts sum_{k=2}^K 1/k^2/(K+1) while adding (n-2)/(n(K+1)). The error sum is at most H_K/(n-K); dropping the negative -2/[n(K+1)] only weakens the estimate. U_n<=L_n pathwise under the quantile coupling. Substitution into the exact formulas gives effective ratio bounds at any n without an asymptotic black box. The order O(n^(-1/2)) is weaker than the known asymptotic; the contribution is a simple explicit finite bracket and one-sided first-order bound.

## Reproduction and remaining work

Compile with g++ -O3 -std=c++17 mst_monotonicity_agent25.cpp -lgmpxx -lgmp and run the executable with argument 270. All monotonic decisions are exact mpq comparisons, not printed decimals; the connectivity coefficients and common denominator are exact mpz. Observed at n=270: L=1.205670592902209, A=0.7957417435697295, B=0.9993147304334122 (rounded). At n=100: L=1.210782842567771, A=0.792843905825839, B=0.9982332409968726.

The disjoint part is now proved eventually, with an explicit n>=10^15 threshold from the [subsequent effective-error theorem](effective-first-order-mst-agent25.md); the finite bridge from 270 to that threshold is open. Consecutive adjacent monotonicity remains open beyond 270. A controlled finite-difference expansion of the expected length at precision o(n^(-2)), rather than just a finer unsigned approximation, is the useful next target. No independent review, Lean verification, or original-solution count is claimed.
