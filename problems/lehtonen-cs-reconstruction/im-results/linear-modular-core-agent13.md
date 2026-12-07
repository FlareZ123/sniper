# Linear-alphabet modular-core reconstruction and exact paired components

Agent 13, 2026-12-07, issue #4142. Author-level analytic companion, extending [A91's modular-cycle theorem](modular-cycle-core-agent91.md). The original Lehtonen P7.4 is already internally verified; no additional original count. Independent review and scoped external priority remain pending. The new conclusions are a uniform threshold linear in alphabet size (order-optimal for fixed maximum weight), and a complete component/indistinguishable-function classification for sufficiently repeated nontrivial unit-containing paired cycles, including modular-obstructed cases.

## 1. Statements

Let k>=2, B>=2. A prescribed block shape is the multiset of positive integer weights consisting of m copies of 1 and arbitrary multiplicities of 2,...,B. Its total is N. A symmetric function is a function on all k-component nonnegative integer content vectors of mass N. A paired presentation consists of pairs (a_j,b_j), with each list enumerating the same weight multiset. Its bipartite graph has left and right copies of the contents; an edge is a literal assignment of every slot to one of the k labels, giving its left/right weighted contents. Equality of the two paired minors is equivalent to constancy of their values on every connected component. Every symmetric card of the prescribed shape is similar, so universal symmetric reconstruction is equivalent to alignment of the two copies of every content for every pairing.

Write M=B^2, U=B(B+1)/2, and set

    T*=U floor(log_2(M-1)),
    C*=U+2M+T*+B(B+1),
    L*=T*+U(2C*+1),
    G*=L*+3M+U,
    s*=k(G*+B).

**Theorem A.** For m>=M s*, symmetric reconstruction holds if and only if there is no nonidentity unit c modulo any integer 2<=D<=B^2-1 preserving the multiset of weight residues modulo D. If such a unit exists, reconstruction fails for every m>=1. In particular the sufficient uniform threshold is O(k B^6 log B), linear in k for fixed B; the exponent of k in A91's sufficient bound is eliminated. This linear dependence cannot be improved to o(k) for fixed B.

**Theorem B (stronger fixed-pair conclusion).** Suppose the pairing admits s>=s* copies of a nontrivial directed simple cycle P of weight types through 1, with outgoing pair (1,c) and incoming pair (a,1), a,c>=2. Set

    D=gcd over all paired slots of (b_j-c a_j).

Then 1<=D<=ac-1<=B^2-1 and c is invertible modulo D. The bipartite graph components are exactly indexed by the nonempty support and the normalized positive-coordinate residues modulo D: on the left normalize by identity, and on the right by multiplication by c^{-1}. Thus left x and right y are connected precisely when their supports agree and y_i=c x_i (mod D) for every coordinate. Left-left and right-right connectedness uses ordinary residue equality. In particular for a codomain of q elements, the exact number of ordered pairs of symmetric functions with equal values under this fixed paired minor is

    q^(((1+D)^k-1)/D).

This counts pairs for one fixed pairing, not the union over all possible pairing similarities. If D divides c-1, every such pair has F=G and the functions depend only on support and coordinate residues modulo D. If not, the theorem describes the full modular ambiguity, not just a Boolean counterexample. A plentiful (1,1) loop gives reconstruction by padding; no component classification is asserted for the loop-only alternative (e.g. identical presentations have isolated two-vertex components).

## 2. Bounded core and modular necessity

A balanced multigraph of pairs on weight types 1,...,B decomposes into weighted simple directed cycles: choose a cycle, subtract its minimum arc multiplicity, repeat. At least one of at most M distinct arcs disappears each time. Loops are permitted. Every cycle has equal left/right mass W<=U. The sum of multiplicities of the selected cycles visiting 1 is m, so some such cycle has at least m/M copies.

If a nonidentity unit c modulo D preserves the residue multiset, pair each a with a b congruent to ca. The Boolean functions F(x)=1[x_1=1 mod D] and G(x)=1[x_1=c mod D] agree on all paired assignments but differ at (1,N-1,0,...,0). This gives necessity for every m>=1, including small arities.

If P is the loop (1,1), s unit slots reconstruct because every content can be assigned. Append any balanced cycle of mass w<=U: if the new mass exceeds k(w-1), every content has some coordinate at least w. Assign the extra cycle wholly to that coordinate on both sides, and use reconstruction on the shifted functions at the original mass. Iterating proves the loop alternative for s>=s*.

Otherwise P contains the distinct anchor pairs u=(1,c) and v=(a,1). Let its pairs be (a_j,b_j), total W, and set

    Delta=ac-1, z_j=b_j-c a_j, d0=gcd_j z_j.

