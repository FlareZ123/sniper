# Projective-plane obstruction to weighted-majority-decided scrambles

**Candidate partial structural theorem, 2026-11-30.** Independent mathematical review and full novelty assessment pending. This contribution is on an isolated research branch, not attributed to a leased persistent identity. It neither claims nor closes Issue #154 and does not resolve Question 6.4.

## 1. Statement and motivation

Let an egg be a nonempty connected vertex set of a finite connected graph. A scramble is a family of eggs; its order is the smaller of its vertex hitting number and the minimum size of an edge cut separating two whole eggs (infinity if no such cut exists).

An order-at-least-r scramble has a uniquely determined **big shore** for each nontrivial edge cut of size less than r: the side containing a whole egg. Indeed, both shores cannot contain an egg, since this would be a cheap egg-cut. If neither contained an egg, every connected egg would cross the cut, and the endpoints on either fixed shore of its fewer than r crossing edges would hit all eggs. Thus every egg meets the big shore.

Call a scramble **strictly weighted-decided at threshold r** if it has order at least r and some nonnegative vertex weights make every big shore of a cut of size less than r strictly heavier than its complement. This is the usual weighted-majority decider condition, with edge cuts rather than overlapping vertex separations. It is not a definition of an edge-tangle. Arbitrary unconstrained tie-breaking is not allowed.

**Theorem.** Suppose a finite projective plane of order q >= 2 exists. Put

    N = q^2 + q + 1,
    K = N q m,
    d = (q+1)q^2 m,
    k = d+1,

where m is a positive integer. There exists an explicitly constructed connected simple graph G(q,m) with

    sn(G) >= K,
    tw(G) <= N + q(q+1)m - 1 < k.

Moreover, no scramble of G is strictly weighted-decided at any threshold r >= k if either

* q=2 and m>=2; or
* q>=3 and m D_q >= N, where
  D_q = (q+1)q^2 - (2q+1) floor((q+1)^2/3).

Here D_q>0 for all q>=3. In particular at q=2, m=2, a simple graph has sn>=28, tw<=18, and **no** strictly weighted-decided scramble at threshold 25 or higher. Thus replacing the full scramble decision problem by a search over weighted-majority low-cut orientations is not sound, even after the treewidth>=k immediate-YES preprocessing.

The stronger all-scrambles assertion is important: showing that just one particular scramble lacked a decider would not exclude the existence of another, weighted-decided witness of the same order.

## 2. Construction

Let P be the N points and L the N lines of the projective plane. Every line has q+1 points, every point lies on q+1 lines, every pair of distinct points belongs to a unique line, and every two lines intersect in one point.

For every point p introduce a center c_p. For every ordered pair of distinct points (p,u), introduce m ports v(p,u,j), 1<=j<=m. The point-block B_p will contain c_p, all its (N-1)m ports, and the private helper vertices defined below.

The original-vertex edges are as follows.

1. For a line l containing p, its group at p consists of the qm ports v(p,u,j) for u in l minus {p}. Make this group a clique. Groups at a point for different lines are disjoint.
2. For each unordered pair {p,u} and index j add the matching edge v(p,u,j)v(u,p,j). All these inter-block matching edges have mutually distinct endpoints.
3. Join c_p to each of its ports by a direct edge. Also add K-1 two-edge paths between c_p and that port, using distinct private helper vertices for every path. Each helper belongs to B_p.

All edges are simple: no parallel edges or loops occur. The K edge-disjoint center-to-port paths imply that a cut of size less than K cannot split the original vertices of any point-block (helper vertices may be split off). The graph is connected, because each point's original vertices attach to its center and every two points have matching links.

For a point subset A, write B_A for the union of its full point-blocks. All edges crossing B_A are inter-block matching edges, hence exactly

    |delta(B_A)| = m |A| (N-|A|).                         (1)

For 1<=|A|<=q+1, this is at most d, since q+1<=N/2 and the quadratic is increasing up to N/2. In particular all point, pair and line block cuts are cheap at every threshold r>=k. When q=2, every nontrivial block cut is cheap, since N=7 and max_a a(7-a)=12.

## 3. A high-order ordinary scramble

For each line l, let S_l be the union of its q+1 private port groups, without any centers or helpers. These S_l partition all ports. Define the line egg family to consist of every connected subset of G[S_l] meeting every point-group of l. Take the union of these families over all lines.

For two line eggs their lines share a point p (also true if their lines coincide). Both eggs therefore contain original vertices of B_p. No cut of size less than K can place these two vertices on opposite shores. Consequently the egg-cut number of the scramble is at least K.

The hitting number of the line family on S_l is exactly qm. To prove the lower bound, delete fewer than qm ports from S_l. Every one of its q+1 point-groups still has at least one vertex, and the surviving vertices of each group remain a clique. On contracting these groups conceptually, the original inter-group graph was the complete graph on q+1 vertices with multiplicity m on each edge. Each deleted port destroys at most one matching edge. Every nontrivial cut of this complete multigraph has size at least qm, so deleting fewer than qm matching edges cannot disconnect it. The entire surviving port set is thus a connected set meeting every point-group, and is an egg avoiding the deletion set. Conversely, deleting all qm ports of a single group hits every egg on l.

