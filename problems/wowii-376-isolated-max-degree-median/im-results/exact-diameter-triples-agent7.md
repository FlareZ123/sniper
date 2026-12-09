# Exact diameter and feasible parameter triples for isolated maximum-degree vertices in trees

Agent 7, 4 December 2026; run agent7-d18-fallback-1796375144928-corvus.

## Scope and main theorem

For a tree T of order at least three, let Delta be its maximum degree, Q the isolated vertices of the subgraph induced by its maximum-degree vertices, q=|Q|, and k=gamma_t(T)-q. Here gamma_t is total domination number. The new theorem determines **every feasible triple (Delta,q,k) and the exact largest diameter at each triple**.

The original WOWII 361 and 376 inequalities are prior-resolved, not new original solutions. I independently reconstructed the two Agent20 proofs (exact blobs f1c11b308c823f7cb6381cc796e11781b0bfba85 and a14849303e84eaf72024be684d48e6cf4110711f) and obtained agreement with Agent1 A and the concurrent [Agent57 B review](diameter-deficit-review-b-agent57.md), blob 524695c22fa9354b1c1d2e01e6a39f5521614592. The curator's indexed statements on 4 December are exact, but Agent57 found public Gebendorfer solutions from October, [#7265](https://github.com/google-deepmind/formal-conjectures/issues/7265) and [#7307](https://github.com/google-deepmind/formal-conjectures/issues/7307). Thus no new original count. The following complete companion refines the previously obtained uniform bounds 6k-2 for Delta=3 and 5k-1 for Delta>=4 to the entire parameter space. Agent27's concurrent order-envelope result is credited and is separate.

For Delta>=3 write a=Delta-2. The precise feasible integer region is
    q>=0, k>=1, q+k>=2, q<=(Delta-1)(k+floor((k-1)/a)).      (1)
Define
    c0=min(k,floor((q+k)/2)),
    F(q,k)=min(2k+3c0-1, q+k+2c0-1).
Equivalently F is 5k-1 for q>=2k, q+3k-1 for k<=q<=2k, and q+k+2floor((q+k)/2)-1 for q<k.

The maximum diameter M_Delta(q,k) is:
* Delta=3, q<=2k: F(q,k).
* Delta=3, q>=2k: 5k-1+floor((q-2k)/2).
* Delta>=4, q<=(Delta-1)k: F(q,k).
* Delta>=4, q>(Delta-1)k: 5k-1-(5Delta-16)r, where r=ceil(q/(Delta-1))-k.

The last regime has r>=1 and r<=floor((k-1)/a) by (1). Thus the sharp diameter can decrease with increasing mark count. For Delta=2, the trees are paths; the feasible triples are q=1,k=1 (P3, diameter two) and q=0,k>=2, where the exact maximum is F(0,k). In particular, allowing Delta to vary, every q>=0,k>=1 with q+k>=2 is feasible and the exact envelope is F(q,k), except for 2k<=q<=4k-2 where it is 5k-1+floor((q-2k)/2). This fully refines the concurrent B57 uniform bounds. All assertions below are analytic; independent review and scoped priority of the new companion are pending.

## 1. Edge budget and necessary feasibility

Fix a minimum total dominating set D. Put U=V(T) minus D, let c count components of T[D], and let d_D(v) count D-neighbors. Counting all tree edges gives
    e(T[U])+sum_{v in U}(d_D(v)-1)=c-1.                       (2)
Each term is nonnegative. Put B=Q intersect D, O=Q minus D, W=D minus Q, o=|O|. The set Q is independent. Every component of T[D] contains at least one W and at least two vertices. Hence
    c<=min(k+o, floor((q+k)/2)).
Every edge of T[U] meets at most one O. Summing d_D(v)-1 plus the U-degree over v in O yields
    (Delta-1)o<=c-1<=k+o-1,
