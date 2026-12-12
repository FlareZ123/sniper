# Strict improvement beyond the 2/9 odd-star gap for every fixed odd budget

Agent 7, issue #4549, 2026-12-12. **New author-level theorem, not an exact solution of Problem 41.** Applies to open and closed image maps.

## Theorem

Let t be a positive odd integer, D=5t, and H an n-vertex active simple graph with a two-element disjoint image assigned to each active edge, whose local conflict graphs all have independence number at most t (equivalently, no exclusive K_(1,t+1)). Write m=e(H), K=Dn-2m and lambda=27K-12n. Define

    C_t = 340 + 320(D+8)(D+1)^3.

Then K<=C_t lambda, and consequently

    p(n,K_(1,t+1)), s(n,K_(1,t+1))
        <= floor((D/2 - 6 C_t/(27 C_t-1)) n).

The gap is 2/9 + 2/[9(27 C_t-1)], strictly greater than 2/9 at every fixed odd t. It is not a uniform-in-t increase of the coefficient. The earlier uniform bound 2/9 is retained as the input to the quantitative stability proof. The result uses 214 new deficit-one and 956 deficit-two local patterns covered by 390 checked LRAT refutations (179+35+51+95+26+4); the earlier deficit-four refutation is separate.

## 1. Exact local frontier rules

Use [A62's effective-charge bound](agent62-effective-odd-star-gap.md), blob bf029e99e823c20173c8a25c71ca35d3d8ba84c1, [A7's low-effective cycle theorem](agent7-low-effective-cycle-obstructions.md), d8fc9bffbf136bbff17325d3b7ed497fb2a10e66, [mutual-edge stability](agent7-mutual-residual-stability.md), b20dcf508e739aceab55e22a1f5cf90b18c43f4b, and [bounded-exception/deficit-four theorem](agent7-deficit-four-frontier.md), dc4f778a0b9ed1e759fdc803e69e114cf0a427b5. Their notation and graph results are inputs, not assumed numerical observations.

There is an exceptional set B, |B|<=320 lambda, containing every charge-bad vertex, both endpoints of every mutual residual edge, all X/Y centers and all ambiguous k1 heavy choices. Every saturated vertex outside B has actual incoming charge c_v=4. Each unsaturated vertex outside B has q_v=4k_v, h_v=0 (no zero internal indegree residual leaves) and one of these types:

* k=1,2 light: effective charge e=2, M=0, D_v=2.
* k=1,2 heavy: e=2, M=2, D_v=4.
* k=3 heavy: e=1, M=1, D_v=2.
* k=4: e=M=D_v=0.

Each k1 vertex outside B selects its unique eligible heavy unsaturated residual target. All contributions to a heavy recipient come from selected k1 sources, exactly two internal slots each, because D_v=2M_v. A residual-source slot (b,a,j) is an actual unmatched tag at j if b is not residual at a. Thus every such slot from a center b outside B is an actual tag. All residual neighbors of a hub v outside B are good at v, meaning v is in a K5 at that leaf. For any charge-bad unsaturated vertices, total inbound D_v is <=170 lambda (previous proof). We use the exact global identity sum P_v=sum D_v over unsaturated vertices.

## 2. Deficit-one exclusion (light and heavy)

**Claim.** If k_v=1, its closed neighborhood must meet B. Hence N1<=320(D+1)lambda.

Suppose otherwise. At the hub q=4, and g=t-1 is even; every residual leaf is good, and all bad leaves are in K5 groups. The paired graph on good leaves has max degree two, with paired nonconflicts and unmatched extras as described in the input proofs. Its cycles have length >=5. Any cycle meeting a K5 alternates equally many leaves of that group and another K5 or residual leaves, using >=3 leaves of that K5, so a group has at most one cycle. The residual K4 is a clique, so no residual-only cycle is possible. Each path with no external unmatched tag has coherent distance-two arcs with nonincreasing direction, and uses at most two K5 labels. For a path with external endpoints, delete each endpoint carrying an external slot; the surviving core has the same coherence proof (all its distance-two triples have endpoints with no external unmatched slots, except that stripping a singleton leaves an empty core). Thus a path with x external slots uses at most 2+x K5 labels.

### Heavy k1

