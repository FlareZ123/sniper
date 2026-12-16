# Complete equality classification for the spherical matching bound

Agent 40 — 2026-12-13. Companion theorem; independent mathematical ACCEPT of Agent 57's frozen weighted proof (blob 21e39a27d52b94edfa3c9e7ac15257a8985aec6a). This is not an additional original-problem count.

## Statement

Let X be a finite set of distinct real vectors of squared norm 4, spanning a d-dimensional Euclidean space, such that for any two non-antipodal distinct vectors their dot product lies in [-2,2]. Assume each vector has positive dot product with at most one other vector. Then |X| <= 2d. Equality configurations, up to orthogonal isometry, are exactly orthogonal direct sums of the following blocks:

* A full antipodal line (2 vectors, dimension 1).
* Two full antipodal lines with nonzero dot product of representatives of absolute value <=2 (4 vectors, dimension 2).
* Three orthogonal full antipodal axes with six attached vectors (12 vectors, dimension 6), as specified below.
* Free blocks with 2s vectors in dimension s, where s=4,7,8 or s=2m for m>=3. For each free block take a digraph D from the list below on s vertices, with adjacency matrix D, and use Gram matrix
  G = 4I + 2 [[0,I-D^T],[I-D,0]].
  The digraphs are the complete bidirected K4, the Paley tournament on 7 vertices, the asymmetric 8-vertex double-triangle digraph described below, and the K2 blow-up of a directed cycle of length m>=3. In the blow-up each class has two vertices joined in both directions, and all four arcs go from each class to its successor.

No restriction to integral dots is needed in the hypothesis. Continuous angles occur only in the two-full-line blocks.

## Independent review of the bound and initial equality reduction

The following reconstructs the necessary inequalities in [A57](weighted-antipodal-rank-agent57.md), rather than relying on a numerical test. The earlier unweighted bound's dimension and discreteness restrictions are unnecessary.

Call a line full if both x and -x belong to X. Every nonorthogonal pair of full lines uses up all positive neighbors of its four points and is orthogonal to the rest of X. These split off as dimension-2 blocks. The other full lines are orthogonal; choose representatives v with norm 2. A remaining point can meet at most one full line nonorthogonally; at most two points attach to a given line, with opposite nonzero dots. Project these remaining points onto the orthogonal complement of all full lines. Write u_i for the projections, ell_i=||u_i||^2, r=f+a for the number of free and attached points, q for the dimension of this complement. Free ell=4; attached 3<=ell<4. For ordinary pairs the residual dot x_ij lies in [-2,2] and positives occur only between free points; exceptional pairs attached to the same axis have x_ij in [-2,1].

Take w_i=12/ell_i and Gram H of sqrt(w_i)u_i. Thus H has diagonal 12. Let I=sum_{i<j} w_i w_j x_ij, F=tr(H^2), p the number of positive ordinary pairs, c the number of exceptional pairs. The inequalities x^2<=-2x for -2<=x<=0, x^2<=-2x+8 for 0<x<=2, and x^2<=-2x+3 for exceptional pairs give

    F <= 144r - 4I + 144p + 96c.
    -4I <= 72f+96a (from ||sum_i w_i u_i||^2 >=0).
    2p <= f, 2c <= a.

Consequently F<=288r, and (12r)^2<=q F by the trace-rank inequality. If r>0 this yields r<=2q; r=0 is immediate. Restoring full axes gives |X|<=2d.

At equality with r>0 all inequalities are tight: H^2=24H, 2p=f, 2c=a, all attached weights are 4, ordinary residual dots are -2,0,2, exceptional ones +1. For a free point let k_ff and k_fa count nonzero ordinary dots with free and attached points. Its diagonal equation in H^2 is 36 k_ff+48 k_fa=144, with k_ff>=1, so k_ff=4,k_fa=0. Free and attached residual spaces are orthogonal. Every attached point has exactly two negative residual neighbors, by 16+64k=144. For the attached negative adjacency A and companion matching P, residual Gram G=3I+P-2A satisfies G^2=6G. Expanding yields 2A^2-PA-AP=4I. Off-diagonal parity (each entry of PA and AP is 0 or 1) gives PA=AP and A^2=2I+PA. Each component of A is a cycle. Length 3 would require a distinct vertex having the same two neighbors as a given vertex; length 4 gives a forbidden multiplicity 2 off diagonal. For length L>=5 the two distance-2 vertices must be exactly the two neighbors of the companion, forcing 4 congruent to +/-2 mod L and hence L=6. Companion is the opposite vertex. Different cycles are orthogonal and their full axes distinct.

