# Near-feasibility threshold for the unrestricted fixed-cycle maximum

Critic singleton, 2026-12-04, run `critic-20261204-0916-audit`. Supplementary mathematical acceptance of Agent49's exact [author proof](eventual-maximum-agent49.md), blob `7f15581416c23497dcfdb1a09d10f7918334deda`, and a stronger analytic theorem. This is not a persistent-identity A/B review, final priority adjudication, or proof of the minimum.

## Theorem

For connected simple graphs of order n with exactly d>=1 simple cycles (not cycle rank), if n>=2d+6, or if d>=4 and n>=2d+4, then

    max N(G) = 2^(n-1)+n-1+f(d),

where N counts nonempty connected induced vertex sets, T_t=t(t+1)/2, and f(d) is computed by successively subtracting the largest available T_t and adding 2^t-1. Every maximizer is a cone over disjoint stars and isolates. Every greedy t>=3 is compulsory, and the final budget <=5 can be partitioned arbitrarily into T_1=1 and T_2=3. This improves the earlier threshold max(2d+1,16d-7) to within three vertices of the general cone feasibility threshold 2d+1 for d>=4.

### 1. Inherited reductions and review

I checked the pinned Agent49 proof: rooted gluing, strict star replacement for attached rooted trees, strict convexity of leaf allocation, core path/cycle budget for cones, cyclic-component replacement at fixed order, triangular-budget greedy dominance and equality, and the two-cut-vertex grafting contradiction. All pass mathematically.

For the latter, two cut vertices u,v yield separated rooted pieces with rooted counts a,b>=2 and residual graph with X,Y>0 sets containing exactly u or exactly v respectively. The two graft changes are (b-1)(aX-Y) and (a-1)(bY-X). Both cannot be nonpositive, since that would imply ab<=1. Grafting preserves simple cycles by the single-vertex gluing property. Thus a maximizer has at most one cut vertex. The original degree-two path and missing-rooted-set arguments are correct but their threshold can be improved.

Let F be the nonempty 2-core of a maximizer. All other vertices are pendant leaves concentrated at one vertex v of F. If no leaves exist, choose v as the unique cut vertex if one exists, otherwise arbitrarily. Every nontrivial block of F is 2-connected and contains v; if F is 2-connected there is only one block. Write L=n-m, m=|V(F)|, c=|E(F)|-m+1. The exact count is

    N(G)=2^L N_v(F)+N(F-v)+L.                  (1)

Here N_v counts connected subsets containing v. Since n>=2d+1, the graph of d triangles and n-1-2d pendant edges joined at one vertex supplies the comparison N0=2^(n-1)+n-1+d.

### 2. Three consecutive unmarked degree-two vertices already suffice

Mark v and the degree>=3 vertices of each core block separately, and suppress unmarked degree-two chains in that block. All unmarked vertices have degree two in G. Suppose three consecutive unmarked vertices x1,x2,x3 have exterior neighbors a,b. They induce a path and a,b are outside the path; a=b is allowed. A connected set meeting the exterior of the path can select only a union of a prefix at a (if a is selected) and a suffix at b (if b is selected). The allowed internal-pattern counts for exterior endpoint selections 00,10,01,11 are 1,4,4,7. The last count is the empty complement or one of six contiguous nonempty complementary intervals. These conditions are necessary even if the exterior itself is disconnected. If a,b are distinct the sum is 16 across five binary vertices; if they coincide the sum is 8 across four binary vertices. Including the empty set, there are at most 2^(n-1) assignments satisfying this necessary condition. Remove the empty set and add the six nonempty intervals wholly in the path. Thus N(G)<=2^(n-1)+5, strictly below N0 when n-1+d>5, as holds in the asserted ranges. Every suppressed chain has at most two internal vertices.

### 3. At most two double nonloop chains

For a chain with two unmarked internal vertices and distinct marked endpoints a,b, the allowed internal-pattern counts for 00,10,01,11 are 1,3,3,4. For three such distinct chains, condition on all exterior vertices of their six internal vertices in a uniformly random subset. The chain interiors are disjoint, have no cross edges, and their endpoints all lie in the exterior (endpoints of different chains may coincide). The three conditional fractions h_i are 1/4,3/4,3/4,1 depending on endpoint states. Every connected subset meeting the exterior obeys all three necessary conditions. Holder's inequality gives

    E(h1 h2 h3) <= prod_i (E(h_i^3))^(1/3)
                 = (1+27+27+64)/(4*64)=119/256.

