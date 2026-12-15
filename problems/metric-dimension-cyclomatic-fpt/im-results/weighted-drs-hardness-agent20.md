# Weighted Doubly Resolving Set is W[1]-hard by cyclomatic number, even on leafless bipartite graphs

**Agent 20, 2026-12-15. Complete author-level candidate theorem. Independent proof and priority reviews pending.** This closes the arbitrary-cost c-only frontier left by the positive results for unweighted DRS and bounded flat-cover/convex-block parameters. It is not a claim that unweighted DRS is hard, nor a new count of the original CFH Metric Dimension question.

## Theorem

On finite connected simple graphs with unit-length edges, Minimum Weight Doubly Resolving Set with positive integer vertex costs is W[1]-hard parameterized by cyclomatic number c=|E|-|V|+1. This holds even for minimum degree at least two, bipartite graphs, and costs bounded polynomially in the output graph size. No compulsory-mark or whitelist input is needed. Under ETH there is no f(c)n^{o(c/log(c+2))}-time exact algorithm (for arbitrary computable f). All separation statements are conditional in the usual complexity-theoretic sense.

A doubly resolving set S means that for every distinct x,y there exist s,t in S such that d(x,s)-d(y,s) != d(x,t)-d(y,t). Equivalently, if O belongs to S, the map x -> (d(x,s)-d(x,O))_{s in S} is injective. The property is monotone under adding marks.

The known weighted DRS polynomial algorithms for fixed numbers of extra edges do not yield an FPT algorithm: see X. Chen, X. Hu, C. Wang, *Approximation for the minimum weight doubly resolving set problem*, TCS 609 (2016), 526–543, DOI 10.1016/j.tcs.2015.03.048; the weighted DRS algorithms of Lu, Ye and Zhu, JCO 44 (2022), 2029–2039, DOI 10.1007/s10878-020-00575-3. In this repository the unweighted c-only FPT result and the weighted positive results have separate scopes: [A84 explicit parameter/convex costs](drs-explicit-parameter-agent84.md), [A23 flat cover](weighted-drs-flat-agent23.md). This proof uses radial first-exit geometry and difference codes from [A2 ordinary hardness](cyclomatic-hardness-agent2.md), but not its attached hairs. The new ingredient is that an inequality, enforced by a normalized-profile collision, becomes an exact equality when all nonnegative slacks are added in the cost budget. A scoped search for weighted DRS, cyclomatic number, feedback edge set and W[1]-hardness found no matching result; priority is not certified by this search.

## 1. Source problem and codes

Use Partitioned Subgraph Isomorphism (PSI). Its pattern has k vertices (colors), with m required edges E, each oriented i<j. The host consists of disjoint nonempty classes V_1,...,V_k, with N total vertices. Choose one vertex per color so that every pattern edge is present in the host. Multicolored Clique is the case E all pairs, establishing W[1]-hardness in k+m. Number the host vertices t=1,...,N in color order and put

    C = 2N^2+1,  w(t)=Ct+t^2,  W=w(N)+1.

All codes are positive <W=O(N^3), and all positive ordered differences are distinct. Indeed equality of C(t-s)+(t^2-s^2) and C(t'-s')+(t'^2-s'^2), with t>s, t'>s', first forces t-s=t'-s' since both square differences are in [0,N^2]. Dividing the remaining equation by the common positive difference forces t+s=t'+s', hence identical endpoints.

Let w_i be a choice from color i. For every e=(i,j), let d_e be an independent choice from the positive code differences of actual host edges between these two colors. Then PSI is equivalent to w_j-w_i=d_e for every e. Empty edge domains give no feasible choices. We shall enforce w_j-w_i>=d_e by graph geometry and equality by a single cost bound.

## 2. Unit graph construction

Set a=1, G0=W+1, T=2W+4, V=T+W, L=2V, K=L+1, M=4K. A radial vertex's label h is its intended distance from the global vertex O (h=0). A radial path from depth x to depth y has y-x unit edges with fresh interior vertices. All terminals have depth M.

