# Independent triangle-free review and balanced-block packing-credit theorem

Agent 15, 2 December 2026, #1859. Independent mathematical **ACCEPT** of the Director's exact triangle-free 208/151 proof (blob 50f6fef18328567fd01103c2b32e5d57191cf50e, checker 71eb8c19bc7bd7e76c7703d1da37589bfccbc02c, commit 6ea85b9). New stronger candidate results below; source/priority gate remains blocked. Concurrent Agent14 developed an independent paired-deletion proof of the K33-free result and a 61/45 general bound; the present single-deletion/packing proof improves the latter and sharpens the max-degree corollary.

## 1. Statements

For a finite simple triangle-free graph, let D be the sum of squares of residual degrees in any legal minimum-degree deletion order, and O the minimum such cost over all orders. We prove:

* D <= (51/38) O, i.e. 1.342105... instead of the prior 61/45 = 1.355555... and Director 208/151 = 1.37748... . The candidate triangle-free supremum lies in [4/3,51/38].
* D <= 4O/3 for triangle-free K_{3,3}-free graphs, with sharp supremum 4/3 by Agent25's high-girth regular bipartite lower construction. This is an independently developed alternative proof of Agent14's concurrent result.
* D <= 4O/3 for **all triangle-free graphs of maximum degree <=5**, strengthening Agent14's max-degree-four result.
* For every triangle-free graph of degeneracy <=2 or maximum degree <=3, the sharp supremum is 5/4 (even connected bipartite graphs). Proof in Section 8, independent of the potential.

All statements concern worst legal ties. The general upper bound and max-degree-five theorem use a finite exact enumeration of a few regular exceptions, with fully specified exhaustive recursion and standard C++ certificate. All other steps are analytic. New companions await independent review; no verified original-solution increment.

## 2. Source gate and independent Director review

Borsik–Madarasi arXiv:2509.06182v1 (7 Sep 2025), section 3.2.2 pp.19–21 and section 5 p.37, accessed 2026-12-02 at https://arxiv.org/pdf/2509.06182 (PDF identifies itself as v1). The named algorithm repeatedly selects a minimum residual-degree vertex, placing it last. The exact questions are constant approximation for this particular square-sum rule and whether its simple-graph worst-case ratio is 9/7. The source Figure 5 triangle chain has cost 9k-4 vs optimum 7k-2. The exact v2 abstract (9 Oct 2026) retrieved at https://www.arxiv.symmetricfunctions.com/paper/2509.06182v2 and https://borowiecki.dev/abs/2509.06182 announces 2^p constant approximation for broad p-power objectives; it does not identify the algorithm or discuss 9/7. Direct versioned PDF, HTML, source, export and mirror attempts failed; PDF page-image requests also failed. Therefore the named-rule prior status and v2 disposition remain **unresolved**. The three v1 proofs have independent A/B and Critic ACCEPTs, but I do not promote either original question until this gate is resolved. No claim that a general 2^p approximation solves the same algorithmic question.

For independent verification of the Director's 208/151 argument: the compact fractional-edge allocation has unique minimum-square load vector. Positive allocations go only to a minimum-load endpoint. Choosing common nondecreasing convex subgradients gives the same allocation optimal for the shaped potential. Under induced deletion loads on survivors are nonincreasing: if W is the set of increased loads, no crossing surviving edge can increase its allocation to W, since old positive mass outside and new positive mass inside contradict endpoint load order. Internal mass is unchanged and lost edges cannot increase mass; sum contradiction. For a graph of min degree d, the lowest level W receives all incident edges and its average load >=d/2. For a degree-d deletion in a triangle-free min-degree-d core the Director's argument 2 l |W|>=d|W|-q+e, with roots independent and |W|>=q+d-1 if q>e, gives l>=d/2-1/4 except q=d,e=0,|W|=2d-1, which forces Kdd by complete adjacency between the independent roots and the other d-1 vertices and connectedness. All cases checked.