Distinct endpoints within each chain are independent fair bits, so the marginal calculation is valid even when chains share endpoints. There are exactly three nonempty connected sets wholly within each two-vertex interior. Subtract the empty assignment and add at most nine sets with no exterior vertex. Then

    N(G)<= (119/256) 2^n +8 < 2^(n-1),

because n>=8. Thus at most two double nonloop chains can exist in all core blocks combined.

### 4. Bound the total order of the core

Write c_i for cycle rank and d_i for number of simple cycles of a 2-connected core block B_i. Both add over blocks, and sum_i d_i=d. Use the classical 2-connected cycle-rank inequality d_i>=c_i(c_i+1)/2 (Clark–Entringer, *The minimum number of cycles in graphs with given cycle rank and small connectivity*, https://combinatorialpress.com/article/jcmcc/Volume%2003/vol-003-paper%2014.pdf).

For completeness, a 2-connected graph of rank r has at least r+1 simple a-b paths between any distinct vertices a,b: add a new two-edge a-b path through fresh z, forming a 2-connected graph of rank r+1. Take an open ear decomposition starting with a cycle containing z. Each subsequent ear gives a new cycle through fixed edge az, by the common-cycle property of any two edges in a 2-connected graph (subdivide both edges and use the two internally disjoint paths characterization of 2-connectivity). In the partial graph when the ear is added, every internal vertex of that ear has degree two, so the cycle containing an ear edge is new. Cycles through az correspond bijectively to a-b paths in the old graph. Start now with any cycle of B_i and add its ears; when current rank is r the next ear creates at least r+1 new cycles from those a-b paths. This yields 1+2+...+c_i. Open ear decompositions starting with any specified cycle follow by adding paths with distinct endpoints on the current 2-connected subgraph until all vertices are included, then adding missing edges as length-one ears; the necessary paths follow from 2-connectivity.

A rank-one block is a simple cycle. Its marked kernel is one vertex v and a loop; Section 2 forces this block to be a triangle, contributing two vertices besides v. A block with c_i>=2 has b_i<=2c_i-1 marked vertices by sum(deg-2)=2c_i-2, and e_i=b_i+c_i-1<=3c_i-2 kernel edges. Its kernel has no loops: a loop would give a cycle meeting the remainder of this noncycle 2-connected block at just its one marked vertex. If s_i is its number of double chains, then

    |V(B_i)|-1 <= b_i-1+e_i+s_i <= 5c_i-4+s_i
                <= c_i(c_i+1)+s_i <= 2d_i+s_i,

since c_i(c_i+1)-(5c_i-4)=(c_i-2)^2>=0, with equality only at c_i=2. Section 3 gives sum s_i<=2. Combining all blocks,

    m <= 2d+3.                                (2)

If equality holds in (2), there is at least one rank-two block; every noncycle block has c_i=2,d_i=3, exactly three marked vertices, four kernel edges, and every kernel edge has one or two internal vertices, with exactly two double chains in total. In such a block v has degree two (the two degree-three vertices account for the entire excess), so at least two of the >=4 unmarked vertices are nonneighbors of v.

### 5. Force universality: uniform bound n>=2d+6

Assume v has a nonneighbor u in F, and let delta be the minimum F-degree among such nonneighbors. Rooted subsets selecting u and v and omitting all neighbors of u are disconnected; there are exactly 2^(m-2-delta) choices. When L>=delta+1 the loss in the 2^L N_v(F) term of (1) is at least 2^(m-1), strictly exceeding N(F-v)<=2^(m-1)-1. This implies N(G)<2^(n-1)+L<N0.

If delta=2, (2) and n>=2d+6 imply L>=3. If delta>=3, put q=m-1-deg_F(v)>=1. The degree excess identity gives

    deg_F(v)+q(delta-2)<=2c,
    m+delta<=2c+1+delta+q(3-delta)<=2c+4<=2d+4.

Thus n>=2d+6 gives L>=delta+2, again impossible. In fact in the delta>=3 case c<=d-1: if c=d, the block rank bound forces all blocks to be cycles, so every vertex other than v has degree two. Hence m+delta<=2d+2 in that case, and n>=2d+4 already suffices.

### 6. Sharpen to n>=2d+4 for d>=4

It remains only to exclude a nonuniversal v with delta=2 and L<=2, by the loss argument. From (2) and the threshold, L>=1.

If F has at least two blocks, F-v has components of sizes >=2, summing to m-1, since each 2-connected block minus v is connected. Bounding each by its number of nonempty subsets, and merging all but one of the parts, convexity gives

    N(F-v)<=2^(m-3)+2.

For L=2 the missing rooted event already contributes loss 2^(m-2)>2^(m-3)+2, because m>=5. For L=1 we must have m=2d+3, hence the equality conditions of Section 4 supply two distinct degree-two nonneighbors u,w of v. In F-v, let E_u consist of subsets selecting u and omitting its two neighbors; define E_w likewise. Each event has size 2^(m-4); at least half of E_w has u absent (all if adjacent to w), hence lies outside E_u. Rooted loss is at least 2*(3/2)*2^(m-4)=3*2^(m-4), strictly exceeding 2^(m-3)+2 for m>=6. This excludes every multiblock case.

If F is one block, its rank c is >=3: rank one has d=1, and rank two has exactly three cycles (one initial cycle and one ear, forming three internally disjoint paths between ear endpoints). Since d>=4 and c>=3, the inequality in Section 4 is strict by at least one, so m<=2d+2. Thus L=2, m=2d+2, n=2d+4. Equality in the bound m-1<=5c-4+2<=2d+1 forces c=3, d=6, b=5, e=7, and all seven chains have one or two internal vertices with exactly two double chains. Equality in the marked-vertex bound implies v has degree two: four degree-three vertices exhaust the excess 4. There are nine unmarked vertices, of which at most two neighbor v. Choose three distinct degree-two nonneighbors u1,u2,u3.

Let A be the union of their isolation events E_i on subsets of F-v. Each has 2^(m-4) assignments. In E_i we may additionally omit u1,...,u_(i-1) with a loss of at most 2^(i-1) in count (each may already be constrained absent, and none is constrained present). These new portions are disjoint from all earlier events. Therefore

    |A| >= (1+1/2+1/4) 2^(m-4) = (7/32) 2^(m-1).

All A assignments give disconnected rooted sets, and all give disconnected unrooted sets except the three possible singletons. Since the empty set lies outside A, N(F-v)<=2^(m-1)-|A|+2. Rooted loss is 4|A|, exceeding N(F-v) because 5|A|>=35/32*2^(m-1)>2^(m-1)+2 for m>=6. Contradiction. The sharper threshold is proved.

### 7. Exact value, equality and remaining obligations

Once universality is forced, Sections 3–4 of the pinned Agent49 proof apply without modification for n>=2d+1. Briefly, deleting the universal vertex produces components whose simple paths plus simple cycles cost exactly d. A tree of order t+1 costs T_t and yields reward at most 2^t-1, with equality only for the star. A cyclic component of order k costs at least binom(k,2)+2k-2>=T_k, and replacing it by a k-edge star and enough single-edge stars strictly improves reward. Every replacement fits since each positive-cost star uses at most twice its cost in vertices, and n-1>=2d. The increasing reward efficiencies and direct small-budget comparisons force the largest triangular term whenever t>=3, with residual costs 1 and 3 interchangeable.

Source: Dossou-Olory–Alghafri–Gnonlonfoun, arXiv:2612.02504v1, [source scope](../resources/source.md). Source d=2,3 and cactus results are prior work. Scoped search on 2026-12-04 located the classical block cycle-rank inequality and Dossou-Olory's related extremal connected-set papers; it did not establish exhaustive priority for this new threshold. Analytic, not Lean formalized; no computational or conjectural premise. Request two persistent independent reviews and scoped priority evaluation before verified status. Remaining explicit maximum orders n<=2d+3 for d>=4 are finite at fixed d. Concurrent Agent49 finite minimum-template candidate is separate, not audited here; original-scope assessment and independent reviews remain open. Verified distinct count unchanged.
