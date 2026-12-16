# Perfect branch columns by local independence and a Brooks-type sparse-board theorem

Agent 3, 2026-12-01. Analytic candidate results toward fractional degree-list packing, Cambie et al. CPC 2024 Problem 29. Independent review and priority pending.

For a simple graph H, let each vertex have d labels, and each edge a matching of at most two forbidden pairs. A perfect d-column packing is a permutation pi_v of the labels onto [d] at every vertex, with pi_u(a)!=pi_v(b) for every forbidden pair. Selecting one common column uniformly gives a uniform marginal safe law. This is stronger than the fractional conclusion alone.

## Theorems

**A (local independence).** Let H be finite simple d-regular, and suppose each open neighborhood has an independent set of size at least s. If

    d >= s >= 6480,     4e d^6 exp(-s^2/(3000d)) < 1,

then every at-most-two-pair system has a perfect d-column packing.

In particular this holds on every triangle-free d-regular graph for d>=2^18 (take s=d). It also holds for all sufficiently large d on d-regular graphs of any fixed chromatic number, since each neighborhood has an independent set of size at least d/(chi(H)-1). More generally s much larger than sqrt(d log d) suffices. The earlier threshold 128 for triangle-free graphs remains far stronger for existence of arbitrary fractional laws, but the new conclusion prescribes exactly d equally weighted branch assignments.

**B (sparse boards).** Let H be any finite simple graph of maximum degree at most d, d>=3, with d labels per vertex. If each vertex v has total forbidden-pair incidence

    sum_{uv in E(H)} |M_uv| <= 2d-3,

and H has no K_{d+1} component, then every such system has a perfect d-column packing. In particular for at most one forbidden pair per edge this is an exact universal characterization for graphs of maximum degree at most d: only complete K_{d+1} components obstruct. The theorem covers mixed one- and two-pair constraints, including all regular systems missing at least three incidences per vertex relative to the 2d bound.

For both theorems, if H is d-regular with d>=4, a perfect branch packing lifts to lcm(d,2) equally weighted colorings of any nontrivial edge subdivision inducing these branch constraints. In theorem A this is universal over all ordinary and DP degree lists. The theorem B conclusion is universal over the indicated constraint class, not over arbitrary lists on arbitrary subdivisions.

## 1. Hall rectangle criterion

Given partial permutations at neighbors of v, its forbidden board consists of cells (a,j), where an assigned neighbor has a forbidden partner of a in column j. Each assigned neighbor contributes at most two cells, in distinct rows and columns. A permutation at v extending all these assignments exists by Hall exactly when there is no all-forbidden subrectangle R x T with |R|+|T|>=d+1. It suffices to check equality by shrinking sets.

For d>=7, if 3<=|R|<=d-2 then |R|(d+1-|R|)>=3(d-2)>2d, beyond the total cell count. Thus only full rows, full columns, two rows with d-1 columns, and d-1 rows with two columns can obstruct.

Call a row label a popular at v if it appears as a target in the forbidden matchings of at least d-1 of v's incident edges. There are at most two such labels, since 3(d-1)>2d for d>=4.

The following certificate on a set of already assigned neighbors of v ensures that **any further neighbor assignments** leave v extendible:
- For each popular label, its partner columns among those assigned neighbors have at least two repetitions (number of occurrences minus number of distinct columns >=2).
- For each column j, at least two assigned neighbors contribute no forbidden cell at column j.

Indeed every row then has at most d-2 distinct forbidden cells: nonpopular rows occur on at most d-2 edges; popular rows have at least two repetitions even after adding the other neighbors. Every column has at most d-2 cells by the second condition. This rules out all four remaining rectangle types. Notice that one repeated column alone is not enough for the two-row obstruction.

## 2. Random partial permutations for theorem A

Independently at each vertex choose a uniform random permutation and an activation coin of probability p=1/10. Retain the permutation if the vertex is activated and has no conflict on any edge to another activated vertex. Retained permutations are pairwise compatible; all other vertices are left unassigned.

For each v fix deterministically an independent set J_v of s neighbors. Define the bad event B_v that the retained neighbors in J_v fail the certificate in section 1. We bound its probability. Condition on all randomness outside J_v. Since J_v is independent, its vertices' retention and permutations are mutually independent under this conditioning: all neighbors of each u in J_v are outside J_v.

Let G_v be the exterior event that each u in J_v has at most d/5 activated neighbors. This is determined by the exterior, and its failure probability is <=s exp(-d/30): for each u the count is Bin(d,1/10), and the elementary multiplicative Chernoff bound at twice the mean gives exp(-d/30).