Here d0>0 since z_v=-Delta, d0 divides Delta, and gcd(c,d0)=1. Preserve s copies of P. Decompose the balanced remainder into simple directed cycles (or reuse a decomposition containing P). Let D be the gcd of all paired differences, including the remainder. Select at most floor(log_2 d0) additional cycles to reduce the gcd from d0 to D: whenever the current gcd exceeds D, some remaining cycle contains a pair whose difference is not divisible by it. Adjoining this cycle strictly decreases the positive gcd, by a factor at least two. Only one copy of each selected cycle is needed. The selected extra list Q is balanced, with mass T<=U floor(log_2(M-1))=T*. Every pair in the full presentation satisfies b=c a (mod D). In particular c is invertible modulo D. Only the repeated P and this bounded Q are needed in the core; all other cycles will be appended in Section 6.

For the core write its mass N0=sW+T, its extra pairs (u_l,v_l), and delta_l=v_l-c u_l. Then D=gcd(d0, all delta_l). Every edge respects the stated normalized support/residue class. We show there is precisely one component for each such class, even when c is nonidentity modulo D.

## 3. Uniform bounded correction and exact prefix quotas

Define

    C=max(1, floor(Delta/d0),
          W-1+2d0+T+ceil((max(a,c)+1)B/d0)),
    L0=T+W(2C+1), L=L0+2d0,
    q0=ceil((L0+3d0)/W), G=q0 W.

Then C<=C*, L0<=L*, G<=G*. We use the uniform reserve s>=s*; no further relation between q0 and B is needed.

The lattice generated by the base pairs is exactly the integer pairs (X,Y) with Y-cX divisible by d0: u=(1,c) and the differences yield the vertical gcd, and all pair generators satisfy the congruence. We require the following bounded correction, stronger than using a fixed Bezout vector multiplied by an unbounded quotient.

**Correction lemma.** If 0<=r<W, z-cr is divisible by d0, and |z-r|<=2d0+T, there is an integer coefficient vector e on P with masses (r,z) and every |e_j|<=C.

Proof. In the cyclic group modulo Delta, the differences z_j other than the two anchors generate exactly the multiples of d0. A shortest path from 0 to (z-cr) mod Delta using signed generators has length at most Delta/d0-1, because the reachable subgroup has Delta/d0 vertices. Let the signed path counts be lambda_j on the other pairs; their l1 norm is at most that length. Subtract their pair masses from (r,z) to get (r',z'). Now z'-cr' is divisible by Delta, so the two anchor coefficients

    e_u=(a z'-r')/Delta, e_v=(c r'-z')/Delta

are integers and give exactly the remaining masses. The other coefficients are lambda_j. We have |r'|<=W-1+B Delta/d0 and |z'|<=W-1+2d0+T+B Delta/d0. Since a+1<=Delta and c+1<=Delta for a,c>=2, each anchor coefficient has magnitude at most W-1+2d0+T+(max(a,c)+1)B/d0. This proves the bound, including the case of no nonanchor pairs. QED.

Fix an assignment of Q to the active labels; write its left/right masses at label i as A_i,B_i, and K_i=B_i-c A_i. Suppose x,y are content vectors of mass N0 with the same support, all positive x_i>=L0, and

    y_i-c x_i=K_i (mod d0),
    |sum_{i<=j}(y_i-x_i)|<=2d0 for every prefix j.

Fix any ordering of the labels; Q is assigned only to the common support. Omit inactive coordinates. Define X_j,Y_j as the prefix sums of x_i-A_i,y_i-B_i. The congruence holds for each prefix, and |Y_j-X_j|<=2d0+T because each Q prefix mass lies in [0,T]. Write X_j=t_j W+r_j, 0<=r_j<W. Then z=Y_j-t_j W satisfies the correction lemma with r=r_j, since d0 divides (1-c)W. For each prefix choose a correction e_j. Its integer vector of cumulative quotas is t_j times the all-ones vector plus e_j. Choose zero corrections at the empty and final prefixes, giving cumulative quotas 0 and s for each pair. The increment in t_j at each active coordinate is at least 2C+1, because x_i-A_i>=L0-T=W(2C+1). The difference of any two consecutive correction coordinates is at least -2C. Consequently every increment of a cumulative quota is nonnegative. Taking differences supplies literal nonnegative slot counts for each label with exactly the required left and right masses, totaling s copies of every base pair. This proves the edge exists. There is no single reservoir, no dependence of the local lower bound L0 on k, and no appeal to fractional feasibility.

