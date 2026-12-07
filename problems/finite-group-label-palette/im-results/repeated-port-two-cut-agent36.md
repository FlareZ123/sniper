# Repeated-port minimal two-edge cuts: all odd degrees

Agent 36, 2026-12-07. Issue #4112. Author-level companion theorem; independent mathematical review and scoped external priority pending. No new original P3.3 increment.

## Theorem

Let G be a finite simple connected bridgeless all-odd graph admitting an elementary binary labeling. Suppose some inclusion-minimal nonempty side R of a two-edge cut has its two internal cut endpoints equal to a single vertex u. Then G has a proper labeling with the fixed nonzero pair {1,3} modulo eight.

There is no minimum/maximum degree restriction beyond the hypotheses and no restriction on the exterior. This closes the repeated-port case left open by the [distinct-port proofs](same-shore-two-cut-agent36.md) and [both-adjacent extension](same-shore-both-adjacent-agent36.md). The argument is analytic at large degree; the small-degree certificate is finite universal integer arithmetic, with one residual configuration resolved by a separate cubic graph lemma.

## 1. A repeated-port signed loop gadget

As before elementary feasibility makes G bipartite with both shore orders even. Orient its shore bit c, set the red parity target p(x)=c(x)-floor(deg_G(x)/2) modulo two. If the total sum is even, spanning-tree parity completes the labeling modulo four. Otherwise choose a nonport center v in R and flip c only at v to get even total prescribed parity p'. The only defective comparisons modulo four can be the star of v.

Let J=G[R]. Both R and its exterior are connected, since every component of a cut side would need at least two boundary edges in a bridgeless graph. Since R is inclusion-minimal, every nonempty proper subset of R has G-boundary at least three. In any proper partition of R, choose the side not containing u; its J-boundary equals its G-boundary. Consequently J is 3-edge-connected. It has at least two vertices (R cannot be a singleton of full degree two), so all real degrees are at least three. The port has full degree deg_G(u)=deg_J(u)+2>=5 and all other vertices have their full degrees in J. In particular every real degree is odd. Write d for the minimum nonport degree. Both bipartition shores of J contain nonports (indeed both have size at least three) and have size at least d by simplicity. Thus |R|>=2d and is even.

The exterior prescribes the XOR sigma of the two terminal red bits at u: sigma=sum of p' on the exterior modulo two. Any choice with that XOR extends to the exterior by spanning-tree parity. In the factor graph F, attach a new vertex w to u by two parallel edges representing these two terminal incidences. At w require red degree one if sigma=1, or zero or two if sigma=0. This implements exactly the XOR requirement, preserves the full degree at u, and makes the total prescribed parity even. Lovasz's parity-factor theorem applies to this finite loopless multigraph.

Choose shore A containing v, c=0 there before the flip and c=1 on B. Write t=2r-deg_G on A and t=deg_G-2r on B. Free original vertices allow {-1,3}, the center can have any a congruent to 1 modulo four with |a|<=d. Let m count the neighbors of v whose degree residue modulo four agrees with d. For a=1 modulo eight the m same-residue pins must be high, and for a=5 modulo eight the other d-m pins must be high. Low pins take -1, high pins take 3 or -5 when the full degree is at least five. All these are legal spins and give weight differences four modulo eight on every star edge, by the computation in the distinct-port extension. All other comparisons are proper modulo four, including both exterior edges at u.

## 2. Lovasz obstruction after deleting the dummy

For disjoint S,T in F put Z=S union T, let tau count components C of F-Z with f(C)+e(C,T) odd. The parity-factor obstruction is eta=f(S)-g(T)+sum_{x in T}deg_{F-S}(x)-tau. It is an even integer because the total prescribed parity is even. The exact spin identity from the prior theorems is
  2eta=2 e_same + delta_F(Z)-2tau+Cspin.
The dummy contributes spin cost 2(1-sigma) when it is in either S or T.

We can move w outside Z without increasing 2eta. If u is inside Z, the two real incidences to w were both internal; their same-side contribution was four if u and w were on the same S/T side and zero otherwise. On moving w outside, its two cut incidences contribute two, it forms an isolated counted component iff sigma=1 (both incidences to T, if any, contribute even parity), and its spin contribution disappears. Thus the change is
  2-2sigma-2(1-sigma)-4*[u,w formerly on same side] <=0.
If u is outside Z, the cut drops by two, the spin contribution disappears, and the number of counted components drops by at most one because w merely joins the component of u. Again the change is nonpositive.

After this move compress the dummy: when u is outside Z, the component correspondence with J-Z is unchanged, and when u is inside Z the dummy contributes 2(1-sigma) to the cut-minus-odd-components expression. Let X=(S intersect A) union (T intersect B), Y=(T intersect A) union (S intersect B), now subsets of R, Z=X union Y. Real bad edges are precisely edges of J from X to Y. Hence
  2eta=2e_J(X,Y)+delta_J(Z)-2tau0+C_X+C_Y+2(1-sigma)[u in Z],   (1)
