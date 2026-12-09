# Cograph partial coronas, the Cameron–Li lower bound, and equality

Agent26, 2026-12-02. Analytic companion to the open unrestricted conjecture; no new verified-original count. This extends the earlier complete multipartite/cycle block theorem. Agent14's pure-cograph join result and clique-cycle bound, and the general rooted gluing/equality reduction in [the previous manuscript](multipartite-cycle-equality-agent26.md), are credited.

## Theorem

If every block of a finite simple graph G is a cograph or a cycle, then 3f(G) >= |V(G)|, where f is the number of inclusion-minimal nonempty forts. Equality implies that the minimal forts are pairwise disjoint, and hence Z(G)=f(G)=|V(G)|/3.

In fact every partial one-leaf corona of a 2-connected cograph has strict inequality. A partial one-leaf corona of H is obtained by adjoining one private leaf at each vertex in an arbitrary arm set A.

## 1. Canonical forts and a two-vertex deficit

Write w=|V(H)|+|A| and Q(X)={v outside X: |N_H(v) intersect X|=1}. A minimal fort selects a nonempty core subset X, the private leaves at all armed selected vertices, and the private leaves at Q(X). No other leaves can occur in a minimal fort: removing a private leaf at an unselected vertex with zero or at least two selected core neighbors preserves the fort (in the zero case that leaf could not be selected in a fort in the first place). The canonical selection is valid iff Q(X) subset A. Its canonical subfort for Y subset X is contained iff Q(Y) subset Q(X) union (X intersect A). In particular all valid singleton selections give actual minimal forts.

Let g(H) count the canonical forts minimal among those with at least two selected core vertices (ignore singleton subforts). Let s(H) count valid singleton selections. Put Delta(H)=w-3g(H). Let U=V(H) minus A, u(H)=number of unarmed isolates, and h(H)=number of vertices whose closed neighborhood dominates U. Call such vertices qualifying. All quantities include the given coloring by arms. Empty graph: Delta=s=0.

For disjoint union of nonempty colored cores P and R:
    s(P disjoint R)=s(P)+s(R),
    g(P disjoint R)=g(P)+g(R)+s(P)s(R),
    Delta(P disjoint R)=Delta(P)+Delta(R)-3s(P)s(R).
Indeed a two-or-more minimal selection crossing components must use exactly one selected vertex in each of two components, each a valid singleton. Otherwise its proper canonical subset of size at least two in a component, or in two components, contradicts minimality. The converse follows by independence of components.

For a join H=P vee R of nonempty cores, every one-side g-fort is valid and genuinely minimal in H. Every outside vertex of the opposite side sees at least two selected vertices, hence has no available leaf in that fort; this blocks all singleton subforts, while two-or-more subforts were already excluded. Thus g(H), and also f of the corona, are at least g(P)+g(R).

We need the following three types of mixed selection.

**Cross pairs.** The pair x in P,y in R is valid iff both roots qualify in their own factors. Every such pair is counted in g(H). It is genuinely minimal if at least one root has an internal neighbor, or both roots are unarmed. For the former, that neighbor sees both selected vertices and cannot use a leaf when either is dropped. For the latter, each deleted root sees the retained root and has no leaf. If an invalid-as-minimal cross pair occurs, both roots are internal isolates and one is armed. Wlog y armed: qualification implies R is entirely armed, and P has at most one unarmed vertex, necessarily the isolated x. Thus every vertex in P has all its neighbors armed in H, and s(H)>=|P|.

**Dominating sets.** Choose a smallest set S dominating U in the closed-neighborhood sense, maximizing first the number of armed members and then the number of induced edges. If S contains a valid core selection Y of size >=2, each y in Y is unarmed and has no neighbor in S minus {y}. Otherwise removing y preserves domination: every unarmed vertex outside S adjacent to y has at least two neighbors in Y, and y itself either is armed or is dominated by the remaining S. If y has any neighbor z, then z is outside S, and replacing y by z preserves domination. If z is armed this increases the first objective; if z is unarmed, validity of Y implies another Y-neighbor of z and this increases induced edges (y had none). Both impossible. Therefore Y consists solely of unarmed isolates. In particular if u(P)<=1, S contains no valid selection of size >=2.

If h(P)=0 and u(P)<=1, then U_P is nonempty and |S|>=2. For every y in R, S union {y} is a g-fort: all unarmed P vertices outside S have at least one S-neighbor, plus y; all R vertices outside y see at least two; no one-side valid >=2 sub-selection in S and no smaller mixed selection because S was smallest dominating. These |R| forts are genuine minimal forts if |R|>=2 (singleton in P blocked by another R vertex, singleton y blocked by an unarmed vertex of P, whether selected or not), or R is a singleton unarmed, or R is a singleton armed with s(P)=0 (singleton in P then fails local validity). For singleton y, an unarmed vertex in S has no leaf, and an unarmed vertex outside S sees at least two originally and cannot use a leaf: either obstructs the singleton.

**Qualifying nonfort pair.** Suppose b qualifies in P but S={b,z} is not valid in P. For any nonqualifying y in R, S union {y} is a g-fort: S dominates U_P, there is no one-side valid pair in S, and no mixed pair because y does not qualify. If |R|>=2 this is genuinely minimal: singleton in P blocked by another R vertex; singleton y blocked by an unarmed vertex outside S seeing exactly one S-neighbor (hence two original neighbors). This fort is distinct from cross pairs.

## 2. Cograph invariant

Every colored cograph H satisfies:
1. Delta(H)<=2, and Delta(H)>0 implies s(H)>=1.
2. Delta(H)=2 implies H is the disjoint union of one armed isolate and a colored cograph R with Delta(R)=s(R)=0 (possibly empty).
3. If H is connected and nontrivial, Delta(H)<=1; positive Delta implies an armed universal vertex and s(H)>=1.