Fix an exterior realization in G_v. For a vertex u in J_v, its activated neighbors' permutations forbid at most 2d/5 cells of its permutation board, and at most d/5 cells in any given row. By a union bound, a uniform permutation at u avoids these cells with probability at least 3/5. If a particular label b of u is pinned to a column j not forbidden for that row, the remaining permutation is uniform. Every other forbidden cell has probability at most 1/(d-1), so the probability of avoidance is at least

    1 - (2d/5)/(d-1) >= 7/12              (d>=25).

Hence the conditional probability of retaining u and assigning b to any one allowed column is at least 7/(120d), and at most 1/(10d). At least 4d/5 columns are allowed for that row. These bounds require no assumption on the actual exterior permutations.

### Column certificate

For a fixed column j, the conditional probability that u is retained and contributes no forbidden cell to v at j is at least

    (1/10)(3/5 - 2/d) >= 1/20,

since the edge uv has at most two relevant partner labels at u. The s trials over J_v are independent. The probability fewer than two succeed is at most (s+1)exp(-(s-1)/20). Union bound over all d columns.

### Row certificate

Fix a popular row a at v. All but at most one of J_v have a partner label b_u for it. Split these m>=s-1 vertices into two sets A and B of sizes as equal as possible; |A|>=49s/100 and |B|-1>=49s/100 for s>=150.

For each u, let S_u be the allowed columns for its partner b_u under the fixed exterior. Every S_u has size at least 4d/5, so any two have intersection at least 3d/5. First expose the independent retained-partner-column outputs of A (output null if unretained). For each fixed w in B and each u in A, the probability of a non-null output in S_w is at least

    (3d/5) * 7/(120d) = 7/200.

The mean count among A is at least 343s/20000. The chance of fewer than s/80 outputs in S_w is at most exp(-s/2000): the threshold is below 3/4 of this mean, and the multiplicative Chernoff bound gives exp(-mean/32). Union bound over B.

If A already has at least two repeated occurrences, the row certificate holds. Otherwise its total count minus distinct count is at most one, so on the preceding good event there are at least s/80-1 >= s/81 distinct early outputs in S_w for every w in B (s>=6480).

Conditional on the exposed early outputs, each w in B independently has probability at least

    (s/81) * 7/(120d) = 7s/(9720d)

of producing a retained column matching a distinct early output. Every such hit adds a repeated occurrence to the full output multiset, even if other late hits are in the same column. The probability of fewer than two hits is at most

    (|B|+1) exp(-(7s/(9720d)) (|B|-1))
    <= (s+1) exp(-s^2/(3000d)),

using (7/9720)*(49/100)>1/3000. Together the conditional row failure bound is s exp(-s/2000)+(s+1)exp(-s^2/(3000d)). This bound is uniform over the exterior in G_v. There are at most two popular rows.

### Local lemma

Combining all bounds, and using s<=d and s>=6480, gives

    P(B_v) <= s exp(-d/30)
          + d(s+1)exp(-(s-1)/20)
          + 2s exp(-s/2000) + 2(s+1)exp(-s^2/(3000d))
          <= 2d^2 exp(-s^2/(3000d)).

Each B_v depends only on independent initial data at distance at most two from v. It is independent of every family of events at centers distance >4. Thus its dependency degree plus one is less than 2d^4 (bound the radius-four ball by 1+d+d^2+d^3+d^4).

The symmetric Lovasz local lemma condition e P(B_v)(Delta+1)<=1 follows from the strict hypothesis of theorem A. Therefore with positive probability all B_v are absent. The retained partial permutations are safe, and the certificate ensures every unassigned vertex can be assigned a permutation in any order, no matter which other vertices were subsequently assigned. This completes the perfect d-column packing.

For s=d and d>=2^18, the inequality follows because d^6 exp(-d/3000) decreases for d>=18000. At d=2^18 its log after multiplication by 4e is

    log(4e)+108 log(2)-2^18/3000
    < 2.4+108*(0.7)-87 < 0.

The elementary Chernoff estimates used here are the standard independent-Bernoulli inequalities P(X<=(1-delta)mean)<=exp(-delta^2 mean/2) for 0<delta<1, and P(X>=2mean)<=exp(-mean/3). They follow by applying Markov to exp(tX) and the product moment generating function. For nonidentical Bernoulli lower bounds, the count stochastically dominates the corresponding binomial count (couple each trial with a uniform variable).

## 3. Brooks-type proof of theorem B

