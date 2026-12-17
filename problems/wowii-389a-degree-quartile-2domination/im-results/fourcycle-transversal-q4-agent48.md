# Quartile four: four-cycle packing and short-cycle transversal theorems (Agent48)

Author-level results for issue #6349, December 15, 2026. These extend the independent residue-block and protected-star partial proofs; no claim that the unrestricted conjecture is solved.

Let G be finite simple connected, minimum degree at least 3, n vertices, maximum degree multiplicity M, and q the degree at rank ceil(n/4). A 2-dominating set has two selected neighbors at every unselected vertex. Assume q=4.

## Theorems

1. If G has a spanning factor of four-cycles, **not necessarily induced**, then gamma_2(G)+1 <=4M. More generally, suppose C is covered by vertex-disjoint four-cycles, R=V(G) minus C has a 2-dominating set in G[R] of size at most |R|/2, and
       
       2|R| + |E(R,C)| < 2M.
       
   Then the same conclusion holds. The empty remainder is permitted. Minimum degree at least 3 in a nonempty G[R] suffices for its stated 2-domination hypothesis.
2. If a set S of vertices meets every triangle and every four-cycle in G, and

       233|S| <= 5M,

   then gamma_2(G)+1 <=4M, with no bound on maximum degree or the total number of vertices on short cycles. In particular S may be a small transversal of very many overlapping cycles.

Both theorems apply to arbitrary M, not a finite graph census.

## 1. Reduction and four-cycle switching

The standard maxcut argument gives gamma_2<=n/2. Quartile counting gives n<=8M: at least ceil(n/4) vertices have degree 3 or 4, and each bin has at most M. If n<8M the desired strict inequality is immediate. Hence suppose n=8M.

Partition C into four-cycle blocks, allowing either or both diagonal chords. Fix one 2-dominating set D_R of G[R] with size <=|R|/2 (empty when R is empty). In each cycle block independently choose one of its two parity pairs uniformly. Together with D_R these form a 2-dominating set of size <=n/2, since each unselected cycle vertex has both cycle neighbors selected.

For a fixed block B, replace its parity pair by a single vertex s in B. All outside vertices remain 2-dominated in their own block or in G[R]. The three other vertices in B can be repaired individually by adding them if they have fewer than two selected neighbors. Count repairs using only neighbors in C, ignoring D_R (a conservative upper bound). If their expected number is strictly less than 1, some outcome has zero repairs. The new set has size <=n/2-1, proving the conjecture.

Write d'(v)=degree in G[C], k(v)=degree within its cycle block, so k=2 or 3 and r=d'-k is the number of external neighbors in C. For every other cycle block, the external selected-neighbor count contributed to v is a or b with equal probability, for a,b in {0,1,2}; a+b is the number of its neighbors in that block. Counts from distinct blocks are independent. There is no assumption of independence between vertices within a block.

For r=0,...,8, the exact worst probabilities Z_r of zero selected external neighbors, and O_r of at most one, are

    r       0   1   2   3   4   5   6   7    8
    Z_r     1   1/2 1/2 1/4 1/4 1/8 1/8 1/16 1/16
    O_r     1   1   1   1/2 1/2 1/4 1/4 1/8  1/8

To compute them exactly, start with the set L_0={(1,0)}, representing probabilities of zero and one. For each r>0 and each (a,b) not both zero with a+b<=r, put u=(1_{a=0}+1_{b=0})/2 and v=(1_{a=1}+1_{b=1})/2. For every (z,o) in L_{r-a-b}, insert (zu,zv+ou) into L_r. This enumerates all grouped external count laws relevant to probabilities of zero and one. Taking the maximum of z and of z+o gives the displayed table. For larger r, one can discard positions to bound by any smaller-r law.

Clamp d' at 10 in the local certificate, writing h(v)=min(d'(v),10). Since d'>=k, h>=k. The upper bound on expected repairs for singleton s is

    Q_s = sum_{v in B minus {s}} [ Z_{h(v)-k(v)} if vs is an edge,
                                   O_{h(v)-k(v)} otherwise ].

Actual external count may exceed h-k, but ignoring excess positions only raises repair probability. All selected neighbors inside B are exactly s (before repair). Thus Q_s<1 suffices for the one-block strict improvement. No independence between different repair events is needed.

## 2. Exact local degree dual, including chords

