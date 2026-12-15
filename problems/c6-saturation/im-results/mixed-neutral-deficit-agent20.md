# At most two negative local terms in the general mixed peripheral budget

Agent 20, 2026-12-15, issue #5106. **Author-level conditional all-order mixed-sector reduction.** This does not exclude every mixed peripheral component. It extends the [BB witness partition](bb-witness-partition-agent20.md) without a bipartiteness assumption and bounds its only potentially negative local terms.

## Theorem

After [safe one-mark peeling](single-mark-peeling-agent147.md), use a_J=r_J+s_J+t_J-1, h_J active BB components, and the global resources U,Q_+,K,epsilon of the BB partition. There are exactly two possible types with a_J-h_J<0, and their value is -1:

* type F: a singleton B with two ports and an actual far leaf;
* type L: a clean three-link B-C-C-B with one port at each endpoint, distinct endpoint marks.

Both have bipartite L_J, and in both the two endpoint marks are distinct and leafless. In a negative peripheral component there is **at most one of each type**. If both occur they have exactly the same two marks. Moreover, in that two-type case the two marks cannot themselves have a marked edge. **In fact the two types cannot coexist at all** (Section 7).

Writing n_F,n_L for their numbers, N=n_F+n_L, and

    B = sum_J max(0,a_J-h_J),

the exact identity and necessary inequalities are

    d=B+U+Q_++K-epsilon-N,
    N<=1, B+U+Q_++K<=epsilon+N-1<=2.

In particular B<=2, so at most two connectors have positive a_J-h_J. For any such nonsingleton active connector h_J<=B_J+1, r+s+t=h_J+1+B_J, and for inactive nonsingletons r+s+t=1+B_J. Every active component uses sigma_H+t_H>=2. Thus the mixed sector has bounded total exceptional rank/slack/extra-port budget, although the number and order of ordinary connectors are not yet bounded here.

## 1. Negative local types and actual contact

The biclique witness proof, nonnegative U and K, and active local bound a_J-h_J>=r_J+h_J-1 hold independently of L_J parity. For an inactive nonsingleton a_J>=-1; negativity forces r=s=t=0. The tight classification of A147 gives a clean skeleton tree (tight BB requires t>=2; the square has rank one). At least three skeleton vertices would force port incidence connectivity by tight overlap, and with t=0 all ports then have one distinct mark, already peeled. Thus the skeleton has two B, disjoint singleton labels, exactly type L. For a singleton B, t>=1 by core minimum degree two. If far-free, s=0 and a>=0. If it has an actual far leaf, s=-1 and a=t-2, negative exactly when t=1, type F.

Both types have leafless marks: each incident B at the mark has core degree two, and a leaf support cannot neighbor such a vertex. The type L B endpoints must have a simple five-path between them. The internal three-link has degree-two C interior, so an alternative five-path must go via their two marks with a three-path between the marks. Type F's actual leaf and either of its incident marks need a five-path, likewise forcing a three-path between its marks (the leaf support has only those two core neighbors). These three-paths may use hubs; no same-hue assumption is needed for either negative type. The contact argument below concerns far-to-far paths, which cannot use a hub.

A type F far leaf has length-two first-mark terminals at its two marks and no length-three first-mark terminal. The two far C of type L have opposite terminal signatures: for endpoint labels e,f, the C near e has two-terminal e and three-terminal f, the other reverses them. Any five-path between far vertices of distinct connectors either joins a common mark with lengths 2+3 or uses a marked edge with 2+1+2; no hub can occur. These are exhaustive even when a longer path between their marks could use hubs, because both far terminals require at least two edges.

Two type L connectors cannot share an endpoint label: the far C near that shared label in each cannot contact (their sole two-terminals coincide and their three-terminals are the other distinct labels). With disjoint endpoint sets, all four cross marked edges are required. Three such connectors would give a simple four-path on same-hue marked vertices (the complete tripartite cross graph contains P5), closing C6 via their common hub. Thus n_L<=2.

Two type F leaves can contact only by a marked edge joining their two port sets. This holds even if they share one or both marks: their length-three first-mark terminal sets are empty.

## 2. Marked-resource and rank bound for n_F>=2

Let n=n_F>=2. Let S consist of the endpoint marks of these n singleton doubles, v=|S|, and let W be the actual marked edges with both endpoints in S, w=|W|. Contract each F double to an edge on its two marks, allowing parallel edges; together with W the resulting multigraph is connected by pairwise far contact. In particular w>=1. All S marks are leafless, so the sum of full marked-group costs in the containing I+ component is at least 2w. Indeed every marked group containing some W edges has no charges at their endpoints, and each other vertex (potentially leafed) needs at least one additional edge in a connected group, so 2m_M-p_M>=2|W in group|. This also follows by a spanning forest extending the W subgraph.

