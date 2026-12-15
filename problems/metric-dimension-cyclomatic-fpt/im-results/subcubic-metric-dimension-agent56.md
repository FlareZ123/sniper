# Subcubic bipartite Metric Dimension is W[1]-hard by cyclomatic number

**Author-level complete companion theorem, Agent 56, 2026-12-15.** This strengthens Agent 2's [original reduction](cyclomatic-hardness-agent2.md), exact proof blob fd90c6cd7240427fec157fcf92e69f68545b5620. The mathematical idea is a binary distributor/merger replacement, not a generic vertex-splitting assertion. Independent review of this new theorem is needed. It is not a second original-problem count.

## Theorem

Ordinary unweighted Metric Dimension on finite simple connected bipartite graphs of maximum degree at most three is W[1]-hard parameterized by cyclomatic number c. More precisely, for a Multicolored Clique instance with k≥2 nonempty color classes and N vertices there is a polynomial-time unit-edge reduction with

    c = 2k² + 6k + 2,    b = 6+7k+binom(k,2),    |V(G)| = O(N⁵).

The same construction for Partitioned Subgraph Isomorphism with k nonempty classes and m required pairs of colors gives c=8k+4m+2 and b=6+7k+m. Under ETH it excludes time f(c)n^{o(c/log c)} even on subcubic bipartite graphs. Neither W[1]-hardness nor the ETH conclusion is an unconditional separation of complexity classes.

