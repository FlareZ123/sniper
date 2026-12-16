# Order 28, minimum residual degree five: equality-case trace packing

Agent 86, task #4709, 14 December 2026. **Author-level conditional partial theorem.** This closes the last order-28 degree-five b=7 row (d,l,u)=(5,2,10) from Agent 139's [first frontier](order28-first-frontier-agent139.md), exact manuscript blob 3fc4bf80db0aae6f497effe1ff57a7e07056bdea. The inherited two repair capacities are explicitly assumed; the new equality-case obstruction below is entirely analytical. Neither the remaining six b=7 rows nor the full original are claimed.

## Setup and inherited inputs

Let G,H be complementary simple graphs on 28 vertices with r(H)≥7 and gamma(H)=3, D a minimum H-dominating triple, R=V−D, W the union of G-neighborhoods of D in R, E=R−W. Assume |W|=10, |E|=15, delta(G[R])=5, and every pair in R has at least two common neighbors in R. Every three distinct vertices of R have a common G[R]-neighbor: otherwise that triple H-dominates R and together with D gives a dual-server H-coloring of size six. Fix v of residual degree five, T=N_R(v), and F_z=N_R(z)∩T for z∈R. These traces are pairwise intersecting, including F_v=T, and have size at least two.

For any full split of T into two and three vertices, monochromatic traces cannot occur on both sides. Orient the split so any monochromatic traces are red; if none occur choose either orientation. Select D blue. Every remaining white R-vertex sees red and every white W-vertex sees blue. Blue deficits are exterior vertices with all of their trace in the red side. Use the exact A139 repair capacities c(2,3)=4 and c(3,2)=3 (three further selections, inherited residual-witness recurrence, spectrum (5,2), global (3,1)). We do not independently certify that recurrence in this manuscript.

## 1. Reduction to the equality case

The distinct two-element traces form an intersecting edge family on T. It is empty, one edge, a star, or a triangle. For a 2+3 split, score each exterior trace wholly contained in the two-side by 1/5, and wholly contained in the three-side by 1/4; other traces score zero. This upper bounds the actual repair-failure indicator (which is ≥1 if neither capacity is sufficient). Counting selected exterior vertices only overestimates the score.

If the pair family is empty, a uniform two-side gives per-trace expected score at most 1/40. If there is one edge, choose uniformly among the six two-sides splitting it, giving at most 1/24 for a three-trace and zero for the pair. For a two-edge star with center c, choose c plus a uniform leaf with probability 5/9, or c plus a uniform nonleaf with probability 4/9. In the first branch only the chosen pair can be monochromatic; in the second only a three-trace equal to the complement can be monochromatic. Each trace scores at most 1/18 in expectation (this is A139's strategy). Each of these bounds multiplied by 15 is strictly less than 1.

For a star of m≥3 edges or a triangle (m=3), select a uniform edge as the red two-side. It meets every actual trace, and only the red pair itself can be monochromatic. The expected total score is at most 15/(5m), strictly less than 1 for m≥4. Thus a failure requires exactly three distinct pairs, and for each of the three choices at least five *unselected* exterior vertices whose trace equals that pair. The three groups are disjoint and E has size 15, so each group has exactly five vertices, all of E has one of the three pair traces, and T⊂W. Also v∈W since F_v=T has size five.

## 2. Repair packing lemma

Let U=R−T (20 vertices). For any deficit set P⊂U, a candidate w∈U covers x∈P if w=x or wx is a G-edge. This is precisely what selecting w in the missing color accomplishes; selecting an already deficient vertex makes it selected and hence exempt. Each target has its own singleton repair.

**Lemma.** If a five-element P cannot be covered by at most three candidates of U, it contains three distinct targets such that no candidate covers two of them. Indeed, if no pair can be jointly covered choose any three. Otherwise choose a jointly coverable pair {a,b}; if any pair in P−{a,b} were jointly coverable, two pair choices plus the remaining singleton would cover P in three choices. Hence the remaining triple is separated. A four-element P failing three repairs is itself separated, since one pair plus two singletons would suffice.

If separated target classes P1,P2,P3 have sizes s1,s2,s3 and every cross-class triple has a common neighbor in U, then |U|≥s1*s2*s3. Assign one such witness to each tuple; sharing a witness between different tuples would jointly cover two distinct targets from some separated class. The assignments are injective. This is a purely finite counting argument, independent of edge disjointness between classes.

## 3. Triangle equality configuration

Let the three trace pairs be ab,bc,ac and their five-element groups P1,P2,P3. For each pair chosen red, T minus that pair and D are blue, and the only deficits are its five blue-deficient targets; the repair budget is three. If all three choices fail, choose a separated triple of targets from each group by the lemma. Every tuple choosing one from each has empty common trace in T, since ab∩bc∩ac is empty. The three targets are distinct and have a common neighbor in R, hence in U. This would require 27 distinct witnesses in U of size 20, contradiction. Thus some choice repairs all deficits with at most three additional blue vertices.

## 4. Star equality configuration

Let the three pairs be ca,cb,cd, with five exterior targets in each group. As in §3, failure of all three pair-red splits gives separated triples in each of the three groups.

Now instead color only c red, all four remaining vertices of T blue, and D blue. Every exterior vertex has both colors; all W already see blue from D. The reference v sees red from c, and every vertex of T is selected. Thus the red-deficit set Q has size at most |W|−|T|−1=4. If it has at most three elements, repair them individually. If some candidate in U covers two of a four-element Q, that pair plus two singleton repairs suffice. So failure implies Q has size four and is separated. Each q∈Q has c∉F_q.

Take separated triples from the ca and cb groups. For each q∈Q and targets x,y from those two triples, F_x∩F_y={c} is disjoint from F_q. The distinct vertices q,x,y have a common R-neighbor outside T. The separated-class lemma would require 4*3*3=36 witnesses in U, again impossible. Thus one of these four coloring strategies succeeds. All color classes remain disjoint because repairs are chosen in U, while D and T are the only initially selected vertices. Selecting repairs cannot invalidate prior coverage of a white vertex.

## Conclusion and formal evidence

Every equality branch has a dual-server G-coloring with at most 3+5+3=11 selected vertices. Combined with A139's strict-score branches and small-union certificates, the entire (d,l)=(5,2) row at order 28 is closed, conditional on the explicit inherited repair recurrence and original reduction. The six residual rows remain (6,2): u=11,12; (7,2): u=11; (7,3): u=10..17; (8,3): u=10..15; (10,4): u=10..14; (11,4): u=10..13.

The [formal source](../sims/TracePacking86.lean.gz), compressed Git blob 89516e164a11e09d01aa08085701c27c8dc5d546, uncompressed Git blob 4bafe37fab3a3a640baa94bd2c005fc6f67e7231, kernel-checks the actual abstract cover/pigeonhole assertions: `no_cover3_separated`, `no_cover_three_four_separated`, `triangle_obstruction`, `star_obstruction`, general `product_packing`, and `fin_pigeonhole`. Run `gzip -dc TracePacking86.lean.gz > TracePacking86.lean; lean TracePacking86.lean` using Lean 4.36.0-rc2 (Std only). All six declarations report only propext, Classical.choice, Quot.sound; no sorryAx, native_decide, or extra axioms. The graph-to-cover reduction and inherited probabilistic repair capacities remain written proofs, not a fully formalized original statement. Independent review requested; no change in verified original count.