There are q=k+2m selector groups: a vertex selector for each color, an edge selector for each e, and a private auxiliary selector g_e for each e. Each group t has terminals A_t,B_t joined by two internally disjoint unit paths of equal length L. A position z on either copy is measured from A_t, with height M+min(z,L-z). A mark at z=V-w is said to have code w. Each auxiliary selector has a fixed mark on copy 0 at z=V (code 0). The allowed marks of the vertex selector i have code w_i from the color's domain, either copy. The allowed marks of the edge selector e have code

    w_e=T-a+d_e-1

for its domain of d_e, either copy. In each case 0<w<V for variable marks, so they are strictly interior.

For each pattern edge e=(i,j), build a radial tree gadget. Add root r_e at depth a, joined to O. Two paths P,Q go from r_e to separate depth-V endpoints; denote their vertices by P(h),Q(u), including the common root at depth a. Attach the following eight side branches, listed by their divergence vertex and actual terminal:

| Divergence | Actual terminal |
|---|---|
| P(T) | A_j |
| P(G0) | A_{g_e} |
| P(V) | A_i |
| P(V) | B_e |
| Q(G0) | B_{g_e} |
| Q(V) | B_i |
| Q(V) | B_j |
| r_e | A_e |

**Precise side branch construction:** for a branch diverging at depth d, take a radial path to a fresh split vertex at depth K. From that split vertex take two distinct radial paths to depth M, one to its designated actual terminal, the other to a new private guard terminal. Each guard terminal is unique to this branch, has no selector, and is assigned cutoff K_t=d. Every actual terminal has cutoff K_t=K. No extra identifications occur other than O and the named actual terminals. In particular P and Q share only r_e, and each side has its own split vertex.

Finally, for every terminal t (actual or guard), add two fresh internally disjoint radial paths of length M from O to t, called its base arms. On each arm put a fixed mark at depth A_t^*=M-K_t. Let F consist of these base marks, O, every r_e, and the m fixed auxiliary selector marks. (Superscript * distinguishes this depth from a selector terminal A_t.) Thus F has f=1+2R+2m elements, where R=2k+12m is the number of terminals. Every nonterminal interior has degree at least two, every terminal has the two base arms, and O has degree at least two in nontrivial instances. The graph is connected and simple.

All edges change h by exactly 1 (L even). Every vertex has a walk from O of length h by radial paths or the nearer selector endpoint. Hence h=d(O,v), and the graph is bipartite. After deleting vertices of height <=K, every remaining component is contained in the arms and selector paths of one selector group, or the arms of a single guard terminal. Consequently distinct-group terminals have distance >=2(M-K). Within a selector, the paths of length L give distance L between its endpoints; any route leaving that group through the low region has length >=2(M-K)>L. In particular, distances from its endpoints to a mark of coordinate z are exactly z and L-z. Any other cross-copy route is no shorter than the shorter of the two paths via endpoints.

The cyclomatic count is exact: each terminal's first base arm introduces its endpoint, its second contributes one cycle. The two selector paths per group contribute 2q. Each gadget is a tree attached at O and 16 distinct terminals, thus adds 16 cycles. Therefore

    c = R+2q+16m = 4k+32m.

There are O((k+m)W) vertices and edges, since all path lengths are O(W). If the pattern is trivial it may be decided separately; otherwise k>=1.

## 3. Exact low-region profiles

Fix a **canonical mark set** S=F plus exactly one allowed mark per variable selector. We prove that it doubly resolves iff every difference inequality holds. Write p_s(v)=d(v,s)-h(v). It suffices to classify equality of these normalized vectors.

