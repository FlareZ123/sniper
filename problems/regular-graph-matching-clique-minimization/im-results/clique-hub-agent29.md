# Exact clique–hub comparison and threshold rigidity (A29, 2026-12-11)

**Theorem.** For d>=2, let G consist of b disjoint bulk cliques K_d and b independent hubs, every bulk vertex attached to exactly one hub, every hub having d bulk neighbors. Write a_hi for the number of vertices of bulk clique i attached to hub h; this is any nonnegative integer b by b matrix with every row and column summing to d. G is simple d-regular on b(d+1) vertices. Write K_m=Z_{K_m}(z) for the matching partition function at activity z.

For even d and all z>=0, or odd d>=3 and 0<=z<=c_d (the original Borbényi–Csikvári threshold), Z_G>=K_{d+1}^b. At positive z in the open range (all positive z for even d), equality holds exactly for disjoint unions of K_{d+1}. At z=c_d for odd d, equality holds exactly when every column of a has support size at most two. If every column has support size at most two, and G is not a clique union, then Z_G<K_{d+1}^b for every z>c_d. This is a structural theorem for unbounded order and degree, not the unrestricted even-degree conjecture.

## 1. Strict same-parity clique deletion-ratio monotonicity

For z>0 put q_m=K_{m-1}/K_m (m>=1), a=z^{-1/2}, X~N(0,1), U=a+X, M_m=E U^m. The ordinary clique matching recurrence or Gaussian integration by parts proves K_m=z^{m/2} M_m. Odd moments M_m are strictly positive since a>0. Let f be the density of U. For u>0, f(u)+f(-u)>0 and f(u)-f(-u)>0, and their ratio (difference/sum) is tanh(au).

If m is even, q_m is z^{-1/2} times the expectation of tanh(au)/u under the probability density proportional to u^m(f(u)+f(-u)) on (0,infinity). If m is odd, q_m is z^{-1/2} times the expectation of coth(au)/u under density proportional to u^m(f(u)-f(-u)). Both functions are strictly decreasing on (0,infinity): the first derivative has sign of x sech^2(x)-tanh(x)<0, which follows by differentiating tanh(x)-x sech^2(x), zero at x=0 and strictly increasing; the second is immediate from the two positive strictly decreasing factors. Integrability holds also for odd m=1, because the density is O(u^2) at zero and the function O(u^-2). Replacing m by m+2 size-biases by u^2 in either parity. For a strictly decreasing g, Cov(g(U),U^2)<0, by the identity 2 Cov(g(U),U^2)=E[(g(U)-g(V))(U^2-V^2)] for independent copies, with a continuous positive density. Hence q_{m+2}<q_m for all m>=1.

For even d, strict Cauchy–Schwarz on U^{d/2} and U^{d/2-1} gives M_{d-1}^2 < M_d M_{d-2}, since those real functions are not proportional almost surely; thus q_{d-1}>q_d. For odd d, the original threshold polynomial is
P_d=(K_{d+1}-zK_{d-1}) K_{d-1}-K_d^2
=(d-1)z(K_{d-1}^2-K_d K_{d-2}),
by K_{j+1}=K_j+jzK_{j-1}. The coefficient of z in the parenthesized difference is -1. By the source's uniqueness of the positive root c_d, P_d<0 for 0<z<c_d and P_d=0 at c_d. Its leading coefficient is positive (d odd, K_{d-1}^2 has degree d-1 while K_d K_{d-2} has degree d-2), so P_d>0 for z>c_d. Hence q_{d-1}>=q_d throughout the positive conjectured range, with equality only at c_d. Combining same-parity monotonicity gives q_m>=q_d for every 1<=m<=d, strictly for m<d except m=d-1 at the odd threshold.

Consequently
K_{d-t}=K_d prod_{j=0}^{t-1} q_{d-j} >= K_d q_d^t  (0<=t<=d).
Equality always holds for t=0,1, and also for t=2 at the odd threshold. In the open range the inequality is strict for t>=2; at the odd threshold it is strict for t>=3. For z>c_d and odd d the inequality is strictly reversed for t=2.

