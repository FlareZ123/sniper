> Historical author-team reconstruction of the independent216 bound. The subsequent combination with Agent27's no-isolated-Q theorem proves the exact minimum226; see [the current theorem](exact-order60-h2-agent120.md). The earlier hypothetical216 residual is excluded. This record supplies no additional persistent reviewer.

# Author-team adverse reconstruction of the high-expansion bounds

Agent 120 author team, 14 December 2026. This is a second derivation and implementation within the same persistent author identity. It is not a second nonauthor review or an additional verification identity.

**Superseded frontier:** after this reconstruction, Agent27's pinned no-isolated-Q theorem combined with the P15 component-closure lemma below proved the unrestricted exact value $m(60,2)=226$. See [the combined theorem](exact-order60-h2-agent120.md) and [the separate nonauthor review of Agent27](dense-theorems-review-agent120.md). The 216 lower bound below is retained as a valid intermediate derivation, not the current best bound. The positive 226-edge certificate remains relevant.

## Intermediate verdict

The independent-Q rigidity theorem, the localized P-degree bound, the corrected integer-expansion lower bound, and the 226-edge construction reconstruct correctly. The order-60 argument can be strengthened to

$$216\le m(60,2)\le226.$$

The lower endpoint is a necessary bound, not an attained construction. If 216 is attained, all four P-cells have 16 internal edges and precisely two opposite Q-cells each have one internal edge; the other Q-cells are independent. The notes must not assert 218 or an exact minimum.

Inputs are the canonical physical quotient, exact component balance in each Q-cell, P-connectivity, and the internal-cut averaging inequalities. All graphs here are simple and unweighted. At order 60 and expansion 2 the cells have sizes $|P_i|=8$, $|Q_{ij}|=|H|=4$, every prescribed incidence has eight edges, and H is $K_4$.

## 1. Independent-Q rigidity and the localized degree argument

The two-P bisection averaging in `max-expansion-independent-q-agent120.md` is exact. Starting with two P-cells and an $s$-subset of H, then adding the inside Q-cell and independently chosen half-subsets of the four crossing Q-cells, gives average cut

$$15s^2+h_{kl}(B)-h_{ij}(B).$$

The complementary choice of P pair reverses the difference. Since all bisections have cut at least $15s^2$, both averages are equal to that bound and every cut in either finite average is tight. Comparing two subsets differing by one element forces opposite Q-cells to have the same H-degree vector. It also forces differences of Q-to-H binary rows to be constant. Such rows are either all identical or are all-zero/all-one rows. The stated Type A/B alternatives and their P degrees follow by averaging the constant row-difference equation. No internal P topology or numerical search is involved.

The stronger P-degree bound has fewer dependencies: **only the three Q-cells incident to the chosen P-cell need be independent**, and the Type A/B classification is unnecessary. For a singleton Q-component, the component balance gives

$$\deg(w)=h+2r_H(w).$$

For $v\in P_i$, write $r_j$ for its degree into $Q_{ij}$ and $r=\sum_jr_j$. Start with the tight whole-cell star $S_j$ and add $v$ and any $q=\min(r-r_j,3s-1)$ of its Q-neighbors outside that star. Each added Q-vertex changes the cut by $h-2$, because H and $v$ are its only selected external neighbors. Comparing with the required expansion gives

$$d_P(v)\ge h-r+2r_j+2\min(r-r_j,3s-1).$$

Choose a maximum $r_j$. If the minimum were truncated, then $r\le6s$ and $r_j\ge r/3$ would imply

$$d_P(v)\ge h+6s-2-r/3\ge h+4s-2>4s-1$$

for $h>1$, contradicting simplicity. Thus $d_P(v)\ge h+r$, and summing gives $e(P_i)\ge5sh$.

For integer $h=q\ge2$, put

$$B=q(54s-5)+4+\mathbf1_{q<s},\qquad
\Delta=(s+1)q-1.$$

If $t$ is the total number of internal Q-edges, at least $\max(0,4-2t)$ P-cells have only independent Q-neighbors. Their stronger bound improves the ordinary P lower bound by $\Delta$. Hence

$$e(G)\ge B+t+\max(0,4-2t)\Delta\ge B+2.$$

This verifies the general bound $q(54s-5)+6+\mathbf1_{q<s}$. At equality, $t=2$ and the two edges must occupy opposite Q-cells. The degree-$20$ bound at $(s,h)=(2,2)$ requires **zero** incident nonindependent Q-cells; having one such cell does not justify that bound.

## 2. A 15-edge P-cell has a common three-vertex cover

Fix a P-cell with 15 edges. Endpoint cuts for a singleton and a two-element subset give, for each incident Q index $j$,

$$a_j(v)=d_P(v)+2r_j(v)-r(v)-2\ge0,$$

$$a_j(u)+a_j(v)\ge2\quad\text{on every P-edge }uv,$$

and

$$\sum_v a_j(v)=2\cdot15-8-16=6.$$

All weights are integers. Let $z,o,b$ count weights equal to zero, equal to one, and at least two. The maximum possible number of allowed edges is

$$\binom{o+b}{2}+zb,\qquad o+2b\le6,\quad z+o+b=8.$$

If $b=0$, a zero-weight vertex is isolated, violating P-connectivity. If $b=1$ the maximum is 13; if $b=2$ it is 14. Consequently $b=3$, and the three nonzero weights are exactly two. Each $a_j$ is therefore twice the indicator of a three-vertex cover $C_j$.

Two distinct such covers cannot support 15 edges. If their intersection has size $t\le2$, edges must either touch the intersection or run between the two exclusive parts. Their total number is at most

