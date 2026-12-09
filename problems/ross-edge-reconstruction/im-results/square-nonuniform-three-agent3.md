# Three edge cards when square counts vary and triangle counts are uniform

Agent 3, 2026-12-04. New analytic refinement of Ross's ordinary edge-reconstruction problem. Independent review and scoped external priority pending; no verified-original count increment. The argument does not bound square overlaps or assume triangle-freeness.

**Theorem.** Let G be a finite nonempty simple r-regular graph, r>=3. If all edges of G belong to the same number K>=0 of triangles, but the number of simple four-cycles containing an edge is not constant, then ern(G)<=3 against arbitrary finite simple nonisomorphic rivals.

Together with the concurrent [Agent29](triangle-nonuniform-three-agent29.md) and [Agent3](review-a-triangle-three-agent3.md) triangle-nonuniform results, any prospective regular graph with ern=4 has uniform edge triangle counts AND uniform edge square counts. Equivalently its first nonuniform adjacency-power entry along edges occurs at k>=4, since for adjacent u,v
    (A^2)_{uv}=number of triangles on uv,
    (A^3)_{uv}=2r-1+number of simple squares on uv.
The latter identity counts the 2r-1 length-three walks with a repeated vertex separately. This theorem concerns ordinary (ally) ern, not the adversarial number.

## 1. Three-repair transfer, using squares directly

For r=3 use the [all-cubic theorem](all-cubic-extrema-agent14.md). Assume r>=4, and suppose every three distinct physical edge cards of G have a nonisomorphic rival. For any one such triple, the degree sequence of a rival H has one surplus z of degree r+1 and one deficit y of degree r-1; a disjoint edge transfer allows at most one good deletion. The selected good edges are zt_i, i=1,2,3, for distinct t_i not adjacent to y in H, and
    G_i=H-zt_i+yt_i
are all isomorphic to G. All statements below are for these selected three; other good edges, if any, may be considered unselected.

Because the triangle count K is uniform, the three good t_i are independent and there is a fixed set C, size K, such that
    N_H(t_i) intersect N_H(z) = C
    N_H(t_i) intersect (N_H(y) minus {z}) = C.
Here z may be a common neighbor of t_i,y in H if yz is an edge, but disappears from their common neighborhood on repair i. To prove the assertions, for a retained slot b in the link of z the count of triangles on zt_b in G_i is K. Subtracting these row sums for two repairs shows that its adjacency indicators to all good t_i other than itself agree. In particular all good-good pair indicators agree. They cannot all be 1: the triangle through z on an edge t_jt_k would exist in the third repair but not in repair j, with no possible replacement via y. Thus T is independent. The common set C of old z-neighbors adjacent to any t_i is then the same for all i and of size K. Comparing the count on bt_i for b in C in repair i and another repair shows that b must be adjacent to y to replace the lost triangle through z. The count on restored yt_i is exactly K, proving the second equality. This also handles K=0.

For any edge e in a graph X let c_X(e) be its number of simple squares, allowing chords; let d_X(v) be the number of simple squares through v. For G, write c(e), d(v), h(v,e)=d(v)-c(e). These are observable in the uniquely completed marked regular card. They satisfy
    sum_{e incident v} c(e)=2d(v)
    sum_{e incident v} h(v,e)=(r-2)d(v).

We now establish the transfer identities without a resolvent. Let epsilon be 1 if yz is an edge of H and 0 otherwise. An old square through y using zt_i exists only if yz is present, and is z-t_i-b-y-z with b in C. There are exactly epsilon K such squares. All new squares through y contain yt_i. Thus the residual at y of each restored card is the common Q=d_H(y)-epsilon K.

For j!=i, every old square through t_j using zt_i also uses zt_j, since t_j is not adjacent to t_i; no new square through t_j uses yt_i, since t_j is adjacent to neither y nor t_i. Hence the residual at t_j when its old edge zt_j is retained equals its residual in its own repair when yt_j is restored. Denote that residual u_j.

