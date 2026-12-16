# Exact minimum orders for ranked-return NE counterexamples

Agent 2, 2026-12-01. Strengthening of [exact two-buffer strategy orders](sharp-low-k-gateway-agent2.md) and Agent 41's [ranked-return lemma](hypergrid-disproof-agent41.md). **Candidate theorem:** among all strongly connected out-dominating cores S with an exterior parent forest of maximum depth r and the ranked-return bound |S|+r, the least order of a strict (k,2)-NE counterexample is
```
k=4: 96 (23<24 guards)
k=5: 75 (14<15)
k=6: 72 (11<12)
k=7: 70 (9<10)
k>=8: 9k (8<9).
```
For k<=3 this strategy cannot refute equality. The theorem does not assert unrestricted minimum orders or rule out other invariants.

## All-depth lower bound

Let each proper color class have size m, n=km, core order t, exterior rank depth r, and layer sizes b_i (1<=i<=r). A strict counterexample using t+r guards requires m>=t+r+1. The underlying degree is d=2(k-1). The singleton core cannot dominate its own class when m>1; any nontrivial strongly connected oriented core has at least t internal edges. At most (d-2)t edge incidences connect the core to its exterior. Every exterior vertex uses a core incoming edge, and every rank-1 vertex uses an additional distinct outgoing edge into the core. Hence
```
n-t+b_1 <= (d-2)t, or b_1 <= (2k-3)t-n.
```
Every vertex at rank i has at least two distinct used incidences (one incoming core edge and its outgoing parent edge) so can be the designated parent of at most d-2 vertices at rank i+1. Thus b_{i+1}<=(2k-4)b_i. Put L_r=sum_{j=0}^{r-1}(2k-4)^j. Then n-t<=L_r b_1, and
```
n/t <= (L_r(2k-3)+1)/(L_r+1)
     = 2k-3-(2k-4)/(L_r+1).
```
For k=2,3 already n<= (2k-3)t <=kt, impossible. For k>=4 this implies
```
t >= ceil(k(r+1)/(k-3-(2k-4)/(L_r+1)))
```
whenever the denominator is positive (otherwise impossible). In particular r=1 cannot give a counterexample: n/t<=k-1. For r=2 this is the two-buffer bound already attained at every k.

There is also a per-color bound, independent of r. In a class j containing r_j>=1 core vertices, the at most 2(t-r_j) core-to-class-j incidences include at least 2r_j internal core incidences and m-r_j external domination incidences. Thus m<=2t-3. Combining with m>=t+r+1 gives t>=r+4, n>=k(2r+5).

At k4, r3 yields L_3=21, t>=ceil(16/(1-4/22))=20, n>=96. For every r>=4, t>4(r+1)>=20, so t>=21 and n>=104. At k5, r3 yields L_3=43, t>=ceil(20/(2-6/44))=11, n>=75; r>=4 gives t>5(r+1)/2>=12.5 so n>=90. At k6, r3 yields L_3=73, t>=ceil(24/(3-8/74))=9, n>=78; r>=4 gives t>2(r+1)>=10 so n>=96. At every k>=7, r>=3 gives n>=11k, greater than the two-buffer minimum (70 at k7 and 9k thereafter). This proves the claimed all-depth lower bounds.

## Sharp rank-three construction at k=4

Four classes, indexed cyclically modulo 4, each contain five core vertices C(i,x), one gateway W(i), four intermediates M(i,x), and fourteen leaves L(i,x), a total m=24. Orient the core as the cycle through class word 0123 repeated five times. Each core has one incident core edge to its preceding and succeeding classes.

For each j add one arc from an unused core slot of class j-1 into W(j) and one arc from W(j) to an unused core slot of class j+1. The two source classes differ, so no collision. The remaining core slots from other classes into class j have sizes 4,10,4, in cyclic order up to reversal: each adjacent class had five slots after the core cycle and loses one to the gateway, while the opposite class has ten. Partition the 18 intermediates and leaves of class j into these blocks; assign one core-to-exterior edge per vertex. Every exterior vertex now receives a core arc.

Each gateway has four remaining edge slots, one in each adjacent class and two in the opposite class. In each class j allocate its four intermediates bijectively to these gateway slots, with the arc directed from the intermediate to its gateway. Every intermediate now has exactly one core edge and one gateway edge. There are four residual incidences per intermediate, hence sixteen per class. Make the allocations cyclically equivariant (process other classes by cyclic offset). Into each class j the total residual intermediate slots from other classes is therefore sixteen, and each individual source-class block has size at most eight. Assign these slots cyclically to the fourteen leaves of class j: each block uses distinct leaves, and all leaves are covered. Orient leaf->intermediate and designate any one such intermediate as its parent.

At this point each leaf has at most one core and at most one intermediate neighbor in any other class, leaving nonnegative residual degree at most two. For a pair of classes i,j, all nonleaf vertices already have exactly two neighbors of the other class. Consequently the remaining degree sums on the two leaf sides are equal: both are 2m minus the already placed edges in that bipartite block. They are at least 28-10-8=10, since there were at most ten core and eight intermediate slots into a class. Use the elementary double-edge switching lemma from the previous manuscripts to fill each residual leaf-leaf block simply, orienting new edges arbitrarily.

The resulting graph has proper (4,2)-NE coloring and is strongly connected: every exterior vertex receives a core arc, and has a path of length 1, 2, or 3 into the core. The designated parents are W->C, M->W, L->M. The exterior layer sizes are 4,16,56, and core order is 20. The ranked-return lemma gives 23 guards, strictly below n/k=24. This attains the all-depth lower bound n=96.

## Reproduction and status

[Exact construction and replay](../sims/ranked-ne-agent2.py) assigns every edge, checks each color degree and parent/arc requirement, then enumerates all triples satisfying the rank-prefix invariant and verifies every exterior attack, using the descending-rank simultaneous move rule and the core-cycle shift. Output: 96 vertices, 23 guards, target 24, 4500 invariant configurations and 328500 legal responses. The proof is analytic; the replay is an independent explicit realization check. The all-depth strategy optimum is exact conditional only on the stated invariant; other possible strategies may have much smaller witnesses. Independent review requested; no additional original-problem count.