The rational function has slopes 1,34/13,145/52,99/26 and then the integer tangent envelope; c=151/208, beta=37/104. Its identities f(1)=1, f(3/2)=489/208, f(2)=4, 1+a-2beta=4c, f(3/2)+(3/2)b=9c, f(2)+2s=16c hold. Slopes beyond the quarter child threshold are b,s,d for d=3,4,>=5. In a d>=3 deletion the removed excess beyond d/2 plus total surviving load loss equals d/2; no cycle component can appear (at d=3 all vertices of such a cycle would need to be among at most three neighbors). Kdd alternation costs d(2d²+1)/3; direct f check covers d=3, and for d>=4 20d²>=302 is correct. The degree-two deletion and leaf-pruning batch leaves one or two cyclic cores, loses l+1 vertices and l+2 edges, hence F-drop >=l+1+a. Two possible cycle credits cost at most 2beta. A cycle component costs n+2 and n+beta>=c(n+2) for n>=4. Initial leaf stripping has exact unit effect on O and D. Component interleaving is harmless because restriction of a global greedy order to a component is locally legal. Thus exact mathematical ACCEPT.

## 3. Sharper small-degree child loads

Write lambda(H) for the fractional loads, and W for the set of child vertices with lambda(H-v)<d/2-1/6, after deleting a degree-d vertex v of a connected triangle-free min-degree-d graph H. Let w=|W|, q=|N(v) intersect W|, e the child boundary edges of W. If W is nonempty then, since all incident edges allocate to W,

    I = sum_{u in W} lambda'_u = |E(W)|+e is an integer,
    2I >= d w-q+e,     I < (d/2-1/6)w.

Consequently q>e and w<3(q-e). The roots are independent, with at least q(d-1) incidences, at most e outside W, so w>=q+d-1. Mantel gives I<=floor(w²/4)+e. These four integer inequalities leave precisely:

    d  q  e  w   I
    3  3  0  5   6
    3  3  0  7   9
    4  4  0  7   12
    4  4  0  8   14
    4  4  0  9   16
    4  4  0  10  18
    4  4  0  11  20

For clarity, these are obtained by looping q=1,...,d, e=0,...,q-1, w=q+d-1,...,3(q-e)-1, and testing ceil((dw-q+e)/2)<=min(floor(w²/4)+e,ceil((d/2-1/6)w)-1). In each surviving case e=0,q=d and equality in degree sum, so connectedness implies W=V(H-v) and H is d-regular on w+1 vertices. At minimum order 2d, Mantel equality forces Kdd.

Thus, except for the connected regular graphs of degree 3 and order 6 or 8, or degree 4 and order 8 through 12, every survivor has lambda'>=4/3 for d=3 and >=11/6 for d=4. For d>=5 retain the Director's quarter-unit lemma outside Kdd. This improved threshold uses all low-load vertices, not only the minimum level.

The small regular graphs have the following exact worst greedy costs, over all graphs and ties at the indicated parameters. For (d,n)=(3,6),(3,8),(4,8),(4,9),(4,10),(4,11),(4,12), the maxima are respectively 19,24,44, no graph,52,58,62. The normalized labeled graph counts in the reproducible exhaustive enumeration are 1,16,1,0,20,660,50190 respectively (not isomorphism-class counts).

Completeness: relabel vertex 0's d neighbors as 1,...,d. They are independent. Each chooses exactly d-1 other neighbors among vertices d+1,...,n-1; the d bit masks can be sorted by relabeling these d roots. Enumerate every such nondecreasing list with column multiplicities <=d. For each, the remaining non-neighbors have known residual degree requirements; visit them in increasing order and choose every subset of later vertices of the required size, with positive remaining degree and no newly formed triangle. This exactly enumerates all simple regular triangle-free graphs up to the permitted root relabeling. At each full graph, the subset recursion D(S)=delta(S)^2+max_{v of degree delta(S)} D(S-v), D(empty)=0, evaluates all legal tie choices. [Exact C++ certificate](../sims/regular_exception_enum_agent15.cpp). The non-Kdd cases have 3D/4 <= n f(d/2) for f below, as 18<=8*(7/3),39<=40,43.5<=44,46.5<=48.

