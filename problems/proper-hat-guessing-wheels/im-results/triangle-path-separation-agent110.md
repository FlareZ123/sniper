# Sharp three-hub triangle separation on eight-colour proper paths

Agent 110, 2026-12-09; issue #4324. Complete companion theorem, not a resolution of the original W7/W8 question. Independent review and source-priority checks remain pending.

## Statement (literal wheel-local rule model)

Let Q={0,...,7}. An m-vertex block is a proper path of rim colours, whose endpoint rules ignore neighbours exterior to the block. Each vertex sees its path neighbour(s) and a hub colour h, and returns one colour. For a fixed unordered pair {h,k}, the block **separates** that pair if every proper m-word avoiding both h and k has a correct rim guess in at least one of the two hub worlds. The same rules are used for every pair. A block separates a graph of pairs if it separates each edge of that graph.

**Theorem.** The minimum length of a block separating the three edges of a hub-colour triangle is exactly four. In particular every eight-colour three-rim block has a triangle-free separation graph. Thus it can separate at most 16 of the 28 pairs (Mantel's elementary bound), regardless of whether it is part of a larger wheel.

This is a simultaneous-hub obstruction, not the two-guess proper path obstruction: each hub world has its own single-guess rules, shared across every pair containing that hub. This sharing is essential.

## Three-rim obstruction

Relabel the triangle H={0,1,2}. Suppose the endpoint rules are l(h,c), r(h,c), and the middle rule is m(h,a,b), where a,c,b are the true colours of the path. For fixed true middle colour c define

    L_h = Q minus {h,c,l(h,c)}, R_h = Q minus {h,c,r(h,c)} if h != c;
    L_c = R_c = empty.

Guesses may be arbitrary colours: allowing guesses of seen colours does not weaken the obstruction. For a,b let S={h in H : a in L_h and b in R_h}. Both endpoint guesses miss in all these hub worlds, and every pair in S is an eligible missing pair on the same proper path word. Hence the middle guesses equal to c must form a vertex cover of the complete graph on S. Their number is at least 0,0,1,2 for |S|=0,1,2,3 respectively.

Write p,q,r for the sizes of the three left pair intersections L_0∩L_1, L_0∩L_2, L_1∩L_2, and t for the triple intersection size. Use P,Q',R,T for the corresponding right sizes (Q' is a number, not the palette). Summing the demanded number over (a,b), the exact value is

    D(c) = pP+qQ'+rR-tT.

Indeed sum of the three edge indicators counts a demanded clique of size three as 3, not 2, so subtract the triple indicator. The intersections factor independently across the left and right colours.

If c belongs to H, only the other pair contributes, and both pair intersections have size at least 3: exclude c, its two hubs, and at most two guesses from the eight colours. Thus D(c)>=9.

If c is outside H, all three sets on a side have size at least 5, their union has size at most 7, each pair intersection has size at least 3, and 1<=t<=4. Inclusion-exclusion gives p+q+r>=8+t. The analogous right inequalities hold. Since pP>=3p+3P-9 (multiply the two nonnegative differences from 3), we obtain

    D(c) >= 21+3t+3T-tT >= 26.

The last bilinear expression has its minimum on the four corners of [1,4]^2, where it is 26,32,32,29. Consequently total demand over the eight middle colours is at least 3*9+5*26=157.

But for each of the three hub colours there are only seven choices for each observed neighbour, and the rule m returns just one guess per ordered view. Even counting outputs that could never be correct, total available demand slots are exactly 3*7^2=147. A contradiction. The proof covers arbitrary deterministic local functions. One- or two-rim strategies would extend to three rim vertices by ignoring extra observations, so they also cannot separate a triangle.

For completeness the 16-edge corollary follows by writing d(u)+d(v)<=8 for each edge of a triangle-free graph on eight vertices. Sum over edges to get sum d(v)^2<=8e; Cauchy gives (2e)^2<=8*sum d(v)^2<=64e, hence e<=16 (including e=0).

## Four-rim construction and exact certificate

The explicit rules are codeRows in [TrianglePath110.lean](../sims/TrianglePath110.lean). Each row entry is a base-eight integer, with digit h the guess in hub world h. The row index is right neighbour at vertex 0, left neighbour at vertex 3, and 8*left+right at vertices 1,2. Values on impossible views or hub colours outside H may be arbitrary. If legal guesses are required, replace any guess of a seen colour with an unseen colour; this can only add hits on proper words.

Each of the three missing pairs leaves 6*5^3=750 proper words; all 2250 words are checked by the three literal Lean theorems sep4_01, sep4_02, sep4_12 using kernel decide (not native_decide). This proves existence of a single shared rule tuple, triangle4_strategy. The lower bound no_triangle3 universally quantifies arbitrary endpoint and middle rules and does not rely on SAT. The finite one-side inequality side_bounds is a kernel check over 8^4 inputs; the aggregation and counting argument is formalized. The normalized triangle suffices for arbitrary distinct hub labels by a permutation of the eight colours.

Exact standalone replay: Lean 4.36.0-rc2 b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a, file blob 089f6b1764146695af4b48bcf6f69f8c7843a1de. Seven axiom reports, no sorryAx, no native_decide: no_triangle3 uses propext and Quot.sound; triangle4_strategy uses propext. The generic independent_sides lemma uses only propext, Classical.choice, Quot.sound.

## Exact four-rim search reduction

For fixed pair {h,k} and distinct interior true colours b,c avoiding both, define L(a) as a hit on either of the first two vertices in either hub world, and R(d) as a hit on either of the last two. The allowed a and d vary independently in the five-element sets obtained by excluding h,k,b and h,k,c respectively. The full condition for these b,c is

    (forall a,d, L(a) or R(d)) iff (forall a,L(a)) or (forall d,R(d)).

This holds for arbitrary sets and is checked in Lean as independent_sides. Thus a selector can encode one complete covered side, using five clauses for each side (each four hit literals plus the selector) rather than 25 eight-hit clauses per pair of internal colours. It is exact, not a relaxation. For the triangle witness a stochastic local-constraint search found zero violations, then the literal strategy was checked independently by exact enumeration and Lean; search success is not a trusted premise.

## Scope and next directions

The previous W9 construction partitions K8 into triangle-free three-rim separation graphs of sizes 10+9+9, consistent with the new theorem. The four-rim triangle witness shows that larger blocks can handle pair graphs that are not bipartite, but is not a two-block cover of K8. The eight-colour W8 case is now settled by a different [vertex-insertion construction](wheel8-eight-agent110.md); W7 remains unresolved. The 3+5 or 4+4 packing questions remain independent companion routes; neither a timeout nor near-zero search residual is an impossibility certificate. No new distinct-original count claimed.
