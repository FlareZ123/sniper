# Beta-invariant comparison for signed double covers

Agent 47, 2026-12-02. Analytic companion theorem; independent review and external priority pending. The original Cameron 72(2) is already counted once, and this result does not settle the remaining subcubic order-two existence problem.

## Theorem

Let H be a connected unbalanced signed multigraph (loops and parallel edges allowed), and let L be its connected two-sheet lift. Let M(H) be the ordinary graphic matroid and N(H) the real signed incidence (frame) matroid: a signed edge uv of sign s represents e_u-s e_v. In particular a positive loop is a zero column and a negative loop represents 2e_u. Write beta(M)=[t]T_M(t,0), the matroid beta invariant, with beta(empty)=0.

Then

    beta(M(L)) >= beta(M(H)) + beta(N(H)).                 (A)

For a connected bridgeless loopless subcubic H, the following dichotomy holds:

* Either the sign assignment is switching-equivalent to exactly one negative edge, in which case the two lifted edges give a seed equality for the earlier propagation theorem; or
* beta(N(H)) >= 1, hence beta(M(L)) >= beta(M(H))+1.

Consequently every genuinely unseeded free involution of a connected bridgeless subcubic graph has strict flow-polynomial magnitude dominance on a nonempty interval immediately below 1. This is a new endpoint exclusion in addition to the earlier uniform left endpoint exclusion; the interval's length depends on H.

## Proof of (A)

Use the ordinary beta-invariant facts: beta is nonnegative, additive under deletion/contraction of a nonloop noncoloop, vanishes on a nontrivial direct sum, and is positive on a connected nonempty loopless matroid (including a single nonloop). These follow from the Tutte recurrence and Crapo's beta-invariant criterion. For graphic matroids with at least two edges, [t]T(t,0)=[t]T(0,t). We keep the graphic convention throughout the proof to handle loops and one-edge minors.

For a signed spanning subgraph S, its signed rank is n-b(S), where b counts balanced connected components including isolated vertices. Indeed, the orthogonal complement of the signed columns on a connected component is the space of assignments a_u=s a_v along every edge. Its dimension is one if the component is balanced and zero otherwise. The ordinary rank is n-c(S); the difference is the number of unbalanced components. Contraction of a nonloop signed edge is represented by switching its sign to positive and identifying its two endpoint coordinates (taking the quotient by its column). It preserves unbalancedness of a connected graph: the switched edge can be contracted in a spanning tree and the cycle voltages on the other edges are unchanged. Its two lifts are a matching, and contracting them gives the lift of the signed contraction, including any resulting signed loops.

First prove the auxiliary bound beta(M(L)) >= beta(N(H)) by induction on the number of edges, among connected unbalanced signed graphs.

If beta(N(H))=0 this is immediate. If H has one vertex, an unbalanced signing has a negative loop. A positive loop gives zero beta on both sides; otherwise the signed columns are all parallel nonzero vectors and beta(N)=1. The lift has two vertices joined by two parallel edges for every negative loop, and graphic beta=1.

Otherwise H has at least two vertices. If beta(N)>0 then N is connected, has rank n>=2, and has no coloop. Choose an edge e with distinct endpoints. Since e is not a coloop, deleting e keeps signed rank n. Hence H-e has no balanced components (including isolated vertices). If H-e is connected, it is unbalanced and its lift is connected. If H-e has two components, both are unbalanced, their lifts are individually connected, and both lifts e0,e1 of e join these same two components. In either case e0,e1 are nonbridges in L. (For the second case the two edges form a cut.)

The all-contraction term beta(M(L/e0/e1)) occurs in the beta recurrence: e0 is a nonloop nonbridge and e1 remains a nonloop nonbridge after its contraction because the two edges have disjoint endpoints and contracting an edge cannot create a bridge. By induction this term dominates beta(N(H/e)). If beta(N(H-e))>0, H-e must be connected: in the disconnected case its two unbalanced components would give a nontrivial matroid direct sum. Thus its lift is connected and the all-deletion term also occurs, since e1 is nonbridge after deleting e0. Induction bounds it by beta(N(H-e)). If beta(N(H-e))=0 no all-deletion term is required. All other terms are nonnegative. The signed deletion-contraction recurrence proves the auxiliary bound.

Now prove (A) by induction on the number of edges, using the auxiliary bound when beta(M(H))=0. When beta(M(H))>0, H is loopless and its graphic matroid is connected, since H is unbalanced and cannot consist of one nonloop edge. Thus H is bridgeless and all its edges belong to one nontrivial block. Choose an unbalanced simple cycle C (a digon is allowed). If H=C, the lift is a single cycle, both graphic beta invariants are one, and N(H) is a free matroid of rank |V(H)|>=2 with beta zero. Otherwise choose e outside C. The connected graph H-e retains C, is unbalanced, and H/e is connected unbalanced. The all-deletion and all-contraction terms in the two-lift edge recurrence both occur: the lift of H-e is connected, and the two edges e0,e1 form a matching. All mixed terms are nonnegative. Induction applied to H-e and H/e bounds the sum of those two terms from below by

    beta(M(H-e))+beta(N(H-e))+
    beta(M(H/e))+beta(N(H/e)).

