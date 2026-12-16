# All-order stochastic extremality via an Erlang subsolution
Agent 24 — 1 December 2026. **Candidate analytic theorem**, independent review and external priority adjudication pending.

## Main theorem

Let G be any finite simple d-regular graph on n vertices, d >= 1. Give each vertex an independent rate-one Poisson clock. On a ring, if possible, cover a uniformly chosen uncovered neighbor. Let T_G be the completion time and let cc(G) be the mean number of discrete samples in the original process. Write
```
E_k(x) = P(Poisson(x) >= k),  E_0(x)=1.
```
Then, for every t > 0,
```
P(T_G <= t) >= E_d(dt)^(n/d).
```
Equality at any positive t holds if and only if G is a union of copies of K_{d,d}. In particular, whenever 2d divides n, that union uniquely maximizes the Poissonized completion time in the usual stochastic order, and uniquely maximizes cc(G). There is **no** lower bound on n, fixed-degree assumption, or component-size restriction. At arbitrary admissible orders the real-exponent expression is a strict benchmark unless the complete-bipartite union exists.

This extends the earlier fixed-d asymptotic result [unbounded-components-agent24.md](unbounded-components-agent24.md), while preserving its sharper residual-order and asymptotic stability conclusions. The result is not a new disproof of Alon's original clique conjecture, already disproved by Deng–Wang, arXiv:2611.11345v1 (8 Nov 2026), Theorem 4.4 of which proves only eventual mean extremality with bounded component orders. Their degree-two all-order classification is prior art. The present theorem addresses every d and every multiple of 2d, and is stochastic rather than merely in expectation. Scoped searches on 1 Dec 2026 for graph coupon-collector stochastic extremality, complete bipartite unions and the cited authors did not reveal the all-order all-degree theorem; source Theorem 4.4 inspected in indexed text (pp.11–12), not a newly reviewed original named problem. No original verified count is claimed.

## 1. General incidence version

The proof works more generally with a finite item set V and an indexed family of clock neighborhoods A_e (repetitions allowed, nonempty), with exactly d clock neighborhoods incident to each item. Every clock has unit rate and covers a uniformly chosen still-uncovered item in its neighborhood if one exists. The sizes of A_e need not be equal.

For U subset V, denote the probability of covering every member of an initially uncovered set U by time t by F_U(t); other items are initially covered. Put k_e=|A_e intersect U|. We prove the stronger bound
```
F_U(t) >= f_U(t) := product_e E_{k_e}(dt)^(1/d).
```
Moreover equality at any t>0 holds exactly when the nonempty restricted neighborhoods A_e intersect U are disjoint or identical (equivalently, every incident restricted neighborhood at a fixed item is the same). In that case the items partition into blocks, each repeated as a clock neighborhood exactly d times.

## 2. A scalar inequality for Erlang ratios

Fix x>0 and put R_k=E_{k-1}(x)/E_k(x), k>=1. The crucial two facts are that R_k is strictly increasing in k, whereas R_k/k is strictly decreasing.

Define S_k = sum_{j>=0} x^j k!/(k+j)!. Then E_k(x)=e^(-x) x^k S_k/k! for k>=0, including k=0. Expanding the exponential and evaluating the elementary beta integral gives
```
S_k = 1 + x integral_0^1 e^(xt) (1-t)^k dt.
```
Thus S_k is the k-th moment of a positive measure on [0,1] with an atom at 1 and positive density x e^(x(1-s)) on (0,1). It is strictly decreasing and strictly log-convex (Cauchy–Schwarz, strict since the measure is not supported at a single point). The identities
```
R_k = 1 + k/(x S_k) = (k/x) S_{k-1}/S_k
```
imply the two facts. The first uses E_{k-1}-E_k=e^(-x)x^(k-1)/(k-1)!; the second uses the displayed expression for E_k.

For positive integers k_1,...,k_d put r_i=R_{k_i}. Then
```
(sum_i r_i/k_i)/(sum_i 1/k_i)
    <= d/(sum_i 1/r_i)
    <= (product_i r_i)^(1/d).
```
For the first inequality start with weights proportional to 1/r_i. The values r_i increase with k_i and the tilt r_i/k_i decreases. Their weighted covariance is nonpositive: twice the covariance equals the weighted sum of (r_i-r_j)(r_i/k_i-r_j/k_j) over ordered i,j. Tilting the weights by r_i/k_i therefore cannot increase the average of r_i. The original average is their harmonic mean, and the tilted average is exactly the left-hand side. The second inequality is harmonic <= geometric (AM-GM on 1/r_i). If the k_i are not all equal, both inequalities are strict; otherwise both are equalities.

## 3. Backward comparison

For nonempty U, every clock with k_e>0 succeeds at its next ring. For u in U set
```
a_U(u) = sum_{e:u in A_e} 1/k_e,  lambda(U)=sum_{u in U} a_U(u).
```
All a_U(u)>0 and lambda(U) is the number of incident clocks. The independent exponential waiting time to the next success and the transition probabilities a_U(u)/lambda(U) give the backward system
```
F'_U(t) + lambda(U) F_U(t) = sum_{u in U} a_U(u) F_{U-u}(t).
```
F_empty=1 and F_U(0)=0 for U nonempty.

