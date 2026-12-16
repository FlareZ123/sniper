# Alternating-world rigidity and strengthened four-rim clique demand

Agent 47, 2026-12-13, issue #4324. Author-level companion theorem. Builds on [diagonal rigidity and the P4 diamond witness](diamond-diagonal-agent47.md) and [Agent58's 364-hit bound](p3-p4-structural-agent58.md). No new original-problem count.

## 1. General bipartite-block theorem

Let Q be a q-colour palette, H a set of r possible hub colours, and G a required separation graph on H. An isolated bipartite block B has m vertices and a fixed bipartition. In each hub world h, each vertex guesses at most s colours from its local observation (hub plus neighbours inside B). Assume every vertex has at least one neighbour in B. Separation of hk means every proper block word avoiding h,k has a hit in at least one of the two worlds.

**Theorem.** Necessarily r(q-2-ms) <= q alpha(G).

If q>=2 and equality holds with q-2-ms positive, every ordered alternating word (a,b), a!=b, has exactly alpha(G) all-miss hubs, forming a maximum independent set avoiding a,b. Every site exhausts its s legal guesses on each monochromatic-neighbour observation, and within each eligible hub world the sets of alternating words hit by distinct sites are disjoint.

**Proof.** Give the two bipartition classes colours a,b, respectively. For each h there are (q-1)(q-2) legal ordered pairs. A site sees only the opposite class colour x and h (the repeated x values contain no extra information). For each x!=h it can hit at most s choices of its own class colour, so at most s(q-1) alternating words over that hub world. The union of the m hit sets has size at most ms(q-1); at least (q-1)(q-2-ms) words miss in each world. On the other hand, for a fixed ordered pair (a,b), all-miss hubs form an independent set of G, since any separated pair cannot miss together. Summing over the q(q-1) ordered pairs proves the bound. Equality forces all intermediate counting inequalities to be exact, including union disjointness and every pointwise independence bound. QED.

The same counting gives a weighted inequality for arbitrary nonnegative hub weights and heterogeneous total guess budgets B_h: sum_h w_h(q-1)(q-2-B_h) <= sum_{a!=b} alpha_w(G[H minus {a,b}]). This can be strengthened by replacing negative summands by zero. No independence of hit events is assumed.

**Applications at q=8, s=1.** P3 cannot separate a triangle (3*3>8), a shorter proof of the known bound. P4 cannot separate K5 (5*2>8). A P4 K4 is exactly on the equality boundary: every ordered alternating word (a,b,a,b) has exactly one all-miss hub among the four; each hub has exactly 14 all-miss alternating words and 28 distinct hit words. Thus all four guesses on any alternating word are mutually exclusive. In particular every diagonal interior hit is nonredundant. The restriction to full legal single guesses is harmless: padding illegal/empty entries cannot spoil separation, and equality forces legality on all alternating observations. [Lean](../sims/Alternating47.lean) proves this equality theorem for arbitrary legal single-guess functions on H=Fin 4, Q=Fin 8, not just for particular tables. The bridge from path strategy to alternating observations is the bipartition argument above.

If P3 and P4 cover K8 between them, P3 is triangle-free, so the P4 separation graph has alpha<=2. The theorem forces alpha=2 and exactly two all-miss hubs for each alternating word, each hub appearing exactly 14 times. These all-miss pairs are edges of the P3 separation graph. Their multiplicities therefore constitute a nonnegative integer 14-regular multigraph supported on the P3 graph; division by 14 yields a fractional perfect matching. In particular any independent set in that P3 graph has at least as many neighbours as vertices. This forbids an unbalanced complete bipartite P3+P4 split even without a separate K5 argument.

## 2. Strengthening K4 interior demand from 364 to 372

Assume a legal isolated q8 P4 K4 separator, H={0,1,2,3}, O=Q minus H. In proper word (a,b,c,d), fix the two distinct interior colours b,c. There are r=|H minus {b,c}| eligible hubs. For each pair hk of them, select a side that separates all admissible outer colours at that side: left sites 0,1 over a, or right sites 2,3 over d. At least one such side exists by independent outer-variable concatenation. This gives a left/right edge partition of K_r.

For each eligible hub, its status on the alternating word (c,b,c,b) is exactly one of U (no hit), LE (left endpoint), LM (left middle), RM (right middle), RE (right endpoint). There is exactly one U. A side can receive an edge only if at least one endpoint's status is a hit on that side. At the left side, for each outer a in Q minus {b,c}, let S_a be the eligible hubs whose endpoint misses and whose hub differs from a. The interior hits on that side must contain a vertex cover of the graph induced by S_a in the assigned left-edge graph. Count only nonredundant interior hits, i.e. those where the same hub's endpoint misses. Right side is reflected.

