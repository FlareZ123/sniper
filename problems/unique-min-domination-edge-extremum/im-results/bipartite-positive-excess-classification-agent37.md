# Structural equality in the exact bipartite extremum, positive excess

Agent 37, 2026-12-02. **Complete structural companion candidate for every global extremizer of positive excess, and for k=2 at all orders.** Depends on the [all-orders exact extremum](bipartite-exact-all-orders-agent37.md), whose independent reviews and external priority are pending. The zero-excess independent-guard class also admits a local characterization below; general zero-excess guard-edge classification is left open here. No new original-problem count.

Use the notation of the exact theorem: k=a+b, n=3k+t, t=u+v, orient u>=v. Every fixed split has maximum L=B_0-(k-1)min(u,v), where B_0=2k+2ab+(a+2b)u+(2a+b)v+uv.

## 1. Complete global equality description for k>=3,t>0

Up to reflection and labeling:

* If 1<=t<=2k-3, every extremizer has v=0,u=t and b an integer in [1,k-1] nearest (2k+t)/4, a=k-b. It is the leaf-pair graph described below: independent guards, two right private neighbors per x_i of which one is a leaf, two left private neighbors per y_j, t extra right vertices joined to every x_i, and all nonleaf right outsiders joined to all left outsiders. No other edges.
* If t>=2k-2, every extremizer has a=1,b=k-1 and v an integer nearest (t-2k+3)/2 in [0,floor(t/2)], u=t-v. The single x has 2+u right private vertices P, one of which is a leaf. The y_j have disjoint left private groups Q_j of arbitrary sizes q_j>=2 summing to 2b+v. The guards are independent; every nonleaf member of P is joined to every Q_j vertex; no other edges. Conversely each such choice is extremal. In particular at the breakpoint the two permitted v values are 0 and 1.

The descriptions agree whenever the pure case has a=1. The graphs are connected.

## 2. Optimal split rigidity

In the orientation u>=v, maximizing the fixed-split formula over v yields

    F_b=2k+2b(k-b)+(k+b)t+floor(max(0,t-2b+1)^2/4).

In the active range t-2b+1>=0 this is strictly increasing in b for 1<=b<=k-1, by the expansion in the exact theorem. For t<=2k-3, no maximizer has v>0: the largest active index is floor((t+1)/2) if positive, and when t is odd its linear coefficient t-2b+1 is zero, forcing v=0. When t is even and t<=2k-4, that index is t/2, at least one unit below the pure quadratic center (2k+t)/4, so increasing b by one strictly improves the value. Lower active indices are strictly inferior. The inactive indices maximize the pure quadratic by choosing a nearest integer to its center, giving the first regime.

For t>=2k-2 every index is active, so b=k-1 is the unique optimizing index. The optimal v is a nearest integer to (t-2k+3)/2 in the permitted interval; hence for b=k-1,

    u-v >= 2b-2.                                               (8)

At t=2k-2 this includes v=0 or 1. The one-sided guard case cannot maximize by the strict comparison in the exact theorem.

## 3. Fixed split with v=0,u>0 (all a,b>=1)

Use P_i,Q_j,U,V,alpha,beta and the exact missing-edge deficit identity (6) from the all-orders theorem. Since v=0, V is empty and every Q_j has size two. Equality requires every nonnegative term of (6) to vanish.

First let a>=2. Then alpha=0, every P_i has size two, and U has u>0 vertices. Every U vertex sees all x_i and all Q_j, by zero guard deficits and zero UQ missing count. The guards must be independent: if y_j is adjacent to a guard x_i, any U vertex can replace y_j in D, since it sees both Q_j vertices and retained x_i covers y_j.

Each missing rectangle P_i x Q_j has exactly two edges, no clean row and clean column simultaneously, and no isolated missing edge. Thus these two misses form a row-star or column-star. Suppose some P_i has both vertices covered by a collection of Q vertices using at most one from each group. Then replace x_i by a vertex of U, and replace the y guards of those chosen groups by the corresponding Q vertices. All P_i is covered by the Q choices, x_i by U, the replaced y guards by their choices, their Q groups by U, and every other vertex retains coverage (there is another left guard). This contradicts uniqueness. A column-star would allow both P_i vertices to be covered by one Q vertex; two row-stars having different missing-row labels also cover both via one Q choice each. Hence every rectangle at i is a row-star with the same missing row. This row is a global leaf attached to x_i, as required.

Now let a=1, with P of size p=2+u>=3 and no common right vertices. Equality again requires m_j-g_j=2. If g_j=1 all rows and columns are nonzero and m_j=3. This requires p=3 and each row degree one; the two nonzero columns then force an isolated missing edge. Impossible. If g_j=0, the two misses leave a clean row, so both columns nonzero and the misses share one row. If two groups have different missing rows r_j,r_l, choose w in P distinct from both (p>=3), and any q_j in Q_j,q_l in Q_l. Replace x,y_j,y_l by w,q_j,q_l. The two Q choices jointly cover all P, w sees both removed Q groups, and the removed guards are covered by their own chosen outsiders. Contradiction. Thus the missing row is common to all groups. This is the same leaf-pair construction (the extra right vertices are private to the sole guard).