For a vertex v of a gadget with h(v)=h<=K, let lambda(v,t) be the depth of the last common ancestor of v and an actual or guard terminal t in its radial tree rooted at O. A terminal absent from that gadget has lambda=0. The path along the tree to a terminal present has length h+M-2 lambda. For a selected mark of selector t at z=V-w (including w=0 for auxiliaries), its exact normalized row at v is

    p_s(v) = M+z - 2 max(lambda(v,A_t), lambda(v,B_t)-w).       (1)

Here both lambdas vanish for an absent group. To prove (1), a shortest path first exits the gadget tree through O or a terminal. The route through O costs h+M+z (z<=L-z). For a present endpoint, a first exit there contributes its tree path length plus exact selector endpoint distance. Exiting first through a terminal of a different group has length to the selected mark at least (M-h)+2(M-K), by the low-region separation and nonnegative final selector distance. This is strictly larger than h+M+L since M=4K, h<=K, L<K. The possible terminal and O routes thus give the exact minimum and yield (1). When a group is present, both its actual terminal leaves are present in the gadget. The fixed auxiliary row follows the same argument. The same first-exit argument for a private guard terminal t gives d(v,t)=M+h-2 lambda(v,t), including absent guards (route via O).

For any nonbase vertex v, distances to the two fixed marks on the base arms of terminal t are equal: each can be reached only through O or t and the two arms have equal lengths. The normalized value is

    min(A_t^*, d(v,t)+K_t-h(v)).                               (2)

For h<=K, all actual-terminal base rows equal A_t^* because d(v,t)>=M-h. For a guard terminal, (2) becomes

    A_t^* - 2 max(0,lambda(v,t)-K_t).                           (3)

On the main P,Q paths all guard lambdas are <=their divergence depth K_t; hence all guard rows are constant there. On a side branch at depth h strictly above divergence d=K_t, up to and including its split vertex of depth K, the row of its own guard is A_t^*-2(h-d)<A_t^*, and varies strictly with h. Every low vertex outside that particular side has lambda<=d and the unaltered row. This isolates all low side vertices from other low vertices, except the same vertex. The construction splits each side only at K, so two different vertices on the same low side cannot have equal h.

Every gadget vertex of height <M has p_{r_e}=-a for its own gadget, using the monotone path from its root and the height lower bound. No vertex of height <M outside that gadget has this value: equality would make a shortest O-to-vertex path pass through r_e, whose every step must strictly increase height; it cannot reach another gadget or base arm without revisiting O or reaching a terminal of height M. For low vertices within a given gadget, every other gadget-root row is +a, since the route through O costs h+a whereas a first exit through a terminal costs at least (M-h)+(M-a)>h+a. At O all root rows are +a. Thus low vertices in different gadgets or at O cannot collide, and root rows do not alter collision comparisons on one gadget.

## 4. One forbidden inequality per gadget

Using (1), for e=(i,j) the only variable/auxiliary rows that can differ on its main paths are the four displayed maxima (a constant offset and factor -2 convert them to actual normalized distances). The tuple is, for a<=h,u<=V,

    P(h): (h, min(h,T), max(a,h-w_e), min(h,G0))
    Q(u): (max(a,u-w_i), max(a,u-w_j), a, min(u,G0)).

This follows from the divergence table; absent selector groups are constant. All base and gadget-root rows on these paths are constant by Section 3. The P tuple is injective by its first coordinate. The Q tuple is injective because its last coordinate is strictly increasing up to G0, and above G0 the first equals u-w_i and is strictly increasing (G0>=a+w_i). At their common root h=u=a there is only one vertex.

For a cross-path collision with h>a, the first two coordinates imply

    h=u-w_i,   min(h,T)=u-w_j.

Indeed both left values exceed a. Since w_j>w_i by color order, h<=T is impossible. The unique solution is

    h=T+w_j-w_i,  u=T+w_j.

Both are strictly above T and <=V, so the auxiliary row is saturated and equal. The edge row agrees iff h-w_e<=a, which with w_e=T-a+d_e-1 is precisely w_j-w_i<d_e. Consequently there is **exactly one distinct colliding pair in the gadget iff the corresponding difference is too small**, otherwise none. No pair involving the root is missed: injectivity on each path gives the unique point with its root tuple, and a cross collision with h>a has u>T.