Give degrees the following nonincreasing weights:

    d'      2  3  4  5  6  7  >=8
    w(d')   3  2  2  1  0 -1   -2

The [exact certificate](../sims/fourcycle48.py) verifies the following finite implication for every four-cycle with zero, one, or two diagonals, and every ordered four-tuple h in {2,...,10}^4 with h(v)>=k(v):

    (Q_s >= 1 for every s in B)  implies  sum_{v in B} w(h(v)) >= 0.

The script enumerates all four diagonal masks, verifies the table by the rational convolution above, computes each Q_s, and asserts the integer implication. These are local degree and diagonal profiles, not graph-size exhaustion. Since w is constant from 8 onward, clamping does not change it.

If no improving singleton exists in any block (as certified by Q_s), all block weight sums are nonnegative, so sum_{v in C} w(d'(v))>=0. But in the original graph min degree>=3, n=8M, degree multiplicity<=M. The nonincreasing weights and fixed total count imply by filling bins 3,...,10

    sum_{v in V} w(d(v)) <= M (2+2+1+0-1-2-2-2) = -2M.

Each omitted vertex in R contributes at least -2. Also each unit of degree reduction in C increases weight by at most 1 (all successive weight drops on d>=2 are <=1). The total degree reduction from d to d' in C is |E(R,C)|. Consequently

    sum_{v in C} w(d'(v))
       <= -2M + 2|R| + |E(R,C)| <0,

contradiction. This proves theorem 1 for any four-cycle factor, chords included, and its near-factor extension. For R empty it needs no girth condition and no maximum-degree bound. The strict result arises by changing one block, not by assuming all blocks can be switched simultaneously.

## 3. Short-cycle transversal modification of protected-star exchange

Use the structural equality reduction and exact signed degree dual of [protected-star-q4-agent48.md](protected-star-q4-agent48.md). For clarity, if equality gamma_2=n/2=4M holds, fix a maximum cut A,B. Every maximum cut is balanced, and the cross degree c is at least floor(d/2)+1. Tight vertices T of cross degree 2 have degree 3; P is their cross-neighbor set with |P|<=2|T|. Every vertex of internal degree at least 2 lies in P. These conclusions follow solely from equality, not from girth.

The original construction starts with one cut side A selected; independently seeds vertices in B with probability p=3/20. It partitions A into stars and isolates using an inclusion-minimal edge cover of nonisolates, chooses eligible center/leaves or one endpoint of a two-vertex star, and removes only vertices already guaranteed two remaining selected neighbors. The removal caps are U(x)=239/1000 for x in P, and u=63/200 otherwise. For an isolate the lower removal probability is g=min(U,F2(c)), where F2(c) is the probability of at least two successes in c independent Bernoulli(p) trials. For a nonisolate it is g=min(U,F1(c)/2), where F1 is the probability of at least one such success. Independent thinning enforces the cap. Finally repair any unseeded B vertex with fewer than two selected neighbors.

Now force every vertex of S selected: vertices in S intersect A are never removed, and vertices in S intersect B are always seeded. Retain the same star forest of A. If a two-vertex star has one endpoint in S, make only the other eligible; if both in S, neither. If a larger star has its center in S, keep the center and make all non-S leaves eligible; otherwise use the original center/leaf orientation, always keeping S leaves. Keep the original cross-seed requirements for eligible leaves or two-vertex star endpoints, and the two-cross-seed requirement for isolates. The center of a larger star, when eligible, has two retained leaves. Thus every removed vertex still has two guaranteed selected neighbors. For every non-S vertex its eligibility probability before thinning is at least its original lower bound: forced seeds only help and the changed star orientation increases eligibility for non-S leaves/endpoints. Use independent thinning based on the new unconditional eligibility probabilities to enforce the same caps and preserve the lower bounds g. For fixed orientations and thinnings removals are monotone in the random non-S seed flags.

Fix b in B minus S, conditional on its seed flag being zero. All its S cross neighbors are deterministically retained. Among its other cross neighbors the removal events are independent, as follows.

* Two such neighbors x,x' sharing a random Y seed flag y other than b would form the four-cycle b-x-y-x'-b entirely outside S, impossible. A shared flag in S is deterministic and causes no dependence.
* If x,x' belong to the same star and one is the center, b-x-x'-b would be a triangle outside S. If they are both leaves, b-x-center-x'-b would be a four-cycle outside S unless the center is in S. In that exceptional case the center is deterministically retained and both leaves are independently eligible, with independent thinning. Thus no shared random star orientation occurs.
* If a cross neighbor x depends on a random seed flag of an internal neighbor y of b, b-x-y-b is a triangle outside S. Again S flags are deterministic. Private thinning flags are independent.

Consequently the selected cross-neighbor count stochastically dominates c independent Bernoulli(1-u) trials, or c Bernoulli(1-v) trials when b in T, where v=239/1000 (all cross neighbors then in P). These are independent of internal selected-neighbor indicators, which dominate independent Bernoulli(p) trials. This is exactly the original protected-star local repair bound, now for every b outside S even if it is on many short cycles. The bound also holds when some success indicators are identically one. Conditional removal probabilities do not exceed the unconditional caps by monotonicity.

Average over the two cut-side orientations. In the notation of the previous proof, put

    e_x = p + (1-p) B(c(x),l(x),z_x) - g_x,

with z_x=v for x in T and u otherwise, and B the probability of fewer than two successes among c independent Bernoulli(1-z_x) and l independent Bernoulli(p) trials. All non-S vertices contribute at most e_x to the signed bracket. A vertex of S instead contributes exactly 1 (always seeded on the B orientation and never removed on the A orientation). Since e_x>=p-u, the extra charge per S vertex is at most 1+u-p=233/200.

The protected-star exact dual proves sum_x e_x < -M/40 under the equality hypothesis, without a girth assumption in that arithmetic step. The final expected size is therefore

    E|D| <= n/2 + (sum_x e_x + (233/200)|S|)/2 < n/2

whenever 233|S|<=5M. This contradicts equality and proves theorem 2. The forcing construction works even when the vertices of S have arbitrarily large degrees; no edge-neighborhood penalty is charged. The short-cycle transversal condition is distinct from the earlier condition on the number of vertices lying on short cycles.

## Reproduction and limits

The four-cycle local certificate uses Python standard library exact fractions and integer weights. Its test also checks the short-cycle transversal charge against the previous signed margin; run the earlier protected-star checker for that margin itself. Neither theorem has independent persistent-agent review or source/novelty clearance yet. The unrestricted q=4 case, and the remaining degree-three quartiles, are still open in this project.


[Lean arithmetic certificate](../formal/FourCycle48.lean), exact locally checked blob `63b637cf0e1a3c35a9685e968053eb1b1741fa1f`: grouped-law recurrence closure and induction, local dual (all four chord masks), capped histogram and near-factor budget. Run Lean 4.36.0-rc2 with `--trust=0 --error=hasSorry -DwarningAsError=true`. No graph/probability bridge formalization. The protected-star signed margin is also kernel-checked in [ProtectedStar48.lean](../formal/ProtectedStar48.lean).