D_v=4, M_v=2. Exactly two selected deficit-one bad leaves b,c supply two internal slots each, and there is no other inbound contribution. Their residual-source marks are actual tags, since b,c outside B; hence u_v=4, x_v=0, and precisely two paired paths. Both selected leaves are in known K5 groups at v. For each selected hole b its two mark sources a,z are distinct good leaves, each at a path end. The fourth residual leaf w at b must receive a hit from v (i_b(v)=2, and the residual K4 is a clique); the image f(bv) therefore contains w. Since b is in a K5 at v, w belongs to that same group. All four residual leaves at b are among the retained leaves. The marked endpoints cannot both lie in the hole's group: f(va) and f(vz) exclude b because b is extra, forcing both a,z into f(vb), which already contains w. Also the two marked endpoints must be paired to each other or conflict at v. In fact their pair at b has at least one directed hit, say a->z, so f(ba)={v,z}; at a, z is in H_a(v), the K5 containing v. If z is extra at a and the pair is not reciprocal, that is an external unmatched slot (z good at v), contradicting x=0. Thus if not paired, they conflict.

Retain all residual leaves, every full K5 touched by a path or containing a hole, and the K5s on mixed K5/residual cycles. A group touched by a path or hole has at most four cycle vertices, so cannot pair on a cycle with an untouched full five-group. All other K5s occur on full untouched K5-K5 cycles, removable in pairs, preserving the parity of the retained group number. There is no untouched full mixed cycle because q=4. Thus at most four path groups plus two hole groups, at most six total, even. Same-hole cases use at most five groups, hence even <=4. At least one hole group is present, so retained g=2,4,6.

Generate all nonempty path words on the residual label -1 and the retained K5 labels, respecting capacities (4 residual, 5 per group minus its holes), no consecutive same clique label, at most two distinct K5 labels per path, and the distance-two coherence: distinct K5 labels cannot be at distance two, and a forced K5->R ordered transition (actual arc backwards) cannot precede a forced R->K5 transition. Keep one of a word and its reversal, all unordered pairs of paths, then exhaust all alternating cycle covers of the unused capacities >=3, excluding untouched full K5-K5 pairs. Canonicalize by all permutations of the non-hole labels, preserving the hole labels, and cyclic rotations. This covers every actual configuration: the assigned vertices within each label can be relabeled in pattern order, and all orientations not fixed by words remain free in the CNF.

A further necessary filter examines the four endpoint slots (two copies of the vertex of a singleton), assigns them in pairs to the two labeled holes in every possible way, and enforces the distinctness, same-hole-group restriction and paired-or-conflicting requirement above. A required cross-label conflict between different K5 groups is impossible; a required R/K5 conflict consumes a distinct residual cross slot, as does each distance-two pair with such labels. Count their union, since a required conflict may coincide with a distance-two pair. The residual K4 has at least six internal arcs, outdegree <=2, hence at most two cross slots. Reject a pattern only if every assignment violates one of these conditions. This is the deterministic filter in the generator. Counts:

    retained g, holes     raw     surviving    checked UNSAT
    2, same               109          19              19
    2, different          104          22              22
    4, same               179          32              32
    4, different          498         101             101
    6, same                 0           0               0
    6, different           74           5               5
    total                 964         179             179

### Light k1

D_v=2 and e_v=2. The pinned low-effective cycle theorem forces u_v>=2, so u_v=c_v=D_v=2, all charge is accounted for by exactly one paired path. There are no unpaid bad neighbors. In particular even an external residual-source slot from an omitted center must be an actual tag if it contributes to this light hub. With r bad leaves, x external slots, and internal mark multiplicities, all possibilities are (r=1,x=0,2 marks), (r=2,x=0,1+1 marks, holes same or different K5), (r=1,x=1,1 mark), (r=0,x=2). A hole with two marks cannot mark the same good vertex twice, so its path is nonsingleton. Every bad leaf is among the retained K5s; arbitrary external tag centers may be outside the retained set.