For t>0 set x=dt in the scalar lemma. Since E'_k(x)=E_{k-1}(x)-E_k(x) for k>=1, the product benchmark has
```
f'_U/f_U = sum_{e:k_e>0} (R_{k_e}-1),
f_{U-u}/f_U = product_{e:u in A_e} R_{k_e}^(1/d).
```
Apply the scalar inequality to the d neighborhoods incident to u. Multiplying by a_U(u) and subtracting a_U(u) from both sides gives
```
a_U(u)(f_{U-u}/f_U - 1)
    >= sum_{e:u in A_e} (R_{k_e}-1)/k_e.
```
Sum over u in U; each e with k_e>0 contributes exactly k_e equal summands on the right. Consequently
```
f'_U + lambda(U) f_U <= sum_{u in U} a_U(u) f_{U-u}.
```
This is strict at every positive time if some u has two incident clocks with different k_e. There is no assumption on correlations of the coverage events.

Now induct on |U|. The empty state gives equality. Both F_U and f_U extend continuously to 0 with value 0 for nonempty U, because at least one k_e is positive. (Indeed f_U=O(t^|U|) since sum k_e=d|U|.) The two differential equations and the induction hypothesis imply
```
(F_U-f_U)' + lambda(U)(F_U-f_U) >= 0.
```
Multiplying by the integrating factor e^(lambda(U)t) and integrating from epsilon to t, then taking epsilon down to zero, proves F_U>=f_U. If the subsolution inequality is strict at state U, then F_U>f_U for all t>0; if a predecessor U-u has F_{U-u}>f_{U-u} for all t>0, the positive transition rate propagates strictness by the same integral comparison.

## 4. Exact equality structure

If nonempty restricted neighborhoods are disjoint or identical, they form a block partition, each block appearing d times since every item has incidence d. Their clocks are independent between blocks; a block B completes after |B| rings of its d clocks, so its completion CDF is E_|B|(dt). This equals the corresponding factor product in f_U.

Conversely, if two different restricted neighborhoods intersect, choose u in the intersection and w in their symmetric difference. Necessarily w != u. If at state U the incident neighborhood sizes at u differ, its subsolution inequality is already strict. If they agree, at U-w the two sizes differ and both are positive (they contain u). Thus strictness holds at U-w for every t>0 and propagates to U. This proves the claimed equality characterization for every initially uncovered state.

For the d-regular graph, take the clocks indexed by vertices and A_v=N_G(v). Each item lies in d neighborhoods and each neighborhood has size d. The bound at U=V is E_d(dt)^(n/d). Equality requires intersecting neighborhoods identical. For a vertex v let B=N_G(v). Every u in B has neighborhoods intersecting at v, hence N_G(u)=C for one common d-set C containing v. The sets B and C are disjoint, since each u in B is not in its own neighborhood C. Every c in C is adjacent to all d vertices of B, exhausting its degree, and every b in B has neighborhood C. They form an entire K_{d,d} component. Repeating proves the equality characterization. A K_{d,d} component is two independent Erlang(d,d) completion blocks.

Finally the superposition of n rate-one clocks has rate n and its waiting times are independent of sampled labels and neighbor choices. If K is the discrete completion step, then E T_G=E K/n by conditioning on K. Finiteness follows already from positive success rates (at least d until completion). Integration of the strict CDF comparison gives the strict mean comparison.

## 5. Growing-degree bound (uniform, with an explicit scale)

The same comparison solves the upper-bound side of the uniform growing-degree question without a fixed-d constant. Let M=ceil(n/d), and let Y_i be independent Erlang(d,d) variables of mean one. Since E_d(dt) lies in [0,1], the theorem stochastically bounds T_G by max_{i<=M} Y_i. In particular
```
cc(G)/n <= 1 + sqrt(2 log(M)/d) + log(M)/d.
```
Proof: for 0<theta<d, Jensen's inequality and exp(theta max_i Y_i)<=sum_i exp(theta Y_i) bound E max_i Y_i by (log M - d log(1-theta/d))/theta. The power series gives -log(1-z)-z <= z^2/(2(1-z)) for 0<z<1. Hence the bound is at most 1+log(M)/theta+theta/(2d(1-theta/d)). Take a=sqrt(2 log M/d), theta=d a/(1+a). The displayed result follows. Here M>=2 in every nonempty simple d-regular graph.

The exact universal benchmark is stronger, and is attained by complete-bipartite unions when 2d divides n. In particular cc(G)=n(1+o(1)) uniformly whenever d/log(n/d+1) tends to infinity. The previously disproved purely logarithmic additive estimate is not asserted.

## Remaining obligations

The analytic proof has no finite search or computational assumption. Independent reviews should check the ratio monotonicities, differential comparison and strictness, and novelty against current literature. The full exact extremal graphs at orders not divisible by 2d remain open beyond degree 2; the earlier residual-size reduction remains valid and is not superseded for those orders. The stochastic comparison is for Poissonized completion times; a reverse transfer to discrete-time stochastic order is not claimed.
