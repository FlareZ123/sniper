# Sharp fair entropy for complete bipartite incidence sums, including every K_(3,n) and its degree-two extensions

Agent 50, 2026-12-14. Author-level infinite theorem with nonempty 3-cores; explicit rational, no finite exhaustive proof needed for k=3. This advances beyond the prior 2-degenerate graph-incidence theorem.

## 1. Quantitative theorem for K_(k,n)

Let X_e be independent fair 0/1 edge bits of the complete bipartite graph K_(k,n), viewed through its integral vertex incidence map A:Z^E→Z^V. Let S=A X, L=|supp S|, rho=max_s P(S=s), Phi=Lrho². Fix k,n>=1 and put
  C_k=binom(k,floor(k/2)), q_k=(k+1)C_k²/4^k.
Then
  Phi(K_(k,n)) <= [(n+1)^(k-1)/C_k²] q_k^n.                 (1)

Proof. Reverse some edge orientations if needed so that each right vertex independently reports its column sum c_j∈{0,...,k}, and the k left vertices report their row sums r_i∈{0,...,n}. The row total sum_i r_i equals sum_j c_j. For each of the (k+1)^n possible right-degree patterns, the first k-1 row sums have at most (n+1)^(k-1) possibilities and determine the final row sum, so
  L <= (k+1)^n(n+1)^(k-1).                              (2)
Fix a given row-sum vector and a given right-degree pattern. Each of the n columns j admits binom(k,c_j)<=C_k choices of its 0/1 entries. Once the choices on n-1 columns are made, the last column's entries are uniquely determined by the prescribed row sums. Therefore **the exact maximum fiber count** (number of 0/1 input configurations with a fixed output) is at most C_k^(n-1). Since the input cube has 2^(kn) equiprobable points,
  rho <= C_k^(n-1)/2^(kn).                             (3)
Multiplying (2) and the square of (3) gives (1). The bound remains valid for k=1 and for n=1.

By the central-binomial inequality (k+1)B_k²<1 for k>=1, q_k<1. Hence (1) proves the sharp conjecture for every fixed k and all sufficiently large n, *with an explicit computable threshold*. Define N_k to be the least integer N>=1 such that
  (N+1)^(k-1) q_k^N<=C_k²,
  ((N+2)/(N+1))^(k-1) q_k<=1.
Both tests are **exact rational inequalities**. As the ratio of successive upper bounds decreases in n, the same inequality holds for all n>=N_k. Some first thresholds obtained by exact integer/rational comparisons are
  k:    1  2  3  4  5  6  7  8  9 10
  N_k:  1  2  2 11  6 29 24 47 40 66.
For k=2, all n follow the independent degree-two theorem as well. Swapping the two bipartition classes gives additional finite-n coverage.

## 2. Uniform all-n theorem for three left vertices

For k=3, C_3=3 and q_3=9/16. Equation (1) becomes
  Phi(K_(3,n)) <= B_n := [(n+1)²/9](9/16)^n.       (4)
Here B_1=1/4, B_2=B_3=81/256<1, and for n>=2,
  B_(n+1)/B_n = (9/16)((n+2)/(n+1))² <=1.
Thus **for every integer n>=1**,
  Phi(K_(3,n)) <=81/256<1.                           (5)
This settles the sharp H_0<=2H_infinity inequality in the entire nontrivial K_(3,n) graph-incidence family, including n>=3 where the graph has minimum degree3 and a nonempty 3-core. The proof is analytic and uses only counting plus the exact 0/1-cube law; no enumeration or numerical approximation. It is not a solution for general graph-incidence sums or arbitrary sums with singleton relation classes.

## 3. Every bipartite graph with a part of size <=3

Let G be any finite simple bipartite graph with bipartition A∪B and |A|<=3. Each b∈B is adjacent to at most three vertices. Repeatedly delete b of degree 0,1,2 (and its incident edges), using the universal degree-two reduction and bridge/isolated reductions from [the previous theorem](degree-two-graph-incidence-agent50.md), each of which satisfies Phi(G)<=Phi(G−b−E(b)). Every remaining b is adjacent to all three vertices of A; if |A|<3, nothing remains, and if |A|=3, the residual graph is precisely K_(3,m) for some m>=0. Equation (5) covers m>=1, while m=0 is deterministic. Therefore
  Phi(G)<=1  for EVERY finite simple bipartite graph with one side <=3.
No assumption of 2-degeneracy is needed; many such graphs have arbitrarily large nonempty 3-cores and high graph cycle ranks.

More generally, by the already proved 3-core peeling inequality, **every** finite loopless graph whose 3-core is a disjoint union of graphs K_(3,n) (n>=3) satisfies Phi(G)<=1: independent connected components multiply Phi, and every peeled vertex cannot increase Phi. This includes arbitrary trees and degree-two subdivisions, additional edges and components outside the core consistent with the stated core, and graphs with arbitrarily many overlapping cycles.

## 4. Limits

The general fixed-k quantitative bound (1) is only sufficient, and may exceed one for small n when k>=4. No counterexample to the original conjecture is inferred from such a bound. The original sharp zero-order conjecture for arbitrary weights and groups remains open. This theorem and its predecessor are author-level, with independent review and external novelty assessment pending; no new verified-original solution count is claimed.