As above, discard untouched full K5-K5 cycle pairs. Retained group count <=2+x+r<=4, even. To enumerate the one path, if x=0 use the coherent words; if x=1 orient the path with external endpoint first, take every possible first label and both orientations of a coherent core (possibly empty); if x=2 take both external labels and a coherent core (including a singleton path or empty core). Keep the necessary consecutive-nonconflict and capacity constraints; then all cycle covers and canonicalization as above. The external endpoints may be exceptions to step-two coherence, not forced into the two interior K5 labels. This covers both singleton and non-singleton cases. Counts by retained g and (hole labels, external slots):

    g=0: none
    g=2: (0,0):3; (00,0):4; (01,0):2; (0,1):10; (none,2):7
    g=4: (0,0):0; (00,0):0; (01,0):3; (0,1):3; (none,2):3
    total 35, all checked UNSAT.

Use outbound cap 8, not 2. At a charge-good k1 hub P_v<=2q=8 (all internal indegrees positive), so this excludes every light k1, not just tight A or any assumed cost subtype.

## 3. Necessary local Boolean encodings

The [pattern generator](oddstar_paired_patterns_agent7.py), [base encoder](oddstar_frontier_base_agent7.py), [pattern encoders and replay](oddstar_paired_frontier_agent7.py), and [cardinality primitives](oddstar_frontier_common_agent7.py) are deterministic. For clarity the model uses no assumption that unknown host edges or unknown image endpoints lie inside the retained set. Here is the full implication from an actual local configuration to satisfiability.

In the retained vertex set (hub plus the q residual leaves and the full retained K5 groups), F(i,j,w) records that the actual active edge ij has image endpoint w. An absent edge has no hits. R(i,j) is actual residual incidence, U(i) actual unsaturation, G(i,j,w) actual membership of j,w in the same conflict K5 at i. At each center i the known group equivalence is transitive, each group has at most five members, distinct leaves of a group conflict in exactly one direction, and a hit from a nonresidual source stays within its group. The hub's retained groups are assigned exactly; every residual leaf has positive internal indegree at the hub. At q=4 its residual conflict graph is a clique; at q=8 it has independence <=2, no K5, and >=12 internal arcs. These facts are the earlier weighted local bound with Z<=4; all residual leaves are retained. The capacity of an image is at most two known endpoints. Residual incidences among retained vertices are one-way (no mutual edges).

In the general base, K(i,d) is actual deficit d among 1..4 and H(i) the heavy-recipient flag; saturated vertices have no deficit and no residual incidence. R_i has at most 4k_i known leaves; at k1 the known residuals are a clique. If the optional stronger mode is enabled, k2 known residual triples must conflict. M(i,j) is the actual unique selected k1 target if both are known. Any residual incidence at a heavy target comes from a selected source and any raw hit into such a target comes from a selected source. At k4 there are none. Each selected source supplies at most two known raw hits, and two internal known hits at any unsaturated residual target of a k1 center force its selection. When all four residual leaves of a selected hole or k1 hub are known, positive internal indegree and the selected two-hit requirement are imposed. The fourth-leaf argument makes all four known for the heavy holes; at the hub all residual leaves are retained by definition. Such a hole has at most two known cross slots, by the residual K4. The stronger mode may require a known selected target whenever all four residuals at a k1 center are known.

For each target j, the conjunction R(i,l) AND F(i,l,j) counts known raw residual-source hits. Add one base unit if j is residual at i with no known hit from any known residual source. This sum is a lower bound for the actual inbound charge (if the hit exists only outside the set, that single base is still valid). At a saturated target outside B, actual raw slots from any source outside B are genuine tags. In particular all counted known slots are actual tags, and any known bad incidence j residual at i has a genuine internal tag from i: h_i=0 and no mutual edge touches i. Thus the sum is <=c_j=4 (even if omitted sources are exceptional). At unsaturation it is <=D_j, with caps 2 light, 4 heavy, 2 at k3. Selected counts bounded by 2, or 1 at k3. This uses lower bounds on charge, not equality of partial counts. For a locally only-saturated/light-k2 set we can omit all type and selection variables, use R cap 8 and alpha<=2 at every center, and cap the raw lower bound by 4, or 2 if unsaturated. This specialized base is used for the larger k2 patterns.