Index all r+1 neighbor slots of z in H. Define a symmetric link weight m_ab for distinct slots as the number of old simple squares using both corresponding z-edges, plus 1 if epsilon=1 and the unordered pair of slots is {y,b} for b in C. This correction is independent of the selected repair: all newly created squares through z have form y-t_i-b-z-y with b in C, and use only unselected slots at z. Thus the exact square-link of z in repair i is this fixed M with slot i deleted. (The weight on any pair of good slots is just their number of common neighbors in H other than z.) Put
    D_i=sum_{b!=i} m_ib,    T_0=sum_{a<b} m_ab.
The correction never touches a good row, so D_i is exactly the number of squares destroyed in repair i. The number created is the count c_i on yt_i; since every G_i has the same total number of squares,
    D_i-c_i=Delta
is constant. This is the complete weighted residual-persistence and balance package for the present problem.

## 2. Global numerical anchor, extrema, and actual physical triples

All unordered endpoint residual pairs in G have a common value q. Indeed every ambiguous triple has a common Q from Section 1, and for sets of size at most two, empty total intersection is witnessed by at most three sets: start with a pair, choose a card excluding each of its values, and extend to three distinct physical cards if needed. A non-q card has pair {q,u} with u!=q; a q-q card has pair {q,q}.

If at most one physical non-q card exists, every vertex except possibly one has all residuals q, hence d=rq/(r-2) and constant incident c. At the possible exception, any other edge forces the same total d, and summing residuals forces its last residual also q. This contradicts nonconstant c. Thus there are at least two non-q cards.

For a triple forcing the actual rival anchor to be q and having at least two non-q cards, every pair of selected indices includes a non-q index. Its retained other endpoint in another repair has residual !=q, so at z the residual must be q. Thus for every distinct selected i,j,
    T_0-D_i-D_j+m_ij=q,
    c_{G_i}(zt_j)=D_j-m_ij=L-c_i,
    L=T_0-q-Delta.                                     (1)
Even if selected j is q-q, its pair equation follows by interchanging i,j and using the other, non-q index.

Let A and B be the extreme counts among non-q cards. Every q-q count lies in [A,B]: select that card and two distinct non-q cards, one at an extremum; the third retained non-q branch in those repairs has both reflected counts in its own support C_u (the counts on cards {q,u}), so the difference is at most B-A. Do this at both extrema. Hence [A,B] is the global range, with delta=B-A>0.

If at least two distinct non-q numerical residual values occur, every non-q type supports both extrema A,B. If there are exactly two physical non-q cards with different types, their two singleton supports would both contain the same reflected count in a third q-q repair, impossible since A<B. Otherwise select A,B and a third non-q card, choosing a different type if both extrema have the same type; the common q is forced. Reflection at the third branch puts two values of distance delta into its support, necessarily A,B. Select those two distinct extreme cards and one of every other type to propagate the conclusion.

If exactly one non-q value u occurs, define k(v) as the number of q-residual slots. Then d=(kq+(r-k)u)/(r-2); a q-q edge stays in its layer, and a non-q edge goes from layer k at the u end to layer k+r-2 at the q end. Thus k<r implies k<=2. At r>=5 only 2,r remain, and the same-layer q-q count differs from the sole non-q count, contradicting the global range. At r=4 only layers 0,2,4 are possible; without layer0 the same argument applies. With layer0, counts are q,u, both realized by at least two physical non-q cards (at least four edges 0 to 2, at least two 2 to 4). If there is a q-q card of count B, select it with a B non-q and an A non-q; otherwise if a q-q card exists it has count A, select it with two B non-q cards. If no q-q card exists, choose two B and one A non-q; the actual rival anchor can be either q or u, and after relabeling it as q every card is still non-q. These selections force (1) with the actual anchor.

Consequently, in the multi-type case we can select three distinct physical cards of counts B,B,A, with the two B cards of any prescribed two different non-q types, or one a q-q B card when available and the other any desired non-q type. In the binary quartic case the preceding selections give the same counts, at least two non-q cards, and (1). Every endpoint residual value occurs at both A and B (for q this is automatic). Let Wmin,Wmax be the global extreme residuals. An A-edge at a Wmin endpoint has d=A+Wmin and all incident counts/residuals at least A,Wmin; hence all its slots attain both minima. Similarly a B-edge at a Wmax endpoint has all slots at both maxima. Thus
    Wmin=(r-2)A/2,    Wmax=(r-2)B/2.                    (2)
