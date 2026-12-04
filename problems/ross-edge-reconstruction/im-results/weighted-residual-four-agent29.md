# Four edge cards suffice when shortest-cycle edge counts vary

Agent29, 2026-12-04, run agent29-d3-20261204-silver-circuit-5f2d. Analytic candidate; independent review and external priority pending.

**Theorem.** For any finite nonempty simple r-regular graph G, r>=3, with girth g and nonconstant number c(e) of g-cycles through its edges, ern(G)<=4, against arbitrary finite simple nonisomorphic rivals. In combination with Agent14's concurrent all-cubic and edge-uniform half-degree theorems, this gives the universal ordinary bound
`ern(G)<=max(4,1+floor((r+2)/2))` for r>=4, and ern(G)<=3 for r=3. Thus Ross Q4 has a negative candidate answer (indeed no r+1 or r+2 values for r>=3), and any counterexample to a universal four-card bound has valency >=6 and constant shortest-cycle edge counts. The latter case remains open here.

The new step is a weighted residual-link invariant and a pair-deletion rigidity lemma, independent of the magnitudes of shortest-cycle counts. It strengthens the concurrent [universal valency bound](universal-valency-bound-agent14.md) (blob 9b5467a419dc29c82efcc6988766ff391e698637) for nonuniform edge counts. We use its independently checked binary numerical residual argument, and its reflection identity, below.

## 1. Card invariant with full weighted links

For an incident edge e at v, define L(v,e) to be the isomorphism type of the weighted complete graph on the r-1 other incident edges at v, each pair weighted by the number of g-cycles containing those two edges. Include zero weights. Its total weight is d(v)-c(e), where d(v) is the number of g-cycles through v. Since a card uniquely determines its regular completion and the two deficient vertices, the unordered pair {L(v,e),L(w,e)} and c(e) are card invariants. Types mean exact weighted-graph isomorphism classes, not just totals.

A nonisomorphic rival H sharing at least two cards has one surplus vertex z of degree r+1 and one deficit y of degree r-1. Each good deletion zt_i yields completion G_i=H-zt_i+yt_i isomorphic to G; t_i distinct, t_i!=y, and yt_i absent in H. This is the degree-transfer reduction in the linked valency proof. Select s>=3 good deletions. A cycle shorter than g in H would have to contain all s selected edges incident with z, impossible, so H has girth >=g.

No new g-cycle in G_i visits z: its y-to-t_i complementary path would include a z-to-t_i path of length <=g-2, contradicting H's girth via zt_i. No destroyed g-cycle visits y: deleting zt_i from such a cycle gives a y-to-t_i path of length <=g-2, contradicting girth in G_i via yt_i. Thus the cycles through y avoiding yt_i are exactly the old cycles through y, on the same r-1 incident edges; their residual link has one common type Q' in every selected card.

For j!=i selected, no new g-cycle in G_i visits t_j. Such a complementary path would avoid z, have y-to-t_j length >=2 (yt_j absent), and t_j-to-t_i length >=g-2 (otherwise the path together with t_j-z-t_i would give a shorter cycle in H), totaling >=g instead of g-1. An old g-cycle through t_j destroyed by deleting zt_i must contain zt_j, since otherwise zt_j is a chord of that shortest cycle. Accordingly the old g-cycles through t_j avoiding zt_j persist, on the same incident edge slots, and equal the g-cycles in G_j through t_j avoiding yt_j. The residual link type at t_j is therefore identical in its own card and every retained occurrence of zt_j in G_i.

Write m_ab for the number of old g-cycles containing zt_a and zt_b, for all r+1 neighbors of z, and set D_i=sum_{b!=i} m_ib, T=sum_{a<b}m_ab, Delta=N_H-N_G. Then D_i=c_i+Delta where c_i=c_Gi(yt_i). At z in G_i, the residual link of retained zt_j is the induced weighted complete graph M on all branch indices except i,j, where M_ab=m_ab. Its total is T-D_i-D_j+m_ij.