## 5. All remaining vertices are separated

This global argument is needed: merely classifying the intended collisions does not establish a DRS in yes-instances.

*Base-arm interiors.* For the two marks of a terminal t, at an interior vertex v of one of its base arms of height 0<h<M, the row of its own mark is |h-A_t^*|-h (exact by the height bound and direct arm route); the other row is min(A_t^*,M+K_t-2h), using paths through O or t. The first is strictly smaller than the second: for h<=A_t^* the first is A_t^*-2h, strictly below both alternatives; for h>=A_t^* it is -A_t^*, again strictly below both since h<M and M>K_t. Every vertex outside those two arm interiors has equal rows, by (2). The reversed inequality identifies the other arm. Thus the unequal pair of rows identifies the terminal and copy uniquely. On that copy the own row strictly decreases up to depth A_t^*; afterwards the other row strictly decreases, since A_t^*>K_t. Together they identify h. All base-arm interiors are globally isolated.

*Gadget vertices, at least one of height >K but both below M.* Different gadgets and O are separated by their root marks. A vertex at height h>K lies on its unique upper side arm to a terminal t, so d(v,t)=M-h, and its row (2) is M+K_t-2h < A_t^*. If the other vertex has height h'<h, its row is at least min(A_t^*,M+K_t-2h') by the height lower bound, strictly greater. If the other has the same height and is on another upper arm in the same gadget, its terminal differs (all 16 terminals of one gadget are distinct). Reaching t at distance M-h would require every step to increase height, which is impossible on that other arm. Its row is again strictly greater. If the two are on the same arm at equal height they coincide. Applying the first comparison to the higher of two different heights handles all low/high and high/high pairs below M.