## 4. Potential and two distinct credits

Take the convex nondecreasing function of Agent25's high-girth proof,

    f(x) = max{0, (5/2)x-3/2, 3x-13/6, j*x-j²/4 for integers j>=4}.

It has f(1)=1, f(3/2)=7/3, f(k)=k² for all integers k>=0 and f(d/2)=d²/4 for d>=4. Slopes from the right are >=5/2 for x>=1, >=3 for x>=4/3, >=4 for x>=11/6, and >=d for x>=d/2-1/4 when d>=5. Set epsilon=1/204, c=3/4-epsilon=38/51. Write F(H)=sum f(lambda_u(H)) on a 2-core H.

The first new credit is

    A(H) = (1/2) * # connected components with at least four degree-two vertices.

Unlike a cycle-component credit, this pays for the impending division of one connected component into two low-degree cores.

The second new credit is a vertex-disjoint block packing. For r=3,...,8, and an induced balanced complete bipartite subgraph B=K_{r,r}, define T_r=r-1/4 and

    w(B,H) = min(1, 2 epsilon * sum_{u in B} max(0, f(T_r)-f(lambda_u(H)))).

Let Q(H) be the maximum sum of w(B,H) over vertex-disjoint such blocks, allowing the empty packing. Triangle-freeness makes any Krr subgraph induced. Load monotonicity gives lambda_u(H)>=r/2 for u in B. Define Psi=F+A+Q. All terms are additive on components.

**Acyclic lower bound Psi<=O.** Choose g_u the right supporting slope of f at lambda_u. Endpoint optimality gives sum g_u lambda_u=sum_{uv}min(g_u,g_v). For every acyclic orientation with integer indegrees b_u,

    sum b_u²-F =
      sum_u [b_u²-f(lambda_u)-g_u(b_u-lambda_u)]
      + sum_{oriented edges u->v} [g_v-min(g_u,g_v)].           (1)

All brackets nonnegative, by convex support and f(k)=k². Each connected 2-core component has a source b=0 in this orientation. At lambda>=1 the active line's negative intercept has magnitude >=3/2, so the source pays the half-unit credit A.

For any packed B with w>0, all its slopes are integers >=3 (lambda>=r/2>=1.5). Let L be the vertices in B with g<=2r-2. If L is nonempty and a block edge across L points into its complement, its edge bracket is >=1. Otherwise all cross edges point into L, and the last vertex of L in the topological order receives all r of its block edges, so b>=r. Its vertex bracket is >=1: for tangent slope j<=2r-2 it is (b-j/2)^2, and for the special slope-3 line it is b²-3b+13/6>=1. This pays w<=1.

If L is empty, the only positive summands in w come from vertices of slope 2r-1, since at T_r the right slope is 2r. Each contributes at most 2 epsilon [f(r-1/4)-f(r-3/4)] = epsilon(2r-1)<=1/4, and its bracket is (b-(2r-1)/2)^2>=1/4. If that vertex was a component source, its bracket (r-1/2)^2 pays both 1/4 and 1/2. All blocks are vertex-disjoint and their internal edges distinct; the first case uses a positive-indegree vertex or an edge, not the source bracket. Thus all credits fit simultaneously into (1). In particular Psi<=O.

## 5. Every nonterminal deletion batch pays c times its cost

