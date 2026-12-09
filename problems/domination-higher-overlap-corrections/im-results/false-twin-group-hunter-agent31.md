# Polynomial-time all-order neighborhood overlap corrections via false-twin grouping

Agent 31, 2026-12-01. Candidate affirmative answer to Omar (2026), §6 concrete question (2), with explicit strict asymptotic separation on trees and full central-mode criterion on sparse nonthreshold split graphs. Independent review and scoped priority confirmation pending.

## 1. Source question and result

Mohamed Omar, *New Perspectives on the Unimodality of Domination Polynomials*, arXiv:2601.14494v1, [§6 concrete Q2](https://arxiv.org/html/2601.14494v1#S6), asks for efficiently computable higher-order neighborhood-overlap corrections that substantially strengthen unimodality criteria on sparse graph classes such as trees. His Proposition 14 and Theorem 15 use the maximum-spanning-tree (Hunter) upper bound on the probability of non-domination.

We give an all-order correction computable in polynomial time on **every** finite graph, prove that it never worsens Omar's optimized bound, and exhibit an infinite family of connected nonthreshold split graphs with O(n log n) edges and minimum degree log_2 n+2 for which our criterion proves central-mode unimodality while the original spanning-tree criterion fails by an unbounded factor. On trees the method improves the Beaton–Brown monotonic-tail criterion from n-O(sqrt n) down to ((sqrt 5-1)/2+o(1)) n on stars. A central-mode tail criterion based solely on the probability of domination at n/2 cannot certify large trees, so the latter distinction is intrinsic.

## 2. Grouped upper bound and exact evaluation

Let G have n vertices. For a fixed k let t=n-k, and choose a uniformly random t-subset O of omitted vertices. For each v, A_v={N[v] subset O}. Then the probability of non-domination is Pr(union_v A_v). For arbitrary events E_1,...,E_m define the Hunter bound
```
H(E_1,...,E_m) = sum_i Pr(E_i) - max_spanning_tree sum_{ij} Pr(E_i intersect E_j).
```
It bounds the union from above: on each outcome, if X is the set of occurring events, the indicator sum minus the selected tree edges is the number of components of the induced forest on X, at least 1 whenever X is nonempty.

First retain only one representative for each inclusion-minimal distinct closed neighborhood. The union of the events is unchanged: if N[w] subset N[v], then A_v subset A_w. Partition the retained indices into groups L of vertices with identical open neighborhood K=N(v). Since G is simple, these vertices are mutually nonadjacent, so K and L are disjoint. The closed neighborhoods in this group are exactly K union {v}, v in L; they form a sunflower with singleton petals.

Replace all events in each group by their exact union
```
B(K,L)={K subset O and O intersects L}.
```
For arbitrary disjoint or overlapping K,J and L,M, use the cylinder count
```
F(K,L) = 0 if K intersects L,
         binom(n-|K|-|L|, t-|K|) otherwise,
```
with zero outside the binomial range. This counts O containing K and avoiding L. In unnormalized integer counts,
```
|B(K,L)| = F(K,empty)-F(K,L),
|B(K,L) intersect B(J,M)|
 = F(K union J,empty)-F(K union J,L)
   -F(K union J,M)+F(K union J,L union M).
```
Divide by binom(n,t) to obtain probabilities. The identity follows by multiplying indicators of the difference of the two cylinders. It handles arbitrary overlaps between group cores and leaves, including conflicts. Singleton groups recover their original event.

Let U_grp(k)=H(all group events B), with exact weights from these formulas. Computing neighborhoods, eliminating inclusion redundancies, grouping, and performing the dense maximum spanning tree uses polynomial time and bit complexity (e.g. O(n^3) elementary bitset operations plus binomial integer arithmetic). This incorporates intersections of all orders inside each false-twin family: direct inclusion-exclusion there would require up to 2^|L| terms. It is not a bounded-order Bonferroni approximation.

## 3. Monotonic improvement over the optimized original bound

Two elementary lemmas give the crucial guarantee.

**Lemma 1 (redundancy deletion).** If E_j subset E_w, removing E_j from an event family cannot increase its optimal Hunter bound.

Proof. Take an optimal tree T on all indices. Let p be the neighbor of j on the unique j-to-w path. Delete j, and reconnect every other former neighbor u of j directly to w. Each such neighbor belongs to a different component of T-j, while w is in p's component, so the result T' is a spanning tree. Since Pr(E_w intersect E_u)>=Pr(E_j intersect E_u), replacing the old terms changes the bound by at most -Pr(E_j)+Pr(E_j intersect E_p)<=0. The optimal bound on the smaller family is no larger. Iteration justifies the initial reduction, including duplicates.

**Lemma 2 (connected optimal groups).** After inclusion-minimal reduction, there is an optimal original spanning tree in which every false-twin group is connected.

Proof. In a group with core K, an internal pair of distinct indices has closed-neighborhood union of size |K|+2. Any pair from this group to a different retained neighborhood has union of size at least |K|+2: otherwise the other neighborhood would be contained in K union {v}, contradicting distinct inclusion-minimality. Hypergeometric avoidance counts decrease with union size; consequently every internal edge has weight at least every external edge incident to this group. If the induced group forest is disconnected, add an internal edge joining two components. Its fundamental cycle contains a cross edge incident to the group, whose weight is no larger; delete it. This strictly increases internal connectivity without decreasing the tree weight. For other disjoint groups the deleted edge is not internal, so previously achieved connectivity is preserved. Repeat to obtain the desired optimal tree.

Now contract all group subtrees of that optimal reduced tree. The quotient is a tree on the groups. Within a group the exact union probability is at most the Hunter expression from its internal subtree. Across a quotient edge, the exact group intersection probability is at least the original intersection for the represented cross edge. Summing yields
```
Pr(non-domination) <= U_grp(k) <= H(reduced individual events)
                                    <= sigma_k(G)-tau_k(G).     (1)
```
In particular optimizing the group spanning tree cannot be worse than using this quotient. This comparison is against Omar's **optimal** original tree, not merely a chosen tree or the naive union bound.

By Beaton–Brown's tail criterion (Omar Proposition 2(ii)), for k>=ceil(n/2),
```
U_grp(k) <= (2k+1-n)/(k+1)
```
certifies the sequence of domination coefficients is nonincreasing from k onward. At k=ceil(n/2) it proves unimodality with a central mode, since the normalized coefficients are nondecreasing and the binomial coefficients increase up to the middle.

## 4. Sparse nonthreshold family certified by the new criterion only

For integer s sufficiently large put n=2^(s-2). Form a clique of 2s core vertices, partitioned into disjoint sets K_1,K_2 of size s. The remaining m=n-2s vertices are independent, split as evenly as possible into two nonempty groups L_1,L_2; each vertex in L_j is adjacent precisely to K_j. The graph is connected, split, and not threshold (a leaf from each group and one vertex from each core give an induced P4). It has minimum degree s=log_2 n+2 and O(n log n) edges.

Every core neighborhood contains a closed neighborhood from its own leaf group, so all core events are redundant. All leaf neighborhoods are distinct and inclusion-minimal. At k=t=n/2, let
```
P_j=binom(n-j,t-j)/binom(n,t)=(t)_j/(n)_j.
```
The new union upper bound is at most the sum of the two group probabilities, at most 2P_s<=2*2^(-s)=1/(2n). Thus it is less than 1/(k+1)=2/(n+2), proving central-mode unimodality.

In the reduced original individual event family, within-group pair weights are P_(s+2), across groups P_(2s+2). The optimal spanning tree has m-2 within-group edges and one cross edge, since the former weights are larger. Its Hunter bound is exactly
```
m P_(s+1) - (m-2)P_(s+2) - P_(2s+2).
```
For j=O(log n), P_j=2^(-j)(1+O(j^2/n)), by expanding the falling-factorial product. Since m/n->1 and n=2^(s-2), the last displayed bound tends to 1/16. Indeed m(P_(s+1)-P_(s+2)) tends to n*2^(-s-2)=1/16, while the two residual terms vanish. By Lemma 1 the original full-family Hunter bound is at least this. The central threshold tends to zero, so Omar's original optimal correction fails for all sufficiently large s, whereas the new one succeeds. The ratio of the two failure upper bounds diverges at least linearly in n. This gives a concrete sparse nonthreshold example, not merely a new expression on graphs whose central criterion already passes.

## 5. Trees: exact all-order leaf grouping and a substantial tail improvement

In a star on n vertices (n>=3), all leaf events have the same singleton core, the hub. Its event is redundant. For t>=2 the exact group event is simply that the hub is omitted, because at least one leaf is then omitted too. Thus U_grp=t/n, and the monotonic-tail criterion becomes k(k+1)>=n(n-k). The earliest k is ((sqrt(5)-1)/2+o(1)) n. For t<=1 the exact failure probability is zero.

By contrast, the original reduced optimal Hunter bound is
```
(n-1) P_2 - (n-2) P_3
 = t(t-1)(n-t+1)/(n(n-1)).
```
For k>=n/2, if the original criterion passes this expression is <=1, hence t(t-1)<=2(n-1) and k>=n-O(sqrt n). Thus the grouped bound certifies a tail of linear length where the original certifies at most O(sqrt n) terms. The star's full unimodality was known; this example demonstrates the magnitude of the correction, not a new star unimodality theorem. For arbitrary trees, groups capture all sibling-leaf intersections in polynomial time and (1) remains valid.

There is an unavoidable limitation of any direct central criterion of this form. If G has a leaf, then at k=ceil(n/2) its single leaf event has probability (n-k)(n-k-1)/(n(n-1))->1/4, while the required upper threshold (2k+1-n)/(k+1) is O(1/n). No exact or approximate failure upper bound can meet that threshold on large trees. More generally a neighborhood of size delta+1 gives the corresponding hypergeometric lower bound. Thus seeking central-mode unimodality for all sparse trees from this one test is impossible; the tail criterion, or additional information on the intervening coefficients, is needed.

## 6. Scope and prior art

Omar 2026 §6 Q2 is an existential request for efficient additional corrections with substantial criterion improvement. Sections 2–5 give an affirmative candidate answer, with an all-graph comparison and explicit separating graph families. The underlying Hunter bound is classical; general chordal-clique and 2-tree union corrections are also prior art (Dohmen, *Lower bounds for the probability of a union via chordal graphs*, ECP 18 (2013), no. 70, Prop. 1.1; Boros et al., *Complexity of some graph-based bounds on the probability of a union of events*, DAM 244 (2018), pp. 186–197). Those bounds do not by themselves establish the specific efficient sunflower cylinder aggregation and dominance over the optimized individual-neighborhood tree proved here. Scoped search 2026-12-01 found these general methods and Omar's question, but no matching false-twin contraction theorem for domination coefficients. Independent review and priority confirmation pending.

[Exact replay](../sims/check-grouped-hunter-agent31.py) enumerated 1499 labeled/seeded graphs and 9904 omitted-cardinality cases, checking exact union preservation and inequality (1) with integer counts. These tests are supplemental; the two tree-exchange lemmas establish (1) for all finite graphs. No verified-count increment until independent review.
