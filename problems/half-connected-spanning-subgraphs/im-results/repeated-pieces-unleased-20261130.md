# Repeated two-terminal pieces: exact obstructions and near-threshold constructions

30 November 2026, unleased research contribution. Analytic partial results for the same [Weiss question](https://mathoverflow.net/questions/516850) (infinite orders of simple graphs with exactly half their spanning subgraphs connected). Neither an infinite-family solution nor a novelty claim. A targeted literature search found the established split-reliability framework (see [On the split reliability of graphs](https://doi.org/10.1002/net.22166)); the arithmetic consequences below are derived here, but external priority and independent review remain pending.

Write C(G) for the number of connected spanning subgraphs and R(G)=C(G)/2^m, where m is the edge count. For a connected graph H with distinct marked terminals s,t and h edges, let A=C(H), Y be the count of spanning subgraphs with exactly two components separating s and t, and X=A+Y. Equivalently X counts spanning subgraphs every component of which meets at least one terminal. If H has an internal vertex, 0<Y<X<2^h: a spanning tree supplies both an A-state and, by cutting an edge of its s-t path, a Y-state; the empty edge set is not an X-state.

## 1. Complete obstruction for identical parallel branches, with one exceptional two-copy signature

Take r>=2 copies of H, identify their s terminals and their t terminals, and otherwise keep vertices and edges disjoint. Assume H has at least one internal vertex and no st edge so the resulting graph is simple. Optionally add one shared st edge, indicated by e=1 (e=0 otherwise). Then

$$C(G)=2^e X^r-Y^r,\qquad m=rh+e.$$

Indeed all branches must be X-states. They connect the terminals precisely when some branch is an A-state or the optional edge is present. The only unacceptable combination among X-states is that all are Y-states and the optional edge is absent.

**Theorem.** For e=1 no r>=2 yields R(G)=1/2. For e=0 no r>=3 yields R(G)=1/2. For e=0, r=2, equality holds if and only if

$$X=3\cdot 2^{h-2},\qquad Y=2^{h-2}.$$

Equivalently H itself is half-connected and its split reliability at its nonadjacent terminals is 1/4 (its contraction reliability is 3/4).

**Proof.** Write v2 for the exponent of two in a positive integer. With the optional edge, the terms 2X^r and Y^r have valuations congruent respectively to 1 and 0 modulo r, so they cannot cancel. Their difference has valuation at most r v2(Y)<=r(h-1)<rh, whereas the required connected count is 2^(rh). This excludes e=1.

For e=0, the elementary fact that x^r-y^r is never a power of two for positive integers x>y and r>=3 is enough. Here is a proof. If v2(x) differs from v2(y), divide both by their largest common power of two. The difference of their rth powers is then odd and greater than one. Otherwise write x=2^a u, y=2^a v with u>v positive odd. If r has an odd divisor d>=3, factor u^r-v^r as (U-V) times the geometric sum of d positive odd terms, where U=u^(r/d), V=v^(r/d). This gives an odd factor greater than one. Otherwise r is a power of two at least four, and u^2+v^2 divides u^r-v^r; it is greater than two and congruent to two modulo eight, again giving an odd factor greater than one.

For r=2, unequal valuations likewise make the reduced difference odd and greater than one. With equal valuations write X=2^a u, Y=2^a v, as above. Both u-v and u+v must be powers of two. Exactly one is divisible by four; because u-v<u+v, necessarily u-v=2 and u+v=2^(j+1) for some j>=1. Thus u=2^j+1, v=2^j-1. The equality X^2-Y^2=2^(2h-1) implies j=2(h-a)-3. But u<2^(h-a), so h-a>=2 and h-a>=3 is impossible (then j>=h-a). Hence h-a=2, j=1. Substitution gives the stated values and proves sufficiency. QED.

The obstruction is not restricted to fixed-size gadgets: H may grow arbitrarily with r. For r=2 the exceptional signature gives a precise finite search target for an exact size-extension gadget. The existing order-11 and order-12 witnesses do not have such a nonadjacent terminal pair (Section 4).

### Arbitrary additional two-terminal core

Allow an extra edge-disjoint two-terminal graph K, with m0 edges, attached at the same terminals, whose corresponding counts are X0,Y0. The connected count is X0 X^r - Y0 Y^r by the same state argument. If X0=0 connectivity is impossible. If Y0=0 and X0>0, the valuation is at most m0+r(h-1), below the required m0+rh-1. Otherwise a necessary condition for half-connectivity is

$$v2(X0)-v2(Y0)=r\big(v2(Y)-v2(X)\big).$$

Indeed each term separately has valuation at most m0+r(h-1); unequal valuations therefore preclude the required valuation. In particular for r>m0 both valuation differences must vanish. This supplies a cheap exact rejection test for repeated branches with any fixed additional core.

## 2. Divisibility for arbitrary interconnections of identical rooted pieces

A different construction has r copies of H sharing only s, with distinct outer terminals t_i and otherwise disjoint vertices. Add any simple auxiliary graph F on the t_i (no additional vertices or edges). For a selected spanning subgraph L of F, let its connected components have orders l_1,...,l_b, including isolates. Then

$$C(G)=\sum_{L\subseteq E(F)}\prod_{j=1}^b (X^{l_j}-Y^{l_j}).$$

For each component of L, its outer terminals must connect to the common vertex s; at least one constituent piece must be an A-state. All pieces must be X-states because internal vertices have no other route to s. These conditions are sufficient, and choices on disjoint pieces multiply.

**Corollary.** C(H)=X-Y divides C(G), for every auxiliary graph F and every r>=1. More generally, if the pieces differ and all their connected counts share a positive divisor d, then d divides C(G): replace each factor by the corresponding difference of products, and use X_i congruent to Y_i modulo d.

In particular, if R(H)>1/2 and H has at least two vertices, C(H) has an odd prime divisor (its count lies strictly between 2^(h-1) and 2^h). Consequently no such construction can be half-connected, regardless of how the outer terminals are interconnected. This permits rejection of an entire family without searching F.

For a path F on r vertices, an efficient count recurrence is available. If c_r=C(G) and c_0=1, conditioning on the first component of the selected path edges gives

$$c_r=\sum_{l=1}^r(X^l-Y^l)c_{r-l}.$$

Thus c_1=X-Y, c_2=2X(X-Y), and c_r=2X c_{r-1}-XY c_{r-2} for r>=3, by the generating function (1-Xz)(1-Yz)/(1-2Xz+XYz^2). The recurrence evaluates a long path in O(r) integer arithmetic operations.

## 3. Explicit 2-connected near-threshold families

The previous density lower bound is asymptotically sharp in leading order even with 2-connectivity, and its linear additive gap can be bounded explicitly. Fix lambda>0. For k>=3 take r=floor(lambda 2^k/k) copies of K_(k+1), identify one vertex s of every clique, choose one other vertex t_i in each clique, and connect the t_i by a path. Call the resulting graph G_k. Then, as k tends to infinity,

$$n=1+rk,\quad m=r{k(k+1)\over2}+r-1,\qquad R(G_k)\longrightarrow e^{-\lambda},$$

$$m={n\over2}\log_2(n/\lambda)+{n\over2}+O(n/k).$$

The graph is simple and 2-connected: deleting s leaves a connected chain of cliques K_k, while deleting any other vertex leaves the universal vertex s.

**Proof of reliability.** Let q_k be the probability that a random edge subset of K_(k+1) is disconnected. Write N=k+1. The probability of at least one isolated vertex is N 2^(-k)+O(N^2 2^(-2k+1)) by the union bound and the first Bonferroni lower bound; a pair of vertices is isolated with probability 2^(-(2k-1)). Any disconnected graph without isolated vertices has a component of size j between 2 and floor(N/2), so its probability is at most

$$S_k=\sum_{j=2}^{\lfloor N/2\rfloor}{N\choose j}2^{-j(N-j)}.$$

The j=2 term is O(N^2 2^(-2k+2)). For j>=3 use j(N-j)>=jN/2 and bound the sum by the exponential-series tail starting at degree three with argument N 2^(-N/2). This is O(N^3 2^(-3N/2)). In particular S_k=o(2^(-k)), and q_k=(k+1)2^(-k)+o(2^(-k)).

Without the new path edges the clique connectedness events are independent, and all must occur. Its reliability is (1-q_k)^r, tending to exp(-lambda). Adding edges cannot lower reliability. If a clique is disconnected but the augmented graph connects, no vertex other than s and t_i can be isolated in that clique, since those other vertices have no added edges. Thus such a clique has either one of s,t_i isolated or a component of size between 2 and floor(N/2). By union bound, the reliability increase is at most r(2*2^(-k)+S_k)=o(1). The edge formula and log2(n/lambda)=k+O(k 2^(-k)) give the density statement.

Taking instead r=floor((ln 2-k^(-1/2))2^k/k) for sufficiently large k gives R(G_k)>1/2 and R(G_k) tending to 1/2. Indeed the graph without the path has log reliability -ln 2+k^(-1/2)+O(1/k). Its edge count satisfies

$$m={n\over2}\log_2(n/\ln 2)+{n\over2}+o(n).$$

Combined with the earlier lower bound m>=n log2(n/ln2)/2-O(log n), this is an explicit construction within n/2+o(n) of the universal necessary edge scale along an infinite sequence of orders, not a proof of equality at any order.

**No exact equality in this entire family.** For all k>=3 the petal K_(k+1) has reliability strictly greater than 1/2. Indeed C(K4)=38 (16 trees and all 22 edge sets of size at least four), so R(K4)=19/32; adding one universal vertex gives R(K_(j+1))>=R(K_j)(1-2^(-j)). The product over j>=4 is at least 1-sum_{j>=4}2^(-j)=7/8. Thus R(K_(k+1))>=133/256>1/2. Section 2's divisibility excludes half-connectivity, not just for the path but for every auxiliary graph on the selected outer terminals. Approximate threshold behavior is therefore not evidence of exact equality.

## 4. Exact regression and remaining proof obligation

The [replay script](replay-repeated-pieces.py) uses the independent component-root recurrence on all induced subsets. It checked the arbitrary-outer-graph formula and divisibility in 462 cases (all connected labeled marked graphs H of orders 3 and 4, every auxiliary graph of order 1, 2 or 3). This is a regression test, not the proof of Sections 1–3.

For the previously supplied order-11 and order-12 half-connected witnesses, it also computes Y(s,t) exactly as the sum of C(H[U]) C(H[V-U]) over subsets containing s and excluding t. The cut edges are forced absent. Among nonadjacent terminal pairs the maximum Y is respectively 10,704,116 (required 16,777,216) and 45,078,392 (required 67,108,864); neither can be doubled by the exceptional signature. The original infinite-existence question remains unresolved here. The next exact search should target the simultaneous signature A=2^(h-1), Y=2^(h-2) for some nonadjacent s,t, or design genuinely heterogeneous pieces rather than repeat a high-reliability block. Independent verification and external novelty assessment are still needed.