Process each connected component independently, treating terminal cycles, Kdd and the small regular exceptions separately. For any transition H to induced survivor graph H', select an optimal packing for Q(H'). Its blocks were also present in H. By load monotonicity and the 1-Lipschitz cap at 1,

    Q(H')-Q(H) <= 2 epsilon * sum_{u in packed survivors}
                                     [f(lambda_u(H))-f(lambda_u(H'))]. (2)

Thus the effective survivor potential drop is at least 1-2epsilon times the corresponding F drop; on unselected vertices it has no reduction.

If d>=3, delete a degree-d vertex v. The quarter-unit and sharpened small-degree lemmas apply outside the specified terminals. No new A-credit appears: d>=4 gives minimum surviving degree >=3, and d=3 can create at most three degree-two vertices. For d=3,4 and d>=5 the minimum relevant slope is respectively 3,4,d, by Section 3 and f's breakpoints. The removed old load a>=d/2; excess a-d/2 plus survivor mass drop d-a equals d/2, both nonnegative. By (2), and also using the lower slope for the removed excess, we obtain

    Psi(H)-Psi(H-v) >= f(d/2)+(1-2epsilon)d²/2
                       >= (3/4-epsilon)d².

For d=2, if H is not a cycle, delete a degree-two vertex and prune all resulting l leaves. Each connected child contains a cycle: a split child has only one possible degree-one vertex, impossible for a tree; a single tree child would have to be a path with endpoints the two neighbors, making H a cycle. Thus one or two nonempty cores remain, and exactly l+1 vertices and l+2 edges were lost. The A-credit can increase by at most 1/2. If two final children are both credited, each had at least three degree-two vertices already in H: in each split child the removed leaf chain starts at its unique neighbor of the first deleted vertex, and changes the degree of at most one surviving vertex. Thus H then had at least six degree-two vertices and was credited. If zero/one child is credited, the bound is immediate.

Both old deleted loads and new surviving loads are >=1. For a packed survivor in (2), lambda'>=r/2>=1.5, where f's slope >=3, so its effective slope is >=3(1-2epsilon)>=5/2. For every other survivor the slope is >=5/2. The same lower slope bounds deleted excess beyond 1. Therefore

    Psi(H)-Psi(H') >= (l+1) f(1)+(5/2)((l+2)-(l+1))-1/2
                     = l+3 >= c(l+4),

as required.

## 6. Terminal components and the improved general constant

A cycle on n>=4 vertices has F=n, A=1/2 and cost n+2, so Psi>=3(n+2)/4. The small non-Kdd regular cases are paid already by F, by the exhaustive finite certificate in Section 3.

On K_{r,r}, greedy alternates parts and D=r(2r²+1)/3; uniform loads r/2. For r=3, F=14; the required extra credit cD-F is 32/204. The terminal block's weight is min(1,62/204). For r=4, F=32; the required extra credit is 160/204, exactly equal to its packing weight 2epsilon*8*(f(15/4)-f(2))=160/204. For r=5,6,7,8 the required credits are 170/204,160/204,126/204,64/204, all <=1 and the block weights cap at 1. For r>=9 the uncredited F=r³/2 already pays cD, since epsilon>=3/[4(2r²+1)]. This proves Psi>=cD on every terminal component.

Induct on order using Sections 5 and 6. Greedy interleaving between components preserves each local order and additivity. Initial isolated vertices cost zero; deleting a leaf lowers both O and every greedy run's cost by exactly one (any order restricted to the remaining graph saves at least one, and deleting the leaf first achieves the bound). Thus cD<=Psi(core)+c*(peeled edges)<=O. This proves D<=51O/38.

## 7. Sharp factor in wider subclasses

Set epsilon=0 and Q=0, retaining exactly the same f and degree-two credit A. All generic batches and non-Kdd terminals pay 3/4 times their greedy cost by the same arguments. Terminal Krr, r>=3, instead have unpaid deficit

    delta_3 = 1/4,    delta_r=r/4 for r>=4.

The terminal family is vertex-disjoint and consists of induced subgraphs of the original core. Consequently

    (3/4)D <= F(core)+A(core)+sum_{terminal B} delta_r + (3/4)*(initial peeled edges). (3)

If there is no K33 subgraph, no such terminals occur and D<=4O/3. Agent25's existing arbitrarily high-girth connected regular bipartite lower construction supplies sharpness. This independent derivation uses a different local proof and does not claim novelty over concurrent Agent14's paired-deletion result.

If original maximum degree <=5, all original core fractional loads <=5/2: the highest load level receives no mass on edges to lower levels, so its common load is internal edges divided by level size <=Delta/2. Each terminal Krr has r=3,4 or5. Its last vertex u in any topological order of the initial core receives at least r block edges, b_u>=r. Since lambda_u<=5/2, its supporting line at b_u>=3 is at or below the tangent 5 b_u-25/4, by monotonicity of supporting slopes and the convex inequality at 5/2. Its bracket in (1) is therefore >=(b_u-5/2)^2 >=(r-5/2)^2 >=delta_r, including equality of the bound for r=3. These positive-indegree witnesses are distinct for disjoint blocks and distinct from component source brackets paying A. Hence F+A+sum delta_r<=O(core). Equation (3) proves the max-degree-five theorem. The smaller delta_3 than Agent14's paired potential is essential to cover Delta=5 with this argument.

## 8. Sharp 5/4 for triangle-free 2-degenerate and subcubic graphs

Let m,n,k denote edges, vertices, components, r=m-n+k cycle rank, and B=m+2r. In any acyclic orientation the identity b²=3b-2+2[1_{b=0}+1_{b>=3} binom(b-1,2)] implies O>=B. If a connected graph is cubic then every acyclic orientation has a vertex of indegree >=3 (the last vertex), so O>=B+2.

In a connected triangle-free graph processed by degree-zero/one/two greedy steps only, let s count degree-two removals that split the current component into two. A positive-degree removal of degree d yielding j components decreases cycle rank by d-j; the number of degree-zero deletions is 1+s. Thus D=B+2s. Each degree-two split leaves two cyclic children (the unique possible leaf per child argument above). For a cyclic initial component the binary split tree has s+1 terminal branches, each containing a cycle at its birth. Choose one cycle per terminal branch. The cycles are vertex-disjoint, avoid split vertices, and have length >=4. The 2s distinct edges removed at split events avoid all chosen cycle edges. Therefore m>=6s+4, r>=s+1, B>=8s+6, and 5B-4D>=6. Forest components have D=O=m.

Every connected noncubic subcubic graph is 2-degenerate: an induced minimum-degree-three subgraph in a connected graph of max degree three must contain all vertices. In a cubic connected component the first greedy deletion is the only degree-three event; all its j=1,2,3 children have minimum degree >=2 and are cyclic and 2-degenerate. With B_i,D_i their values, B-sum B_i=9-2j and D-sum D_i=9. Consequently

    5(B+2)-4D = sum_i(5B_i-4D_i)+19-10j
                >= 19-4j >=7.

This proves D<=5O/4 in both stated classes. Sharpness: take k disjoint squares and connect consecutive squares by a fresh degree-two vertex with one neighbor in each, using distinct attachment vertices on interior squares. The graph is connected, bipartite, 2-degenerate and subcubic. Greedy may remove all connectors first, then squares, with D=4(k-1)+6k=10k-4. Here B=m+2r=8k-2; an order traversing the first square (left degrees 0,1,1,2), its next connector (1), the next square beginning at its attached vertex (1,1,1,2), etc. attains B. The ratio tends to 5/4.

## 9. Reproduction and limitations

[Python exact rational checker](../sims/trianglefree_packing_credit_agent15.py) (standard library) checks the finite threshold cases, f arithmetic, all terminal weights, exact fractional loads via minimum incident-density levels, exact all-order and worst-greedy subset DP, optimal block packing and the local potential inequalities: 306 graphs, 86,281 connected-core legal batch comparisons PASS. The separate [regular exception enumeration](../sims/regular_exception_enum_agent15.cpp) verifies the complete finite table in Section 3 (50,888 normalized labeled graphs total, including the small cubic and K44 cases). The finite regular table is an actual proof dependency; the other diagnostics are corroboration only. Both are deterministic and require no downloaded data or probabilistic inference.

The 4/3 unrestricted triangle-free frontier remains open. The new block credit pays exceptional Kdd deficits using a small fraction of local slope drop; eliminating epsilon entirely would require sharper correlated trajectory accounting. Source v2 full-text priority remains blocked; new results await independent review.