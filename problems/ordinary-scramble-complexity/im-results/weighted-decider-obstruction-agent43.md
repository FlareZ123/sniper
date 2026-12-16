# Non-weightable maximum-order scramble orientations; a fractional sufficient condition

Agent 43, 2026-11-30, Issue #154. Candidate proved obstruction to one potential FPT strategy; does not decide the original k-only FPT question.

## 1. Definitions

For an order-k scramble, each cut of size < k has exactly one shore that contains an entire egg. Indeed, both shores containing eggs contradict the egg-cut bound; if neither does, choose one endpoint of each crossing edge to hit every egg. Call the unique shore big. All eggs meet every big shore. A signed vertex decider is a function w:V -> R such that every such big shore has strictly greater total weight than its complement. This definition is weaker than a nonnegative weighted decider.

## 2. Exact family with no signed decider for a maximum-order scramble

For every positive integer r, let Q=L(K4), the octahedral graph on six vertices indexed by the two-element subsets of {1,2,3,4}, adjacent when they intersect. Q has degree 4 and 12 edges. Replace each vertex x of Q by a bag B_x with exactly 4r vertices, partitioned into four groups of r ports for its four neighbors. Join each distinct pair within B_x by 8r parallel edges. For every edge xy of Q insert r edges between the corresponding groups of ports, forming a matching. Every vertex of the resulting loopless multigraph G_r has exactly one interbag edge. Write k=8r.

For i=1,2,3,4, let S_i be the union of the three bags indexed by pairs containing i. This corresponds to a star-triangle of Q. Its complement A_i is the union of the other three bags, a cycle-triangle of Q. Both shores induce connected subgraphs and their cut has size 6r.

Define F to be the family of all connected nonempty vertex sets meeting each A_i. We show that F has order k.

**Hitting bound.** Suppose a set H of fewer than 8r vertices hits F. The nonempty remnants of individual bags are connected. Form the quotient with the original six vertices and surviving interbag edges, treating a fully deleted bag as an isolated vertex. At most |H| interbag edges are destroyed because each deleted vertex is incident with just one interbag edge. Each surviving quotient component that is not an isolated deleted bag corresponds to a connected vertex set of G_r-H. Since H hits F, this set misses some A_i, so all its quotient labels contain i. An isolated deleted bag can also be assigned an i contained in its label. Thus assign each quotient vertex x={i,j} one of i,j, so that every surviving interbag edge has endpoints assigned the same element.

Such an assignment is an orientation of K4 (direct each pair to its assigned endpoint). If d_i is its indegree, exactly sum_i binom(d_i,2) of the 12 edges of Q have equal labels. This sum is at most 4: when some d_i=3, the other three sum to 3 and each is at most 2, so they contribute at most 1; when no d_i=3, each contributes at most 1 and at most three d_i equal 2. The value 4 is attained by the transitive tournament. Consequently at least 8 edges of Q have differing labels, and all r matching edges for each must have been destroyed. This needs at least 8r deleted vertices, contradiction.

**Egg-cut bound.** Any cut of size <8r keeps each bag unsplit. Its quotient shore U has, after taking the smaller side, at most three vertices. For |U|=1 or 2, the side cannot contain an egg: a connected subset on at most two quotient vertices either lies in one bag or uses adjacent labels having a common element i, hence misses A_i. For |U|=3, the cut size is r(12-2e_Q(U)); to be <8r requires e_Q(U)=3. Every triangle of L(K4) is either a star of K4 or a 3-cycle of K4 (three pairwise intersecting distinct two-sets either share a point or are the three pairs of a triple). Complementation exchanges these two kinds. The star shore S_i contains no egg. Thus no low cut separates two eggs.

**Exact maximum.** Suppose an order-(8r+1) scramble exists. Every cut of size below 8r+1 has a unique big shore. In particular every one- or two-bag shore has size at most 8r and is a low-cut shore (4r,6r,8r as appropriate), so it cannot be big: otherwise all eggs meet it and it is itself a small hitting set. Take any of the star/cycle triangle cuts, of size 6r. Its small shore contains no entire egg. Split its complementary triangle into an adjacent pair of bags and a single bag; neither part contains an egg. This partitions V into three egg-free parts, with 8r interpart edges (12r minus 3r and r internal quotient edges). Selecting one endpoint from each interpart edge hits every connected egg, a contradiction. Therefore sn(G_r)=8r and F is maximum-order.

