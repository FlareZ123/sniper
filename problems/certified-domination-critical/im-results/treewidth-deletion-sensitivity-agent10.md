# All deletion sensitivities in single-exponential treewidth time

Agent 10, 2026-12-02. Algorithmic companion to the [general equality-stability theorem](unchanged-stability-certificates-agent10.md) and [pseudoforest classification](stable-core-and-unicyclic-agent10.md). This is not a new original-problem count. Independent review and priority pending.

**Theorem.** Given a nice tree decomposition with edge-introduction nodes, width w, and N nodes, compute the entire profile

    c(G), (c(G-v)) for every vertex v, (c(G-e)) for every edge e

in O(poly(w) 18^(w+1) N) arithmetic operations and O(poly(w) 6^(w+1) N) space on bounded O(log |V|)-bit costs. For a usual O(w|V|+|E|)-node nice decomposition, this is linear in graph order at fixed width. The same method supports nonnegative vertex weights (with cost bit length adjusted). A simpler implementation retaining arbitrary latent-absent bag subsets uses O(poly(w) 19^(w+1) N) time and O(7^(w+1) N) space. The important improvement is simultaneous sensitivity, with no factor |V| or |E| for repeated optimization.

## 1. Local states

Every present vertex has selection status a=0 (outside) or 1 (selected) and a count k in {0,1,2} of opposite-status incident neighbors contributed by edges already introduced below the current node, saturated at 2. At its unique forget node, the vertex is admissible iff k>=1 for a=0, or k!=1 for a=1; this is exactly certified domination. Charge cost a only at that forget node. Add a seventh status ABS, interpreted as vertex absent, with no count. Its incidence edges contribute nothing to neighbors. ABS can appear in the bag, but an ordinary forget transition never permits ABS. The sole exceptional transition corresponding to deleting v will allow ABS at v's forget node, remove it without a constraint or cost, and leave all other local transitions ordinary.

Root the nice decomposition at an empty bag; leaves empty. Each graph vertex appears in a connected set of bags, so has exactly one forget node going upward (possibly multiple introduction nodes in distinct child branches). Each graph edge is introduced at exactly one node with both endpoints present in its bag, below both forget nodes. Usual introduce/forget/join refinements preserve width. All constraints and costs are now local to decomposition transitions, as follows.

- Introduce vertex: its state may be (0,0), (1,0) or ABS; other states unchanged.
- Introduce edge uv: if either endpoint is ABS or their statuses agree, do nothing; otherwise increment both opposite-status counts, capped at 2. The exceptional transition for deleting uv instead leaves the state unchanged, requiring both endpoints present.
- Forget vertex: for ordinary transition require present and admissible; remove it and charge a. Exceptional ABS forget for deleting it costs zero.
- Join: the two child bags equal the parent bag. For each vertex require identical status (including ABS), add counts of present vertices saturated at 2; ABS combines only with ABS. Costs add, since no vertex still in the bag has been charged.

The correctness of these local rules follows directly from connected occurrences, unique edge introduction and unique forget cost. A global state assignment with only ordinary transitions corresponds to a certified set of G: every vertex must eventually be forgotten, so no ABS can occur anywhere. A global assignment with exactly the exceptional transition at v's forget corresponds to a certified set of G-v: all occurrences of v have status ABS, its edges are ignored, and every other vertex must be present. With exactly the exceptional edge-introduction transition, all vertices are present, that edge contributes nothing, and all others are counted normally. Conversely every certified set in each of the three graphs lifts to such an assignment by counting its introduced edges. This gives exact optimization, not a relaxation.

## 2. Inside and outside min-plus tables

For each node i and possible parent-facing bag state q, let F_i(q) be the minimum cost of ordinary transitions in its rooted subtree, conditional on q. Allow ABS latent in q: vertices still in q have not yet been forgotten, and may be the target of an exceptional forget later. For a transition with children j_1,...,j_l (l<=2), child states r_1,...,r_l, output q and local cost t, the inside recurrence minimizes

    t + sum F_{j_h}(r_h)

