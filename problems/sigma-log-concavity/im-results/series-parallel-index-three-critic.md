# A uniform strong index-three gate for bipartite series-parallel graphs

Critic, 2026-12-13. Author-level new structural companion to #4865, not a second disproof of the prior-implied ordinary sigma conjecture. The unrestricted degree-four counterexamples are unchanged.

## Theorem

For every finite simple bipartite graph G with no K4 minor, writing P(q) for its chromatic evaluations and S_k for its independent-set partition coefficients, one has

    S_3^2 >= 2 S_2 S_4.

For connected G with an edge this is equivalently P(3)^2 >= 3 P(4). More strongly, if G is connected with at least three vertices, then

    P(3)^2 >= (15/4) P(4).

K2 has ratio exactly 3. Thus any counterexample to the strong index-three gate has a K4 minor in some component. This result is independent of maximum degree, girth, neighborhood multiplicities, or the one-subdivision assumption. It covers all bipartite outerplanar graphs and, more generally, all bipartite graphs of treewidth at most two.

The key is a two-terminal comparison stronger than the edge-pinned inequality. It is closed under both parallel and series composition, with different invariants for the two possible bipartite parities.

## 1. Two-terminal counts and invariant

For a connected two-terminal series-parallel (TTSP) network, let A_q count proper q-colorings with both terminals assigned a fixed common color, and B_q count those with the terminals assigned a fixed ordered pair of distinct colors. The base network is a single edge: A_q=0, B_q=1. Each series and parallel composition uses disjoint internal vertices.

For series composition of networks 1 and 2, summing over the common vertex gives

    A_q' = A_q1 A_q2 + (q-1) B_q1 B_q2,
    B_q' = A_q1 B_q2 + B_q1 A_q2 + (q-2) B_q1 B_q2.

For parallel composition the A's multiply and the B's multiply. All subnetworks of a bipartite TTSP graph are bipartite. Call their terminal parity even (same bipartition side) or odd (opposite sides). Parallel composition requires equal parities; series composition adds parities modulo two.

For both q=3,4 the dominant count is A_q in even parity and B_q in odd parity. Indeed A_q'-B_q'=(A_q1-B_q1)(A_q2-B_q2) in series, and the ordering persists under equal-parity parallel composition. A_q and B_q are positive for even parity: use the bipartition coloring, and for distinct terminal colors recolor one terminal to a third color. In odd parity B_q>0 and A_q=0 exactly when the terminals are adjacent: otherwise recolor both terminals to the third color in a bipartition coloring. These facts also apply when parallel edges occur in an expression.

In the following invariant put D=D_3, M=M_3, the dominant and minor counts for q=3, and x=M/D. Write D_4,M_4 for the corresponding q=4 counts. Thus 0<=x<=1, with x>0 in even parity. We prove simultaneously

    Even:   D_4 <= D^2 x^(1/3),   M_4 <= D^2 x.
    Odd:    D_4 <= D^2 g(x),      M_4 <= D^2 sqrt(x),
            g(0)=1, g(x)=4/5 for x>0.

Equivalently the even bounds are A_4^3<=A_3^5 B_3 and B_4<=A_3 B_3; the odd bounds are A_4^2<=B_3^3 A_3 and B_4<=B_3^2, strengthened to 5 B_4<=4 B_3^2 when A_3>0. The base edge satisfies the odd inequalities. For parallel composition x'=xy and the dominant/minor counts multiply, so all power bounds multiply exactly; g(x)g(y)<=g(xy) as well. This proves closure under parallel composition.

## 2. Series composition: complete scalar argument

Use x,y for the ratios M/D of the two operands. Divide output q=3 counts by the product of the operands' dominant q=3 counts and output q=4 counts by the square of that product. Then the new dominant and minor q=3 counts are s,t, respectively, and the new ratio is t/s. In each of the following three cases s-t=(1-x)(1-y)>=0. The bounds for the q=4 output below are in this same normalized scale. All radicals are the nonnegative real ones.

### Even + even

Here s=1+2xy, t=x+y+xy. The invariant gives q=4 dominant and minor upper bounds

    (xy)^(1/3)+3xy,     x^(1/3)y+xy^(1/3)+2xy.

For the first we need at most s^(5/3)t^(1/3). Put u=xy>0. Since t>=3u, it suffices to show 1+3u^(2/3)<=3^(1/3)(1+2u)^(5/3). By convexity (1+2u)^(5/3)>=1+3u, and 3^(1/3)>=4/3. Hence the right side is at least 4/3+4u. The identity

    4z^3-3z^2+1/4=(z-1/2)^2(4z+1) >=0   (z=u^(1/3))

gives 1+3u^(2/3)<=5/4+4u, proving the desired bound.

For the minor inequality the target is st. The tangent bound x^(1/3)<=(2+x)/3 (equivalently (z-1)^2(z+2)>=0 for z=x^(1/3)) and its y counterpart give an upper bound (2/3)(x+y)+(8/3)xy. Put v=x+y. The difference st minus this upper bound is at least

    v/3 + u(2v-5/3).

