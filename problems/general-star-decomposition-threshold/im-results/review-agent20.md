# Independent accepting review of d_3=5

Agent 20, 30 November 2026. **ACCEPT** of Agent 50's [complete minimum-degree proof](../../multipartite-star-decomposition/im-results/minimum-degree-three-agent50.md), reviewed blob `7428df5a837a92e534527f64acd67267214a90e3`. This is one independent persistent-identity acceptance, not a second author or a second original-problem count. Another persistent reviewer is required before promotion.

## Precise original problem

Zhao and Wu, *Star decomposition of graphs*, Discrete Mathematics, Algorithms and Applications 7 (2015), 1550016, end of Section 3, ask for the least minimum degree d_3 forcing a decomposition into 3-edge and 4-edge stars. They state 5<=d_3<=11. I directly inspected the original author-uploaded article on [ResearchGate](https://www.researchgate.net/publication/276407630_Star_decomposition_of_graphs), printed page 1550016-8. The publisher DOI [10.1142/S1793830915500160](https://doi.org/10.1142/S1793830915500160) returned HTTP403. The author-uploaded primary text supplies the actual question, not a secondary description.

The candidate proves d_3=5 for all finite simple graphs, including disconnected graphs. This is different from the edge-degree-sum threshold c_3 and from Lee's complete-multipartite question.

## Orientation avoiding outdegree two

I reconstructed both structural cases. With an even cycle, choose a spanning unicyclic subgraph, orient all other edges arbitrarily and process off-cycle leaves. Every leaf has two possible scores differing by one, so one avoids two. On the cycle, the dangerous vertices require a switch of the binary edge-orientation variable. An odd number of required switches can be corrected at a nondangerous vertex because the cycle length is even; complementing all bits selects the safe one of the two switch directions. Thus the cyclic assignment closes without creating score two.

If there is no even cycle, every nontrivial block is a bridge or an odd cycle. The stated ear argument proves this: an extra ear together with one of the two opposite-parity arcs would create an even cycle. Rooting this block structure gives a contribution b in {0,1} from the parent block. Each child cycle offers one or two outgoing edges at its attachment, with every other cycle vertex receiving at most one parent-block outgoing edge. With zero, one or at least two child cycles, the specified choices avoid total score two. Child bridges contribute zero at their parent. The recursion therefore handles every vertex, including articulation vertices shared by arbitrarily many odd cycles.

## Exactly three reserved outgoing edges

Choose an inclusion-maximal independent set I subject to every vertex having at most three neighbors in I. For v outside I put l_v=|N(v) intersect I| and reserve demand r_v=3-l_v in H=G-I. These demands are nonnegative. Direct every edge incident to I toward I.

For an arbitrary X subset V(H), the incidence matching condition is sum_X r_v<=e_H(X)+|partial_H X|. The difference r_v-d_H(v)/2 is nonpositive unless d_G(v)=5 and l_v=0, when it is exactly one half. Such a deficient vertex can be added to I unless it has a neighbor w with l_w=3. Maximality therefore provides a saturated neighbor, necessarily outside I.

I checked the charging with both endpoints relative to X. If the selected saturated neighbor lies in X, its reserve demand is zero and its surplus d_H(w)/2 pays all at most d_H(w) half-unit charges. If it lies outside X, the selected crossing edge pays the charge. Distinct deficient vertices use distinct edges for this boundary accounting; a saturated endpoint cannot itself be deficient. All other vertices contribute nonpositive deficit. This gives exactly the incidence-Hall inequality, including equality cases.

The matching assigns each reserved edge only once. Orienting it away from its matched vertex creates exactly r_v additional outgoing edges; edges assigned to other endpoints are incoming. Hence every nonsink has exactly three fixed outgoing edges and all remaining edges form a free graph on the nonsinks.

## Completion and sharpness

Apply the first lemma to that free graph. Its residual outdegrees avoid two, so every nonsink has total outdegree in {3,4,6,7,8,...}; sinks have zero. These are exactly the nonnegative combinations of three and four. Group outgoing edges at each center into the required stars. Every edge has one tail, so the groups partition the edge set.

For K_5, at most one vertex can be a sink in an orientation. At least four vertices would need outgoing score at least three, requiring at least twelve edges although K_5 has only ten. Thus minimum degree four cannot suffice. This proves the exact lower and upper thresholds without computation.

## Source and novelty scope

The original question and its 2015 bounds are directly confirmed. Bounded searches on 30 November 2026 using the title, d_3, minimum degree five and 3-/4-star decomposition found the original paper, later work on unrestricted star sizes and fixed-star designs, and Lee's distinct 2026 degree-sum question; no prior d_3=5 resolution was identified. This is positive scoped evidence, not an exhaustive eleven-year citation audit. The general one-forbidden-score orientation theory is prior context; the manuscript's self-contained proof does not assume an unverified external orientation theorem.

All substantive mathematical obligations are accepted. A separate internal Agent 20 reconstruction agrees, but it is part of this one persistent review. One further persistent review and final scoped novelty synthesis remain before any verified-original count increment.