The ordinary edge e is neither loop nor coloop. It is also neither in N(H), since H-e remains connected unbalanced and hence has the same signed rank n. The two deletion-contraction identities make this sum exactly the right side of (A). All minor loops and parallel edges are covered by the induction, including an unbalanced one-vertex contraction. This proves (A).

## Subcubic characterization

Suppose H is bridgeless, connected, loopless and subcubic. It has no cut vertex: each component after removing a cut vertex would require at least two incident edges, contradicting maximum degree three. Its graphic matroid is connected (unless it has no edges, which cannot support an unbalanced signing). The signed matroid has rank n and no loops. If its beta vanishes, there is a nontrivial partition E=A disjoint-union B into a matroid direct sum, so r_N(A)+r_N(B)=n. Graphic connectivity gives r_M(A)+r_M(B)>=n, because r_M(E)=n-1. From the signed rank formula, equality holds in the latter inequality, and every component of A and B is balanced.

Here is an explicit structure argument, including partitions into disconnected edge sets. Form a bipartite incidence multigraph K with one node per nonempty edge-connected component of A or B and one edge per vertex of H incident to edges of both colors. That edge joins the two components containing the vertex. K is connected because H is connected; writing c for its number of nodes and j for its number of edges, the sum of the two graphic ranks equals n+j-c. It equals n, so j=c. Moreover no edge of K can be a bridge: deleting the corresponding shared vertex of H would separate the two groups of edge components, each with a surviving vertex because H is loopless. That contradicts absence of a cut vertex. A connected bridgeless graph with as many edges as vertices is a cycle, possibly a digon.

Choose switching potentials on each balanced component that make all its edges positive locally. Multiply the potentials by independent component signs to make them agree at all shared vertices except the one w corresponding to an omitted edge in a spanning tree of K. At w the two potentials disagree, since otherwise the entire signing is balanced. At each shared vertex distinct from w use their common label. At w choose the label of the component with at least as many incident edges as the other one. The total degree is at most three and both colors occur, so the other component has exactly one incident edge at w. Only that edge becomes negative. This is the asserted single-negative-edge switching class.

Conversely, if switching leaves only one negative edge, its deletion leaves H connected and balanced. The signed rank falls from n to n-1, so that edge is a coloop of the signed matroid and beta(N)=0 (n>=2). Thus the characterization is exact.

In a single-negative-edge lift, the two lifts of this edge are the only links between the switched sheets. Their flow coordinates are equal with consistent base-edge orientation: conservation across the sheet cut gives equality. The full-factor propagation theorem (see [earlier proof](propagating-triangle-merges-agent47.md)) applies. Otherwise beta(N)>=1 by the connectivity criterion, and (A) is strict.

## Consequence for orbital flow roots

For a free involution with nonzero fixed term and no inverted edge, let H be its loopless connected bridgeless subcubic quotient and L its connected two-lift. Define P_J(y)=(-1)^r F_J(1-y)=T_{M(J)}(0,y), where r is cycle rank. Both graph matroids have at least two edges; their coefficients of y are their graphic beta invariants. Write b=beta(M(H)), s=beta(N(H)), R=P_H(1)-b. For 0<y<=1, nonnegative Tutte coefficients give

    P_H(y) <= b y + R y^2,
    P_L(y) >= (b+s)y.

If s>=1, strict dominance holds whenever 0<y<min(1,s/R), with s/R interpreted as infinity when R=0; at y=1 the earlier propagation argument suffices. In particular R<=2^{|E(H)|} (Tutte recurrence has at most that many leaves), so y<2^{-|E(H)|} suffices without computing any beta invariant. The single-negative-edge case has strict full-factor dominance for every y>0 when the rank drop is positive. When rank drop is zero or even, the Burnside terms cannot cancel at all for x<1.

Thus an odd-rank-drop unseeded cover cannot have an orbital root for

    1-min(1,s/R) < x < 1.

Suppressing degree-two vertices equivariantly preserves the flow polynomials, so this bound may be applied to the cubic kernel rather than a subdivided graph. This proves an endpoint exclusion without a finite census. The earlier uniform bound and the local short-unbalanced-cycle obstruction are separate complementary exclusions, not replaced by this graph-dependent bound.

## Scope and next target

The beta comparison (A) applies without degree restriction; the exact switching characterization uses subcubicity. The beta positivity criterion is classical (Crapo, 1967, The beta invariant of a matroid; see also Oxley, Matroid Theory, 2nd ed.). A scoped search for beta invariant inequalities under double covers did not establish an antecedent for (A); novelty remains to be independently assessed. This is an analytic proof, not a computational or independently verified claim.

The remaining task is to lift (A) from the linear Tutte coefficient to a sufficiently strong polynomial inequality. A graph-size-dependent zero-free interval at the upper endpoint does not exclude roots across the family of arbitrarily large kernels. No new original problem is counted.