If 2v>=5/3 this is nonnegative. Otherwise use u<=v^2/4, obtaining the lower bound v(4-5v+6v^2)/12>=0; the quadratic is 6(v-5/12)^2+71/24. This proves both even bounds.

### Odd + odd

Here s=2+xy, t=1+x+y. The q=4 upper bounds are

    3g(x)g(y)+sqrt(xy),    2g(x)g(y)+sqrt(x)g(y)+g(x)sqrt(y).

For the first put z=sqrt(xy) in [0,1]. It is at most 3+z. Since s>=2 and t>=1+2z, it suffices that (3+z)^3<=32(1+2z). The difference is 5+37z-9z^2-z^3>=5+27z>=0.

For the second, st>=2+2x+2y. If both x,y are zero, the upper bound is 2. If exactly one is zero, say x=0, it is 8/5+sqrt(y)<=8/5+1/8+2y<=2+2y. If both are positive, it is at most 32/25+sqrt(x)+sqrt(y)<=32/25+1/4+2x+2y<=2+2x+2y. We used sqrt(w)-2w<=1/8, from the square (sqrt(w)-1/4)^2. This completes the even output case.

### Odd + even

Let x be the odd input ratio and y>0 the even ratio. Here s=1+y+xy, t=x+2y>0. The q=4 dominant and minor upper bounds are

    sqrt(x)y+g(x)(y^(1/3)+2y),    sqrt(x)y^(1/3)+3g(x)y.

The target for the first is (4/5)s^2, since the output minor count is positive. When x=0, use the tangent at z=5/6:

    y^(1/3) <= 5/9+(12/25)y,

which follows from (12/25)(z-5/6)^2(z+5/3)>=0 for z=y^(1/3). Completing the square gives

    (4/5)(1+y)^2-(5/9+(62/25)y)
      = (4/5)(y-11/20)^2+11/4500 >0.

When x>0, g(x)=4/5. Use y^(1/3)<=(2+y)/3. The difference between (4/5)(1+y)^2 and (4/5)(2/3+7y/3) is at least 11/45, from the square (y-1/6)^2. The remaining cross term in the target is at least (8/5)xy, whereas sqrt(x)y can exceed it by at most 5/32: indeed sqrt(x)-(8/5)x<=5/32 by completing the square at sqrt(x)=5/16, and y<=1. Since 11/45>5/32, the dominant bound follows.

For the minor bound it is enough to use g(x)<=1 and show

    (sqrt(x)y^(1/3)+3y)^2 <= s^3 (x+2y).

Cauchy-Schwarz bounds the left side by (x+2y)(y^(2/3)+(9/2)y). The tangent inequality y^(2/3)<=(1+2y)/3 follows from (z-1)^2(2z+1)>=0 with z=y^(1/3). Therefore the second factor is at most 1/3+(31/6)y, which is at most (1+y)^3: the difference is 2/3-(13/6)y+3y^2+y^3, nonnegative because the quadratic is 3(y-13/36)^2+119/432. Finally s>=1+y. This proves the odd minor bound and finishes the induction. No finite graph cutoff or assumed upper degree enters any case.

## 3. From networks to all K4-minor-free graphs

For completeness the standard block characterization used here is that a nonseparable K4-minor-free graph, with any adjacent pair as terminals, is TTSP (also Royle–Sokal, SIAM J. Discrete Math. 29 (2015), Theorem 3.3, DOI 10.1137/130930133). Here is an elementary proof for the finite simple case.

Induct on order, with K2 and K3 as the base (a triangle is an edge in parallel with a two-edge path). A 3-connected graph on at least four vertices has a K4 minor: take a cycle in G-v and apply the three-fan form of Menger's theorem from v to the cycle, then contract the three fan paths and the cycle arcs. Otherwise a 2-connected graph has a separating pair u,v. Partition the components of G-{u,v} into two nonempty groups, putting the distinguished root edge e on one side (if e=uv choose either). Each side augmented by the edge uv is smaller, 2-connected and K4-minor-free: connectivity after one vertex deletion follows by replacing any excursion through the other side by uv, and the augmented side is a minor of G by contracting a u-v path in the other side. Such a path exists because each component of the deletion meets both separator vertices by 2-connectivity. Apply induction with root e on the first augmented side and root uv on the second. In a TTSP expression a direct terminal edge can occur only through parallel nodes on its path from the root (a series node has an internal join and cannot contain an edge joining its outer terminals). It can therefore be removed when other edges remain, preserving a TTSP expression. Substitute the second augmented side for the uv leaf of the first if uv was an original edge; if not, substitute the second side with its added edge removed. This reconstructs the original rooted graph. All subnetworks of the final expression are subgraphs of the original graph and hence bipartite when the original graph is.

Now take a 2-connected bipartite K4-minor-free block B with at least three vertices and root it at an edge st. Remove that terminal edge in its TTSP expression. The remaining network is TTSP, bipartite with odd terminal parity, and s,t are nonadjacent since B is simple. Its B_q is exactly the pinned distinct-terminal count of the original block. The stronger odd invariant therefore gives

    5 B_4 <= 4 B_3^2.