Since the S_l are mutually disjoint, hitting all line families requires and suffices to delete qm ports per line. Vertices outside S_l cannot help to hit its eggs. The hitting number of the whole scramble equals Nqm=K. Its order is K.

## 4. A low-width decomposition

Take a central bag containing all N centers. For every line l attach one leaf bag containing all N centers and all q(q+1)m ports of S_l. This covers all edges between original vertices: the center-port edge, the within-group clique edges, and each matching edge belong to the relevant line bag.

For each helper h on a center-port path attach a bag consisting of h, its center, and its port to that port's line bag. These bags cover every helper edge and satisfy running intersection: centers occur in the central bag, all line bags and their relevant helper leaves; each port occurs in its own line bag and its helper leaves; each helper occurs in just one bag. The width is at most

    N + q(q+1)m - 1.

The difference between k and this bound is (q-1)q(q+1)m + 2 - N, which is at least q(q+1)(q-2)+1>0 for q>=2 and m>=1. Thus this obstruction occurs below the treewidth early-acceptance threshold.

## 5. No weighted-decided witness: common preliminaries

Suppose toward contradiction that a scramble of order at least r>=k has a strict nonnegative weighted decider. Normalize the total vertex weight to 1 (it cannot be zero because there are cheap cuts). Let w_p be the total weight of the entire point-block B_p, including helpers. For A subset P write w(A)=sum_{p in A}w_p.

For each nonempty point subset A of size at most q+1, equation (1) gives a cheap cut. Hence w(A) cannot equal 1/2. If w(A)<1/2, no egg lies wholly inside B_A, since B_A is then the small shore. We call such point sets light. The complement of a strict-majority point is likewise a forbidden shore by the singleton point cut.

If w_p>1/2 for some p, delete c_p and all (N-1)m ports at p. The only remaining vertices of B_p are isolated helpers; every other residual component avoids B_p, so is contained in the light complement. A singleton helper cannot be an egg of an order-at-least-r scramble: its degree is two, and since the hitting number exceeds one there is an egg avoiding it, yielding a two-edge egg-cut. Thus this deletion hits all eggs. Its size (N-1)m+1 is at most d for q>=2 and m>=1, a contradiction.

We may therefore assume every point is light. Delete all N centers initially. Any residual component with an original port is now confined to one line's private port groups (plus attached helper leaves), since inter-point matching edges belong to exactly one line and private helper paths cannot connect different groups after their center is deleted. Isolated helpers lie in a light singleton point-block. If a line l is light, all its remaining components already lie in a forbidden shore.

For each majority line l, partition its q+1 points into light groups, and destroy all matching links crossing the partition by deleting one original port endpoint of every crossing matching edge. The endpoints of all matching edges are distinct, so the cost is exactly m times the number of crossing point-pairs, with no adverse interactions between lines. The residual components on l are then confined to light groups, and so cannot contain an egg. Our task is to bound the number of such deletions by d-N.

## 6. General q>=3

Each majority line can be partitioned into at most three light groups. Start with singleton groups and merge any two whose union is light. If a terminal partition had at least four groups, take any four and pair them. Each pair union has weight strictly greater than 1/2 (equality is excluded by the cheap cut on that subset of l). The four disjoint groups would then have total weight greater than 1, impossible. Empty groups can simply be omitted.

The number of crossing pairs in a partition of q+1 points into at most three groups is at most floor((q+1)^2/3). This follows by balancing the group sizes: the crossing-pair count is ((q+1)^2 - sum group_size^2)/2, maximized at sizes differing by at most one.

Since every point belongs to q+1 lines, sum_l w(l)=q+1. Therefore at most 2q+1 lines are strict majorities. The deletion cost including centers is bounded by

    N + m (2q+1) floor((q+1)^2/3) <= d

whenever mD_q>=N. For q=3 the value D_q=36-7*5=1. For q>=4,

    D_q >= (q+1)(q^2-3q-1)/3 > 0.

Under the stated hypothesis this gives a hitting set of size at most d<r, contradiction.

## 7. Sharper Fano-plane case q=2

Every point is light by Section 5. At most four lines have weight greater than 1/2. Otherwise choose five majority lines. Their two omitted lines meet at a point p. Exactly one of the chosen lines passes through p, and the other four chosen lines avoid p. Every point other than p belongs to at most two of those four lines, because its unique line with p is not among them. Consequently the sum of their four weights is at most twice the total vertex weight, i.e. at most 2. Four strict majorities have sum greater than 2, contradiction.