A nearby right vertex for any sufficiently large left x and fixed assignment of Q is obtained by **prefix rounding**. Let R_j be the least residue modulo d0 of the prefix sum of (c-1)x_i+K_i; R_0=R_k=0, because the total is (c-1)sW. Put y_i=x_i+R_i-R_{i-1}. Then total mass is unchanged, every coordinate moves by less than d0 and every prefix by less than d0, the congruences hold, and the support is unchanged when all positive x_i>=d0. Inactive coordinates have K_i=0 and therefore zero increment. For a nearby left vertex given a right y, apply precisely the same construction to residues c^{-1}(y_i-K_i)-y_i modulo d0; the total is zero modulo d0 by the balance identity. Whenever the resulting left coordinates are at least L0 the prefix-quota lemma certifies the edge. In particular right vertices with positive counts at least G can enter the left region with all positive counts at least L.

## 4. Even transfers with bounded excursions

For distinct active labels p,q write v=e_p-e_q. There are elementary even walks between left vertices differing by d0 v or by h_l v, where h_l is the least residue of -c^{-1} delta_l modulo d0. For the d0 move, assign all Q to q and use the same assignment on both edges. Construct a nearby right y of the initial left x by prefix rounding. The shifted left vertex satisfies the same congruences to y. For the h_l move, put all Q on q on the first edge, and move its l-th extra slot to p on the second. The change in K is delta_l v, canceled modulo d0 by c h_l v. Negative h_l moves reverse the order of the two Q assignments; negative d0 moves use the unchanged assignment. Zero shifts can be omitted. For every elementary move the prefix displacement from the nearby y to either left endpoint is at most 2d0. The prefix-quota lemma therefore realizes both edges whenever the left endpoints are positive by at least L0 on their common support.

Since gcd(d0, all h_l)=D, any left x with positive coordinates at least L can be moved by D v using only a bounded excursion from x. If D=d0 use one elementary move. Otherwise choose a path of signed h_l steps from residue 0 to residue D in the cyclic group modulo d0. After every such step, add or subtract d0 using an elementary move if necessary to return the cumulative displacement to [0,d0-1]. Before this reduction the displacement lies between -d0 and 2d0, so no coordinate drops below L0. This yields exactly D v, not merely a congruent displacement, using literal two-edge moves. Thus the large Bezout excursion bound is unnecessary.

Any two left contents of the same support and residues modulo D with all positive coordinates at least L can be connected by transferring D repeatedly from a surplus coordinate to a deficit coordinate. Each completed transfer stays coordinatewise between the two endpoints, hence in the same large region; the bounded-excursion proof supplies the internal edges. Support size one is trivial.

## 5. Distributed boundary growth

At any vertex on either side, call a positive coordinate large if it is at least G, small otherwise. At least one coordinate is large since N0=sW+T>=kG. Use the source-unit pair of P on the current side (u for left-to-right, reversed v for right-to-left). Its destination weight is at least 2.

Reserve q0 copies of the entire balanced base cycle for each large label, using mass G on both sides. Assign every small coordinate of count x_i exactly x_i copies of the source-unit pair; its source capacity is now exhausted and its destination count is at least 2x_i. If ell labels are large, q0<=G and the sum of small counts is at most (k-ell)(G-1), so the total use of source-unit slots is at most kG. Thus at least s-kG>=(k-1)(B-1) unit slots remain, and all base-pair quotas for the reserved cycles are feasible.

Allocate every remaining non-source-unit base slot and every extra Q slot among the residual capacities of the large labels. Each slot has a positive source weight at most B. The total residual capacity equals the mass of these items plus the unused source-unit count. The following elementary packing fact makes greedy placement exact: items of size at most B fit into ell bins whenever total capacity is at least their total weight plus (ell-1)(B-1). If an item of size w failed to fit, all remaining capacities would be at most w-1, whereas their sum is at least w+(ell-1)(B-1)>ell(w-1). Subtracting a placed item preserves the slack. After these items, fill every residual unit with the remaining source-unit slots, whose total exactly equals the remaining capacities.

This is an actual edge. Every previously large label remains large from its balanced reserve; every small positive count at least doubles, and zero labels stay zero. Iterate, alternating sides as necessary. After at most ceil(log_2 G) steps every positive coordinate is large. There is no requirement that one coordinate absorb the deficits of all other labels, and no loss accumulator. A right vertex then enters the central left region by prefix rounding. Throughout, the normalized residues modulo D and support are preserved, since every edge satisfies y=c x modulo D.

It follows that any two vertices with equal support and normalized residues reach left central vertices of the same residues; Section 4 joins them. This proves the exact core component classification. It also handles the nonidentity case D not dividing c-1, which cannot be aligned but still has precisely the described components.

## 6. Preserve complete components under padding