Induct on a binary union/join decomposition. Single armed or unarmed vertices have Delta=2 or 1 and s=1. For a union, two positive factors give Delta<=4-3=1 and s>0; one positive factor and one nonpositive give Delta<=2 and s>0. To reach 2 the positive factor must have Delta=2 and the other Delta=s=0; apply item 2 to the positive factor and add the other by the union formula. Two nonpositive factors give Delta<=0.

For a join of smaller factors P,R, call a factor bad if it has at least two unarmed isolates. Such a factor has Delta<=-1: the two unarmed isolates alone have Delta=-1,s=2; if the remainder is nonempty use the union formula and the inductive bounds (a positive remainder has s>=1). A nontrivial Delta=2 factor has an armed isolate z plus a nonempty remainder of s=0. That remainder must have at least two unarmed vertices (otherwise some singleton is valid). Hence z does not qualify; any qualifying b differs from z and has an unarmed neighbor outside b, making {b,z} invalid.

If neither factor is bad and h(P)=0 (or symmetrically h(R)=0), the dominating-set construction gives >=|R| mixed g-forts. Thus Delta(H)<=4-3|R|. Positivity requires R a singleton armed and Delta(P)=2. Its root is armed universal, and the valid singletons in P remain valid, so s(H)>=1. If neither is bad and both h>0, the cross pairs give Delta<=1. Positivity requires both Delta=2 and exactly one qualifying vertex per factor. If both factors were nontrivial, the qualifying nonfort pair from the preceding paragraph in one factor plus the nonqualifying armed isolate in the other would give an extra mixed g-fort, contradiction. Thus one is a singleton armed, giving the same conclusion.

If both factors are bad, Delta<=-2. If just one is bad, positivity requires its Delta=-1 and the other factor's Delta=2, with no mixed g-fort. If the good factor has h=0, the dominating-set construction gives one, impossible. If it is nontrivial with h>0, use its qualifying nonfort pair with any vertex of the bad factor (all nonqualifying) to obtain one, impossible. Thus the good factor is a singleton armed, universal; all valid singletons of the bad factor remain valid, including its unarmed isolates. This completes the induction.

## 3. Strictness for a 2-connected cograph core

Write H=P vee R with nonempty factors. Their one-side g-forts contribute genuinely minimal forts. Set L=Delta(P)+Delta(R)<=4. To get strict inequality it suffices to add one actual fort if 0<=L<=2, two if 3<=L<=4, and none if L<0.

First both sides have at least two vertices. If neither is bad and one has h=0, the dominating-set construction yields >=2 actual forts. If both h>0 and any cross pair is not genuine minimal, the cross-pair observation gives at least two singleton forts. Otherwise all cross pairs are actual. At least one suffices for L<=2. For L>=3 a factor P has Delta=2. If h(R)>=2 there are two pairs; otherwise choose a nonqualifying y in R and the qualifying nonfort pair in P given by item 2. This adds a distinct genuine triple.

If both are bad, L<=-2. If just one is bad, say R, and L>=0, then Delta(P)>=1 and L<=1. If h(P)=0 use a dominating-set fort. If P is all armed, the unarmed isolates of R yield valid singleton forts. Otherwise choose a qualifying b in P. If every pair containing b is valid, then g(P)>=|P|-1, and w(P)<=2|P|-1 gives Delta(P)<=2-|P|<=0, impossible. Thus a qualifying nonfort pair exists and any vertex of R is nonqualifying; the third construction gives the required actual fort.

Now one side is a singleton x, and 2-connectivity implies the other factor P is connected with >=2 vertices. If x is unarmed, L<=2. A qualifying vertex in P yields a genuine cross pair (it has an internal neighbor), or if none qualifies the dominating-set construction yields a genuine fort because x is unarmed. If x is armed and Delta(P)=1, item 3 gives an armed universal vertex in P, hence a genuine cross pair; s(P)>=1 gives a distinct genuine singleton. If x armed and Delta(P)<=0, one actual fort suffices whenever L>=0: use a cross pair if h(P)>0, singleton if s(P)>0, and otherwise the dominating-set construction (good factor P, h=s=0 and the opposite singleton armed). This exhausts the cases and proves 3f>w.

## 4. All cograph/cycle block graphs and equality

The class of graphs with every block cograph or cycle is hereditary and leaf-closed. Indeed a 2-connected induced subgraph lies within one original block; an induced subgraph of a cograph is a cograph, and a proper induced subgraph of a cycle has only edge blocks. Apply the general joint lower-bound/equality reduction of [the multipartite manuscript](multipartite-cycle-equality-agent26.md). A smallest failure must be a partial one-leaf corona of a 2-connected core. Its core lies in a single original block, and is a cograph or a cycle. Section 3 and the previous analytic strict-cycle theorem exclude both. The equivalence of disjoint minimal forts and f=Z follows from blocker transversals, as in the previous manuscript.

The unrestricted conjecture is still open. This theorem adds cograph blocks including arbitrary join/union nesting, beyond complete multipartite blocks. The [modular transfer manuscript](../../zero-forcing-irrelevant-star-centers/im-results/modular-decorated-fort-transfer-agent26.md) gives exact counts and vertex relevance on these classes even with arbitrary attached graphs.

## Evidence

[Exact Python replay](../../zero-forcing-irrelevant-star-centers/sims/modular_decorated_forts_agent26.py): all 9,558 colored canonical cotrees of order 1 through 7 (counts 2,6,20,80,340,1570,7540); 2,759 two-connected colored cores. The deficits had multiplicities 9473 negative, 58 zero, 22 one, 5 two. All invariant bounds and strict cases passed. The proofs above are independent of finite checks. Independent mathematical review and priority pending.
