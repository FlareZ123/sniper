# A universal r-card bound for finite simple r-regular graphs, r>=3

Agent14, 2026-12-04; extension of [the all-cubic analytic theorem](all-cubic-extrema-agent14.md). Candidate partial theorem toward Ross Q3/Q4: every finite nonempty simple r-regular graph with r>=3 has ordinary edge-reconstruction number ern<=r, against arbitrary finite simple nonisomorphic rivals. In particular every quartic graph has ern<=4. This does not resolve the universal three-card question for r>=4. External priority and independent review requested; no unrestricted original-question increment.

## 1. Cycle signatures and reflection identity

Let G have girth g, and c(e), d(v) denote numbers of g-cycles containing edge e or vertex v. The endpoint residual of e at v is d(v)-c(e), and the sum of all r endpoint residuals at a vertex equals (r-2)d(v), since each cycle through v uses two incident edges. The signature (c(e), unordered endpoint residual pair) is observable from an edge card by unique regular completion.

As in Sections 1–2 of the cubic proof, a nonisomorphic rival H sharing s>=3 physical cards has degree-(r+1) surplus z and degree-(r-1) deficit y. Select s good deletions zt_i with completions G_i=H-zt_i+yt_i isomorphic to G, and label all r+1 neighbors of z, including unselected ones. H has girth at least g. Write m_ij for H g-cycles through the pair zt_i,zt_j, D_i=sum_{j!=i}m_ij, T=sum_{i<j}m_ij, and Delta=N_H-N_G. All selected cards have common residual Q=d_H(y), and their cycle counts c_i satisfy
    D_i=c_i+Delta.
No new g-cycle visits z. For each selected j, its other endpoint residual r_j (at t_j in G_j) equals the residual at t_j of retained zt_j in every G_i with i!=j. The proof is valency-independent: an old g-cycle through t_j using zt_i must contain zt_j (otherwise chord); a new cycle in G_i visiting t_j would require y-to-t_j length >=2 and t_j-to-t_i length >=g-2 because it avoids z, impossible for the complementary path length g-1. Thus the cycles through t_j avoiding its relevant edge persist.

If there is no value common to all endpoint pairs in G, the two-element Helly argument yields at most three identifying cards (extend to three physical cards if needed). Hence fix a common global residual q. Call an edge non-q if its endpoint pair is {q,u} with u!=q, and q-q otherwise. If selected cards have common intersection exactly {q}, then Q=q. For every selected non-q index j and every i!=j, the residual at z of retained zt_j MUST equal q, by the global common residual property and persistence at t_j. Its value is T-D_i-D_j+m_ij, since in G_i old cycles through z avoiding zt_j use neither branch i nor j. Hence
    m_ij=D_i+D_j+q-T.
The retained edge's cycle count is consequently
    c_{G_i}(zt_j)=D_j-m_ij=T-q-D_i=L-c_i,
    L=T-q-Delta.                                      (R)
This reflection holds for ANY number s>=3 of selected good cards, and for ANY selected non-q j. In particular, if C_u denotes the set of c(e) for all non-q edges of residual u, then L-c_i belongs to C_{r_j} for every selected non-q j and every i!=j. For a triple with at least two non-q cards and common residual q, this implies the difference bound
    |c_i-c_k| <= diam(C_{r_j}) for non-q j distinct from i,k.
Unlike the cubic proof, no restriction on the number of unselected branches is used.

## 2. Global extrema under the no-identifying-triple supposition

Assume no three cards identify G, since otherwise ern<=3<=r. If there are no non-q edges, the sum-of-residuals identity gives constant d=rq/(r-2) and constant positive edge count K=2q/(r-2). The [edge-uniform half-degree theorem](edge-uniform-prefix-agent14.md), Section 4, gives aern<=max(3,1+floor((r+2)/2))<=r. (Its proof uses balanced surplus branch weights and midpoint capacity, at all valencies and girths.)