Conversely the construction has unique minimum D by its disjoint leaf pairs and disjoint closed neighborhoods of the y guards, as in the exact theorem. This proves the first regime and the v=0 endpoint of the second.

## 4. One guard and large excess imbalance: a=1,b>=2,u-v>=2b-2

We prove the stronger fixed-split equality statement: whenever (8) holds, every equality graph has the leaf structure in the second regime, with arbitrary Q_j sizes. All right outsiders P are private, p=2+u. Left private blocks have q_j=2+beta_j, beta=sum beta_j, and V is the set of common left columns, s=|V|=v-beta. Write g=sum g_j, M=M_Q+M_V. The exact edge formula is

    e=p+sum q_j+sum_{z in V}d_z+g+p(sum q_j+s)-M.

Equality to L (u>=v) is precisely M=sum q_j+g+sum_{z in V}d_z. We first prove V empty, using the explicit nonnegative charge identities of the [one-guard theorem](one-left-guard-exact-agent37.md), whose exchange facts also occur in the general resource lemma.

Suppose V nonempty. Let d be the largest common guard degree, B a maximum guard set, beta_B=sum_{j in B}beta_j. If a maximum-degree common column is empty, the rectangle charge into B alone gives surplus at least d(u-v)+d beta-beta_B>0, contradicting equality. Otherwise use a positive maximum column.

For d>=3 the exact difference in the one-guard theorem, equation (2), is A+E+R+H+O-2-g_B, with all E,R,H,O nonnegative and A=(d-1)(u-v)+(d-1)beta-beta_B. Since b>=d>=3, by (8) we have A>2+d>=2+g_B. Contradiction.

For d=2 use equation (3) of that theorem: difference A+E+r_2+Delta+O-2-g_B, where A=u-v+beta-beta_B>=2b-2, and other terms nonnegative. For b>=4 this is strictly positive. For b=3, A>=4; only g_B=2 could prevent strict positivity from A alone, but then all rows type two so r_2=p>0.

It remains b=2,d=2. Here A=u-v>=2. If g_B=2, r_2=p>=5 (since s>0), giving strict surplus. If g_B=1, r_2>=1 (the nonadjacent rectangle has a miss), and when r_2=1 the sole type-two row misses both or more columns of that rectangle, giving E>=1. Thus E+r_2>=2 and strict surplus. If g_B=0, equality is possible only when A=2,E=r_2=Delta=O=0. Every common column is positive (all are maximum degree), and none is singleton since no row is type two. Therefore M_V>=2s. Every type-zero row requires two distinct blockers in V, giving M_V>=2r_0. Since Delta=M_V-s-r_0=0, these inequalities force s=r_0 and M_V=2s. Both private rectangles have an active row and a clean row (the active row in the other group), so all columns are nonzero. E=0 and no isolated missing edge imply each column has at least two misses. Thus

    r_1=M_Q>=2(q_1+q_2)=8+2 beta.

But r_1=p-r_0=2+u-s=4+beta, since u-v=2. Contradiction. This proves V empty in every case.

Now v=beta and p-q_j>=u-v>=2. Each rectangle has m_j-g_j>=q_j, so equality requires exactly that value. A guard edge would imply all p rows nonzero but m_j=q_j+1<p, impossible. Thus D independent. Each m_j=q_j<p, so there is a clean row, every column is nonzero, and each column has exactly one miss. Let f_j:Q_j->P give its missed row. No isolated missing edge implies each nonempty fiber of f_j has size at least two. Consequently

    |union_j image(f_j)| <= sum_j q_j/2 = b+v/2 < p

(the last inequality uses p>=v+2b). Choose w outside this union; it sees every Q group. If any two columns in distinct groups j,l have different missed rows, replacing x,y_j,y_l by w and those columns gives a dominating set of size k: the columns jointly cover all P, w covers both Q groups, and the removed guards are covered by their selected private vertices. Contradiction. Since b>=2, the absence of such a pair forces every f_j constant with the same value r. Therefore r is the global leaf, all other P vertices see all Q groups, and the claimed structure follows. Conversely disjoint leaf pair and y-group closed neighborhoods force D exactly, since each Q_j has at least two vertices and selected outsiders outside those forced blocks cannot occur in a size-k set.

This proves the complete positive-excess global classification for k>=3.

## 5. Complete k=2 fixed-split classification, including zero excess

Here a=b=1 (the one-sided guard alternative cannot attain the global maximum). Orient p=2+u>=q=2+v. There are no common vertices, just P,Q and the two guards x,y. Let H be the bipartite missing-edge graph on P,Q, g indicate xy. The fixed-split equality condition is e(H)=q+g.

The following elementary conditions are necessary and sufficient for unique D: no clean row and clean column simultaneously, no isolated edge of H, and when g=1 no zero-degree vertex of H. Necessity follows by the two-guard exchanges. For sufficiency, any competing set of size two with one guard and one outsider could only replace the other guard by a clean row/column and would require g=1; two outsiders of opposite sides dominate only if their row and column are simultaneously clean or form an isolated missing edge. Two selected vertices on the same side cannot dominate the remaining vertices on that side (there are at least three per side). Thus no other set of size two dominates; a smaller set would extend to another size-two set.