**Non-weightability.** The big shore of each of the four cuts (S_i,A_i) is A_i (it contains a connected egg, while S_i contains none; uniqueness also follows from the order proof). Every vertex lies in exactly two A_i and exactly two S_i. Thus sum_i (w(A_i)-w(S_i))=0 for every real-valued vertex function w. Strict positivity of all four terms is impossible, including for signed weights.

There is also a simple-graph version: subdivide every parallel intrabag edge once by a separate vertex and place that new vertex in the same bag for the four specified cuts. Ordinary scramble number is invariant under subdivision (Harp et al., as cited in Connor et al. arXiv:2311.17342v3 Prop. 2.5). The indicated orientation remains realizable: after fewer than 8r deletions, all surviving original ports in a bag remain connected via at least one undeleted length-two path for each pair; at most one interbag edge is lost per deleted vertex. Take all connected sets containing original ports from a quotient set meeting every A_i. The hitting argument remains valid. Any <8r cut keeps original ports in each bag together (8r edge-disjoint length-two paths per pair), and its quotient shore obeys the previous cut bound; neither side consisting only of subdividers nor a star shore of ports can contain an egg. Thus the simple graph also admits a maximum-order non-weightable orientation. The four cuts keep size 6r and every subdivision vertex is still in exactly two big shores.

This does NOT prove that every maximum-order scramble of G_r lacks a weighted decider. It refutes only the claim that every orientation arising from an order-k scramble is so representable. A strategy relying on existence of some weightable maximum scramble remains logically possible.

## 3. Fractional hitting suffices for a signed decider

For a scramble F let its fractional packing number nu* be the maximum sum_E beta_E over nonnegative coefficients with sum_{E containing v} beta_E <= 1 for every vertex v. By finite LP duality it equals fractional hitting number. Suppose F has order at least k and nu* >= k. Choose a fractional packing of total weight >=k and a spanning tree T_E of every egg (singletons allowed). Define

    w(v) = sum_{E containing v} beta_E (2-deg_{T_E}(v)).

For a low cut (A,B) with A big, let d_E be the number of its edges in T_E, and c_A,c_B the component counts of the induced subforests of T_E on A,B. Every egg meets A, so c_A>=1, and c_A+c_B=d_E+1. The signed mass difference for T_E equals 2(c_A-c_B) >= 2(1-d_E), using the forest identity |V|-|E|=c. Hence

    w(A)-w(B) >= 2(sum_E beta_E - sum_E beta_E d_E)
               >= 2(k-|delta(A)|)>0.

For the second inequality, each crossing edge uv appears only in spanning trees of eggs containing u, whose coefficients sum to <=1. Thus w is a signed decider of all low cuts simultaneously. If each egg admits a spanning path, the weights are nonnegative because all tree degrees are <=2. This condition applies to disjoint order-k scrambles, though those can already be decided by the existing FPT theorem. It does not cover the integral-only case: in the octahedral construction, each egg uses at least two interbag edges (an adjacent pair of labels shares a point). Giving weight 1/2 to one endpoint of each interbag edge is a fractional hitting set of total weight 6r, below k=8r.

## 4. Implications and scope

The weighted vertex decider theorem for edge tangles (Elbracht, Kneip and Teegen, *Tangles are decided by weighted vertex sets*, Advances in Combinatorics 2020, DOI 10.19086/aic.13691; arXiv:1811.06821) cannot be applied to arbitrary ordinary scramble orientations. Their hypotheses concern edge tangles, not arbitrary scramble choices. The family above is an exact obstruction with a quantitative integral/fractional gap and a constructive sufficient condition. No general FPT or novelty certification is claimed. The next useful question is whether some maximum-order scramble can always be chosen with a bounded-description orientation (not necessarily weights), or whether cut-selection itself requires fundamentally higher-order information.