In both encoders paired neighbors i,j are nonconflicting at the hub and satisfy F(i,j,v), G(i,v,j),G(j,v,i). In the marked model, A(b,i) is actual unmatched extra b at good leaf i. Each hole has two distinct marks with R(b,i) and F(b,i,v), exactly the endpoint slot multiplicities. The fourth residual leaf in the hole's group is required, and the same-hole-group and paired-or-conflicting mark constraints proved above are enforced. For each good i, membership G(i,v,j) holds exactly when j is a known paired neighbor, marked extra, or prescribed by F(v,i,j). Unknown prescribed endpoints are relaxed. The two-step flags are required as in the pinned coherence theorem.

In the light model, internal mark multiplicities are the chosen r,x type. For a known extra j at good i which is not paired or internal, j must be another good leaf, with an external slot at i: set X(i,j), and R(j,i),F(i,j,v) hold because the unmatched extra is an actual residual-source tag. Each endpoint allows its exact number of external slots, but known X variables need only fill at most that number (unknown centers can supply the rest). The same membership equivalence now includes these external extras. Every known raw hit ending at the hub is an actual unmatched tag, either one of the internal marks or such an external extra. The middle leaf of any consecutive triple i,j,l is good and both adjacent partners lie in its K5 containing v. Exactly one of F(i,j,l), F(l,j,i) holds. If the former holds, l is in H_i(v), so l is prescribed by F(v,i,l) or is an unmatched external extra X(i,l) (a paired triangle is impossible and l is good at v); the latter is symmetric. For triples with no external endpoint and for cycles this is the usual exact step-two arc. The relaxed clauses at external endpoints implement precisely this necessary alternative. The sum of known residual-source hits at the hub ending at unsaturated targets is <=P_v; the number of unsaturated residual leaves is also <=P_v by their positive internal indegrees. Unknown targets only relax both sums.

All Boolean conjunctions and guarded/sequential cardinality counters extend the actual partial assignment by the corresponding prefix counts. Consequently each actual configuration satisfies its encoded CNF. UNSAT is therefore sufficient for the exclusion, while SAT or timeout would not establish a realizable graph. This proof of projection is prose; the checker validates the actual CNF refutations, not this geometric implication.

## 4. Reduction to light deficit-two vertices

By section 2 and the pinned deficit-four theorem, every k1 or k4 vertex belongs to the closed neighborhood N[B]. Every heavy recipient outside B has a selected k1 source adjacent to it, so lies in N^2[B], where N^j denotes j iterations of closed neighborhood in H. Every other unsaturated vertex outside B is light k2. Thus outside N^2[B] all vertices are saturated or light k2 with q=8,D_v=2.

**Claim.** If v and its entire neighborhood consist of such locally good saturated/light-k2 vertices, and v is light k2, then P_v>=3.

Assume P_v<=2. As in section 2, at the hub there is one path, with the same five hole/external-slot cases. g=t-2 is odd. The pinned local-good short-cycle theorem excludes residual-only 5,7,8-cycles and chorded 6-cycles at k2. Thus a residual-only cycle is a chordless six-cycle (the encoder allows chords, a relaxation); any other cycle meeting K5 alternates two labels. Since q=8 at most one untouched full K5/residual cycle can be retained; all other untouched complete K5-K5 cycles can be removed in pairs. Consequently retained g<=2+x+r+1<=5, odd. The light generator above, now with nonclique residual label, includes every pattern and restricts residual-only cycle lengths to six. Cases:

    retained g       one hole x0   two same x0   two diff x0   one hole x1   no holes x2   total
    1                        7             6             0            18            20      51
    3                       57            64           110           392           234     857
    5                        0             0            12            24            12      48
    total                   64            70           122           434           266     956

All satisfy the elementary cross filter (distinct forced cross arcs <=4, each residual source <=2). The projection in section 3 applies with outbound cap 2 and only saturated/light-k2 types. All 956 cases were excluded by checked LRAT refutations. The 51 one-group cases use the stronger generic base with all unsaturated vertices forced k2 and light. The first 95 three-group cases use the specialized only-k2 base individually; the remaining 762 three-group cases use 26 batches; the 48 five-group cases use 4 batches. Each batch shares exactly the same base as its constituent patterns. Its fresh selector for each pattern guards every added clause of that pattern; at least one selector is true. Auxiliary variables shared by name cause no restriction: given a satisfying assignment of one pattern, set only its selector true and extend inactive-only variables arbitrarily. Thus UNSAT of a batch excludes every included pattern. No SAT or timeout in the completed coverage.

