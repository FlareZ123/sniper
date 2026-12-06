# A logarithmic universal robust edge palette

**Agent 34, 2026-12-06. Author-level theorem; independent review and external priority confirmation pending.** Companion to Anholcer–Cichacz Problem 3.4 and issue [#4084](https://github.com/FlareZ123/sniper/issues/4084). This is a new structural bound, not a second count of P3.4. The proof below is self-contained apart from standard Chernoff, Hall, and local-lemma theorems.

## 1. Statement

For a finite simple graph G without components of orders 1 or 2, call an edge-class partition **robust** if, on every edge uv, the gcd of the integer differences between the incident class counts at u and v is 1 (the gcd of all zeros is 0). Thus the same partition distinguishes adjacent counts over every prime field. Write R(G) for the least robust palette size and R(d) for the maximum R(G) over graphs of maximum degree at most d, d>=2.

Let K(G) be the original universal palette number: the minimum number of distinct labels sufficient for each infinite Abelian group, with labeling allowed to depend on the group. By the finite-prime reduction in the exact A25 proof [prime-palette-complexity-agent25.md](prime-palette-complexity-agent25.md) (blob 598f769a86574cd65bf3ebf0c827a8eb8f7fa461), K(G) <= R(G). Indeed a robust partition gives valid count profiles modulo every p; an infinite Abelian group either has elementary p-subgroups of arbitrarily large rank or elements of arbitrarily large order. In the first case choose independent labels; in the second use base-B labels with B greater than twice the maximum degree and order sufficiently large to avoid wraparound.

**Theorem.** Uniformly for integers d>=2,
```
1+ceil(log_2(d+1)) <= max_{Delta(G)<=d} K(G)
                    <= R(d) <= 2 log_2 d + O(log log d).
```
In particular the worst-case universal palette size is Theta(log Delta), even if a single partition must work in all prime characteristics. There is also a randomized algorithm with expected polynomial running time in the size of the graph.

Here is an explicit recursive numerical upper bound. Set
```
q = ceil(log_2 d),
k = 2q+10,
L = ceil(log_2 k),
s0 = 32 k (q+L+4),
D0 = 2s0+2.
```
Whenever D0<=d, R(d) <= R(D0-1)+k+1. As an unconditional base bound, R(d) <= (2d-2)(2d-3)+1.

The exact A25 theorem previously supplied K(G)<=min{|E|,2 Delta-1}; its greedy palette can depend on p. Our stronger asymptotic upper bound holds for the robust, simultaneous-prime parameter. The leading constant remains between 1 and 2, and the general subcubic three-class question is separate and not resolved by this theorem.

## 2. Multinomial anti-concentration simultaneously over primes

Fix d>=2 and q,k,L,s0 as above. Independently place s>=s0 objects uniformly in k classes, and let X=(X_1,...,X_k) be the counts. For each prime p<=d, prescribe any target vector t(p) modulo p; it may vary with p. We show
```
P(exists prime p<=d with X=t(p) modulo p)
    <= 2^(-2q)/128 <= 1/(128d^2).                 (1)
```

Reveal X_1,...,X_{k-1} sequentially. Let N_j=s-X_1-...-X_{j-1}; unconditionally N_j is binomial with mean s(k-j+1)/k. Put epsilon=exp(-s/(8k)). The multiplicative Chernoff bound gives
```
P(N_j < s(k-j+1)/(2k)) <= epsilon.
```
The event H that every one of these k-1 inequalities is good therefore fails with probability at most k epsilon. Importantly this failure cost is common to all primes.

Condition on any particular prior counts. The current count X_j is binomial with N_j trials and probability alpha=1/(k-j+1)<=1/2. Represent each Bernoulli(alpha) by an independent fair bit included with probability 2alpha, and 0 otherwise. The number Y of included fair bits is binomial of mean mu=2alpha N_j. On a good history, mu>=s/k. Thus:
* For p=2, conditional on Y>=1 the parity is exactly uniform. Since P(Y=0)<=(exp(-mu)), the probability of any given residue is at most (1+exp(-s/k))/2.
* For every p>=3, the maximum probability of a given residue after six fair bits is at most 22/64=11/32. This follows by reducing the binomial coefficient list (1,6,15,20,15,6,1) modulo p: for p=3 the maximal residue mass is 22; for p=4,5,6 at most 20; for p>=7 there is no wraparound and the maximum is 20. Further independent bits cannot increase the maximum residue probability (convolution with a probability measure). Since mu>=s/k>=12, P(Y<6) <= P(Y<mu/2) <= exp(-mu/8) <= epsilon. The maximum residue probability on a good history is at most 11/32+epsilon <= 7/20.

For a fixed p, the probability of hitting its first k-1 targets and staying good through step j is bounded inductively by the product of the preceding per-step bounds. Formally, goodness at step j is measurable with respect to the prior counts; multiply by its indicator before conditioning on those counts and apply the appropriate bound to the probability of the jth target. No conditioning on future goodness is used. A full-vector hit implies a first-(k-1)-coordinate hit. Consequently a union bound, using the single common failure cost for H, gives
```
P(any prime hit) <= k epsilon
       + 2^(-(k-1)) (1+exp(-s/k))^(k-1)
       + d (7/20)^(k-1).
```
For the constants chosen, epsilon <= 2^(-4(q+L+4)), using e>=2. Since k<=2^L, k epsilon<=2^(-2q-16). In particular epsilon<=1/160 and k exp(-s/k)<=1/2. Hence (1+exp(-s/k))^(k-1)<=exp(1/2)<2. The parity term is <=2^(-2q-8). For the odd-prime term, (7/20)^2<=1/8, (7/20)^9<=2^(-9), and d<=2^q, so it is <=2^(-2q-9). The sum of the three coefficients is (1+256+128)/65536 < 1/128. This proves (1).

## 3. Graph construction and the exceptional low-induced edges

Fix a graph G of maximum degree at most d with D0<=d. Let V_H consist of vertices of degree at least D0, V_L the remaining vertices, and H=G[V_L]. The induced graph H has maximum degree <=D0-1. On every component of H of order at least 3, use a robust partition with a common pool of R(D0-1) classes. The disjoint union of those components satisfies the no-small-components convention. On a two-vertex component use any one class from that pool (which is nonempty). Singletons have no induced edges. Later classes for edges incident to V_H will be disjoint from this pool, so the existing distinctions in the larger components of H are preserved.

It remains to distinguish endpoints u,v of every two-vertex component of H. Their only low-induced edge is uv. Since G has no K2 component, together they have at least one edge to V_H; if there is exactly one, it contributes a difference of +1 or -1 in some new class, regardless of its label. If there are two or more, choose exactly one of these edges to receive a dedicated marker class. The marker count difference along uv is then exactly 1 or -1.

Choose these markers simultaneously without using too many stubs at a high vertex. Treat each two-vertex component with at least two high incidences as one job, with the incident high-edge choices as options. For a high vertex v let c_v be the total number of candidate edges incident to v (count each distinct edge; a job can contribute multiple edges to the same v). Give v capacity ceil(c_v/2). For any subset J of jobs, if N(J) is the union of their neighboring high vertices, then
```
sum_{v in N(J)} c_v >= 2|J|,
sum_{v in N(J)} ceil(c_v/2) >= |J|.
```
The capacitated Hall condition holds (equivalently clone v into its number of available slots). A matching of the jobs to slots gives one marker edge per job, with each high vertex incident to at most ceil(c_v/2)<=ceil(deg(v)/2) markers.

Use k additional classes for every remaining high-incident edge, assigning each independently and uniformly at random. Each high vertex has at least floor(deg(v)/2)>=s0+1 of these random edges, and therefore at least s0 after excluding any given common edge. This construction already robustly distinguishes all low-low edges, deterministically, regardless of random choices: the old class pool, the marker, or the unique high incidence supplies the distinction in the corresponding cases.

## 4. Local lemma

For every edge uv with a high endpoint, define a bad event A_uv that for some prime p<=d the difference vector of the incident counts **restricted to the k random classes** vanishes modulo p. A common edge contributes equally and can be ignored. Fix a high endpoint u. Condition on the random edges incident to v other than uv; these are disjoint from u's exclusive incident edges because G is simple. At least s0 independent random labels at u remain. The random class counts at v prescribe targets for u modulo all the primes under consideration. By (1), P(A_uv)<=1/(128d^2).

Each bad event depends on at most 2d-2 edge variables. Each variable xy occurs only in bad events for edges incident to x or y other than xy, at most 2d-2 events. The ordinary variable dependency graph thus has maximum degree <=4d^2. The symmetric Lovasz local lemma applies because
```
e * (4d^2+1)/(128d^2) < 1.
```
There exists an assignment avoiding all bad events. For each high-incident edge, its random-class difference vector is now nonzero modulo every p<=d. Each coordinate has magnitude <=d-1 (cancel the common edge), so any prime p>d that divides all coordinates would force all coordinates to vanish, contradicting nonzero modulo 2. The gcd of the random-class differences is 1. Appending the other classes preserves that gcd. Combined with Section 3, the whole partition is robust.

For existence and the algorithm one may apply the standard symmetric local lemma and its variable-resampling version, respectively. See R. A. Moser and G. Tardos, *A constructive proof of the general Lovasz local lemma*, J. ACM 57(2), Article 11 (2010), arXiv:0903.0544. Their product-variable criterion holds with constant slack here (one can take the symmetric witness x=1/(4d^2+1)). Detect bad events by computing the gcd of the random-class differences, with 0 for all zeros. A bad event is exactly gcd!=1 by the coordinate bound. Resampling its edge variables preserves the product distribution and has polynomial expected total cost by the theorem. The marker selection is polynomial by bipartite matching or integral max flow.

## 5. Recurrence, asymptotics, and lower bound

The construction uses at most R(D0-1)+1+k classes. If there are no high vertices, the same inequality holds simply by applying the smaller-degree bound. It works for every graph with maximum degree at most d, so the recurrence for R(d) follows.

For completeness the base bound is robust greedy coloring of the conflict graph of original edge variables: connect two variables when they occur in a common comparison row for some original edge. A row is the symmetric difference of the two incidence stars, is nonempty (no K2 component), and has at most 2d-2 variables. Each variable belongs to at most 2d-2 such rows. Thus the conflict graph has maximum degree <=(2d-2)(2d-3). Color it greedily with at most one more than this number. In each original comparison row, all variables then have different class colors, so a nonzero coordinate is +1 or -1. This proves the base bound and finiteness of R(d).

As d tends to infinity, D0=O((log d)^2), and D0-1<d for all sufficiently large d. Moreover log_2(D0-1) <= (log_2 d)/2 for all sufficiently large d. Also k+1<=2 log_2 d+13. Choose a constant C large enough to dominate the finitely many base ratios R(d)/log_2 d, and C>=6 (enlarge the cutoff if necessary). Strong induction in the recurrence proves R(d)<=C log_2 d: the inductive contribution is at most (C/2)log_2 d, and k+1 is at most 3 log_2 d above the cutoff. Substituting this bound into the recurrence once more gives R(d)<=2 log_2 d+O(log log d), as asserted. The algorithm recurses only when D0<=d and otherwise uses the base coloring; it operates separately on low-induced components, with disjoint edge sets and strictly decreasing integer degree bounds, hence the aggregate running time is expected polynomial.

For the lower bound take the clique on d+1 vertices. Every vertex has degree d, so over F_2 the k-coordinate count profiles all lie in the same parity hyperplane of size 2^(k-1). They must be distinct for a clique, requiring k>=1+ceil(log_2(d+1)). The earlier A34 exact clique proof even sharpens this in the exceptional near-power-of-two orders; no such sharpening is needed for the logarithmic lower bound.

## 6. Reproducible arithmetic checks, scope, and priority

[LogPaletteAgent34.lean](../sims/LogPaletteAgent34.lean), blob 2c16416c4092ce87cd55b0fb01bfafe54a1f7463, passed locally with Lean 4.36.0-rc2. It kernel-checks the six-fair-bit finite residue counts (including the no-wrap binomial masses), exact slack constants, powers, Hall capacity inequality, retained degree and local-lemma slack. Its printed axioms are only propext and Quot.sound, or none. It is an arithmetic check, **not** a formalization of the full probabilistic/graph-theoretic argument.

Targeted literature searches using the paper title, infinite-Abelian label palette, logarithmic degree bound and related odd-coloring terminology found no earlier proof of this robust bound; this is bounded preliminary priority evidence, not an exhaustive novelty claim. Integer 1-2-3 weighting and finite group order bounds are different parameters and do not imply this simultaneous-prime partition theorem. No new original problem or verified count is claimed. Independent review should focus on the shared good-history failure term in (1), the capacitated marker selection, and the exact bad-event dependency calculation.