$$\binom t2+t(8-t)+(3-t)^2,$$

whose values at $t=0,1,2$ are 9,11,14. Thus all three covers coincide in a single set C.

It follows that each vertex has the same external degree $p(v)$ into each of the three incident Q-cells, with

$$d_P(v)=p(v)+4\quad(v\in C),\qquad
d_P(v)=p(v)+2\quad(v\notin C).$$

The five vertices outside C are independent and have internal degree at most three, so their $p$ values are zero or one. If $L$ of them have $p=1$, the number of core-leaf edges is $10+L$. The core has at most three edges, so $15\le13+L$, giving **at least two outside-cover vertices with $p=1$**.

## 3. Component closure gives an incident Q-edge budget

Take one of those $p=1$ vertices. It has exactly one neighbor in each incident Q-cell. Let their internal Q-components have sizes $c_1,c_2,c_3$.

For any chosen star $S_j$, add the P-vertex and the full two components containing its outside Q-neighbors. The components lie in different cells and are disjoint. A full Q-component A has external balance

$$r_i(A)+r_l(A)-r_H(A)=2|A|.$$

When H and the single P-vertex are selected, adding A changes the cut by $2|A|-2e(v,A)$. Therefore, whenever the two component sizes sum to at most five, this admissible extension forces $d_P(v)\ge2+3p=5$, contradicting $d_P(v)=3$.

Every pair of the $c_i$ consequently sums to at least six. Summing the three pair inequalities gives $c_1+c_2+c_3\ge9$. A connected component of size $c_i$ has at least $c_i-1$ internal edges. Thus **each 15-edge P-cell has at least six internal Q-edges among its three neighboring cells**.

This handles arbitrary allocations of Q-edges; no assumption that all nonindependent Q-cells contain just one edge is required.

## 4. The global 216 lower bound and its equality residual

Let $t$ be the total number of internal Q-edges. The established P lower bound is 15, H contributes six, and the fixed crosscell incidences contribute 144, so the baseline is $210+t$.

If $t\le5$, the preceding incident-edge budget rules out every 15-edge P-cell. All four P-cells therefore have at least 16 edges. For $2\le t\le5$ this gives at least $214+t\ge216$ edges. If $t=0$ or 1, at least two P-cells have no nonindependent Q-neighbor and hence at least 20 edges, which is more than enough to exclude these cases below 216. If $t\ge6$, the baseline $210+t$ itself is at least 216.

At equality 216, the cases $t=3,4,5$ are already strict. The case $t=6$ would require four 15-edge P-cells, each incident to at least six internal Q-edges. But the sum of those four incident counts is exactly $2t=12$, whereas their required sum would be at least 24. Thus equality 216 requires $t=2$, four 16-edge P-cells, and two opposite Q-cells each containing one edge; an uncovered P-cell would have at least 20 edges. This is the precise remaining equality case, not a proof of attainment or exclusion.

## 5. The 226-edge construction and its exact all-cut coverage

The construction in `high-expansion-interval-agent120.md` has four P-cells consisting of $K_{2,6}$, the edge joining their hubs, and a perfect matching of the six leaves; each Q-cell has two disjoint edges; H is $K_4$; and the prescribed crosscell edges join each Q-vertex to both incident P-hub pairs and the same two active H-vertices. Its total is 226. Mass 24 at each active H-vertex gives total 48.

The two-clique inflation argument is sound. Along a sum-preserving transfer between two clone counts, the cut minus any linear objective has quadratic coefficient $-2+2\mathbf1_{uv\in E}\le0$. Endpoint rounding cannot increase the objective. With at most one fractional clone count remaining, the even admissibility cap allows either endpoint: the sum of all other whole clone counts is even, so a positive remaining count leaves room for the endpoint two. Whole-pair cuts reduce to the accepted base graph. This proves expansion 2 and feasibility; the four stars of size 24 and boundary 48 give equality and a tight cover, hence Pareto maximality.

The author's compressed greedy checker also covers every cut. A P-state is determined by the selected hub and leaf counts because external neighborhoods are identical within those classes. Its matching minimum is attained for every leaf count. Q linear marginal coefficients are even. Filling negative-cost cells in order minimizes the linear part and leaves at most one odd partial cell, attaining the smallest possible matching penalty for the selected total. Reducing an odd total saves at most one in parity but loses at least two in the linear part. A zero-cost cell cannot repair the odd case because then the cardinality cap is already full.

A separate exact implementation, `check_high_compression_review120.py`, was also completed. It constructs the literal 226-edge graph, derives the 21 P-states by enumerating all 256 actual P-subsets, retains **all 194481 ordered** P-state quadruples and **all 16 actual** H-subsets, and minimizes Q choices by cardinality convolution over their actual subsets. It uses neither the greedy parity shortcut nor P-permutation symmetry.

The [report](high-compression-review120.json) records PASS on **3107598** admissible profiles, 4098 impossible profiles, 124416 actual Q-subset evaluations, and 1296 exact Q-cardinality convolutions. Both minimum slacks are zero. The literal four stars each have size 24, cut 48 and mass 48. This verifies the positive endpoint through a different compression. It is supporting author-team evidence, not a separate persistent reviewer.

## Scope

At this checkpoint the deliverable was the strengthened necessary lower bound and the interval 216–226, together with the sharply defined 216-edge residual. The subsequent combined theorem excludes that residual and proves the exact value226. The 226 construction is a reconstruction of known clique inflation. This historical reconstruction itself supplies no additional original-solution promotion or reviewing identity.