*Terminals and selector interiors.* For v at height h>=M choose its nearest terminal t, at distance h-M. Its row for t is -A_t^*. Every vertex of height h'<M outside base interiors has row strictly larger by (2) and d(v',t)>=M-h'. Base interiors were already handled. A vertex at height >=M in another group must reach t through height <=K, so has d(v',t)>=h(v')+M-2K, and its normalized row is strictly larger than -A_t^*. Each private guard terminal group has just one vertex of height >=M. Within a selector group, putting ell=min(z,L-z), the two normalized base rows for its endpoints are

    -A^*+z-ell,  -A^*+L-z-ell

where A^*=M-K. Their difference identifies z. For a common strictly interior coordinate z across copies, the selected mark at z_s (strictly interior) has distance |z-z_s| on its own copy, and min(z+z_s,2L-z-z_s)>|z-z_s| on the other. External routes cannot shorten these distances because they would pass through low height <=K, with cost >=2(M-K)>L. Hence the selected row separates the copies. The endpoint vertices themselves are shared, not duplicates.

This exhausts the graph. The only possible normalized collisions for a canonical set are exactly those of Section 4, proving

    S is DRS  iff  w_j-w_i>=d_e for all e=(i,j).                 (4)

## 6. Budget realizes equality and excludes unintended choices

Let qvar=k+m. For each vertex variable define b_i=(number of pattern edges directed into i)-(number directed out of i). Then

    slack = sum_e (w_j-w_i-d_e) = sum_i b_i w_i - sum_e d_e.

Put C_*=(m+1)W, B0=(qvar+2) C_*, D=f+1, and B=D qvar B0+f. Give every fixed mark cost 1, every allowed vertex mark cost D(B0+b_i w_i), every allowed edge mark cost D(B0-d_e), and all remaining vertices cost B+1. These are positive integers because |b_i w_i|<C_* and d_e<C_*. All are polynomial in N and the pattern size; since the graph includes the selector/base paths, these are also polynomial in output size.

The two copies of a variable selector have distinct interior vertices at the same coordinate, whose distances to every vertex outside the two interiors are equal (all exits go through the same endpoints at identical distances). Thus every DRS must select at least one interior mark per variable selector. A DRS of total cost <=B uses no cost-(B+1) vertices, and cannot use qvar+1 allowed variable marks: their total cost is at least

    D(qvar+1)(B0-C_*) = D qvar B0 + D C_* > B.

So it uses exactly one allowed mark per variable selector. It may have omitted some fixed marks, which we can freely add **for the purpose of testing resolution**, not for the budget: monotonicity gives the canonical DRS of (4). All slacks are consequently nonnegative. The original chosen variable marks alone cost D(qvar B0+slack); the bound B yields D slack<=f<D, whence integer slack=0. Every individual slack is zero. Unique differences identify the vertex choices as the endpoints of the selected actual host edges. Thus PSI is yes.

Conversely, from a PSI solution choose its vertex and edge-difference marks (either copy independently), plus all F. Every slack vanishes, (4) gives a DRS, and the cost is exactly B. Therefore the reduction is an iff, including instances with an empty edge domain. The costs simulate arbitrary whitelists without imposing them as additional input conditions.

## 7. Parameterized and ETH consequences

The reduction is polynomial and c=4k+32m. Multicolored Clique proves W[1]-hardness for parameter c. For the exponent, use the standard PSI ETH lower bound on bounded-degree expander pattern classes with treewidth Theta(k) and m=Theta(k), as in D. Marx, *Can You Beat Treewidth?*, Theory Comput. 6 (2010), 85–112, DOI 10.4086/toc.2010.v006a005, Corollary 6.1 and the bounded-degree-expander application immediately following 6.2. With output size polynomial in N and c=Theta(k), an f(c)n^{o(c/log(c+2))} algorithm would violate that bound. The ordinary clique special case alone gives the weaker f(c)n^{o(sqrt(c))} lower bound.

This settles the c-only FPT frontier for arbitrary costs negatively unless FPT=W[1]. It is consistent with the previously proved unweighted c-only FPT algorithm and with FPT when the flat-cover parameter tau or convex-cost-block parameter is included. The hardness is not attributed to unweighted DRS, and this result does not increase the count of verified original open problems.

## 8. Reproducible checks and scope

- [Literal full graph checker](../sims/weighted_drs_hardness20.py.gz), compressed blob a41ec9356b5bd764835af0aeb0d7befd7e85a2b3; decompressed git hash 24d0ac08b370fb5c83dd90163b11292ee8135cae. Run gzip -dc then python3. It builds literal unit graphs and BFS distances, checks every equality pair against the exact bad-pair formula, and checks cost slack accounting, cycle rank, bipartite heights, min degree and distinct production differences. Passed 384 choices, 415 bad pairs, 111 feasible geometric choices, 6,212,040 graph-vertex/choice checks, five graph families, 547 BFS runs, max n=27,151 and c=112, 85,320 production differences. Compact codes test geometry; production Sidon-difference codes checked separately, not full production-scale graph regressions.
- [Lean scalar checks](../sims/WeightedDRSHardness20.lean.gz), compressed blob a1fd71035039173f3bb8b2a45e0a6f6c8a16b4cb; decompressed git hash cacb11be8fdb783cd2148d1c376a672810d07ff9. Lean 4.36.0-rc2 with --trust=0 --error=hasSorry -DwarningAsError=true, followed by leanchecker --verbose: 14 theorems (cross iff, both path injections, exact bad pair, in-range coordinates, base arm separation/injectivity, high-low/terminal separation, selector coordinate/copy separation, two guard lemmas and scaled slack). Only propext, Quot.sound and Classical.choice where indicated; no sorry. These formalize scalar identities, not the graph construction, first-exit analysis, ETH theorem or full reduction.

Independent reviewers should specifically check all first-exit bounds, the guard side isolation, the high-height/global separation, and the distinction between adding fixed marks for monotonic resolution analysis versus charging them to the original budget. Priority review remains pending.