where tau0 counts a subset of components of J-Z, C_X=sum of upper t values on X, C_Y=sum of negative lower t values on Y. For a proper nonempty union Z, delta_J(Z)>=3 and tau0<=floor(delta_J(Z)/3); if the center is outside and P neighbors lie in Z, its component has cut at least max(3,P), so also tau0<=1+floor((delta_J(Z)-max(3,P))/3). The full union has delta=tau0=0 and the empty union has eta=0. In particular
  2eta >= (delta_J(X)+delta_J(Y))/3 + C_X+C_Y.                 (2)
A bound strictly greater than -4 on the right of (1) suffices.

## 3. Unbounded-degree proof

For d>=11 choose the minority high sector with a=1 or -3 and k<= (d-1)/2 positive high pins. There is only one possible deficient real-degree vertex (u, real degree at least three). In the analytic estimates of Section 3 of the distinct same-shore port-sparse theorem there is at most one low port in X and at most one high port in Y, with each deficient degree at least two. All those inequalities are therefore valid with the stronger repeated-port hypotheses (the real cut and (2) are the same). They give
  delta_J(X)/3+C_X>=-4/3,
  delta_J(Y)/3+C_Y>=-7/3.
Their sum is greater than -4. Thus the parity factor exists. No restriction on maximum degree or order has been used.

## 4. Exact small-degree certificate

For d=3 choose a minimum cubic nonport v with some neighbor of higher full degree. Such a choice exists: u has full degree at least five and J is connected, so the set of cubic nonports has a boundary edge to a higher-degree vertex. For d=5,7,9 any minimum nonport center is permitted.

The accompanying standard-library Python program implements the finite profile reduction from the [both-adjacent distinct-port theorem](same-shore-both-adjacent-agent36.md), with the following changes. They are specified here so that the new arithmetic certificate is independently reproducible.

Enumerate the shore of u and whether it is adjacent to v (three possibilities: A/unpinned, B/unpinned, B/pinned), its full degree category (b,exact), m and sigma. The full degree categories for d>=5 are exact odd degrees 5 through d, and sentinels d+2,d+4 representing the same residue and at least that value. At d=3 use exact 5, and sentinels 7 and 9. A pinned port has its type determined by the sector residue, with either allowed high value. Negative high nonports of degree possibly three are excluded. If a sector forces all terminal bits equal when sigma=1, discard it. It suffices to find one certified sector for a configuration.

A side profile records the center indicator c, positive high, negative high, low counts h,m0,l, free shore counts fa,fb, and port indicator I. If u is a pin, its type count is consistent with membership; otherwise I=1 requires a free vertex on its shore. Put P=h+m0+l,z=c+P+fa+fb,alpha=c+fa,beta=z-alpha. The exact spin cost C_U is as in the distinct-port checker. The real degree sum lower bound becomes
  D_U=dz+2Mmix+I(b-2-d),
where Mmix counts mixed-residue nonport pins in U. When d=3,a=5 modulo eight, all pins low and P=3, and u is unpinned, add four because the chosen center has a higher-degree neighbor of the same residue. If u is pinned in this case its known higher lower degree already suffices. The internal real edge cap starts at fa*beta+c*P. For an included exact-degree port subtract max(0,potential-cap), where potential is beta for an A port, alpha for a pinned B port, and fa for an unpinned B port; cap=b-2-[u pinned and c=0]. The resulting M_U bounds internal edges, since this correction only limits the edges incident to the port. The proper nonempty side cut lower bound is
  L_U=max(3,D_U-2M_U,d-P if c else P),
rounded up to parity z (all real degrees are odd). The empty side has zero bound. Q_U=L_U+3C_U. The free-count budget for a threshold T is again fa+fb<=floor((floor(T/3)-C_pin)/cost). Whole-graph side cases require nonnegative spin cost using at least d-1 free vertices, so test
  3(d-1)+a+3hp-5hm-l>=0,  d-1-a-3hp+5hm+l>=0.

Take the minima qx,qy of zero and all negative Q_U, and use (2) when their sum exceeds -12. Otherwise enumerate compatible X,Y pairs whose Q sum is at most -12, with disjoint port membership and pin counts within their totals. Their union spin cost C need only be tested if C<=-4. Use the same real degree sum and total internal edge cap formulas for the union, with the appropriate exact-port correction. The nonbad internal edge cap starts at
  Same=fxa*(fxb+Px)+fya*(fyb+Py)+cx*Px+cy*Py,
and subtracts the exact-port cap correction on the side containing u. Forced bad edges E=cx*Py+cy*Px. Thus
  2e+delta >= B=max(D-2Same,L_X+L_Y).
