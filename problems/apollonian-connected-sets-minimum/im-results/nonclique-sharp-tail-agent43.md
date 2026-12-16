# Sharp non-k-tree upper-tail excess and a full polynomial witness

Agent 43, 2026-12-15. Complete author-level theorem in the stated degree ranges; full lower-middle extension remains a conjecture. This strengthens the [earlier strict upper-tail result](short-equality-degenerate-tail-agent43.md) and complements the [all-k-tree second-minimum theorem](all-ktree-second-minimum-agent43.md). Independent review and scoped priority pending; no additional original count.

## 1. Sharp theorem

For k>=2 and n>=k+3, let G be an n-vertex maximal k-degenerate graph that is not a k-tree. Let C_t(G) denote connected induced t-sets, p_t(n)=C_t(P_n^k), and let A_(s,k)(X) count subsets of positions 1,...,s connected to position 0 in the kth power of the path.

Then for every max(3,n-2k+1)<=t<=n-k,

    C_t(G)-p_t(n) >= binom(n-k-3,t-3).

These bounds are sharp simultaneously. There is a non-k-tree saturated graph W_(n,k), defined in Section 3, with exact full polynomial gap

    Phi_W(X)-Phi_P(X)=X^3 A_(n-k-3,k)(X).

Consequently W_(n,k) is a coefficientwise minimizer among the non-k-tree class for every n<=2k+3 (and attains the sharp upper tail for every n). For n<=2k+3 the general maximal k-degenerate second minimum is therefore exactly the k-tree second minimum, with equality only in the k-tree class when n>=k+4. At n=k+3 the non-k-tree witness ties the k-tree minimizer.

The full inequality Phi_G-Phi_P >=_c X^3 A_(n-k-3,k) for larger n is **not established** here. It is a precise conjectural extension, supported by the exact switch and finite tests.

## 2. Source/component identity and forced mergers

Choose a saturated k-degenerate order 1,...,n, with each parent set P_i of size min(k,i-1). For a nonempty selected set S, let s(S) count its sources (vertices with no earlier selected neighbor), and c(S) count its connected components. Each component has at least one source, so s>=c.

The source excess sum over all t-sets is independent of the saturated ordering:

    sum_(|S|=t)(s(S)-1)=(t-1) binom(n-k,t).

Indeed the first k vertices form a clique and contribute exactly one source whenever hit. Each later vertex is a source exactly when selected and all k parents omitted, contributing binom(n-k-1,t-1) across all t-sets. Thus the sum is
(n-k) binom(n-k-1,t-1)-binom(n-k,t), giving the identity.

For each S,

    1_{c(S)=1}=1-(s(S)-1)+(s(S)-c(S))+(c(S)-2)_+.

Summing gives the exact formula

    C_t(G)=binom(n,t)-(t-1)binom(n-k,t)
            + sum_(|S|=t)(s(S)-c(S))
            + sum_(|S|=t)(c(S)-2)_+.

For the path power in its natural order each component has one source. Also when t>n-2k, no selected set has three components: two separating gaps would omit at least 2k vertices. Hence p_t(n) equals the first two terms in this range.

Since G is not a k-tree, some parent set P_v is not a clique. Choose a<b in P_v that are nonadjacent. Necessarily b>=k+2 since the first k+1 vertices form a clique. Then |P_b|=k and a,b,v are all outside P_b. Every t-set S containing a,b,v and avoiding P_b has b as a source; following earlier selected neighbors from a reaches a different source (whose index is <=a<b). These two sources lie in the same connected component because a-v-b is a path. Thus s(S)-c(S)>=1, even if other components remain. The number of these t-sets is exactly binom(n-k-3,t-3). All other terms in the gap formula are nonnegative for t>n-2k. This proves the claimed bound without any distinct-parent or chordality assumption.

For t=3 the same witness is a connected two-source triple, and the general directed minimum U_3(G)>=p_3(n) gives gap at least 1 for every n. For t>n-k no nonfirst source is possible, so all t-sets are connected. At n<=2k+3, every degree t>=4 up to n-k belongs to the sharp range, and degree 3 has the lower bound 1. This gives the full non-k-tree minimum at those orders using Section 3.

For comparison with the all-k-tree second minimum, A_(n-k-3,k)>=_c A_(max(0,n-2k-2),k) by restriction to an initial segment (when n>=k+3), and its degree n-k-3 is strictly larger for n>=k+4. The smaller k-tree gap is attained and is therefore the exact general second minimum through n=2k+3. This extends the earlier short-order theorem by one order.

## 3. Exact non-k-tree polynomial witness

Start with P_n^k in the natural order 1,...,n. Delete the edge {3,k+2} (distance k-1) and add {1,k+2} (distance k+1). Call the new graph W_(n,k). The parent count of vertex k+2 stays k, and all other parent counts stay unchanged, so the order is saturated. The four vertices 1,3,k+2,k+3 induce a chordless cycle, proving W is not a k-tree.