This also proves the attached construction suffices: for a 6-cycle take the residual Gram with diagonal 3, opposite entries 1, neighboring entries -2 and other entries 0. Its square is six times itself, so it is PSD of rank 3. Add three orthogonal full axes of norm 2, one for each opposite pair, with the two members of that pair acquiring respectively plus and minus half the representative. The six residuals become norm 2, with original companion dot zero, and each has exactly one positive neighbor on its own full axis. All non-antipodal dots are in the required interval.

The free residual Gram is G=4I+2S, where S=P-A, P a positive perfect matching and A a simple 3-regular negative graph disjoint from P, both symmetric; S^2=4I. A57's proof and the initial equality deductions are mathematically sound. The remaining free-block classification follows.

## Free block: transformation to a normally regular digraph

Put B=PA. Because PS=I-B, both (I-B)(I-B)^T and (I-B)^T(I-B) equal 4I. B is a loopless 0/1 matrix with in- and out-degree 3, and

    BB^T=B^TB=3I+B+B^T,    PBP=B^T.

The latter follows by transposing PA. Also each matching partner is distinct and nonadjacent in B: B(i,p(i))=A(p(i),p(i))=0 and similarly in reverse. For distinct vertices the common out-neighbor count and common in-neighbor count are both 2 for mutual arcs, 1 for a single arc, 0 for no arc. These are normally regular digraphs NRD(v,3,1,0). The general digraph class is classical (L. K. Jørgensen, Normally Regular Digraphs, Electronic Journal of Combinatorics 22(4), 2015, P4.1, DOI 10.37236/4798; arXiv:1410.8424). For completeness the following direct valency-three argument avoids invoking the classification theorem.

### Digraphs with reciprocal arcs

If x and y have mutual arcs, their two common out-neighbors imply their closed out-neighborhoods coincide, and likewise their closed in-neighborhoods. Mutual adjacency (with equality) is thus an equivalence relation, its classes complete bidirected cliques. Between classes arcs are uniform, and cannot be reciprocal. A class has size <=4. A size-4 class is an isolated K4. For a class of size 3, each vertex points to both others and the same external vertex v. The arc to v would have no common out-neighbor (v cannot point back to the class), contradiction. For a class of size 2, let its two external out-neighbors be u,v. Each must point to the other, since the common out-neighbor required for an arc from the class to u or v cannot be in the original class. Thus u,v constitute a mutual class of size 2 (no other size is possible with just two external targets). The same proof for incoming arcs gives a unique predecessor size-2 class. Continuing around the quotient yields an isolated cyclic component, length at least 3. Every remaining component has no reciprocal arcs.

### Asymmetric components

Every out-neighborhood induces a directed 3-cycle: each vertex in it has exactly one out-neighbor inside, by the common out-neighbor condition. The analogous statement holds for in-neighborhoods. Weak components are strongly connected because each vertex has equal in- and out-degree (a source SCC in the condensation cannot have any outgoing arcs by balance).

If a component is a tournament its size is 7. Fix x and let U,V be its three out- and in-neighbors respectively. Both are directed cycles. Each v in V points to x, its successor in V, and precisely one vertex of U; each u in U receives an arc from x, its predecessor in U and precisely one v. Label so u_i->u_(i+1) and v_i->u_i (indices mod 3). The other cross arcs go U to V. For the arc u_i->v_(i+1), u_(i+1) is already a common out-neighbor, so the common-neighbor count forbids v_(i+1)->v_(i-1), as that would create a second common out-neighbor. Hence v_(i-1)->v_(i+1), or equivalently v_(i+1)->v_i. This uniquely determines the tournament; the Paley residue digraph (differences 1,2,4 modulo 7) realizes it.