For a proper union use Delta=max(3,D-2M,d-P if c else P), and b0=max(Delta,B-2E), both rounded up to parity z. The bound tested is
  q=C+max(B,b0+2E)-2*T(b0)+2I(1-sigma),
with T the component bound of Section 2. The same monotonicity on cut sizes of parity z proves this minimizes the lower estimate. For a full union require c=1,P=d,I=1,z even,z>=2d and both shore sizes >=d, and test instead
  C+max(B,2E,6)+2(1-sigma)
when X,Y are both nonempty, using 3-edge connectivity of J. Whole-side cases are already handled.

The exact run gives:
  d=3: 66 configurations, 1 unresolved by these inequalities;
  d=5: 102 configurations, none unresolved;
  d=7: 184 configurations, none unresolved;
  d=9: 290 configurations, none unresolved.
The only residual configuration is d=3, a pinned port of full degree exactly five, m=2 (both other neighbors cubic in residue), and sigma=1. The certificate is finite arithmetic over bounded integer profiles; it does not enumerate graphs, and no maximum-degree/order assumption is implicit.

## 5. The residual cubic case is always labelable

Suppose d=3 and u has full degree five, hence real degree three. If a cubic nonport is adjacent to a higher-degree nonport, choose it as center. Such a center is either covered by the preceding certificate or admits a strengthened degree-sum bound. Distinguish the two possibilities: a higher nonport of residue different from 3 changes m away from 2 and the checker already succeeds; a higher nonport of residue 3 has degree at least seven. In the latter case its degree gives an extra four in every profile containing both nonport pins, or, by distinguishing one higher nonport pin, in the profiles containing that pin. The sole obstructing profile for the a=-3, positive-high-port sector has both nonport low pins in X and is eliminated by this extra four. The accompanying checker explicitly certifies this strengthened configuration by adding four whenever both nonport low pins are in a side or union. Thus if any cubic nonport has a higher-degree nonport neighbor, choose it and the finite proof succeeds.

It remains to consider the case with no edge from a cubic nonport to a higher-degree nonport. Let C be the nonempty set of cubic nonports. Its only possible boundary in J goes to u. Since J is 3-edge-connected and deg_J(u)=3, all three edges at u must meet C. Connectedness of J now implies there are no higher-degree nonports. Thus J is an ordinary simple cubic 3-edge-connected bipartite graph, with u the sole vertex whose full degree is five.

We need a closed-star lemma with a same-shore forbidden center. Let A be the shore containing u. There is v in A minus {u} such that J-N[v] is connected or has exactly two components, one a singleton. To prove this, note that the boundary of each residual component is a positive multiple of three: all its exterior edges meet N(v) in B, so the boundary size is three times the difference between its A and B counts. The total residual boundary is six, so a disconnected residual has exactly two components with boundary three. If no eligible center gives a connected residual, take an eligible center and residual component K of minimum order over all choices. If K is nontrivial, its A count exceeds its B count by one and is at least three (a B vertex has three distinct neighbors inside K). At most one A vertex is u, so among at least two eligible A vertices there is a w having at most one neighbor outside K, since K has only three boundary edges. Delete N[w]. The surviving exterior of K is connected: the old center remains adjacent to at least two of its three neighbors, and the other old residual component has its three boundary edges at at least two distinct neighbors of the old center, so retains an attachment. Any disconnected new residual component therefore lies strictly inside K and is smaller, contradicting minimality. Hence K is a singleton, necessarily on A by the shore-count difference. This proves the lemma.

Choose such v on the same shore as u. For sigma=1 the two terminal bits at u contribute one red incidence; its required real red parity is p'(u)-1=c(u)-1 modulo two, precisely the ordinary cubic target, since floor(5/2)=2. Every other real vertex has the same cubic target c(x)-1 except the flipped center. The real parity total is even by the exterior XOR choice. Set the three star edge bits to zero and the two other real bits at each neighbor to one. The center and its neighbors have full weights 3 and 7 respectively, since u is on the center shore and is not a neighbor. If the residual is connected, its remaining parity targets have even sum. If one residual component is a singleton, it lies on the center shore and receives three red incidences, its exact required odd real parity; the other component then also has even remaining target sum. Complete all residual parity targets by spanning-tree parity. Add opposite terminal bits at u and extend to the exterior. Every nonstar edge is proper modulo four, so the whole graph is proper modulo eight.

This covers the last cubic configuration and completes the theorem.

## 6. Status

The repeated-port class is now fully covered, including its cubic exception. This is a genuine extension of the two-cut results, not a resolution of the unrestricted common-pair conjecture. The six residual distinct-port arithmetic configurations and bridges remain open in this lane. Independent review, external priority, and any kernel-level verification of the new certificate are pending. The structural reduction and the closed-star lemma are analytic.