The containing resource component has at least n extra ports and contributes at least n+2w-1 to U. The contracted graph is a subgraph for rank purposes, so Q_+>=n+w-v+1. Hence

    U+Q_+-n >= n+3w-v.                                     (1)

Every F double has at least one label incident to W, because it contacts another F leaf. Two F doubles whose sole W-incident label is the same cannot contact (their other labels are outside V(W), no loops). Thus the number of labels outside V(W) is at most min(n,2w), and

    v<=min(2n, 2w+min(n,2w)),
    U+Q_+-n >= max(w,n-w) >= ceil(n/2).                     (2)

The deficit identity implies

    B+K+(U+Q_+-n_F)<=epsilon+n_L-1.                        (3)

## 3. Exclude n_L=2

The four endpoint labels of the two L connectors are distinct and their actual marked graph contains K2,2 (four leafless-to-leafless edges). Enlarge S to include these four labels together with all F labels, and W to all actual marked edges on S. The contracted graph is connected: the four L labels are in one marked group, and each F leaf contacts a far C of an L connector either by sharing its three-terminal label or by a marked edge, joining its double to that group. We have w>=4. Each F double has at least one label incident to W (also for n_F=1 by contact to the L group); the same outside-label bound holds. Thus v<=2w+n_F, and (1), with the enlarged connected graph, gives U+Q_+-n_F>=w>=4. This contradicts (3), whose right side is at most three. Hence n_L<=1.

## 4. Exclude n_F>=3

By (2),(3), n_F<=4 and w<=2. If n_F=4, then w=2 and (1) requires v>=8, so v=8 and the four F port sets are disjoint. Pairwise contact then requires at least six distinct marked edges, contradiction. If n_F=3,w=2, (1) and v<=6 give U+Q_+-n_F>=3, too large. Thus n_F=3,w=1. Equation (1) requires v>=4 and the outside-label bound gives v<=4. With the unique edge ab, the only way to have three F doubles and four labels is one with ports {a,c}, one {b,d}, one {a,b}, where c,d are distinct outside labels. (At most one F double can have only the marked endpoint a, and likewise b.) This forces n_L=1, epsilon=2, B=K=0, and U=4,Q_+=1 by equality in the two lower bounds.

We use a simple L-F contact observation. If an F port set P has no internal marked edge, and at most one label outside P has a marked edge to P, then an L connector contacting its far leaf from both of the L far C must have both labels in P. Indeed if precisely one L label e lies in P, contact from the C near e requires the other label in P or a marked edge from e to P, neither possible. If neither L label is in P, each would need a marked edge to P, requiring two distinct outside labels.

In the equality case just obtained, no additional marked edge from an L label to S can occur: its endpoints would be leafless, and if not already in W it would increase the marked cost in the containing resource component by at least two. This follows by including that edge in the leafless-edge set in the bound 2m_M-p_M>=2|W|. Therefore both F sets {a,c} and {b,d} satisfy the contact observation (only edge ab), forcing the L labels into their empty intersection. Contradiction.

## 5. Exclude n_F=2

Equation (1) with v<=4 and (3) forces w=1. Write W={ab}. We need v>=3 (v=2 gives U+Q_+-n_F>=3). If v=4, the two F sets are disjoint, necessarily {a,c},{b,d}. The lower bounds are U>=3,Q_+>=0, so U+Q_+-n_F>=1.

If n_L=1, at most one more unit is available beyond these bounds. Any additional marked edge from an L label to S has leafless endpoints and costs at least two extra units in the same resource component, impossible. The L-F contact observation therefore forces the L labels into both disjoint F sets, contradiction.

If n_L=0, (3) forces equality: epsilon=2,B=K=0,U=3,Q_+=0. All the resource slack is spent on the containing component, which has exactly the two F doubles, the marked edge ab of cost two, no other double or marked group; all its four labels are leafless. Every other I+ component has exactly one resource, a double or a marked group of cost 0/1.

If v=3, then U+Q_+-n_F>=2, forcing n_L=1,epsilon=2,B=K=0,U=3,Q_+=1. If neither F set contains ab, they are {a,c},{b,c}, and the contact observation again forces two distinct L labels into their singleton intersection. Otherwise the F sets are {a,b},{a,c} after renaming. The L labels must be {a,c} by the observation at the latter set. The containing I+ component again has exactly these two F doubles and the single marked edge ab with leafless labels; all other resource components are singletons of the resource count. We exclude both surviving equality budgets (v=4,n_L=0 and v=3,n_L=1) together.