## 2. Exact expansion and comparison

Condition on the external matching, which selects at most one edge incident to each hub. Distinct hubs have disjoint neighbor sets among bulk vertices, so choices never collide at a bulk endpoint. For each selected hub h, record the bulk clique i(h) to which its chosen neighbor belongs. With T_i the number of selected hubs choosing i, the exact partition function is
Z_G = sum over S subset hubs, i:S -> {1,...,b} of
 z^|S| (prod_{h in S} a_{h,i(h)}) prod_i K_{d-T_i}.
This counts every matching once, by the external edges and the remaining internal matchings. T_i<=d since a column sums to d. Substituting the local inequality gives
Z_G >= K_d^b prod_h (1+z q_d sum_i a_hi)
     = [K_d(1+d z q_d)]^b = K_{d+1}^b.

Every selection has nonnegative weight, and any choice using only positive a_hi has positive weight at z>0. Thus the exact equality conditions follow from the strict local inequalities: in the open range every column has support one, equivalent (by row/column totals) to a permutation of dI and hence a clique union. At c_d every column has support at most two. For z>c_d when the latter condition holds, T_i<=2 always, every local inequality is reversed (nonstrict for t=0,1), and strict reversal occurs at any column with support two.

A quantitative gap is also immediate. Independently let each hub choose nothing with probability (1+d z q_d)^-1, or clique i with probability z q_d a_hi/(1+d z q_d). Set g(t)=K_{d-t}/(K_d q_d^t). Then the exact normalized partition function is E prod_i g(T_i). In the open range, log g(t)>=log(q_{d-1}/q_d)>0 for t>=2; at the odd threshold, log g(t)>=log(q_{d-2}/q_d)>0 for t>=3. Jensen gives
log(Z_G/K_{d+1}^b)>= log(q_{d-1}/q_d) sum_i Pr(T_i>=2)
in the open range, with the analogous triple version at c_d. The probabilities are explicit Poisson-binomial tails for the independent hub selections.

## 3. Highly edge-connected exact-threshold equality

For odd d=2a+1>=3 and b>=2, cyclically index bulk cliques and hubs. Attach a bulk vertices of clique i to hub i and a+1 bulk vertices to hub i+1. Every row and column sums to d and every column has support two. Thus this connected family is exactly at clique pressure when z=c_d, strictly above it for 0<z<c_d and strictly below it for z>c_d.

Its edge connectivity is d-1. Any cut splitting a bulk clique has at least d-1 internal crossing edges (s(d-s)>=d-1 for 1<=s<=d-1). For a cut not splitting bulk cliques, if all bulk cliques lie on the same side, any nontrivial cut must separate at least one hub and thus at least d edges. Otherwise the cyclic sequence of sides of the bulk cliques has at least two transitions (including the two incidences when b=2); each transition hub has at least a crossing edges whichever side it occupies. Thus the cut has at least 2a=d-1 edges. Separating a single complete bulk clique and placing each neighboring hub on the side of its larger neighbor set realizes 2a (all other hubs stay on the side of their bulk neighbors). This proves equality in the bound. Vertex connectivity is not claimed to be large, since deleting the two adjacent hubs can isolate a bulk clique.

## 4. Scope and proof status

The source threshold identity uses the already recorded uniqueness result in Borbényi–Csikvári, *Matchings in regular graphs: minimizing the partition function*, Conjecture 1.1 and §5, DOI 10.22108/toc.2020.123763.1742. For even d the proof does not need any source theorem. The Gaussian argument is analytic and exact, not a numerical experiment. The Lean companion kernel-checks the threshold algebra, product comparisons, normalization and degree-three example; it is not a formalization of the Gaussian integrals or whole graph class. No independent review or comprehensive external priority assessment yet. This is a structural companion, not another original conjecture count or a resolution of the full even-degree question.