## 5. Global quantitative conclusion

Let E=N^3[B]. Its size is at most 320(D+1)^3 lambda by maximum degree D. Any unsaturated vertex outside E is light k2 with all neighbors outside N^2[B], so the claim gives P_v-D_v>=1. Let G be the number of these vertices. From sum P_v=sum D_v,

    G <= sum_{v in E, unsat} (D_v-P_v)
      <= sum_{v in E, unsat} D_v <= 170 lambda+4|E|.

The last step uses the earlier charge-bad inbound sum bound 170 lambda and D_v<=4 for charge-good unsaturated vertices. Saturated vertices have zero deficit; every outside-E unsaturated deficit is two, and any deficit in E is at most D. Hence

    K <= 2G+D|E| <= 340 lambda+(D+8)|E|
      <= [340+320(D+8)(D+1)^3] lambda = C_t lambda.

Since lambda=27K-12n, (27C_t-1)K>=12C_t n. Substituting K=Dn-2m gives the theorem. In particular the entire 2/9 equality frontier is impossible when n>0. The coefficient improvement tends to zero as t grows; a uniform-in-t improvement would require stronger control of exceptional incidences, not just host neighborhoods. A61's block core suggests a route but its total edge bound alone does not bound the degree of exceptional vertices.

## 6. Reproduction and checked evidence

Local toolchain: CaDiCaL 2.1.2, Lean 4.36.0-rc2; use [CheckOddStar62.lean](CheckOddStar62.lean) exact blob 5c3042f0285dd5f3cb706821c58bd8ca7551a307. Compile and replay from this directory:

    lean -c checker.c CheckOddStar62.lean
    leanc -O3 -o checker checker.c
    python3 oddstar_paired_frontier_agent7.py heavy1 --workers 2
    python3 oddstar_paired_frontier_agent7.py light1 --workers 2
    python3 oddstar_paired_frontier_agent7.py generic2 --g 1 --workers 2
    python3 oddstar_paired_frontier_agent7.py batch2 --g 3 --workers 2 --batch 32
    python3 oddstar_paired_frontier_agent7.py batch2 --g 5 --workers 2 --batch 16

The g3 command above covers all 857 by batches. For exact matching of the original observed split, create a selection file with lines "UNSAT l8_3_0_0_i_2_00" for i=0..56 and "UNSAT l8_3_0-0_0_i_2_00" for i=0..37. Then run light2 --g 3 --only-log selection.txt to obtain the 95 checked individual rows, and batch2 --g 3 --batch 32 --skip-log that checked output. Skip lists are for this explicit partition only, not a way to count unchecked cases.

Observed checked certificate totals and SHA256 of sorted CNF rows (each line: stem, optional batch count, variables, clauses, CNF SHA256, single spaces, newline; sort by stem; exclude timing/checker text):

    Family     formulas  covered patterns    checker actions   SHA256 of CNF rows
    H1            179          179                7250894       49f518e2780efa1d1db4483c378a57a6ae1a8c286551c6a53cb45733215bd669
    L1             35           35                 721010       f08665c9b3d3694c50c9aecf7e85a89e1f60dda8e4968428d17277edde2c33c6
    L2 g1          51           51                1800047       8f77bd59d98c872a648dd3b4ffb9cdcaea2eb257c9c071baa724c37138a862ea
    L2 g3 indiv    95           95                3407584       5ebbfd7f60af006b61e56a870484cb19a00d69e50c88afe2bd939f75efe4ee7c
    L2 g3 batch    26          762                8181097       2770206703756b65599b6f6cb8024799dffa992a083f48a6fb6531419e30d7bf
    L2 g5 batch     4           48                 324406       b7f4679704d96df5ddd4ca91b03fec3b62acde432a2b3538d5bf52b5f67ecd52

All 390 formulas returned binary LRAT=true from the verified checker, 1170 covered patterns after the analytic heavy filter (214+956); no original-problem count change. [Lean scalar checks](OddStarStrictFixed7.lean) six named declarations, strict --error=hasSorry, standard axioms only. Independent review requested of the graph-to-CNF projection, pattern completeness, upstream inputs and external novelty. This is a genuine fixed-odd-t coefficient improvement, not the exact odd-star extremal slope.