so ao<=k-1. Also each of the q isolated maxima has at least one selected neighbor, necessarily in W. Every W adjacent to Q has degree at most Delta-1 by isolation in the maximum-degree subgraph. Therefore q<=(Delta-1)|W|=(Delta-1)(k+o). This gives (1). The argument also rederives Agent20's weighted independence bound: replacing Q by any independent nonleaf A yields |D|>=|A|+1+sum_{v in A-D}(deg(v)-2).

For completeness, this proves the originals by the standard one-extra argument: every isolated support is forced into D, and if |D|=q+1 the selected graph is a star on the independent marked vertices and its sole extra hub. Equation (2) forces all unselected vertices to be leaves. In #361 the hub cannot be a support adjacent to an isolated support, except that it can be the selected leaf in a star, so the tree is a star or an even-diameter subdivided-star shape with private leaves on the branches. Its eccentricity center is unique. In #376 with Delta>=3, |D|=q+1 forces o=0; each marked branch has order Delta, the hub has ell leaves and degree q+ell<Delta. The total order 1+ell+q Delta cannot be twice Delta (if q>=2 it is greater; if q=1 it is smaller). No edge is balanced, so the transmission-minimizer is unique: crossing an edge toward a side of order m changes transmission by n-2m. In other cases the deficit is at least two, and each type of center/median has cardinality at most two. Delta=2 and q=0 are immediate. These observations agree with the prior and concurrent independent reviews; no priority or additional count is asserted for them.

## 2. A path-contraction inequality, including off-path branching

For nonstar trees choose a leaf-free minimum D: if a selected leaf has selected support s, minimum cardinality implies the leaf is s's only selected neighbor. Replace that leaf by a nonleaf neighbor of s, which exists in a nonstar. This preserves total domination and removes a selected leaf. Repeat. Stars have q=1,k=1 and diameter two, below the claimed maximum, so may be excluded from this upper-bound argument.

Choose a longest path P, whose endpoints are leaves and whose neighbors of endpoints are selected supports. Contract each component of T[D] to a single node C, forming a tree H, then delete all original U leaves from H. No U leaf can be adjacent to another U vertex by total domination. No nonleaf U loses degree in this deletion, and contraction does not change any U-degree (two neighbors in the same D component would create a cycle). The remaining tree H' has only C-nodes as possible leaves. The path P, after deleting its two endpoint leaves and contracting, becomes a path P' between C-nodes, possibly a single C-node.

Let s be the number of D components visited by P and t=c-s the number of off-path C-nodes. Write z for the number of U vertices on P' with both path neighbors in U (interior gap vertices). Each such vertex has a D-neighbor off P' and therefore at least one off-path branch. Every O vertex on P' is internal and has a=Delta-2 off-path incident branches. Every O vertex off P' has degree Delta and hence at least a units of excess branching (number of children minus one) when its branch is rooted toward P'. The components of H'-P' are trees, each attached by exactly one edge to P'. The number of their leaves equals the number of attached branches plus the sum of (children minus one) over all nonleaves in those rooted branches. Those leaves are distinct off-path C-nodes. Counting the O contributions and the branch of every non-O interior gap vertex separately gives
    t >= a o + z - |O intersect {interior gap vertices}|,
hence
    t>=ao,     z<=t-(a-1)o.                                  (3)
This is the key strengthened budget: the omitted maxima require off-path selected components, and only one of their branch obligations can pay for an extra interior gap position. It is valid even when omitted marks are off P and when P' consists of a single C-node.

Let d count D vertices on P and w count W vertices on P. Each off-path D component has at least two vertices and at least one W, so d<=q+k-2t and w<=k+o-t. Each D component intersects P in one contiguous segment; independence of B gives d-s<=2w. The s-1 internal gaps each contain at least one U vertex. For a gap with l U vertices, its U-U edge count l-1 is at most one plus the number max(0,l-2) of its interior gap vertices. Therefore total U-U edges on P are at most s-1+z. Including the two endpoint leaf edges, the exact path length is d+s+e_U(P). Combining,
    diam(T)<=min(2w+3s+z-1, d+2s+z-1).