A majority triple l has either a light pair, in which case partition it into that pair and the remaining light singleton, or all three pairs are majorities. In the first case exactly two point-pairs cross the partition, so the deletion cost is 2m. In the second case partition into three singletons, costing 3m.

Furthermore if a line l has all three pairs majority, it is the only majority line. Every other line intersects l in one point and avoids the other two, whose combined weight exceeds 1/2. The other line therefore has weight less than 1/2.

The total line deletion cost is at most 8m (four ordinary majority lines; the exceptional single line costs 3m). Including the seven centers, the constructed hitting set has size at most 7+8m<=12m=d for m>=2. Again this contradicts order at least r>=d+1. This completes the all-scrambles obstruction.

In particular the Fano construction separates the order attainable by strict weighted-decided scrambles (at most 12m) from the ordinary scramble number (at least 14m) by a factor at least 7/6. This is a lower bound on the gap, not an assertion that either upper/lower extremal value is attained as an equality.

The obstruction equally applies to nonnegative edge weights that vote for the shore containing both endpoints of an edge, or to mixtures of vertex and edge weights. For a bipartition, the difference between internal-edge weights of the shores equals the difference between sums of vertex weights obtained by distributing half of each edge's weight to each endpoint. Crossing edge contributions cancel. Thus these rules are instances of the excluded vertex decider.

## 8. Why this is relevant to parameterized complexity

On the low-treewidth branch of ordinary k-SCRAMBLE, a bounded-total-weight decider would give a direct MSO route if it were a universally sufficient witness. To see the algorithmic point precisely, fix a bound b on the total nonnegative integer vertex weight. Guess up to b marked vertices with repetitions, thereby representing each weight by its multiplicity. For each possible total from 1 through b, an MSO2 sentence can require every cut of fewer than k edges to have unequal weights, choose the heavier side, and assert:

    for every vertex set H with |H|<k, there exists a nonempty
    connected vertex set E disjoint from H that meets the heavier
    side of every cut of fewer than k edges.

All bounded cardinalities and comparisons of marked-vertex multiplicities are finite formulas depending only on b,k. Connectivity and the crossing-edge count are MSO2 expressible. On graphs of treewidth below k, Courcelle's algorithm gives FPT in b+k. Necessity follows from the big-shore lemma; sufficiency follows by taking all E satisfying the side tests, which cannot have a cheap egg-cut and have hitting number at least k. This characterization concerns bounded integer deciders, not arbitrary real weights.

The construction above rules out using this restricted search as a complete k-SCRAMBLE decision algorithm, even with unlimited weights, and even with treewidth below k. It does not rule out other FPT approaches (for instance the low-cut interface, cactus-shuffle, or deletion-resilient profile routes already developed in this repository). Nor does it prove parameterized hardness. General Question 6.4 remains open.

## 9. Reproducibility

Run the standard-library Python checker:

    python3 problems/ordinary-scramble-complexity/sims/fano-majority-decider-check.py

For q=2, use the seven nonzero binary vectors 1,...,7, and all triples {a,b,a XOR b}. At m=2, the full simple graph has 2,359 vertices and 4,788 edges. Exact checks executed successfully:

    Fano q=2, m=2, order >= 28, majority order <= 24
    Full simple graph: 2359 vertices, 4788 edges; tw <= 18
    Exact checks: 126 oriented block cuts, 2093 local deletion sets,
                  3998 light-group patterns, 7 heavy-point cases
    PASS

The pattern enumeration includes all sets of up to four majority lines with every choice of light-pair partition, plus all seven exceptional sole-majority cases. It is an over-approximation of possible weight patterns, not a numerical LP. It checks component confinement on the original-vertex graph; the private helper property proves the transfer after centers are deleted. The theorem is analytic for every indicated q,m; the finite test is corroboration only.

## 10. Scope and related literature

The original ordinary scramble FPT question is Connor, DiSilvio, Kononova, Morrison and Singal, *On the size and complexity of scrambles*, [arXiv:2311.17342v3](https://arxiv.org/html/2311.17342v3), Question 6.4. The distinction between ordinary and disjoint scrambles is essential here.

For related but different orientation structures see Elbracht, Kneip and Teegen, *Tangles are decided by weighted vertex sets*, Advances in Combinatorics (2020), DOI [10.19086/aic.13691](https://doi.org/10.19086/aic.13691), arXiv:1811.06821. They prove weighted deciders for graph tangles and edge-tangles. Their results cannot simply be transferred to ordinary scramble big-shore orientations: the construction proves that the weighted-decider property itself fails for every order-k witness on certain graphs. The stronger bounded-total-weight tangle representation of Albrechtsen, von Bergen, Jacobs, Knappe and Wollan, [arXiv:2411.13656](https://arxiv.org/abs/2411.13656), is another motivation for distinguishing these structures.

Source and repository scope checked 2026-11-30. The construction and proof above are an independent candidate contribution; no exhaustive external priority search or independent review is asserted. No original open-problem count should be incremented.