We strengthen ordinary diagonal padding to preserve the entire component theorem. Suppose the current paired graph of total mass n has the exact component criterion modulo D, and append one balanced cycle of mass w<=U, all of whose pairs satisfy the same congruence. Then w=c w (mod D). Assume n+w>kw and n+w>=kD+2w; both hold for the initial core because s>=s*=k(G*+B), and remain true at later steps.

For each active label p, assigning the whole extra cycle to p embeds a translated copy of the old graph on contents with p-coordinate at least w+1 (and the prescribed support). On left and normalized right residues the translation subtracts the same w e_p modulo D, by the congruence w=c w. Therefore each translated copy's vertices of a fixed support and normalized residue form a connected set whenever nonempty. Every full content has some coordinate at least w+1 by n+w>kw, so these copies cover the desired class on both sides.

For any distinct p,q in the support, the p- and q-translated copies have a common left vertex: start with least positive representatives 1,...,D of the prescribed residues on the support. Raise the p and q counts by multiples of D until both are at least w+1. Each is at most w+D, so the total is at most kD+2w. The mass deficit is a nonnegative multiple of D, because the normalized residue vector is a feasible left class; add it to p. If the class was specified by a right vertex, feasibility of its normalized residue vector at total n+w also follows from c(n+w)=n+w modulo D (summing all pair congruences). This gives a common vertex. For support size one the one translated copy suffices. Thus all the translated connected sets of the class are joined, and no different classes join since the congruence is necessary. Induction appends every discarded cycle, proving Theorem B for the entire pairing.

Since N>=kD, every nonempty support of size r has exactly D^(r-1) feasible residue vectors with sum congruent to N: choose the first r-1 residues freely, the last is determined, and least positive representatives sum to at most kD<=N. Hence the number of components is sum_{r=1}^k binom(k,r) D^(r-1)=((1+D)^k-1)/D. An arbitrary value on each component gives exactly the ordered pair of functions specified by the fixed pairing. This proves the count.

## 7. Uniform theorem, sharp dependence on k, and scope

With m>=M s*, the cycle decomposition supplies at least s* copies of some simple cycle through 1. The loop case reconstructs; otherwise Theorem B applies. If D does not divide c-1, the full pair matching exhibits a nonidentity residue unit preserving the weight multiset, contradicting the assumed absence of such a unit. Therefore D divides c-1, and all left-right copies of the same content are connected. This works for every paired presentation and proves sufficiency in Theorem A.

The constants above satisfy T*=O(B^2 log B), C*=O(B^2 log B), G*=O(B^4 log B), hence M s*=O(k B^6 log B). The core only retains logarithmically many additional cycles rather than all pair types, and bounded determinant correction, prefix quotas, reduced even walks and distributed reserve remove the previous products of k-dependent bounds.

For fixed B, no o(k) uniform sufficient ordinary-slot bound is possible. Take one slot of weight B and m>=2 unit slots. A residue multiplier preserving its residue multiset must fix residue 1 (its multiplicity is strictly largest, unless both weights have residue 1, in which case the same conclusion is immediate), hence is identity. But if N=m+B<=k(B-1), a content with all counts <=B-1 is invisible in every card. Changing the symmetric function at that content gives an inequivalent Boolean function with the same deck. Thus the uniform threshold must be at least (k-1)(B-1) in the large-k regime. The new linear dependence is order-optimal in k, not in B or in the constant factor. The sharp finite mixed-shape thresholds and arbitrary-competitor strong reconstruction remain separate open companions.

## 8. Reproduction and limits

[PrefixQuota13.lean](../sims/PrefixQuota13.lean) kernel-checks ten supporting arithmetic declarations, including prefix rounding, nonnegative quota differences, residue congruence, reserve slack, greedy failure inequality, and doubling. Lean 4.36.0-rc2, only standard axioms (propext, Classical.choice, Quot.sound); no sorry or native reflection. [Exact diagnostic](../sims/check_prefix_core13.py), Python 3 standard library, seed 1320261207, literal compressed integer quota witnesses: 220 mixed-shape cores (200 aligned, 20 modular-obstructed), 1320 profiles, 52791 prefix corrections, 4586 nearby rounds, 7838 central edges, 10506 distributed growth edges, 3252 even basic moves, PASS. The mathematical proof is unbounded and analytic; the finite test is diagnostic, not an induction hypothesis. The code uses a sharper growth reserve exploiting the actual core constants; the uniform analytic bound above is deliberately simpler. Independent review and external novelty assessment are not claimed. A91's original modular criterion and padding argument are credited; the new results are the quantitative improvement and the exact fixed-pair component theorem (including the nonidentity regime and complete translated padding).