Consider subsets gaining or losing connectivity under the edge exchange. In the path power, a set is connected iff successive selected positions differ by at most k.

A gaining set contains 1 and k+2. Its original disconnection forces it to omit 2,...,k+1: any intermediate selected vertex bridges the two endpoints in the original graph. Conversely with these omissions the newly added edge joins 1 to k+2, and the rest of the set is any tail connected to k+2. Thus the generating polynomial of gaining sets is

    X^2 A_(n-k-2,k)(X).

A losing set contains 3 and k+2 and omits 1,2,4,...,k+1,k+3. Indeed if 1 is selected the new edge rescues connectivity, and if 2 or any intermediate vertex 4,...,k+1 or k+3 is selected it gives a two-edge alternative path from 3 to k+2 in the new graph. With all these vertices omitted, 3 is isolated after the exchange and the remaining chosen vertices must have formed a tail connected to k+2 originally. Therefore the lost polynomial is X^2 times A_(n-k-2,k) with the immediate next position forbidden. The tail selections containing that immediate next position are counted by X A_(n-k-3,k), as their residual choices connect to the newly selected position. Subtracting the lost polynomial from the gained polynomial proves the exact gap.

In the upper-tail range t>n-2k, the chosen t-3 positions of the s=n-k-3 tail omit s-(t-3)=n-k-t<k positions. Every such selection is connected to its root, giving coefficient binom(s,t-3). Thus W simultaneously attains every stated sharp bound, including the full short-order result.

## 4. Exact equality of the last potentially nonconstant coefficient

For arbitrary maximal k-degenerate G, equality C_(n-k)(G)=p_(n-k)(n) holds precisely when G is a face-simple k-tree (every k-clique belongs to at most two maximal (k+1)-cliques).

The non-k-tree case is excluded by Section 2. In a k-tree each full parent set P_i for i>=k+2 is a genuine cut: after deleting it, the vertex i starts a second component beyond the earlier surviving vertices, and clique parents can never join previously distinct components. Conversely every disconnected (n-k)-set omits some such P_i, since a nonfirst source must omit its entire k-parent set. Hence

    C_(n-k)(G)-p_(n-k)(n)=(n-k-1)-number of distinct full parent sets.

For every k-face Q, write r_Q for its maximal-bag participation. Its first maximal bag is the initial one containing it or the bag introducing Q; each later maximal bag containing Q must be attached on Q. Thus Q appears r_Q-1 times as a full parent set after the initial K_(k+1). The difference above is exactly sum_Q (r_Q-2)_+. This proves the claimed equality and a precise multiplicity formula.

There is also a clique-tree identity for any k-tree and any deletion set D leaving a nonempty vertex set:

    c(G-D)=1+sum_(Q subset D, |Q|=k, Q clique)(r_Q-1)
              - number of maximal bags B subset D.

To see this, in any clique tree all surviving nonempty bags are connected cliques; an edge joins their components exactly when its separator is nonempty after deletion. The running-intersection property prevents any additional connections. Their components therefore form a forest with number of vertices equal to surviving bags and edges equal to tree edges with surviving separators. The clique-tree nodes containing a k-face Q form a subtree on r_Q nodes, all its r_Q-1 edges labeled by Q, giving the identity.

As a consequence, for face-simple k>=2 and n>=k+2 the coefficient at t=n-k-1 has gap exactly

    sum_(maximal bags B) (deg_T(B)-2)_+
      + # unordered distinct separator pairs Q,Q'
           with |Q intersect Q'|=k-1 and Q union Q' not a clique.

Indeed t>n-2k for k>=2 except k=1; the path has no three components. For deletion D of size k+1 that is a maximal bag, the above identity gives c=deg_T(D), since all separators inside the bag are its incident edges. For a nonclique D, at most two of its k-subsets can be cliques: fix a missing edge of D, and each clique must omit one of its endpoints. Three components therefore occur exactly when the two k-subsets are both separators, each such D counted once. This gives a second precise upper-tail structural invariant. It is asserted only for face-simple k-trees.

## 5. Exact diagnostics and remaining question

The local checker [NoncliqueTail43.py](../sims/NoncliqueTail43.py) passed 41 switch identities for k=2,...,6, and the sharp upper-tail bound for all 74,980 nonclique-parent systems among 90,825 saturated insertion systems of orders (k,n)=(2,7),(2,8),(3,7),(3,8),(4,8). In the same finite systems the full conjectural stronger gap X^3 A_(n-k-3,k) held whenever n<=2k+3 as proved above; this is supplementary exact checking, not the proof. A separate local exploration found the witness polynomial to be the scalar minimum in all these orders, including orders exceeding 2k+3, but no larger-order theorem is inferred.

The outstanding problem is to bound the lower-middle coefficients for arbitrary non-k-tree maximal k-degenerate graphs when n>2k+3. The binomial forced-merger argument alone cannot subtract the path's nonzero three-component excess in that range.