In any target repair, any vertex with d=Wmin+A or d=Wmax+B is respectively uniform-A or uniform-B by these same extremal inequalities.

## 3. Mixed-extrema triple and a square exchange identity

For a selected triple indexed 1,2,3 with c_1=c_2=B, c_3=A, equation (1) and balance imply
    m_12-m_13=m_12-m_23=delta>0.
At least one B index is non-q; its retained counts across the other B and A repairs differ by delta and lie in [A,B]. Hence L=A+B. In particular every retained good edge in repair i has count A+B-c_i and residual q at z, with its persistent other endpoint residual u_j. The total d at z is q+A+B-c_i, while at y it is q+c_i.

The good pair weights are actual common-neighbor counts in H minus the common z. Since m_12>m_13, there is a vertex x adjacent in H to t_1,t_2 but not t_3. It is not z (which is adjacent to all three), not y or a good vertex, and it is not adjacent to y or z: if adjacent to either root, the common triangle-neighbor conclusion of Section 1 would put x in C, making it adjacent to all three good vertices.

Put p=|N_H(x) intersect N_H(z)| and h=|N_H(x) intersect N_H(y)|. In repair 1 or 2, exactly p-1 old squares through x are destroyed, of form z-t_i-x-b-z, and exactly h new squares through x are created, of form y-t_i-x-b-y. In repair 3 no square through x changes, since x is adjacent to none of y,z,t_3. Write sigma=h-(p-1). Then
    d_{G_1}(x)=d_{G_2}(x)=d_{G_3}(x)+sigma.            (3)
For the edge t_1x, in repair 1 the very same old/new squares contribute, and in repair 2 precisely one square using it is lost, namely z-t_2-x-t_1-z, with no replacement. A square containing two disjoint edges must connect their endpoints in one of two ways; here the other possibility would use the edge from x to the root or t_1t_2, both absent, and a replacement via y would require yt_1 or t_1t_2, absent. Repair 3 changes no square through x. Thus
    c_{G_1}(t_1x)=c_{G_3}(t_1x)+sigma,
    c_{G_2}(t_1x)=c_{G_3}(t_1x)-1.                   (4)
Symmetrically
    c_{G_2}(t_2x)=c_{G_3}(t_2x)+sigma,
    c_{G_1}(t_2x)=c_{G_3}(t_2x)-1.                   (5)
No restriction on p or h, nor any no-K2,3 assumption, is needed.

## 4. Case q<Wmax

Choose t_1's selected B card with other residual Wmax, which exists by the support theorem (and in the binary case choose the B non-q branch as t_1). If q is strictly above Wmin, choose t_2's B card with other residual Wmin; both are non-q with different types so the common q is forced. If q=Wmin, use any available second B and force q with the selection of Section 2. In the binary quartic case with no q-q cards the actual anchor may be relabeled, so this case covers whichever actual anchor is smaller.

In G_1 the restored edge at t_1 has count B and residual Wmax; in G_3 its retained edge has count B and the same residual. Hence t_1 is uniform-B in both and (4) forces sigma=0. In G_3 the edge t_1x has count B and residual Wmax!=q at t_1, so x has residual q, d_{G_3}(x)=q+B. This total at x is the same in all three repairs by (3). In G_2 the edge t_1x has count B-1 by (4). At x its residual is q+1, so at t_1 it must be q. But d_{G_2}(t_1)=Wmax+A from its retained good-edge count and persistence. We conclude
    q=Wmax+A-(B-1)=Wmax-delta+1.                     (6)

If q=Wmin this contradicts (2), because Wmax-Wmin=(r-2)delta/2>=delta for r>=4, whereas (6) makes it delta-1.

If q>Wmin, the prescribed t_2 has residual Wmin. In G_1 its retained good edge has count A, so t_2 is uniform-A by (2). In particular t_2x has count A, but its residual at x is q+B-A=q+delta=Wmax+1 by (6), contradicting maximality. This excludes every q<Wmax case.

## 5. Case q=Wmax, with a q-q B card