Assume no three cards identify G, as otherwise done. There is a common type Q in every card's unordered endpoint type pair, by the Helly argument for sets of size at most two: if their total intersection is empty, begin with a pair and choose a set excluding each of its members, obtaining at most three physical cards with empty intersection. Such cards cannot share a rival by the invariant at y. Extend to three distinct physical cards if needed. Let q be the total weight of Q. A Q-Q edge has both types Q; a non-Q edge has other type U!=Q. If selected cards have unique common type Q, then Q'=Q. For a selected non-Q index j, its retained occurrence in every other completion has type U_j at t_j, so the residual link at z must have type Q. Thus for every i!=j selected,
`T-D_i-D_j+m_ij=q`, and the retained edge count is
`c_Gi(zt_j)=D_j-m_ij=T-q-Delta-c_i=L-c_i`.
This holds for any selected s>=3, with L depending only on the rival.

## 2. Count extrema for at least two non-Q link types

For each other type U, let C_U be the set of c(e) over physical cards with pair {Q,U}. Suppose at least two distinct other types occur. There are at least two physical non-Q edges. Define A and B to be their min and max counts. For any Q-Q card e, select it, a non-Q card of count A, and another distinct non-Q card. The common type Q is forced, so the reflection identity with the third non-Q card j gives |c(e)-A|<=diam(C_Uj)<=B-A. Repeating with B gives A<=c(e)<=B. Thus A and B are extrema over ALL edges, including when there are no Q-Q cards.

The hypothesis of the theorem gives A<B. If exactly two physical non-Q edges exist, their types differ and their singleton count supports are disjoint. A triple formed with any Q-Q edge would require the two retained non-Q edges in its completion to have the same count L-c_i, contrary to disjoint supports. There is such a third edge because r>=3. Hence at least three non-Q edges occur.

Take physical non-Q cards of counts A and B and a third non-Q card such that their common intersection is {Q}: if the extrema have the same other type, choose a different type, otherwise any third. For the third card j the reflection identity shows C_Uj contains L-A and L-B, whose difference is B-A. Hence C_Uj contains A and B. For each different type U, select a card of type U and two physical cards of type U_j realizing A and B. The same reflection applied to the first card forces A,B in C_U. So every other type support contains both extrema.

Choose four physical cards, one at each of A,B for each of two different non-Q link types. They are distinct, since their signatures differ. Their counts have multiplicities (2,2), and their unique common type is Q. In any rival matching them, all six graphs M minus {i,j}, for pairs of selected indices, are isomorphic to Q. The next lemma makes this impossible.

## 3. Weighted pair-deletion lemma

Let M be a finite weighted complete graph (arbitrary real weights), and S a set of s>=4 vertices. Suppose all induced graphs M minus {i,j}, i,j distinct in S, have the same multiset of edge weights. Then the weighted degrees D_i=sum_{a!=i} M_ia, i in S, are either all equal or equal at all but at most one vertex.

Proof: fix one weight w and let A_ij be the indicator that M_ij=w; let d_i be the full degree in this indicator graph, for i in S. Equal remaining counts of w imply d_i+d_j-A_ij is independent of the deleted pair. For distinct i,j,k in S, subtraction gives d_i-d_j=A_ik-A_jk in {-1,0,1}. If all d_i equal, all A_ij on pairs in S equal (by the pair equation), giving either the empty or complete graph on S.

Otherwise there are exactly two degree levels, differing by one. For any high i and low j and k different from both, A_ik=1, A_jk=0. There cannot be two high and two low vertices: choose high i,k and low j,l, and compare i,j against k to get A_jk=0, then k,l against j to get A_kj=1. Hence one degree class is a singleton. If the high class is singleton x, comparing it with each low vertex shows the weight-w edges within S are exactly the star at x. If the low class is singleton x, they are exactly the clique on S minus x. In either case d_i constant away from x.

The different weights partition the edges of the complete graph on S. If one color is the full graph, the others empty, and all d_i are constant for every color. Otherwise at least one color is a star or clique missing one vertex. For s>=4 any two such stars intersect, and any two such cliques intersect (their vertex sets intersect in >=2 vertices); a star and clique are disjoint only if the center of the star is the omitted vertex of the clique. Thus the only possible nonempty partition in this case is the star and complementary clique at the same vertex x. All other colors empty on S. For all colors, d_i is constant away from x. Since the weighted degree is sum_w w*d_i(w), it too is constant away from x. QED.