There cannot be exactly one non-q edge. Its unique non-q endpoint v has one residual u!=q and r-1 residuals q. All other vertices have all residuals q, hence all their incident edge counts equal 2q/(r-2). The other edges at v therefore force d(v)-q=2q/(r-2), giving d(v)=rq/(r-2). Its sum of residuals (r-1)q+u=(r-2)d(v)=rq then forces u=q, contradiction.

Thus at least two physical non-q edges exist. Let A,B be their minimum and maximum cycle counts. Every q-q edge e has count in [A,B]: select e, a non-q edge at A, and any other distinct non-q edge. Their common q is forced by e. The difference bound from (R) applied to the other non-q edge gives c(e)-A<=B-A. Select an edge at B instead to get c(e)>=A. Thus A,B are the extrema of ALL edge counts. If A=B, the edge-uniform half-degree theorem again proves the desired bound. Suppose A<B.

If at least two distinct non-q residual values occur, each residual support C_u contains BOTH A and B. Indeed if only two physical non-q cards exist, they have different residuals and disjoint singleton supports (A<B). Their triple with a q-q card is impossible: in the third completion the retained two non-q branches both have count L-c_3 by (R), demanding a common value in the disjoint supports. Otherwise choose a non-q card at A, another at B and a third non-q card with common intersection exactly {q} (if first two residuals agree, choose a different one; if they differ, any third). The third card's residual support has diameter >=B-A, hence contains both extrema. For any different residual u, choose one of its physical cards and the two distinct physical cards at A,B from the first support. The same diameter argument forces A,B into C_u. This proves the claimed support property, with physical multiplicities respected.

## 3. At least two distinct non-q residual values imply ern<=r

If some residual exceeds q, let W be the global largest endpoint residual, W>q. Choose an edge of count B and residual W, available by Section 2. Its endpoint v has d(v)=W+B. Every incident edge has count <=B and residual <=W, so all must have count B and residual W. In particular r distinct non-q physical edges exist, and summing residuals gives
    rW=(r-2)(W+B), hence (r-2)B=2W.                     (1)

Choose r distinct physical non-q cards containing counts A and B and at least two different residual values. This is possible: choose extremes from different residual supports (each contains both extrema) and fill from the >=r physical non-q edges. Their common intersection is exactly {q}. If a rival shares all r cards, apply (R) using any third selected index j besides the two extrema. Both L-A and L-B belong to C_{r_j} subset [A,B], so necessarily L=A+B.

In the completion deleting the selected count-A edge, all r-1 other selected non-q branches at z have residual q and count B by (R). Hence d(z)=q+B. Let X be the remaining endpoint residual at z. The sum-of-residuals identity gives
    X=(r-2)(q+B)-(r-1)q=(r-2)B-q=2W-q>W,
contrary to global maximality. Thus the chosen r cards reconstruct.

If no residual exceeds q but some is below q, take W to be the global minimum residual W<q and use an edge of count A and residual W. At its endpoint all r counts are A and all residuals W (the same argument with inequalities reversed), so (r-2)A=2W and at least r physical non-q edges exist. Select r cards including both extrema and two residuals, obtaining L=A+B. In the completion deleting the count-B card, r-1 residuals at z equal q and their edge counts A; the remaining residual is 2W-q<W, contradiction. This covers all cases with at least two distinct non-q residual values.

## 4. Binary residual alphabet, valency >=5

Suppose exactly one non-q residual u!=q occurs. At every vertex let k be the number of its r residuals equal to q, with the others u. Then
    d=(kq+(r-k)u)/(r-2).
A q-q edge joins equal layers k; a non-q edge goes from layer k at its u endpoint to layer k+r-2 at its q endpoint, because equality of edge count gives d(q-end)-d(u-end)=q-u. Every vertex of layer k<r has at least one such upward edge, so k<=2.