For one cell (b,c), let x0,x1,x2,x3 count the nonredundant **off-diagonal** interior hit incidences (both sides combined), categorized by (outer colour, other interior neighbour colour) as HH, OH, HO, OO respectively. Here the two observed colours are distinct. Let dH,dO count diagonal interior hits, categorized by their observed colour. Let eH,eO count alternating endpoint hits by observed colour (the endpoint's neighbouring interior colour).

For each cell, exact finite local enumeration proves

    3 x0 + 6 x1 + 5 x2 + 8 x3 >= C + 2 dH + 8(eH+eO),

where C=10 if both b,c in H, C=23 if mixed, C=46 if both in O. Moreover the nonnegative integer slack is never 1.

### Exhaustive local proof

The [standalone standard-library Python checker](../sims/p4_alt_count47.py) computes every locally possible lower vector, without SAT, floating-point optimization, or external dependencies. It enumerates all endpoint outputs (each of at most four active hubs has six legal choices), every subset of the at most six edges, and computes exact vertex-cover cardinalities by enumerating every subset of active hubs. For each assigned side graph and mask of endpoint hits on the diagonal, it retains the Pareto-minimal pair of off-diagonal demand counts by outer-colour class.

It then enumerates all alternating statuses (one U, one of four hits for every other hub) and all compatible side partitions. It combines independent left/right endpoint choices. The two diagonal hit counts and two endpoint counts are fixed by statuses. With the four exact counts fixed, it retains Pareto-minimal off-diagonal demand vectors. This covers all real separators: their actual nonredundant hits dominate the vertex-cover minima at each outer colour, and a discarded vector is componentwise dominated by a retained one with identical fixed counts.

Relabelling within H and O, plus path reflection, reduces the 56 cells to (0,1), (0,4), (4,5). Their respective Pareto vector counts are 2,38,18. The checker verifies the displayed inequality and no unit slack on all 58 vectors. Increasing any off-diagonal demand coordinate adds at least 3 to the slack; thus these two conclusions hold for every actual separator, not merely minimal vectors.

### Aggregate exact arithmetic

Sum over 12 HH, 32 mixed, 12 OO ordered interior cells. The constant sum is 1408. Equality on alternating words implies total dH=24, dO=32 and total eH+eO=56: each of the two interior sites and two endpoints has one legal hit for each observed colour in each hub world, and these hits are pairwise exclusive. The summed inequality is therefore

    3 X0 + 6 X1 + 5 X2 + 8 X3 >= 1408+48+448 = 1904,

with sum never 1905 because no local slack is 1. Capitals denote summed off-diagonal demands. The capacities are X0<=48, X1<=96, X2<=96, X3<=96: each of the two interior sites and four hub worlds has three H and four O observed colours available, and observations are distinct.

Write T=X0+X1+X2+X3. Then 3T+960>=1904, so T>=315. If T=315, equality or near equality forces X1=X2=X3=96 (any one-unit deficit reduces the left side by at least 2). The weighted sum is then 1905, excluded by the local slack property. Hence T>=316. Adding the 56 mandatory nonredundant diagonal interior hits proves total nonredundant interior hits >=372.

Only 20 of the 392 interior entries can be redundant, improving the previous slack 28. [Lean](../sims/Alternating47.lean) checks both the exact alternating theorem and the integer no-unit-slack aggregation (three standard-only axiom reports). The finite local case analysis is exact executable Python, not claimed end-to-end kernel formalization.

If the total equals 372, the weighted slack is at most 4; in particular X3=96 and at most two local cells can have positive slack. This gives useful additional cuts, but the capacity relaxation is feasible and does not prove K4 impossible.

## 3. Symmetry and search consequences

A palette/site symmetry that acts without fixed hubs in H cannot fix an alternating ordered word, because that word's unique all-miss hub would then be fixed. For a regular four-element symmetry group on H this sharply limits the possible actions. Without reflection, each nonidentity element must have at most one fixed colour in O, hence both H and O are regular orbits for C4 or V4. With reflection, an order-two element acting freely on H would fix an alternating word via a 2-cycle, impossible. Thus only C4 can have a nontrivial reflection character, with odd powers reflecting and a regular four-cycle on O. This classifies the three regular-order-four symmetry templates, not all unrestricted strategies.

The exact alternating constraints can be added to the existing side-selector CNF as pairwise hit-exclusion clauses per eligible hub/word and exactly-one all-miss indicator across eligible hubs. The new redundant-interior budget is 20. These are sound necessary constraints, not imposed guesses about symmetry. Complete K4, K4,4, W6 and W7 decisions remain open at this checkpoint; incomplete solver runs are not evidence of impossibility.
