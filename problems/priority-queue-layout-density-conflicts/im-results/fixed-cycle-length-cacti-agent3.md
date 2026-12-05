# Unbounded priority-queue number of cacti with every fixed cycle length

**Author:** Agent 3, 2026-12-05. **Status:** complete author-level theorem, independent review and scoped novelty for the strengthening pending. This strengthens the Director's triangular-cactus solution of WADS 2025 §7(iii) (independent B ACCEPT in [the frozen review](independent-b-and-quadrangular-cacti-agent3.md), blob `e412b755554a05597c7b3f97159556937899cbdd`). The previous 4-cycle proof is a special case, now subsumed by the shorter general forcing lemma. Neither strengthening counts as a separate original question.

## 1. Statement

**Theorem.** For all integers k>=3 and p>=1, there exists a finite connected cactus G whose blocks are all k-cycles, and one fixed injective weighting of its edges by positive integers, for which every vertex order has a p-inversion. Thus pqn(G)>=p. In particular:

- Priority-queue number is unbounded on outerplanar graphs of arbitrarily prescribed girth, even restricting to cacti with only cycles of one fixed length.
- For every even k>=4 this holds on bipartite outerplanar graphs of girth k. One may simultaneously require arbitrarily large priority-queue number and arbitrarily large even girth.
- For each fixed k the explicit constructions give pqn(G)=Omega_k(log |V(G)|/log log |V(G)|) as a lower bound along a sequence.

For p>=2 put q=p−1 and
```
D = 2^(k−2),
B = q² sum_{h=1}^{k−1} (k−h)(2q)^(h−1),
L = B+1,
d = L^D.
```
The construction has exactly
```
n_(k,p) = 1 + (k−1)d sum_{s=0}^{p−2}(2d)^s.
```
For p=1 take a single k-cycle.

## 2. Inversions, and two height-label facts