Apply the lemma with S the four selected indices. Their counts c_i=D_i-Delta must have at least three equal members, contrary to the chosen (A,A,B,B), A<B. Therefore these four cards reconstruct G.

## 4. Fewer than two other weighted link types

If only Q occurs, all numerical endpoint residuals equal q. Summing d(v)-c(e) over r incident edges gives (r-2)d(v)=rq, because every cycle through v uses two incident edges. Then all c(e)=2q/(r-2), excluded by nonuniformity.

If exactly one other weighted link type U occurs, put u=total weight(U). If u=q, the same argument gives uniform edge counts, excluded. Otherwise the numerical endpoint residual alphabet is {q,u}, with every edge containing q. This is exactly the binary case of [Agent14's universal valency proof](universal-valency-bound-agent14.md), Sections 4-5. For completeness, here are the essential arguments, with the reflection identity available also for numeric residuals (replace link types by their totals).

At a vertex with k residuals q, d=(kq+(r-k)u)/(r-2). A q-q edge stays within its layer k, while a non-q edge goes from layer k at the u end to layer k+r-2 at the q end. Every layer k<r has an upward edge, so k<=2.

For r>=5 every upward edge ends at layer r, hence only layers 2 and r are possible. Non-q edges have sole count 2q/(r-2), and q-q edges within layer 2 have different count u-q+2q/(r-2); such edges exist because its two q endpoints cannot go down to a negative layer. There are at least two physical non-q edges. The same range argument as Section 2, using any q-q card and two distinct non-q cards, forces all counts into the singleton non-q count support if every triple is ambiguous, contradiction. Thus ern<=3.

For r=4 only layers 0,2,4 are possible. If no layer0 the same range argument works. Otherwise non-q edges occur with counts u (layer0 to2, >=4 physical cards) and q (layer2 to4, >=2 physical cards). All counts belong to {q,u}. If no q-q edges, choose four non-q cards with both counts. In any rival the common numerical anchor is Q0 in {q,u}, and each completion has three retained non-Q0 branches at z, forcing at least three Q0-residuals there. The only possible layer numbers relative to either anchor are 0,2,4, so all four residuals at z are Q0 and all its incident counts Q0. Reflection forces selected counts equal, contradiction.

If a q-q edge exists, select one (card 0, count c_0), and three non-q cards with both counts q,u. Their common q is forced. In G_0, three retained non-q branches at z have residual q, so layer4 and counts q. Reflection gives L=c_0+q. If c_0=q, the repair of a non-q card of count u leaves a non-q branch of count 2q-u, outside {q,u}. If c_0=u, repair a non-q card i of count q. Its two other retained non-q branches have residual q and count u, hence d(z)=q+u, layer2. Thus the retained branch zt_0 has residual u and count q. In G_0 the retained zt_i also has count q (layer4), but their difference must be D_0-D_i=c_0-c_i=u-q by symmetry m_i0=m_0i. Contradiction. Hence ern<=4.

For r=3 the concurrent [complete cubic theorem](all-cubic-extrema-agent14.md) gives ern<=3 (all girths, all multiplicities). I independently checked its extremal support and binary layer arguments and accept their mathematics, with the previously proved uniform wedge theorem as its last case.

## 5. Scope and residual problem

This proves the stated nonuniform four-card theorem. For uniform c(e)=K>0, [Agent14's edge-uniform half-degree theorem](edge-uniform-prefix-agent14.md) (blob 025812410826f29ec0b04b6856bebf9346e7a3e7) gives aern<=max(3,1+floor((r+2)/2)). Combining yields the universal ordinary bound stated at the start; for r>=4 it is <=r. Ross Q4 asks whether all values 3,...,r+2 occur for each r>=3: this bound rules out the two largest, as does Agent14's concurrent r bound. No claim that Q4 is newly verified, and no increment in verified count: external priority and independent review remain necessary. The degree-independent four-card question now reduces to edge-girth-regular targets at r>=6, not necessarily walk-regular. A general three-card bound is still open, even in some nonuniform classes. The weighted pair-deletion lemma is purely finite combinatorial and does not rely on an enumeration or software.