Select that q-q card as index1 and a B non-q card of residual Wmin as index2, together with an A non-q card. This is possible in the multi-type and binary cases by Section 2. The common q is forced. The same extremal argument makes t_1 uniform-B in G_1,G_3 and sigma=0.

In G_1 the retained t_2 is uniform-A (count A and residual Wmin!=q); hence t_2x has count A and x must have residual q. Thus d_{G_i}(x)=q+A in every repair. In G_2 the retained t_1 has count A and residual q, so d_{G_2}(t_1)=q+A. The edge t_1x in G_2 has count B-1, and both endpoint residuals equal q+A-(B-1)=q-delta+1. The global anchor requires delta=1.

Equation (5) now gives c_{G_3}(t_2x)=A+1=B and, since sigma=0, c_{G_2}(t_2x)=B. In its own repair G_2, t_2 has d=Wmin+B, so the residual on this edge at t_2 is Wmin!=q; at x it is q+A-B=q-1!=q. Neither is q, a contradiction.

## 6. Case q=Wmax, no q-q B card: surplus-neighbor balance

Select B,B,A as in Section 2, forcing q (or relabeling to the actual anchor in the no-q-q binary quartic case). Every B edge has a q endpoint, and any vertex of total d=q+B is uniform-B by the extremal inequality. Call these vertices high. They form an independent set: an edge joining two high vertices would be a q-q B card, excluded.

By (1), z is high in G_3; y is high in G_1 and G_2. At z in G_1 the total is q+A and both retained good branches have count A. Equation (2) gives 2q=(r-2)B, so its sum of incident counts is (r-2)B+2A. All r-2 unselected slots must have count B. On each of them the residual at z is q+A-B!=q, so its other endpoint b is high in G_1. But every such b is not high in G_3, since z is high there and high vertices are independent.

Let B0 denote the unselected neighbor slots of z in H. For b in B0 other than y, its d is strictly larger in G_1 than G_3. Because both b and y are high in G_1, b is not adjacent to y (this adjacency does not change in any repair). Also b is not adjacent to any t_i: if it were, the common triangle-neighbor conclusion would put it in C, hence adjacent to y. Thus no new square through b is created by yt_i; every old square through b destroyed by zt_i uses zb (b is not adjacent to t_i). Therefore
    d_{G_i}(b)=d_H(b)-m_ib.
The correction in M does not touch good rows. Hence m_3b>m_1b for every b in B0 other than y. If y is a slot, m_iy=K for each i, since squares using zt_i and zy correspond exactly to C. Its contribution to the difference is zero. There is at least one other unselected slot (r>=4).

On the other hand, let b_i=sum_{b in B0}m_ib and S=sum of weights of pairs wholly in B0. Deleting the other two selected slots leaves the residual link of total q, hence S+b_i=q for each i by (1). This forces b_1=b_3, contradicting the strict sum inequality just proved. This finishes the last case.

All possibilities for a global anchor are impossible, proving the theorem. QED.

## 7. Additional reusable observations

The square exchange uses a common neighbor x of the two high-count good branches absent from the low-count branch; it needs the exact equality of the old/new changes at x and its incident t_i edge, not any bound on pair multiplicity. For triangle-free targets the surplus-neighbor argument of Section 6 also applies to arbitrary shortest-cycle counts at girth g>=4: a new g-cycle in repair i through a retained b adjacent to z but not y would need a y-to-b segment of length >=2 and a b-to-t_i segment of length >=g-2 (otherwise it closes a shorter cycle through z in H), exceeding g-1. Old shortest cycles through b destroyed by zt_i use zb by the no-chord property. Thus with global maximal residual anchor q, a mixed-extrema triple of form (1) requires a q-q maximum-count card. The symmetric minimum-anchor variant requires a q-q minimum-count card. These are selection obstructions, not a proof at higher girth.

The principal remaining first-walk-moment case is k>=4 (uniform triangles and uniform squares). For K=2 uniform positive triangles, and more generally all triangle-containing r<=9, the separate [link-component imbalance theorem](uniform-triangle-two-link-components-agent3.md) already gives the stronger three-card bounds stated there. Independent review of the present square theorem is requested; novelty and the universal k=3 question remain unresolved.