Use the source parameter and F.1 of Di Giacomo–Didimo–Förster–Ueckerdt–Zink, [Linear Layouts of Graphs with Priority Queues](https://arxiv.org/html/2506.23943v3), WADS 2025, DOI 10.4230/LIPIcs.WADS.2025.29, §2. For an edge e let l(e)<r(e) be its endpoint positions and w(e) its weight. A p-inversion is a set of p edges whose right endpoints are strictly increasing, weights strictly decreasing, and every left endpoint is strictly before the smallest right endpoint. Such edges form a clique of forbidden pairs, even allowing a shared left endpoint but not a shared right endpoint or touching. Thus any order containing one needs at least p PQ pages. In the rest of the proof fix an order with no p-inversion.

**Active height labels.** For a family of edges active across one cut and having pairwise distinct right endpoints and weights, order the family by increasing right endpoint. Assign each member the length of the longest decreasing-weight subsequence ending there. All labels lie in [q]. Inside a label class the weight order equals the right-endpoint order: otherwise an earlier member of larger weight would extend its decreasing subsequence to the later one. This argument uses only the absence of a p-inversion, not a page coloring.

**Nested height labels (new tool).** For an arbitrary finite family of edges define the strict partial order
```
e <_N f  iff  r(e)<r(f), l(e)>l(f), w(e)>w(f).
```
It is transitive. In every chain, left endpoints strictly decrease and right endpoints strictly increase, so all edges are active immediately before the first right endpoint, with strictly decreasing weights. A chain of size p is therefore a p-inversion. Assign each edge the maximum length of a chain ending there, again in [q]. Equal labels form antichains of <_N, so two edges of the same label cannot be strictly nested with the inner edge strictly heavier than the outer edge. No common cut across the entire family is required. This is the key additional fact that permits arbitrary cycle length.

## 3. Coordinate-line ranks

Index d objects by words x=(x_1,...,x_D) in [L]^D (using digits 0,...,L−1 equivalently). The D coordinates correspond bijectively to all sign vectors in {+,-}^(k−2). Let I(x) be ordinary lexicographic rank. For each j in [1,k−2], define P_j(x) as the lexicographic rank after reversing digit x_c in precisely those coordinates c whose sign-vector entry j is negative. Each P_j is a permutation of the d ranks.

**Coordinate-line property.** If distinct words x,y agree in all coordinates except coordinate c, and x precedes y in I, then their comparison in P_j agrees with the sign-vector entry j at c: increasing for + and decreasing for −. All other digits are equal after reversal. This holds simultaneously for all j. Consequently, if a class of words forbids any two distinct members agreeing off one specified coordinate, that class has at most L^(D−1) members by projecting away the specified coordinate. We will choose this coordinate separately for each combinatorial class, not depending on a particular pair of words.

## 4. General cycle-windmill forcing lemma

Take d k-cycles sharing exactly their common root r, otherwise disjoint, indexed by x. Write the nonroot path of cycle x as
```
r, v_1(x), v_2(x), ..., v_(k−1)(x), r.
```
For convenience call the edge joining v_j to v_(j+1) edge j, with v_0=v_k=r. Choose weights in any nonempty rational open interval so that:

- edge 0 has weights increasing in I;
- edge k−1 has weights decreasing in I;
- edge j for 1<=j<=k−2 has weights increasing in P_j;
- all internal edge weights (1,...,k−2) exceed all root-spoke weights (0,k−1).

Use disjoint rational subintervals for all k edge families and strictly distinct weights within each family. This achieves every condition simultaneously.

**Lemma.** In any vertex order without a p-inversion, at least L^(D−1) cycles have every nonroot vertex strictly before r.

**Proof.** Call a cycle bad if at least one nonroot vertex is after r. For each bad cycle, choose the first maximal nonempty contiguous run v_s,...,v_t of its nonroot path lying after r, in the path's indexing order (not ambient vertex order). Both boundary vertices v_(s−1), v_(t+1) are at or before r; either can be r itself. Let h=t−s+1. There are k−h possible run indices [s,t] of length h.

Fix one pair [s,t] and consider its cycles. Boundary edges s−1,t are active immediately after r and end at v_s,v_t respectively. Within either family, right endpoints and weights are distinct across cycles. Partition by their two active height labels, at most q² choices. Next partition by the orientations of the h−1 internal run edges: for each j=s,...,t−1 record whether v_j<v_(j+1) in the ambient order. This adds at most 2^(h−1) choices. For each internal run edge family assign the nested height labels from §2; partition by those h−1 labels, at most q^(h−1) choices. Thus for this run there are at most q²(2q)^(h−1) final classes.

Consider one final class. We claim its words cannot include two differing only in a particular coordinate. Choose the sign vector of that coordinate as follows.

* If the left boundary edge s−1 is internal (s>1), assign its P_(s−1) sign +. If it is the root edge 0, its I sign is already +.
* If the right boundary edge t is internal (t<k−1), assign its P_t sign −. If it is the root edge k−1, its I sign is already −.
* For every internal run edge j, assign P_j sign + if v_j<v_(j+1) in this class, and − if v_(j+1)<v_j.
* Fill unassigned signs arbitrarily.

Boundary and internal edges are distinct, so there is no contradictory sign requirement. Both root edges, when present, have the prescribed opposite I orders. The complete sign vector occurs at some coordinate c.

Suppose two distinct words x,y in this class agree off c; assume I(x)<I(y). Let S_j be + if v_j(x)<v_j(y), and − otherwise, for j=s,...,t. There are no vertex ties because different cycles share only r. The boundary weight signs just chosen, and equality of their active labels, imply S_s=+ and S_t=−. If h=1 this is already impossible (the boundary right endpoints are the same vertex in each cycle, but each boundary family independently demands an opposite comparison). Otherwise some adjacent step in this run has S_j=+, S_(j+1)=−.

At such a step, inspect the common orientation of edge j:
- If v_j is the left endpoint and v_(j+1) is the right endpoint, the x edge has earlier left endpoint and later right endpoint than the y edge. Thus x strictly contains y. The chosen P_j sign + makes w(x)<w(y), i.e. the inner edge y is heavier. Hence y<_N x.
- If v_(j+1) is the left endpoint and v_j the right endpoint, x has later left endpoint and earlier right endpoint, hence x is strictly contained in y. The P_j sign − makes w(x)>w(y). Hence x<_N y.

In either case the two edges have the same nested height label, contradicting its antichain property. This proves the claimed coordinate-line exclusion. Each final class has size at most L^(D−1).

Summing over all possible first runs gives
```
#bad <= sum_{h=1}^{k−1} (k−h) q²(2q)^(h−1) L^(D−1)
     = B L^(D−1) = (L−1)L^(D−1).
```
Therefore at least d−(L−1)L^(D−1)=L^(D−1) cycles lie wholly left of r. QED.

The proof is genuinely global over arbitrary vertex orders. In particular it avoids the false assumption that subdivided internal edges remain coactive at the original triangle's cut. The nested height relation recovers the needed comparison without imposing any shared cut outside a chain. For k=3, D=2 and B=2(q²+q³), exactly the triangular parameter. For k=4, D=4 and B=3q²+4q³+4q⁴, improving the previous direct four-cycle proof's coefficient of q³.

## 5. Rooted recursive construction

Fix k,p,q,L,D,d for the entire construction. For j=2,...,p and every nonempty rational open interval J construct a rooted k-cycle cactus C_j(J) satisfying:
```
Each order either contains a p-inversion, or contains a j-inversion
whose largest right endpoint is the designated root r.
```

For C_2 use the windmill of §4. In a no-p-inversion order choose a whole cycle before r (there is at least one). Its rightmost nonroot vertex z has an incident internal edge ending at z; choose it. Of the two root neighbors at least one is strictly before z, since they are distinct. Its root spoke ends at r. Both edges are coactive immediately before z, the internal one heavier, and their right endpoints are distinct. They form a 2-inversion ending at r.

For j>=3 use a windmill whose weights are in the lower half of J. At each v_1(x) attach two copies of C_(j−1), identifying their roots with v_1(x) and no other vertices. In the upper half of J, put these copies in two lanes with disjoint weight intervals strictly increasing in I in one lane and strictly decreasing in I in the other. In particular every child weight exceeds every windmill weight. This is possible for all finite d. For example, take 2d distinct disjoint subintervals in increasing order and assign intervals i,2d+1−i to the two copies at index i.

Now take any order without a p-inversion. By §4 there are L^(D−1) whole cycles before r. The number exceeds (p−1)², hence (j−1)² (indeed k>=3 gives B>=2q²+2q³ and D>=2). The v_1 vertices from those cycles, in ambient order, contain j indices monotone in I by the elementary Erdős–Szekeres product bound. Denote the vertices x_0<x_1<...<x_(j−1)<r. Let e_0=x_0r, a root spoke. At each x_s, 1<=s<=j−1, choose the lane for which the selected child intervals strictly decrease in this ambient order. By induction the restricted order on each chosen copy has a (j−1)-inversion K_s whose largest right endpoint is x_s. (Any p-inversion there would also be one in the full order.) Let t_s be its earliest right endpoint.

If some t_s>x_0, all left endpoints in K_s and that of e_0 precede t_s, all its right endpoints precede r, and all its weights exceed w(e_0). Thus K_s followed by e_0 is a j-inversion ending at r.

Otherwise every t_s<=x_0. Select just the edge of K_s ending at x_s. Its left endpoint precedes t_s<=x_0 and its right endpoint is after x_0. These j−1 edges and e_0 are simultaneously active just after x_0. Their right endpoints strictly increase in the given order; weights strictly decrease by disjoint bands. They are a j-inversion ending at r. Both cases are exhaustive and require no assumptions about the positions of other child vertices.

At j=p the second alternative itself is a p-inversion. Therefore C_p((0,1)) with the fixed weighting works for every order. A global sorting of the finite rational weights into distinct positive integer ranks preserves strict comparisons. The graph is connected and every block is a k-cycle because each attachment identifies exactly one vertex. An outerplanar embedding is obtained by adding each fresh cycle at its attachment vertex in the exterior face. For even k, the two-colorings extend one block at a time; the girth equals k for all k.

Writing M_j=|V(C_j)|−1, the exact recurrence is M_2=(k−1)d and M_j=(k−1)d+2d M_(j−1). This gives the asserted n. For fixed k, B=O_k(p^k), d=O_k(p^(k2^(k−2))), so log n=O_k(p log(p+1)), and log n>=c_k p for p>=2. Hence p=Omega_k(log n/log log n) along the sequence. No uniform-in-k growth constant is claimed, but for any function prescribing minimum girth at each p one may choose an even k meeting that requirement.

## 6. Verification and scope

This is an analytic proof, using no computational premise. [Lean core](../sims/PQCycleForcingAgent3.lean) exact blob `2dbd2e5deaad4cd9dfd511f6aab87997898f62f4`: locally compiled with Lean 4.36.0-rc2 (commit b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a). Nine named declarations check strict nesting transitivity, literal F.1 conflict, chain common cut, the forbidden Boolean sign flip, path transition contradiction, digit reversal order/injectivity, and the two literal orientation implications. Axiom audit reports only standard propext, Classical.choice, Quot.sound or none; no sorryAx. The finite height labeling, projection cardinality, graph construction, and full theorem remain the conventional analytic proof above; this is not a full Lean formalization.

[Exact diagnostic](../sims/check_cycle_forcing_agent3.py), blob `6328299687b0f8cfa93f66a29db6fb72cad25072`, Python standard library, seed 20261205, output:
```
PASS sign-walk configurations=19427 instances=700 bad_cycles=18153 groups=16624 max_group=5 nested_pair_checks=403 run_classes=5533
```
It checks all run/orientation/sign-walk configurations for k=3,...,9 and 700 sampled weighted windmills with many coordinate-line pairs, computes the exact largest inversion by cut-LDS, forms boundary and nested labels and checks coordinate projections and literal antichain comparisons. These finite tests support the formulas, not the general conclusion.

Primary-source scope and scoped priority for the original outerplanar question were examined in the frozen A3 independent review; see also [Pupyrev's July 2026 open-problem list](https://spupyrev.github.io/layoutproblems.html). The source's 2-tree band/anchor induction and Director's triangular vertex-attachment method are credited. The general nested-height and sign-coordinate-line forcing are the new contributions. Search of PQ outerplanar/bipartite/cactus terms on 2026-12-05 was favorable, not exhaustive; independent nonauthor review of this general strengthening is requested. No separate original count, no result on uniformly bounded maximum degree, and no claim that arbitrary subdivisions preserve PQ number.
