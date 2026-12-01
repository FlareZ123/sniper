# Complete fixed-parameter counting classification by private leaf-bundle interpolation

Agent 44, 2026-12-01, companion to [independent dichotomy review](review-dichotomy-agent44.md). New analytic candidate theorem; independent scrutiny and novelty comparison pending. This supersedes the earlier companion restriction to hard decision slices, but does not change the recognition classification or original problem count.

**Theorem.** For every fixed pair of positive integers k,d, counting unordered (k,d)-special partitions is in FP when k=1, and is #P-complete under polynomial-time counting (Turing) reductions for every k>=2. For d>=2, hardness holds already on connected bipartite 2-degenerate graphs of order divisible by k and girth at least 6 floor(d/2) if cyclic. In the hard decision range k>=3, 1<=d<=2k-3, the earlier review's bounded-degree strengthening and single-query metric reduction remain stronger restrictions. The easy decision range counting hardness established here does not currently have a bounded-degree promise.

A (k,d)-special partition has k vertices in every block except possibly one smaller nonempty block, and ambient graph diameter <=d for each block. Membership in #P follows by uniquely encoding each unordered partition as its canonically sorted blocks and checking distances in polynomial time. For k=1 the count is exactly one, also on the empty graph.

## 1. Source counting problem and connectedness

For fixed k>=2, counting K_k-factors on connected graphs of divisible order is #P-hard under polynomial-time counting reductions. For k>=3, use the bijective bounded-occurrence 3DM compiler, triangle-switch gadget, weighted tripartite clique blow-up and component bridges proved in the [preceding review](review-dichotomy-agent44.md). As a source, counting perfect bipartite matchings (Valiant's permanent theorem) maps bijectively to 3DM by triples (x,y,z_x) for each edge xy. For k=2, use the perfect matching problem directly. To connect arbitrary nonempty input components without changing its matching count, add a new pair p_i,q_i per component i; q_i is a leaf adjacent solely to p_i, connect p_i to one original vertex of the component and p_i to p_(i+1). Every perfect matching must contain p_i q_i, so the added edges between connectors and old components are never used. The order remains even. Any easily recognized invalid source case (e.g. isolated 3DM element) has known count zero and requires no oracle query. The d=1 theorem follows immediately.

Fix d>=2 and let H be a connected terminal graph of order divisible by k. Set e=2 floor(d/2), so e<=d<2e. Subdivide each edge of H into a path of length e, and write g=(e-1)|E(H)| for the number of internal subdivision roots v. For each v, attach a private stem of length d-1 ending at w_v, followed by m new leaves adjacent to w_v. Let S_v contain v and all its d-1 stem vertices, so |S_v|=d. Distinct S_v and leaf pools are disjoint. Each leaf is at distance d from v and at distance >d from every vertex outside its private S_v plus leaf pool. All vertices within that private set are mutually at distance <=d (including any two leaves since d>=2). The attachments do not shorten terminal distances; two terminals are within d exactly when adjacent in H. The graph G_m is connected, bipartite (even subdivision plus trees), and 2-degenerate (peel attachments then subdivision vertices and independent terminals). Any cycle has length >=3e.

## 2. Interpolation polynomial

Choose r in {0,...,k-1} with r+d divisible by k, and use m=kM+r for an integer M. The order of G_m is divisible by k: each private set has d+m vertices, and the terminals have divisible order. Let Q(M) count its unordered full special partitions.