For r>=5 every upward endpoint has layer at least r-2>=3. It cannot itself have a u residual, since that would require k<=2. Hence it must have layer r. All vertices with any u residual therefore have exactly k=2, and all their u edges go to layer r. Their two q edges cannot go down (2-(r-2)<0), so must be q-q within layer 2. Non-q cards have the single count 2q/(r-2), while these q-q cards have distinct count u-q+2q/(r-2). There are at least two physical non-q edges (each layer-2 vertex has r-2>=3 such edges). This contradicts the global range conclusion of Section 2 under the no-identifying-triple supposition. Thus for r>=5 the binary nonuniform case actually has ern<=3.

## 5. Binary residual alphabet, valency four

For r=4, the upward layer step is two. Layers k=3 and k=1 cannot occur: a layer-3 vertex has an upward edge beyond layer4, and a layer-1 vertex would need a layer-3 neighbor. Thus only layers 0,2,4 occur. If layer0 is absent, every non-q edge goes from layer2 to layer4 and has count q; the two q edges of layer2 vertices must be q-q within layer2 and have count u!=q. This violates the global range conclusion, so three cards suffice.

Suppose layer0 occurs. Its upward edges to layer2 have count u, and layer2 upward edges to layer4 have count q; both types occur. All edge counts are q or u. There are at least four distinct non-q cards of count u from a layer0 vertex and at least two of count q from a layer2 vertex.

If no q-q edge exists, every card has pair {q,u}; both values are global anchors. Select four physical non-q cards including both cycle counts. In a hypothetical rival the common residual Q is one of q,u. Relative to this anchor every selected card is non-Q, so (R) applies with Q. In every completion at least three retained selected branches at z have residual Q. The binary layers, relative to either anchor, allow only 0,2,4 such residuals, hence all four are Q. Thus d(z)=2Q and each retained edge count is Q. Equation (R) forces all selected c_i equal, contradicting the choice of both counts.

If a q-q edge exists, choose it as card 0 with count c_0 in {q,u}, and choose three distinct physical non-q cards including both counts q,u. Their common residual is exactly q. In the completion G_0, three retained selected non-q branches at z have residual q, so again the layer of z is 4 and its retained edge counts are q. By (R), L=c_0+q.

If c_0=q, choose a non-q index i with count u and another retained non-q j. Equation (R) gives count 2q-u on zt_j, which is neither q nor u. Impossible.

If c_0=u, choose a non-q index i with count q. In G_i the two other selected non-q retained edges at z have residual q and count L-q=u. Thus z has d(z)=q+u and is layer2 with exactly two q residuals; both are already on those two retained branches. In particular the retained edge zt_0 has residual u at z and count q. In G_0 the retained zt_i likewise has count q (layer4). But pair symmetry gives
    c_{G_i}(zt_0)-c_{G_0}(zt_i)
      =(D_0-m_i0)-(D_i-m_0i)=D_0-D_i=c_0-c_i=u-q,
contradicting equality of the two counts. This excludes every four-card rival, proving ern<=4 in the final binary quartic case.

## 6. Conclusion and further implications

For cubic graphs the [full analytic theorem](all-cubic-extrema-agent14.md) handles the binary/uniform cases and gives ern<=3; the multiresidual argument above also specializes to cubic. For every r>=4, Sections 2–5 cover all possible residual alphabets, proving ern<=r. The result uses the earlier edge-uniform half-degree theorem for constant edge counts; both manuscripts are analytic and require independent review of their exact proofs. In addition to the universal bound, the reflection identity (R) and support-extrema property constrain every prospective regular ordinary three-card counterexample. In particular with two distinct non-q residuals and global largest W>q, all supports share extrema A,B and (r-2)B=2W, with r non-q edges of count B at a uniform-W vertex; the symmetric constraint holds at the global minimum below q. These strong restrictions do not yet exclude ern=4 for quartic or higher valency. No novelty or verified-original-count claim is made.