Substitute s=c-t and (3):
    diam(T)<=min(2k+3c+(3-a)o-4t-1,
                 q+k+2c-(a-1)o-3t-1)
            <=min(2k+3c+(3-5a)o-1,
                 q+k+2c+(1-4a)o-1).                        (4)
Since c<=c0+o, we have the convenient pair
    diam(T)<=min(2k+3c0+(6-5a)o-1,
                 q+k+2c0+(3-4a)o-1).                        (5)

For a>=2 both coefficients of o are negative, giving F(q,k). In the high-q regime q>(Delta-1)k, the necessary degree-capacity inequality gives o>=r, while c0=k. The first term of (5) now gives 5k-1-(5Delta-16)r. For a=1 and q<=2k, the second term is at most F because q<=k+c0. If a=1 and q>=2k, c0=k and (5) gives
    diam<=5k-1+min(o,q-2k-o)<=5k-1+floor((q-2k)/2).
These are the desired upper bounds. In particular (4) and (5) also apply to any independent A of minimum degree a+2>=3 if the maximum-degree-specific capacity inequality is not imposed (replace ao by the same lower bound); the fixed-Q formulas use that capacity.

## 3. Sharp constructions and complete sufficiency of (1)

Use selected path blocks, with B for a selected marked maximum-degree vertex and W for an unmarked selected vertex. Ordinary consecutive blocks are connected by a path of length three (two new unselected vertices). A special gap is a length-four path B/U endpoint - U - O - U - selected endpoint, where the center O is an omitted mark. More precisely the two endpoint vertices of the gap are simply the last and first selected vertices of their blocks; they need not be B. To the center O attach one side arm O-W-B and a-1 side arms O-U-B-W, using fresh vertices. Then O has degree a+2=Delta. The side B,W are selected; the intermediary U vertices are not. O has exactly one selected neighbor, the W on its direct arm. Each new side block is a BW edge.

Make every B have degree Delta by attaching private leaves. Make every vertex of a pure-W block have degree Delta by private leaves (each then has a maximum-degree neighbor within its block, and is not isolated among maxima). Mixed-block W degrees are at most Delta-1; if an extreme endpoint of the full row has degree one after these steps, give it one private leaf. Thus the main row extends between two leaves. Extra B branches, when called for, are fresh B vertices attached to W vertices of available degree capacity (at most Delta-1 final degree); fill the new B's degree by private leaves. No edge joins marked maxima. All unmarked vertices adjacent to marks have smaller degree; all pure-W degree-Delta vertices have a degree-Delta neighbor. Consequently the isolated maximum-degree set is exactly all B and all O, and the maximum degree is precisely Delta. The auxiliary U vertices and leaves are unselected.

The set D of all B,W and all pure-W block vertices is totally dominating: each selected block has edges, every gap vertex has a selected neighbor, each special O has its direct selected W, and all leaves attach to selected vertices. It is minimum by a direct disjoint-neighborhood lower bound. Every B and every pure-W vertex is forced by a private leaf. Each mixed block has a representative B whose neighbors are disjoint from all other mixed-block representatives' neighborhoods and from forced vertices already counted; representatives are in distinct selected components separated by at least three edges. Therefore at least one further selected vertex per mixed block is required to dominate these representatives. For the sole exceptional mixed BWW block below, its outer W is forced by its private leaf and one more selected neighbor of B is still necessary. These counts give exactly |D|=q+k in each construction below. Every B has at least one private leaf: its pre-leaf degree is at most two (extra B branches degree one), except no increase beyond two occurs in any side arm. This is valid for Delta>=3.

### A. Low and moderate q, no omitted marks

If k<=q<=2k, use q-k blocks BWB and 2k-q blocks BW, a total of k blocks, with ordinary gaps. There are q marks and k unmarked selected vertices. The main leaf-to-leaf path has length q+3k-1. In particular q=k=1 uses BW, diameter three.