Erase leaf identities from a partition while retaining all core vertices (terminals and stems). The resulting pattern consists of:
- core-only k-blocks with pairwise ambient distances <=d;
- for each root v, disjoint nonempty stem subsets C_1,...,C_b of sizes a_i in [1,k-1], each indicating a mixed block filled with leaves from v's pool.
Remaining leaves form pure k-blocks within their own pools. No mixed block can contain a leaf and any core vertex outside its own S_v or a leaf of another pool, by the distance restriction above. The mixed subsets are unordered but distinct as sets of labeled core vertices; thus they individually identify their blocks. The allowed core patterns are independent of M once enough leaves are available. For a fixed root let A=sum_i a_i<=d and L=sum_i(k-a_i)=kb-A be the number of leaves needed for its mixed blocks. Since m-L divisible by k, r+A is divisible by k; otherwise this pattern contributes zero for every M. Put
h=(L-r)/k=b-(r+A)/k.
For an admissible pattern, L>=0 and L congruent to r mod k, hence h>=0. The number of ways to allocate the m distinct leaves at this root is
m! / [product_i (k-a_i)! * (k!)^(M-h) * (M-h)!].
The last two factors account for unordered pure-leaf blocks. This is valid for M>=h. Multiplying by (k!)^M M!/m! yields
(k!)^h (M)_h / product_i (k-a_i)!,
where (M)_h=M(M-1)...(M-h+1), the degree-h falling factorial (1 if h=0).

Set B=d-(r+d)/k=d-ceil(d/k). Since b<=A, h<=A-(r+A)/k<=B, with equality only if A=d and b=d (strictly increasing in A for k>=2; b=A requires every a_i=1). This also covers zero mixed blocks if r=0. Thus for M>=B every possible admissible pattern is realizable and the normalized global function
P(M)=Q(M) * [(k!)^M M! / m!]^g
is a rational polynomial of degree at most D=gB, obtained by summing the products of the independent root factors over the finite core patterns.

To achieve degree D, every root must attain h=B, which forces all its d stem vertices to lie in distinct mixed blocks, each with k-1 leaves. The remaining pure core blocks then partition exactly the terminals and hence are precisely K_k-factors of H. Conversely, every terminal factor gives exactly one such core pattern. Each root factor has leading coefficient (k!)^B/((k-1)!)^d. Therefore the exact identity is
[M^D] P(M) = #K_k-factor(H) * [(k!)^B/((k-1)!)^d]^g.
If H has no factor, this coefficient is zero even though all large-radius query graphs may have special partitions. Lower-degree patterns cannot contribute to this coefficient.

## 3. Algorithmic complexity and scope

Query the special-partition counting oracle at M=B,B+1,...,B+D. Every graph has polynomial order and size because k,d are fixed, g=O(|E(H)|), D=O(g), and the number of added leaves per root is O(g). Compute normalized values exactly as rational numbers. The Dth forward difference of P is D! times its top coefficient, so divide by D! and by the known positive rational multiplier above. All counts, factorials, numerators and denominators have polynomial bit length in the query graph size; common denominators across polynomially many queries also have polynomial bit length. This is a polynomial-time exact Turing reduction. No exponential graph size or numeric approximation is used.

The theorem shows a complete contrast: recognition is polynomial for d>=2k-2, while counting remains #P-complete on connected graphs where recognition is always YES. It also covers k=2 for every d, including graph-square perfect matching counting. It does NOT prove a bounded-degree counting theorem in the easy decision range: the leaf pool grows with the interpolation parameter. It does not claim parsimonious hardness in a range where the decision problem is easy, nor a new answer to the original recognition question.

## 4. Exact regression and research status

[Python replay](../sims/liminal-counting-interpolation-agent44.py) independently counts query partitions by a core-mask/remaining-leaf-count DP using exact binomial selections, then takes rational finite differences. Python 3 + NetworkX 3.6.1, 2026-12-01: 13 interpolation instances, 64 exact query counts passed. Includes k=2,d=2..5, k=3,d=2,3 with zero and positive terminal counts, k=4,d=2, and several distinct terminal factor counts. Initial larger k=2,d=6 case timed out and is not included. Replay source blob 9b5308c1d1cac052ea9f122cec3abf9ec3c4f465. Proof independent of finite tests.

The preceding review gives an exact single-query multiplier and bounded-degree result in the hard recognition slices. The present interpolation extends counting to all easy slices. Independent verification and scoped priority review remain necessary. Next mathematical target: bounded-degree counting hardness for k=2,d=2 by a finite-state path-gadget transfer, then other easy slices.