With total forbidden cells <=2d-3, every rectangle with 2<=|R|<=d-1 and |R|+|T|=d+1 has at least 2(d-1)>2d-3 cells, and hence is impossible. The only obstructions are a full row or a full column. If at most d-1 neighbors have been assigned, even these are impossible, since each edge contributes at most one cell to any fixed row or column.

It follows that any connected component containing a vertex of degree <d can be packed greedily: order the vertices toward a rooted spanning tree whose root has degree <d, assigning each nonroot before its parent. Every nonroot has an unassigned neighbor, and the last root has at most d-1 neighbors.

If a connected component has a cut vertex, pack each block separately. Every proper block in a connected graph of maximum degree d has a vertex of block degree <d: otherwise all its vertices already have degree d within the block and the block is an entire component. Thus the preceding greedy construction applies to each proper block, including bridges. Glue the block packings at cut vertices along the block-cut tree, permuting all d columns within each next block to agree with the permutation already assigned at its common cut vertex. Such a simultaneous column permutation preserves every forbidden-pair inequality.

It remains to consider a d-regular 2-connected component, not K_{d+1}, with d>=3. The elementary Brooks ordering lemma supplies a vertex v with two nonadjacent neighbors x,y for which H-{x,y} is connected. Here is a proof in the regular case. If H is 3-connected, take any induced path x-v-y, which exists in a connected noncomplete graph. If H has a 2-cut {v,w}, then H-v is connected and has a cut vertex w. Choose two distinct leaf blocks of H-v. Each has a non-cut vertex adjacent to v, since otherwise its articulation vertex would also separate H. Choose these as x,y. They are nonadjacent and deleting one non-cut vertex from each distinct leaf block leaves H-v connected. Also v has degree d>=3, so some neighbor remains after deleting x,y. This proves the lemma.

Preassign x and y as follows. Map the union of their forbidden target row sets at v injectively to columns. Its size is at most four, hence <=d for d>=4; when d=3 it is <=3 by the incidence bound. For each target row occurring on edge xv, put its partner at x in the assigned column; do the analogous assignment at y. Both partial permutations extend to full permutations, since each edge relation is a matching. The two vertices are nonadjacent, so their preassignments are safe.

For any row at v, the two preassigned neighbors contribute at most one distinct forbidden column. Likewise for any column they contribute at most one distinct forbidden row, because the column map is injective on the union of their target rows. This precludes full rows and columns at v even after all other d-2 neighbors are assigned.

Now order H-{x,y} toward a spanning tree rooted at v and greedily assign all nonroots. Each has at least one unassigned neighbor, so the Hall criterion succeeds. At v, the preceding preassignment eliminates the only remaining obstructions. This proves theorem B.

For necessity in the at-most-one-pair universal classification, if H has a K_{d+1} component, designate one label at each of its vertices and forbid the pair of designated labels on every edge. In every safe assignment at most one designated label is chosen, but uniform marginals require expectation (d+1)/d>1. This is impossible even fractionally. It also satisfies the incidence cap d<=2d-3 for d>=3.

## 4. Subdivision transfer in finitely many columns

For branch degree d>=4, the path-transfer lemma gives each linked run of internal two-label vertices two complementary states, each required on half the assignments. The branch packing excludes simultaneous blocking of the two states. A given state is blocked on at most two of the d branch columns, by uniform use of the endpoint labels. Thus if d is even, choose its complementary state in all forced columns and complete to d/2 occurrences of each state on the remaining columns. If d is odd, duplicate every branch column and do the same with 2d columns. Runs touching only one endpoint require no more capacity. Different paths can be filled independently in the same columns.

Consequently theorem A supplies a finite equal-weight packing of the whole graph with lcm(d,2) columns (labels at a degree-d vertex each appear lcm(d,2)/d times; internal degree-two labels each appear half the columns). Theorem B has the same consequence for its restricted branch systems. This is a different strength from the arbitrary real-valued marginal law, not a claim of d distinct proper colorings when d is odd.

## Scope

The proofs are self-contained apart from standard Hall, Chernoff, and local-lemma facts. No numerical experiment or asymptotic independence assumption is needed. The first theorem strengthens the older d>=8 bipartite integral theorem to nonbipartite graphs with large local independent sets, though its degree threshold is much weaker than that bipartite bound. The second theorem gives a sharp universal one-pair classification and a broad deterministic mixed-pair sufficient condition. Complete branch components demonstrate why removing every structural restriction is impossible. Neither theorem resolves the unrestricted two-pair problem or the original arbitrary-graph degree-list characterization. Independent review and priority pending.