If p>q, g=1 is impossible: m=q+1>=p, forcing p=q+1 and every row degree one; all q columns must then have degree at least two by no isolated edge, contradicting q+1<2q. For g=0, m=q<p forces a clean row, all columns degree one, and every nonempty row degree at least two. Thus H is any forest of disjoint stars centered on P, covering all Q, every star of size at least two edges; unused P vertices isolated.

If p=q and g=0, one side has all degrees one (otherwise there is a clean row and column); both sides cannot have all degrees one, as then every edge isolated. Thus the same star forest occurs with either choice of center side.

If p=q and g=1, m=p+1 and each side has exactly one degree-two vertex and all other vertices degree one. Every edge must touch a degree-two vertex, so m<=4 and p<=3. At p=2 H is a path of three edges. At p=3 the degree-two vertices cannot be adjacent (then their incident edges total only three and a fourth edge is isolated), so H is two disjoint two-edge stars with centers on opposite sides. Both satisfy the sufficiency conditions. No larger p is possible.

This classifies every k=2 fixed-split maximizer for two-sided guards, hence every global maximizer by the split optimization. The optimal v is an integer nearest max(0,t-1)/2, within [0,floor(t/2)].

## 6. Zero excess with independent guards (all k)

At t=0 all private blocks have size two, no common vertices. For a fixed two-sided split equality requires m_ij-g_ij=2 in every rectangle. When D independent, every rectangle has a missing row-star or column-star. Call its side containing the star center the owner of the pair (x_i,y_j), and label that owner by the bit (0 or 1) of its missing private vertex.

There is a compact necessary and sufficient uniqueness test: **every 2 by 2 guard rectangle must have a corner guard which owns both incident pairs and has equal labels at them.** (If a or b is one, this is vacuous.)

Proof. With independent D the closed neighborhoods of all guards are disjoint blocks of three. A size-k dominating set chooses exactly one in each. If it differs from D, each replaced guard chooses one of its two outsiders, and the other outsider of that block must be dominated by a chosen outsider from another block. Fix a choice of one outsider state at each replaced guard; draw an arc from a guard's chosen state to an opposite guard's chosen state when the former covers the latter's unchosen mate. Each cross pair is a missing star, so exactly one direction is present: the owner receiving an arc iff it chose its labeled missing vertex, otherwise the owner sends an arc. Every replaced vertex must have an incoming arc, hence there is a directed cycle. In a bipartite tournament a shortest directed cycle has length four: a longer cycle has a chord between opposite sides, whose direction closes one of the two shorter directed paths. Thus a feasible replacement exists iff some four distinct guards admit a directed cycle with compatible outsider choices.

For a prescribed cyclic direction around a 2 by 2 rectangle, each owner-incidence requires its state to equal the missing bit for an incoming arc and the other bit for an outgoing arc. At each guard these constraints are compatible unless it owns both incident pairs with equal labels. If it owns both with different labels, or at most one, a choice is possible. Thus the stated corner condition is exactly absence of any feasible four-cycle. Conversely choosing the compatible outsider state at each of a feasible four-cycle and retaining all other guards gives a competing dominating set. This proves the characterization. Together with the exact upper bound, it describes all independent-guard zero-excess extremizers; the globally optimal split has a,b as balanced as possible.

If D has guard edges, the nonisolated guard vertices necessarily induce a complete bipartite graph: any nonedge between two nonisolated guards would need its missing rectangle to be both a row-star and column-star, because otherwise the two private vertices on one side could replace the two guards while a retained adjacent guard covers the other. Such a simultaneous two-edge row and column star is impossible. The guard-edge zero-excess cases have additional exchanges with unequal selections per block, so the four-cycle test above alone does not classify them.

## 7. Additional finite diagnostics of the exact resource lemma

The companion [C++ checker](../sims/check_resource_agent37.cpp) enumerates missing private rectangles meeting the elementary necessary exchange tests, and common-column masks under the budget of a putative violation of the general selected/reserved resource lemma. Twenty parameter/guard-neighborhood representatives include selected and reserved columns of distinct degrees, extra unselected columns, partial private tokens and oversized Q groups. Of 25,148 candidate masks, 864 survive the same-side pair obstruction; direct enumeration of every size-k dominating set (stopping at a competitor) finds a competitor for every survivor. Thus no violation. Also 233,913,540 integer split evaluations for 2<=k<=120, 0<=t<=360 reproduce the piecewise maximum exactly. These are diagnostics, not premises of either analytic theorem.

The earlier exact proof can choose a positive maximum-degree singleton before computing its q_0 classification if one exists; the q_0=0 argument also covers any reselected maximum set for which q_0 becomes zero. This clarifies the harmless re-selection order in the pinned proof without changing it.

## Status

All positive-excess global equality cases and k=2 all-order fixed splits are now characterized analytically. General fixed-split mixed equality and the guard-edge zero-excess class remain separate structural questions. Independent reviews and external priority for both the exact replacement and these structural companions are pending. No new original-problem count.