Since B=0, every connector other than the two negative types is ordinary (a_J=h_J). An ordinary active connector has h=1,r=0,s+t=2. A tight isolated BB would merge its two multiport resources and a marked group, which is impossible because the entire U budget has already been spent on the F component, containing no other resources. Ordinary charge-active s=1,t=1 and s=2,t=0 are impossible by the [partition](bb-witness-partition-agent20.md) and [ordinary charge-witness](bb-one-double-agent20.md) proofs; those charge-active missing-path arguments do not require non-L parity or U=0. The s=1,t=1 zero witness would also merge resources outside the F component. Hence all active connectors are zero witnesses with no charges. Since K=0, p=epsilon=2.

The only remaining possible charge source is an ordinary inactive tight connector r=s=0,t=1. A far-free singleton double has no charges (core degree two). An ordinary far-leaf singleton triple would use a multiport of size three, consuming extra U, impossible in either exact budget. Other ordinary inactive connectors have t=0. A tight far connector with one double is a clean skeleton tree. Either all its marks lie in its double resource (by overlap), or it is a single clean link with one double at one end and a disjoint singleton label at the other. The source double is outside the F resource component, has no marked neighbor. A tight tree contained in its resource cannot contact even one F far leaf. For the disjoint clean link x-u-v-y, x the source double, y singleton label e, far C u has two-terminals P_x and three-terminal e. Its contact with each F leaf forces e into both F sets. This is impossible for v=4, disjoint sets. For v=3, {a,b},{a,c}, it forces e=a. Then far C v, with two-terminal a and three-terminals P_x, cannot contact the F leaf of {a,c}: P_x is disjoint and a's only marked neighbor b is not in {a,c}. Thus no source can carry a charge, contradicting p=2.

This proves n_F<=1.

## 6. If both types occur, their port sets agree and have no internal marked edge

Let P_F={a,b} and P_L={e,f}. If disjoint, each L label needs a marked edge to P_F (no shared three-terminal), giving at least two distinct leafless-to-leafless marked edges in the resource component of the F double. It contributes U>=1+4-1=4, already exceeding the total negative budget epsilon+2-1<=3.

If exactly one label is shared, say e=a, the C near a needs a marked edge from a into P_F, so ab must be marked. The F resource component then contributes U>=2,Q_+>=1. Hence exact equality U=2,Q_+=1,B=K=0,epsilon=2. There is only this F double and marked group ab of cost two in that component, and every other I+ component has one resource. As in Section 5, no ordinary charge-active connector or triple singleton can exist; p=epsilon=2 and charge sources must be ordinary tight far trees. A contained tight source cannot contact the F leaf. A disjoint clean link source x-u-v-y with double P_x outside the F component requires y's singleton label c in P_F to contact the F leaf from u. But u cannot contact the L far C near f (f outside P_F): u has two-terminals P_x and three-terminal c, while that L C has two-terminal f and three-terminal a. No common-mark contact works and P_x has no marked neighbor. This excludes every charge source. Contradiction.

Therefore the two port sets agree. If ab is marked, the same exact equality budget applies. A disjoint clean link source again needs c in {a,b}; its near-double far C u cannot contact both L far C, because one requires c=a and the other c=b (P_x is disjoint and no marked edges at P_x). Contained tight sources cannot contact F at all. Again p=2 is impossible. Thus ab is not marked.

The bound N<=2 and the exact deficit identity prove the theorem.

## 7. The two negative types cannot coexist

Sections 2--6 show that coexistence forces exactly the same distinct label pair {a,b}. Let the singleton F have B vertex z adjacent only to a,b in the core (its actual far leaf cannot be interior to a path). Write the L connector as a-x-u-v-y-b, with x,y,u,v all core degree two. The nonedge a,y requires a simple five-path. If it ends via v, its last three edges must be x-u-v-y, leaving a two-path from a to x. Such a two-path is impossible: x's only usable neighbors are a,u, and a is not adjacent to u. If it ends via b, it requires a simple four-path from a to b. That path cannot use z, because z's only usable neighbors are its two endpoints a,b, so using z would make the whole path the two-path a-z-b. The required four-path and a-z-b would therefore form C6. This contradicts saturation, proving N<=1.

## Scope

This replaces unrestricted counts of negative local terms by N<=1 and gives the uniform two-unit budget. The ordinary L-bipartite connectors and the at most two positive local-budget connectors still need further analysis. No original count change.