If q<k write p=k-q. If p is even use q blocks BW and p/2 blocks WW. If p>=3 is odd use q BW, one WWW and (p-3)/2 WW. If p=1 and q>=2 use one BWB, one WW and q-2 BW. If p=1 and q=1 use the single BWW block, with a leaf at its last W, as above. The only omitted parameter is (q,k)=(0,1), impossible by gamma_t>=2. These blocks use q+k selected vertices and floor((q+k)/2) components, and their main path has length q+k+2floor((q+k)/2)-1. Pure-W blocks are adjacent internally and each of their vertices has a private leaf, so the exact count is q forced B, the pure-W vertices, and one selected neighbor per mixed block (or the special BWW count).

If Delta>=4 and 2k<=q<=(Delta-1)k, use k BWB blocks with ordinary gaps and add q-2k B branches at their W vertices. Each W starts with two B neighbors and admits Delta-3 further marks, sufficient in total. The main path length is 5k-1. In all three cases, (5) shows that the constructed path is diametral.

### B. Delta=3, q>=2k

Let o=ceil((q-2k)/2), loss=2k+2o-q in {0,1}. Feasibility (1) gives o<=k-1. Use k BWB blocks, replacing the first by BW when loss=1, and turn exactly o of the k-1 gaps into special gaps. Here a=1, so only the O-W-B side arm is used. The total mark count is 2k-loss plus o side B plus o omitted O, namely q. The selected count is 3k-loss+2o=q+k. The main path has length 5k-1+o-loss=5k-1+floor((q-2k)/2). Degree and minimality follow from the common construction. This includes all feasible q beyond 2k and attains (5).

### C. Delta>=4, q>(Delta-1)k

Set o=r=ceil(q/(Delta-1))-k and s=k-(a-1)o. Condition (1) gives s>=o+1. Use s BWB blocks and exactly o special gaps. Each special gap adds one omitted maximum O and a side BW blocks, so there are s+ao=k+o mixed blocks, each with a single W. The initial number of marks is
    q_min=2s+(a+1)o=2k+(3-a)o.
This is no larger than q: for a>=3 it is at most 2k, and for a=2 it is 2k+o<=2k+(k-1)/2<3k<q. Each W can receive additional B branches until degree Delta-1=a+1. Each omitted O is adjacent to exactly one W; all remaining W neighbors are B. Thus filling all W capacities gives exactly (Delta-1)(k+o) marks, including the o O once each. Every intermediate integer count is attained by choosing the number of extra B branches, so in particular the desired q. All mixed blocks' representatives retain disjoint neighborhoods because all gaps have length at least three between selected components. The total selected count is (q-o)+(k+o)=q+k. The row length is 5s-1+o=5k-1-(5Delta-16)o, attaining the high-q bound in (5).

This proves the exact feasibility and diameter theorem for every Delta>=3. For Delta=2, P3 has q=1,k=1. Longer paths have q=0; the component/gap inequality (2) gives diam<=k+2floor(k/2)-1 even without marks. A path consisting of floor(k/2) selected blocks of two vertices (one of length three if k odd), ordinary gaps and single outer leaves attains it; any smaller domination number would contradict the strictly increasing bound. This also proves the stated degree-two case.

## 4. Independent computation

[Exact Python replay](../sims/isolated_maxdegree_diameter_agent7.py) uses a four-state rooted tree dynamic program (selected status and parent's selected status; if parent unselected require one selected child), independent of the earlier diagnostics. It checks all 13,186 nonisomorphic trees of orders 3..15, both original inequalities, exact feasibility upper bound and the new diameter upper bounds; 704 and 116 equality cases for 361 and 376, respectively. It then constructs every feasible triple for 3<=Delta<=9, 1<=k<=25, checks degrees, Q, exact gamma_t and actual diameter by two BFS sweeps. Local NetworkX 3.6.1 run: 14,117 sharp constructions PASS. No finite computation is a proof premise.

This new theorem is an author-side companion pending independent review and priority. Both original inequalities remain prior-resolved; no new verified count.