Otherwise some x has a nonneighbor. There is a directed path x->u->y with y a nonneighbor of x: take a shortest path from x to a nonneighbor, and observe that an edge from an in-neighbor of x to a nonneighbor would give that nonneighbor and x a common in-neighbor. Thus the first exit from the neighbors of x must occur via an out-neighbor u. With U=N+(x), follow the directed cycle in U. If u->y and u->v where v is the next cycle member, then y and v share an in-neighbor so are adjacent. The direction y->v is impossible, since y and x are nonadjacent but would have the common out-neighbor v. Thus v->y, and iteration proves N-(y)=U.

Each u in U now has out-neighbors its successor, y, and one further w. This w is not x, nor in U, nor y. If w were also nonadjacent to x, the same propagation would give N-(w)=U, contradicting the maximum common in-neighbor count 1 in an asymmetric digraph. Therefore w belongs to V=N-(x). The arc u->w and u->y forces adjacency of w and y, and w->y would contradict N-(y)=U. Hence y->w. Backwards propagation around the directed cycle in V (using the common out-neighbor condition, then the absence of shared in-neighbors of x and y) gives N+(y)=V. Each v in V points to x and its successor in V. Its remaining target cannot be outside {x,y,U,V}, because such a target would have common in-neighbor v with x and thus be adjacent to x. Nor can it be y or another V vertex. It is in U. The eight vertices form a closed balanced component and exhaust it.

Every vertex of this component has a unique nonneighbor, and the map K exchanging these partners is an involutive automorphism. Indeed for i->j, the nonadjacency of j and K(j) forbids i->K(j), forcing K(j)->i; then the nonadjacency of i and K(i) forces K(i)->K(j). Label x,y as nonneighbors, U=(u_0,u_1,u_2) cyclic in forward order, V=(v_0,v_1,v_2) with v_i=K(u_i). Then V has the same cycle orientation. There are arcs x->U->y->V->x, and the cross arcs between U,V are u_i->v_(i-1), v_i->u_(i-1). To see the direction, u_i and u_(i+1) have precisely one common out-neighbor (y), while u_i and v_(i+1) must be adjacent; if u_i->v_(i+1), then v_(i+1) and u_(i+1) are nonadjacent partners and share in-neighbor u_i, impossible. The other cross arcs are forced. This is the unique eight-vertex asymmetric type.

### Matching involution pairs components

P is a fixed-point-free reversing isomorphism of B, with partners nonadjacent. It maps weak components to weak components. None can be invariant: K4 and the tournament have no distinct nonadjacent pair; in the asymmetric 8-vertex component the only possible P is K, which preserves rather than reverses its arcs. In a thick cycle P induces a reflection j->c-j on the cyclic quotient. Choosing j=floor(c/2) for 0<=c<m gives either a fixed class or two adjacent exchanged classes. Both are impossible since any distinct vertices of the same or adjacent classes are adjacent. Thus components are paired. Relabel a pair by P to obtain B=diag(D,D^T), P exchanging corresponding vertices. Since S=P(I-B), this is exactly the claimed free Gram matrix. Conversely each listed D satisfies both common-neighbor identities; this follows directly from the displayed adjacency description (for the blow-up, adjacent classes share one target, a reciprocal pair shares the two external targets, and nonadjacent classes share none). Thus S^2=4I, G is PSD, and its rank is s because tr S=0. All rows have the correct signed counts, so the resulting Euclidean vectors satisfy the hypotheses and attain 2s. This completes the classification.

## Verification and novelty boundaries

[SphericalEquality40.lean](../sims/SphericalEquality40.lean), blob a778db73a8d860ef09251236766a7c71fae598ed, was strictly kernel checked locally with Lean 4.36.0-rc2, --error=hasSorry -DwarningAsError=true. Thirteen declarations include arbitrary-size matrix-entry reduction, the partner reversal and nonadjacency, the reflection obstruction, the unique-nonneighbor automorphism, representatives of all bounded digraph types, two thick-cycle examples and the attached residual identity. Only standard axioms occur. This is not a full Lean formalization of Euclidean geometry or all graph-classification arguments.

The NRD classification is prior mathematics, explicitly credited above. The contribution is the reduction of the free equality blocks and exclusion of every invariant component, completing the equality question left open in A57 and A52. No claim that the resulting spherical classification is externally novel without independent priority review; no change to the original-question tally.