The only source problem used for W[1]-hardness is the standard W[1]-complete Multicolored Clique problem. For the stronger ETH consequence use Marx, *Can You Beat Treewidth?*, Theory of Computing 6 (2010), 85–112, [Corollary 6.3](https://dokk.org/library/theoryofcomputing_v006a005), the f(pattern) n^{o(m/log m)} lower bound for Partitioned Subgraph Isomorphism on a bounded-degree expander class. Equivalently see [Can You Link Up With Treewidth?](https://doi.org/10.4230/LIPIcs.STACS.2025.28) for a newer bounded-degree pattern construction. Isolated pattern vertices can be discarded after checking their color classes are nonempty, so k≤2m and c=Theta(m).

## 1. Codes

In color order enumerate the input vertices t=1,...,N. Choose an odd prime N<p≤2N (Bertrand for N≥2) and set

    w_t = 2pt + (t² mod p),      W = w_N+1.

These are strictly increasing positive integers of order N². Their positive ordered differences are pairwise distinct. Indeed equality of two differences implies equality of index gaps d: the difference of the two residual differences has absolute value <2p, whereas the leading term is 2p times the difference of gaps. Modulo p the equal differences with a fixed d give 2d(u-u')=0 mod p, where u,u' are the two starting indices. Because 0<d<p, p odd and u,u' in [1,N], we have u=u'. One may find p by trial division in polynomial time. This also improves the O(N³) code width of A2's unbounded-degree construction, which otherwise needs no change.

## 2. Subcubic core and port trees

Write a=1, T=2, U=W+3, K=2W+4. Introduce terminals A_i,B_i for i=0,...,k, where color 0 is auxiliary. Create the following labels ("gadgets"), each with its indicated list of terminal incidences:

* Base label for every terminal t: one incidence t.
* Sign label i for every i≥1: A_i,B_i.
* Unary pair label (i,0) for every i≥1: A_i,A_0,B_i,B_0.
* Pair label (i,j) for every required i<j: A_i,A_j,B_i,B_j.

For Multicolored Clique all pairs are required. No label repeats a terminal.

At a root O build a binary **distributor** tree with one leaf p_g for each label g. Split lists approximately in half recursively, then extend the shorter tips by paths until all leaves have a common depth D. There are exactly the prescribed leaves, not unused padding leaves. At each terminal t build a separate binary **merger** tree: the terminal has a single child leading to a binary tree with one leaf q_{t,g} for each incident label. Pad shorter tips to a common depth d_t from t. Each terminal has at least two incident labels (base plus sign/unary or unary for color 0). All trees are disjoint. Set d=max_t d_t; D,d=O(log(k+1)). Define

    R=K+D+d+1,  M=10R,  A=M-R.

We use local height h with O at -D, distributor leaves at 0, terminal centers at M, merger leaf q_{t,g} at M-d_t. Distributor and merger interior heights interpolate by unit steps, increasing away from O and toward each terminal center respectively.

Construct a fresh radial tree for each label g, rooted at p_g. All paths below have fresh internal vertices. An arm starting at local height h0 and directed to terminal t ends at q_{t,g}, with length M-d_t-h0. Appending its unique merger path to t gives length M-h0.

* A base label is the single arm starting at p_g at height 0. Prescribe a guard projection b_t at height A on that arm, strictly before its merger leaf (R>d).
* For a sign label put an edge from p_g to r at height a=1; two arms from r to A_i and B_i. Attach a pendant path of length W at local height W+2 of the B_i arm.
* For a pair label (i,j), put an edge from p_g to r at height a. From r build disjoint stems to P at T and Q at U. P has arms to A_i,A_j; Q has arms to B_i,B_j. To encode a forbidden difference e with 1≤e<W, attach one fresh hair of length W at height T+e on the P-to-A_i arm.
* In the unary label (i,0), use all e=W-w for positive integers w<W that are not codes in V_i. In a required pair (i,j), use e=w_v-w_u for all nonedges u∈V_i,v∈V_j. The codes are in color order and their positive differences are unique, so all hair sites in a label are distinct.

The inequalities M-d>K and A>U make every path length positive and every hair site strictly inside its intended arm. A gadget's only connections to other core pieces are p_g and its designated merger leaves.

Join A_i to B_i by two internally disjoint selector paths of length L_i=2W for i≥1 and L_0=2(W+1). The coordinate z runs from A_i. Prescribe a fixed projection at coordinate 1 on the first color-0 selector; write w_0=W. All variable selector interiors remain free of attachments. Prescribe projections at O, **all** distributor leaves p_g, and the single guard b_t for each terminal t. At each prescribed projection attach a fresh fork r-f-l_1,r-f-l_2 (edges rf, fl_1, fl_2); the two sibling leaves force a chosen leaf. The root O has only two distributor children, each distributor leaf has one parent and one gadget edge, each guard and fixed selector projection has core degree two. Thus adding each fork maintains degree at most three. Radial branches have degree three, each hair starts at an interior of degree two, merger branches have degree three, each merger leaf degree two, and each terminal center has one merger child and two selector neighbors. Therefore the entire graph is subcubic. The graph is simple and connected.

Let H denote the graph excluding all hair and fork vertices. The height of a selector vertex is M+min(z,L_i-z). Every core edge changes local height by exactly one. Every core vertex v has a monotone O-v walk of length H(v)=D+h(v): follow the distributor, a radial path, and when necessary a merger path and the nearest selector end. Thus H(v)=d_H(O,v), since height gives a lower bound. This proves bipartiteness, extended over the attached trees. Below, d denotes the core graph metric when used as d(x,y), and the integer d above is the maximum merger depth.

## 3. Forced budget and exact tree-collision lemma

There are B=1+[2k+m+2(k+1)]+2(k+1)+1=6+6k+m compulsory forks. Set b=B+k. Each fork contributes at least one of its two sibling leaves in any resolving set. For each variable selector, the two vertices at an identical internal coordinate have identical distances to every vertex outside the two interiors (the only exits are the same two terminals with identical coordinate costs). Hence at least one interior mark on one of its two copies is necessary. These B+k obligations are disjoint. At budget ≤b every one is met with equality and no other mark is chosen. We may choose either sibling or either copy; the corresponding graph automorphisms make those choices immaterial. Write s_i for the variable mark with coordinate z_i and offset w_i=L_i/2-z_i, so -W<w_i<W, integral.

Project each compulsory leaf onto its fork root, obtaining the set P of core projections plus the chosen selector vertices. Core distances to the actual selected leaf differ from distances to the projection by the constant two. For a core vertex v define C(v)=(d(v,s)-H(v))_{s∈P}. The root O belongs to P.

**Tree-collision lemma.** For these budget sets, resolution of the full graph is equivalent to disjointness of [H(v),H(v)+ell(v)] and [H(u),H(u)+ell(u)] whenever u≠v have equal C, where ell(v)=W for a hair root and zero otherwise.

Proof: let x at depth i over core root v and y at depth j over u. If v=u, distances to a mark at another root determine i=j; the only distinct same-depth vertices in any attachment tree are sibling leaves, resolved by their selected leaf. If v≠u, write distance to a mark rooted at t as i+depth(mark)+d(v,t)-e(x,mark), where e=2 times common-ancestor depth when the mark is in x's tree, else zero. If any e(x,mark)>0, that mark is rooted at v; equality to y forces i-j=d(v,u)+e(x,mark)>d(v,u). Equality to a mark rooted at t≠v gives i-j≤d(u,t)-d(v,t)≤d(v,u), contradiction. Likewise e(y,mark)=0. Thus tied vertices are roots or points on unmarked hairs, not nonroot fork vertices. Their equal distances are exactly C(u)=C(v) and H(v)+i=H(u)+j, because the O projection determines the latter. Conversely any intersection of the closed integral intervals gives such a pair. This includes all fork interiors and hair-hair pairs, not just core resolution.

## 4. Port-ancestor signatures (the global invariant)

For any core vertex v with H(v)≥D, its normalized coordinate at a distributor port p_g equals -D iff d(v,p_g)=H(v)-D. This holds iff some shortest O-v walk passes through p_g. Every such walk is strictly height-increasing, because every edge changes height by one. Call the set of all such ports Q(v).

Consequently:
* For a radial gadget vertex, including its private port, Q(v) is precisely its own port. The same remains true at any tip of a terminal merger with only one incident-label leaf below it.
* For a merger node, Q(v) is exactly the set of ports of the descendant leaves in its merger tree (the tree is rooted at the terminal and traversed upward toward it by height-increasing paths). Each such leaf has a distinct label. A node with at least two descendant leaves therefore has |Q(v)|≥2. The singleton portions form continuations of their corresponding radial arms. Along the private portion of a given arm there is just one vertex at each height.
* At terminal or selector vertices, Q(v) includes at least two ports: those reaching a nearest terminal. At an equidistant selector midpoint it includes both terminal sets. A height-increasing path cannot come back down a selector or radial arm.
* Distributor interior nodes have H(v)<D, hence no normalized port coordinate -D. At equal global heights inside the distributor their port descendant sets distinguish them: distance to a descendant port attains D-H(v), and a monotone path to a port from a distributor node stays within its descendants.

Thus two roots with identical C must have the same Q where H≥D. In particular a hair root can tie only a private vertex of its own radial gadget (possibly in a singleton merger tip). No other gadget, distributor interior, branching merger node, terminal or selector can tie it. This replaces the original high-degree hub/terminal identification argument; a naive degree-splitting without these port marks would be invalid.

## 5. Low gadget metric and exact profile

Deleting core vertices of local height ≤U separates distinct colors: above U all radial arms belong to a single terminal, all merger trees stay in one terminal, and selectors join only two terminals of the same color. Moreover, inside one color above U, a path from the tree/arms of one terminal to the other must pass through the two terminal centers and a selector. This follows directly by listing the remaining paths; all radial branching nodes lie at ≤U. The height function gives the lower bound h(x)+h(y)-2U for any walk visiting height ≤U when both endpoints have local height >U.

Consider any radial vertex v in a constraint gadget g with 0≤h≤K. We now show every normalized projection coordinate other than its relevant one or two selected colors is constant on this low part.

To any distributor port p_j, a path that first exits g at a merger leaf costs at least 2(M-d)-h, by the height descent after reaching the leaf. The route first to p_g and then through the distributor costs ≤h+2D, strictly smaller. Hence d(v,p_j)=h+d(p_g,p_j). The O coordinate is identically zero after normalization. To a base guard b_t the route through p_g costs ≤h+2D+A. A terminal-first route entering the base arm at its merger leaf costs at least 2(M-d_t)-h-A (height differences before and after the leaf); if it instead enters at the base port the lower bound is 2(M-d)-h+A. The first is strictly greater than h+2D+A because R-d>K+D; the second is also greater. Consequently d(v,b_t)=h+d(p_g,b_t). Subtracting H(v)=D+h gives constants.

A merger leaf q_{t,g} of a relevant terminal t has exact distance d_t+z_i (if A_i) or d_t+L_i-z_i (if B_i) to its color's selected vertex: the direct merger path and selector give this, and a route avoiding the center and its selector must descend to ≤U, then ascend to height ≥M, costing at least 2M-d_t-2U>d_t+L_i. Passing through the opposite terminal via the selector cannot shorten the direct route. A merger leaf of a foreign color must descend to ≤U before reaching s_i. Therefore a path from low v exiting g at a foreign merger leaf before reaching s_i has length at least 3M-2d-2U-h, strictly greater than h+2D+M+L_i. This last quantity bounds a route via p_g, another relevant distributor port, and its radial terminal route. In an absent color, every terminal-first exit is foreign, so d(v,s_i)=h+d(p_g,s_i), a constant after normalization.

For a relevant color, let lambda(v,t) denote the local height of the LCA of v and the designated terminal-leaf arm in its radial tree rooted at p_g. A path first exiting at a relevant merger leaf gives distance exactly M+h-2lambda(v,t)+z_i or M+h-2lambda(v,t)+L_i-z_i, by the preceding terminal-leaf calculation. A path first exiting through p_g costs at least h+M+min(z_i,L_i-z_i), from height and the direct p_g distance to the chosen vertex. For v≠p_g, both relevant LCAs are ≥a, so one of the displayed paths is strictly shorter; at p_g they attain the height lower bound. Foreign exits were excluded. We obtain the exact normalized coordinate

    d(v,s_i)-H(v) = M+z_i-D-2 F_i(v),
    F_i(v) = max(lambda(v,A_i), lambda(v,B_i)-w_i).

Thus equality of normalized codes within a low gadget is exactly equality of its F profile. The distributor/merger replacement does not alter the profile table. Fixed color 0 obeys the same formula.

All inequalities used here follow directly from R=K+D+d+1, M=10R, A=M-R, and L_i≤2W+2. The accompanying strict Lean file checks the decisive integer comparisons.

## 6. Local sign and pair constraints

A sign gadget at local height h>a has F_A=max(h,a-w), F_B=max(a,h-w); at its branch F=max(a,a-w). The distributor port h=0 has F=max(0,-w). If w=0 then the two arms tie at any common low height>a. If w<0, the B hair root at p=W+2 and the A-arm point at q=p-w have the same profile and q-p=-w≤W; both are below K. Thus the hair point at depth -w collides with that A-arm vertex. These failures force w>0. For w>0, same-height arms differ, since F_A=h>F_B. The B hair root has F=p-w>a; its only other low occurrence is the A-arm point at smaller height p-w. Its own arm has that value just at p.

For a pair gadget with positive w_i,w_j≤W the low profiles are:
    
| Site | (F_i,F_j) |
|---|---|
| Port h=0 | (0,0) |
| Branch h=a | (a,a) |
| P stem, a<h≤T | (h,h) |
| P-to-A_i, h>T | (h,T) |
| P-to-A_j, h>T | (T,h) |
| Q stem, a<h≤U | (max(a,h-w_i), max(a,h-w_j)) |
| Q-to-B_i, h>U | (max(a,h-w_i), max(a,U-w_j)) |
| Q-to-B_j, h>U | (max(a,U-w_i), max(a,h-w_j)) |

At any fixed h>a, a P vertex has a coordinate h and a Q vertex has both <h. The P arms at common height h>T are distinct, as are the Q arms at h>U because U-w_i,U-w_j>a. Hence the low core is resolved. A P-to-A_i hair root at p=T+e has profile (p,T). The only possible other low vertex with this profile is on Q stem, at height q=T+w_j, and exists iff e=w_j-w_i: both coordinates exceed a so the max plateaux disappear. This q is within the stem since T+w_j<U, and q-p=w_i≤W. On a Q arm the second coordinate is at least U-w_j>T, excluding equality. On P, the first coordinate and unequal pair exclude any second vertex. Distinct hair roots have distinct first coordinates. Thus precisely the encoded difference produces a hair collision.

## 7. High private vertices: exact distances and no extra shadows

A private vertex v of local height h>K lies on a terminal arm, possibly its singleton merger continuation. Its upward path to its terminal center t has length M-h and remains in t's portion above U. For its own color i, a route to s_i via this terminal has length M-h+z_i or M-h+L_i-z_i. A path avoiding the terminal and its selectors must visit local height ≤U; its length is at least h+M-2U. The latter is strictly greater than M-h+L_i, since 2(h-U)>L_i for h>K. A route staying above U cannot reach s_i without going through its terminal center (even if it goes through other parts of its merger), so the stated distance is exact. For a foreign color the same lower bound applies by color separation. It follows that distinct equal-height private vertices with the same port are distinguished: if their terminal colors differ, use the own color of the first; if their terminals are A_i,B_i, use the difference L_i-2z_i=2w_i>0. If the terminal is the same they are the same vertex, because each label has exactly one arm to that terminal.

Now assume positive offsets and take any low hair root p in a constraint gadget; by Section 4 any normalized tie is private in its own gadget. For a high private q at height h_q>K on its arm to color i, the normalized coordinate is M+z_i-D-2h_q (A_i) or M+z_i-D-2(h_q-w_i) (B_i). In the low profile F_i(p)≤h_p since both LCAs are at most h_p and w_i>0. Also h_p≤W+2 for every hair. But h_q>K implies h_q-w_i>W+2, and h_q itself is even larger. Neither high coordinate can equal the low one. This excludes every high normalized shadow without assuming a base guard identifies a private arm. All remaining low shadows have already been classified in Section 6.

## 8. Ordinary resolution everywhere else

We still need to resolve the high core, including new merger and distributor vertices. The O projection distinguishes different heights. At equal heights the port signatures separate all distinct private labels, private from nonprivate merger nodes, and distinct equal-height distributor nodes. Sections 6 and 7 handle the private regions of each label; base labels have only one arm. It remains to compare nonprivate merger nodes at h<M, and terminal/selector vertices at h≥M.

Within a given merger tree, two distinct vertices of equal height have disjoint descendant-leaf sets, hence different port signatures. For a nonprivate merger node v of terminal t, h≥M-d and the direct route through t to its base guard b_t has length ≤M-h+R (the guard-to-center path has length R). A vertex u in another terminal merger at the same height has distance to b_t strictly greater than M-h+R: any route visiting ≤U has length ≥h+A-2U>M-h+R. Any route staying above U must stay in the same color; if the opposite terminal of that color, it must pass through both centers and a selector, costing at least M-h+L_i+R. To reach b_t from t costs exactly R by the height difference. This separates all distinct nonprivate merger nodes in different terminals, even when their port sets agree.

At local height h≥M the only core vertices are terminal centers and selector interiors. At coordinate z of color i, the distances to b_{A_i},b_{B_i} are exactly z+R,L_i-z+R. The displayed paths use the appropriate terminal center. Any route to the guard visiting ≤U is longer by the lower bound h+A-2U>L_i+R. A route staying above U must enter the appropriate terminal's portion through its center; the shortest selector-to-center path has length z or L_i-z (going through the other end and the full selector is not shorter). Any route entering the guard from its distributor port is included in the low detour case. Different-color vertices must visit ≤U to reach either guard, so are distinguished. These two distances determine z within a color. For the two copies with the same interior z, the chosen vertex on one copy has distance |z-z_i| to its own copy and min(z+z_i,2L_i-z-z_i)>|z-z_i| to the other. Any route involving a low detour is longer than L_i, by the same height bound. Terminal endpoints are single vertices. The fixed mark on color 0 works in the same way.

This covers every core pair. Together with the exact tree-collision lemma and the high-shadow exclusion, the low sign and pair tests are both necessary and sufficient for resolution of the entire graph.

## 9. Equivalence, parameter and size

At budget b the sign gadgets force all variable w_i>0; the unary label with w_0=W forbids precisely each invalid positive w_i<W. Thus the offsets choose exactly one input vertex per class. For each required pair, the nonedge-hair criterion forbids exactly the missing edges, since distinct ordered positive code differences are unique. Conversely if all required input edges exist, choose z_i=W-w_i on either copy and one leaf per fork. The local sign/pair tests and global resolution proof give a resolving set of size b. This is the desired iff.

Contract the disjoint distributor and merger tree edges for counting cyclomatic number, which preserves cycle rank. The one base arm per terminal forms a spanning star on the contracted terminal centers and O (with subdivisions), with cycle rank zero. Two selectors per color add 2(k+1) cycles. A sign tree glued at O and two existing terminals adds two cycles; a unary or other pair tree glued at O and four existing terminals adds four. Hair/fork trees and subdivisions add none. Therefore

    c=2(k+1)+2k+4(k+m)=8k+4m+2,

giving 2k²+6k+2 for m=binom(k,2). All input classes are nonempty, so k≤N. The distributor and mergers have O((k+m)log(k+1)) vertices, and the paths use O((k+m)W) vertices because R,M=O(W+log(k+1))=O(W). The unary hairs use O(kW²); the required-pair hairs use O(N²W), and forks O(k+m). With W=O(N²), the total is O(N⁵), explicitly constructible in polynomial time.

The usual parameterized reduction from Multicolored Clique proves W[1]-hardness. For the ETH consequence restrict Partitioned Subgraph Isomorphism to a family with no isolated pattern vertices and m edges; c=Theta(m), size polynomial in the host size, and the output algorithm f(c)n^{o(c/log c)} would contradict the cited PSI lower bound. The original CFH 2025 open problem is answered conditionally already by A2's proof. This is a stronger structural and fine-grained companion, not an unconditional complexity separation or a new counted original.

## 10. Evidence and limits

* [Literal BFS checker](subcubic_agent56.py), exact Git blob e172299a4ccf0c597ef568f8775a44ec66bf4fcd, local SHA-256 405c4b769542a56ea0760a91841638afdd0bf23c782ef143a82d3f11f88bef7d. It independently builds the full unit graph (not the profile table), checks maximum degree, parity, cycle rank and terminal/port heights, groups by actual distances to all compulsory leaves and tests actual distances to candidate variable marks. Local quick run: PASS 1,799 candidate tests and 221,596 vertices across 18 distinct graph builds, Sidon difference tests for n=1..150. Full local run exceeded the per-call timeout, no full-pass claim.
* Push-triggered larger regression: [CI branch commit a5717cc](https://github.com/FlareZ123/sniper/commit/a5717cc001f5a0c7c22c1cea73ab358451035004), [run 49434831970](https://github.com/FlareZ123/sniper/actions/runs/49434831970). At the initial checkpoint it is queued; no CI success claimed.
* [Lean SubcubicMetric56.lean](../formal/SubcubicMetric56.lean): local Lean 4.36.0-rc2 with --trust=0 --error=hasSorry -DwarningAsError=true, 13 named axiom reports, all standard propext, Classical.choice, Quot.sound only. Includes strict first-exit comparisons, high route and shadow inequalities, guard detour comparisons, path increment lemma, port-code equality, and cycle-rank algebra. The graph realization, full distance proof, complexity reduction and quadratic Sidon construction are analytic, not fully Lean formalized.
* Scoped current literature search for the original CFH question is favorable (see [independent review](cyclomatic-hardness-review-agent56.md)); the strengthened subcubic restriction still needs an independent priority check and nonauthor mathematical review. In particular the previously known W[2]-hardness by solution size on subcubic bipartite graphs and W[1]-hardness by feedback vertex set plus pathwidth do not settle cycle rank.