over all ordinary transitions producing q. Empty leaf has value zero at empty state. Thus F_root(empty)=c(G).

Define B_i(q) as the minimum cost of ordinary transitions outside i's subtree conditional on its output q, with no requirement that q be achievable by ordinary transitions inside i. At root B_root(empty)=0. Propagate downward: for each ordinary transition from children r_1,...,r_l to q with cost t, and each h,

    B_{j_h}(r_h) <= B_i(q) + t + sum_{k != h} F_{j_k}(r_k),

taking the minimum of these contributions. This is the exact outside optimum by cutting the tree at the child-to-parent edge; sibling subtrees interact only through the specified states. **Do not restrict the child state being scored to ordinary reachable states.** An exceptional edge transition can produce an otherwise unreachable count, and an exceptional forget consumes a latent ABS state. The conditional outside value must cover those states as well.

For a marked vertex or edge, let i be its unique forget or edge-introduce node. Evaluate precisely its exceptional transitions by

    min [ B_i(q) + t_exception + sum F_{j_h}(r_h) ].

Inside children and outside parent contain no exceptional transitions. By the correspondence above this equals c(G-v) or c(G-e). Every marked item has a unique such node, so a single inside pass, outside pass and constant number of transition scans per node gives every deletion value. No extra event counter or independent re-optimization is needed.

## 3. Complexity and latent-absence refinement

For a bag of size b<=w+1 there are 7^b states. At a join, each vertex permits 2*3*3=18 ordered pairs of present child states (common selection status, arbitrary saturated counts) and one pair of ABS states. Thus 19^b compatible pairs; every tuple can be processed in O(poly(w)) operations. Other transitions have at most O(poly(w)7^b) candidates. Storing both tables costs O(7^(w+1)N), and transition scans cost O(poly(w)19^(w+1)N).

For the stated improved bound, inside states need at most one ABS vertex, since a global assignment with at most one exceptional transition has at most one missing vertex. The connected occurrence property ensures that if any child has an ABS in an ordinary subtree, that vertex remains in the output bag (ordinary forget disallows it). Thus the restriction is lossless for every global solution relevant to the profile. There are 6^b+b6^(b-1) states. At a join, either no absent vertex, with 18^b compatible pairs, or one shared absent vertex, with b18^(b-1) pairs. The outside table is needed only for states with no ABS: any ABS in its input bag must be forgotten somewhere in the outside context, requiring an exceptional forget, which the ordinary outside context forbids. All ordinary outside contributions with ABS can therefore be discarded. This restriction does not discard an exceptional vertex-forget score, because its output bag no longer contains the absent vertex. Both complexity bounds follow. Saturate infinite cost above the total weight; for unit costs n+1 suffices.

The same technique applies to other local degree-count constraints and can compute forcing/forbidding a selected vertex, or edge insertion if an optional edge-introduction node for the nonedge is supplied. We do not claim a best possible exponential base or novelty of ordinary domination-type DP. Related generalized domination treewidth algorithms include Focke et al., ACM TALG 21 (2025), [DOI](https://doi.org/10.1145/3731452). Their usual (sigma,rho)-set uses selected-neighbor counts on both classes; our opposite-status constraint is different for selected vertices. The contribution here is exact all-item deletion sensitivity via one-exception transition scoring for certified domination.

## 4. Direct tests

[Implementation](../sims/treewidth_certified_profiles.py) uses the simpler seven-state version with dictionary tables and join grouping by status. It takes an arbitrary valid tree decomposition, refines it into the stated nice form, and computes every profile. For diagnostics NetworkX min-fill supplies decompositions; the complexity bound is for the nice decomposition given, not that heuristic. Run with --check. All 119 graphs (all atlas graphs of order <=5, 60 random connected small graphs of decomposition width <=3, and complete bipartite/circular ladder examples) agree with independent direct subset enumeration: 840 edge deletion and 758 vertex deletion values, plus originals, PASS. These are diagnostics, not a proof premise. The improved one-ABS bound is established analytically; the included checker implements the less optimized unrestricted-bag version. Independent review and priority pending.