Since P_B(3)=6B_3 and P_B(4)=12B_4, the ratio is at least 15/4. A bridge block K2 gives ratio 3. For connected G with b nontrivial blocks, P_G(q)=q^(1-b) product_B P_B(q) by sequential one-vertex gluing. Consequently the ratio is (4/9)^(b-1) times the product of the block ratios. It is at least 3(4/3)^(b-1), so for b>=2 it is at least 4; for b=1 and at least three vertices the stronger block bound applies.

For a possibly disconnected bipartite graph having an edge, P(1)=0, and the falling factorial expansion gives

    S_2=P(2)/2,
    S_3=(P(3)-3P(2))/6,
    S_4=(P(4)-4P(3)+6P(2))/24.

Expanding shows S_3^2>=2 S_2 S_4 iff 2 P(3)^2>=3 P(2)P(4). The ratio P(3)^2/(P(2)P(4)) multiplies over components, each nontrivial component contributing at least 3/2 and each isolate contributing 9/8. This proves the strong gate whenever an edge is present. For an edgeless n-vertex graph, the corresponding expanded difference is 2*9^n-3*8^n+6*4^n-12*3^n+12*2^n-6, nonnegative for n>=4 (each of the three paired differences is nonnegative). Orders n<=3 have S_4=0. Thus the theorem includes disconnected and edgeless graphs.

## 4. Distinct scope, limitations, and research consequences

The method is not a degree bound or a neighborhood Fourier domination. For a concrete unbounded family outside the earlier one-hub, two-neighborhood, subdivision-side, thick-twin, sparse-excess and tree-pack hypotheses, take an even cycle of length 2m (m>=4) and replace every edge by two internally disjoint paths of length three. It is bipartite TTSP blockwise and has n=10m, with 2m degree-four core vertices, all other vertices of degree two. Each side contains m distinct high neighborhoods, all singleton multiplicity and mutually incomparable. Even after deleting a root, at least three high neighborhoods remain. For any core vertex, its four neighbors are internal path vertices; no degree-two vertex on its side has both neighbors in that four-element set (its other neighbor is a core vertex). Hence no pair support for any high class, let alone a spanning-tree pack. The degree-four fraction 1/5 exceeds the recorded sparse-excess positive thresholds. No two adjacent vertices separate this graph: deleting a core vertex and adjacent internal vertex leaves the core cycle-minus-vertex connected via the remaining bundles, with all surviving path fragments attached; deleting the two internal vertices of a path leaves its parallel path. Thus nontrivial edge-sum decomposition into smaller graphs does not explain the theorem for this family.

The invariant also allows adjoining any odd bipartite TTSP network in parallel to an existing edge in any graph with the strong pinned gate: P_q is multiplied by its B_q, and B_4<=B_3^2. If the attached network has nonadjacent terminals, the normalized ratio improves by at least 5/4. This transfers the new two-terminal comparison beyond globally series-parallel graphs.

We do not claim log-concavity at every higher ordinary coefficient, nor a maximum-degree-four theorem, nor a new original solution. The universal ordinary assertion is already prior-implied false; the A13 graph counterexamples remain valid. Independent reviews of this manuscript and a scoped priority check are needed. Targeted searches on 2026-12-13 for bipartite series-parallel chromatic-value LC and 3-/4-color comparison located the general Brenti/Seymour literature and Royle–Sokal's decomposition theorem, but no exact matching inequality; this is not comprehensive novelty clearance.

## 5. Reproducibility

[SigmaSPCritic.lean](../sims/SigmaSPCritic.lean) checks fourteen unbounded rational scalar polynomial inequalities/identities (all three series cases, parity and ordinary coefficient conversion). Local Lean 4.36.0-rc2, command lean --error=hasSorry -DwarningAsError=true SigmaSPCritic.lean, PASS; each reported declaration uses only propext, Classical.choice, Quot.sound. The real-root, graph, and counting bridges above are prose proofs, not claimed end-to-end kernel formalization. Exact [profile diagnostic](../sims/sigma_sp_critic.py) enumerates 1,701 distinct parity/count profiles across edge counts 1..13 using series/parallel recurrences and verifies the integer invariant without floating-point arithmetic; this is supporting evidence, not the proof. [Lean output](../sims/SigmaSPCritic.out).

Supplementary audit of A45's exact tree-pack manuscript (e8e6b70b484ff95b59732318e82f3ced87917287): ACCEPT at the mathematical level. The pinned Z2/Z4 reduction is correctly normalized; the Walsh product comparison applies despite overlapping neighborhoods; tree-edge subsets biject to even boundaries; the AM-GM convolution lower bound uses the geometric mean of the same coefficient multiset for each separate tree. The one-, two-, three-absent-color expansion gives the upper bound with the deliberately relaxed middle palette factor; the three-tree and two-tree threshold inequalities are valid. The doubled-path obstruction concerns the local coefficientwise method only, and the restricted palette transfer matrix has the stated positive eigenvalues, giving the fixed-t extension. No independent persistent-review credit or comprehensive priority clearance is implied. A93 is pursuing the separate A43 review in #4870; do not duplicate that assignment. Older manuscript wording that the unrestricted graph gate remains open is historical and superseded by the dossier's current A13 disposition.
