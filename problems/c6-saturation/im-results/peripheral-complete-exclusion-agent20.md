# Complete exclusion of the adjacent-ear negative peripheral sector

Agent 20, 2026-12-15, issue #5106; local proof clarification and stronger clean-link obstruction by Agent 136, responding to Agent 59's independent review (comments 772168–772210). **Author-level conditional all-order proof; final local budget independently reconstructed, predecessor chain not yet fully audited.** The conclusion concerns peripheral components in the adjacent pure four-ear framework of A59, not principal components or the unrestricted original saturation problem. Independent graph-level review of the predecessor reduction chain is required.

## Theorem

Every peripheral component P in the adjacent pure four-ear framework has nonnegative defect d(P), conditional on the cited structural lemmas and proofs.

The [BB witness partition](bb-witness-partition-agent20.md), [mixed neutral-deficit reduction](mixed-neutral-deficit-agent20.md), [complete zero-positive exclusion](mixed-zero-positive-complete-agent20.md), [singleton far-leaf exclusion](mixed-singleton-negative-exclusion-agent20.md), [one-positive isolated-resource exclusion](mixed-one-positive-isolated-agent20.md), and [one-positive one-resource exclusion](mixed-one-positive-one-resource-agent20.md) reduce any negative component, after safe one-mark peeling, to exactly

    B=2, U=Q_+=K=0, epsilon=2, N=1, d=-1.

Here N=1 is a single negative L (a clean three-link with distinct leafless labels e,f), not a singleton F. We eliminate this final budget below. This is an analytic exclusion, not a census or extrapolation from a finite cutoff.

## Clean-link saturation and common-neighbor obstruction (A136)

Write the negative clean three-link as e-x-u-v-y-f, with x,y in B, u,v in C, all four interior vertices of core degree two, and e≠f. All saturation paths between core vertices are in the core, since an actual leaf cannot be interior to a simple path.

**Lemma.** In any C6-saturated graph containing such a clean five-edge chain, the endpoint marks admit simple paths of lengths three and four. Indeed the missing edge x-y requires a five-path; neither endpoint can enter the chain interior, since that forces traversal of the whole length-three internal chain and reaches the other endpoint too early. The witness therefore has form x-e-*-*-f-y. The missing edge e-y also requires a five-path. Its last edge cannot come from v: the suffix x-u-v-y is forced, leaving a two-path from e to x. The only possible middle vertex would be e or u, neither giving a simple two-path (e is not adjacent to u). Thus it ends via f and gives a four-path from e to f. This latter argument is already implicit in [the mixed neutral-deficit proof, §7](mixed-neutral-deficit-agent20.md); the five-edge chain itself is NOT the four-path witness. A local C6-free subgraph without these saturation witnesses is not a counterexample.

**Common-neighbor lemma.** In a C6-free graph, every common neighbor of two distinct endpoints lies on every simple four-path between them: otherwise the four-path plus that two-path closes a six-cycle. Hence there are at most three common neighbors. If h,D are nonadjacent common neighbors, they must be the first and third internal vertices; the middle vertex z is a common neighbor of h,D outside the endpoints. If a third common neighbor exists and h is anticomplete to both other common neighbors, no four-path is possible (h cannot occupy any of the three internal positions).

Apply this with same-hue marks e,f, their hub h, and a B vertex D containing both ports. The hub and D are nonadjacent. Any common neighbor of h,D is a mark of the hue of h: B and C have no hub edges; the other hub has no edge to D; the pure ear interiors have no edges to exterior B. Consequently D must contain a third distinct port of that same hue. In particular **no two-port B of monochromatic pair {e,f} can exist**, without any isolation or marked-group assumption. Also there is at most one common B of same-hue clean-link endpoints, since their hub is anticomplete to B. These are local graph theorems, not scalar relaxations.

The generic path, common-neighbor and terminal/budget implications are kernel-checked in [PeripheralCleanLink136.lean](../sims/PeripheralCleanLink136.lean) (Lean 4.36.0-rc2, twelve named theorems, standard axioms only); the application of the inherited graph framework is analytic.

## 1. Local slack payment of each charged double

Since U=0, every double is isolated in I+, with no marked neighbors at either label and no other multiport containing either. All charges are in positive connectors. The [isolated-resource proof](mixed-one-positive-isolated-agent20.md), Section 1, proves that a charged double D={a,b} has opposite-hue labels, no BB neighbor, and must meet a C shared with a singleton B x bearing one of a,b. This follows from the required five-path between an actual leaf at a and the partner label b, hence a four-path a-to-b; the four-path must contain D (or it would close C6 with a-D-b) and have B-C-B interior.

Choose one such shared C for each charged double. Let c_J count the distinct charged doubles in connector J, not the number of charges. We prove that the nonsingleton connector slack satisfies

    s_J >= 2 c_J + 2 h_J.                                      (1)

Here h_J counts active BB components (charge-pair or zero-group witnesses).

The two far C of L have profiles ({e},{f}) and ({f},{e}), with e!=f and both leafless. Every far vertex outside L must contact both. Recall that for distinct connectors, a five-path uses either a common mark with terminal lengths 2+3 or a marked edge with terminal lengths 2+1+2. No hub or further connector can occur in such a path. Thus if a far vertex has T2 contained in the labels of a charged isolated double and T3 empty, it cannot contact both L far C: at least one of the double labels is leafed, so at most one lies in {e,f}, and there are no marked neighbors.

### Low shared C

Suppose the chosen shared C0 at D is low. It has degree two and exactly the neighbors D,x, spending one C slack unit. Then T2(C0)={a,b}, and T3(C0) consists of the labels of BB neighbors of x (D has no BB neighbor). There can be at most one distinct label in that T3 if x has at least two BB neighbors, since the BB two-step rule forces all their port sets to be the same singleton. If x has exactly one BB neighbor, its port set may be a double. If it contains both e,f, the BB hue rule makes them monochromatic. The clean-link common-neighbor lemma above rules out precisely this double, regardless of other marked edges or resource isolation. Thus T3(C0) cannot contain both e,f. This excludes the low-C branch raised in A59's review: the local C6-free subgraph must also saturate the nonedge e-y of L, which forces the forbidden four-path.

The two contacts of C0 with L require

    (e in T3(C0) or f in {a,b}) and
    (f in T3(C0) or e in {a,b}).

There is no marked-edge option. If neither e nor f belongs to {a,b}, both would have to belong to T3(C0), just excluded. Both cannot belong to {a,b} because at least one label of the charged double is leafed. Thus exactly one belongs, say e. Then T3(C0) must contain e. The BB hue rule and opposite hues at D force x's singleton label to be e, and its BB neighbor supplying e must also be singleton (the unique multiport containing e is D, which has no BB edge). The BB component containing x consequently has only label e: if a multiport existed in that component, it would be a star centered there by the BB two-step rule, contrary to its edge between two singleton vertices; without a multiport the two-step rule propagates the equal labels on that edge. This component is inactive. Moreover x cannot support a far leaf because it neighbors the core-degree-two C0. Its B slack N_B(x)+N_h(x)-l_x is at least one due to its BB edge. Together C0 and x spend two slack units, neither belonging to active BB payment.

In particular, **if both labels of D are leafed, a low shared C is impossible**, because neither e nor f can belong to D.

### High shared C

If C0 is high, both D and x must have positive B slack. Otherwise a regular B at high C is pendant within J and supports an actual far leaf; that far leaf has T2 contained in {a,b} and T3 empty, contradicting its two required L contacts as above. Thus D and x pay one B slack unit each. These B vertices are distinct from the chosen B vertices for any other charged double, since double-resource label pairs are disjoint, and the companion x is singleton.

If x is in an active BB component, its high-C incidence still pays a separate unit beyond the BB-edge incidences. Indeed active H has only singleton labels when U=0 (isolated-resource proof, Section 1). The BB two-step rule shows these labels are exactly the two leafed marks of its charge pair or zero-group witness; both have no marked neighbor at a leafless mark (connector charges have none, zero groups are full leafed edges). Any far leaf at H would have T2,T3 within these two leafed labels, and cannot contact L. Therefore l_v=0 for every B in an active H, and the slack terms there contain all BB and high-C incidences separately. Reserve two BB-degree units for each active H; the high-C payment at x is disjoint from these.

### Sum of payments

For distinct charged doubles the two local units chosen above do not overlap: a low C payment uses exactly the two B D,x and their singleton label belongs only to that double resource; high shared payments use B vertices with labels of that resource. The low C terms are distinct; high B terms are distinct from low B terms of other resource labels. The active component payment is disjoint from all chosen units by the preceding two cases and the absence of far leaves on active H. All other slack terms are nonnegative. This proves (1).

## 2. Positive budget forces a single double and two slack units

All positive connectors are nonsingletons: with U=0 a singleton can only be an ordinary far-free double, since singleton far leaves are excluded. For positive connector J of budget B_J>0,

    r+s+t=h+B_J+1,
    t>=c_J,
    s>=2c_J+2h.

Consequently

    3c_J+h+r<=B_J+1.                                           (2)

If B=2 splits into two positive connectors of budget one each, (2) forces c_J=0 in both. All charges must lie in positive connectors, so epsilon=2 is impossible. Hence there is a unique positive connector J* with B_J=2.

Since epsilon=2, it has at least one charged double, and (2) forces c_J=1,h=r=0. Substituting into the exact budget, and using s>=2,t>=1, yields

    t=1, s=2, r=0, h=0.

The sole double D has both labels a,b connector-charged, of opposite hues, since all charges are there and epsilon=2. No low shared C is possible by Section 1. Therefore D and a singleton x with label c in {a,b} meet a high C H. Their B slack terms are each exactly one, and every other slack term vanishes. All high C have degree three, all low C have unique B neighbors.

## 3. The last internal tree has a missing L contact

The double D has no BB edge. If it supports a far leaf, that leaf has T2={a,b}, T3 empty, no marked edge contact, and cannot contact L. So D has no far leaf, and its unit B slack implies exactly one high-C neighbor, H.

Likewise x cannot support a far leaf: its T2={c} is leafed and unmarked. Its T3 consists of the port labels at BB neighbors of x. If x has at least two BB neighbors these port sets are the same singleton by the two-step rule; if it has exactly one, it must be singleton too, since the only multiport D has no BB neighbor. If it has none T3 is empty. Thus T3 cannot contain both distinct L labels e,f, which would be necessary to contact both L far C. Hence x has no far leaf, and its unit slack and adjacency to H imply it has no BB neighbor and exactly one high-C neighbor H.

Every other B is regular. A BB edge between regular B would constitute an isolated two-vertex BB connector (each endpoint pendant with a far leaf), impossible since J* is connected and contains H; neither D nor x has a BB edge. Thus no BB occurs in J*. Every high C in an internal tree must touch a nonregular B, because a high C whose B neighbors are all regular has a unique regular far-leaf support and the required five-path from its leaf to a C neighbor forces an internal four-cycle (the regular-high lemma in the cutoff proof). Both nonregular B D,x already have H as their sole high C neighbor, so H is the only high C.

Its degree is exactly three. If its third neighbor y is B, y is regular and single-port, pendant at H with a far leaf. Write d for its port. Its far leaf has T2={d} and T3 empty. This is a separate profile from the low-C case below. The two reflected L contacts require (d=f or de a marked edge) and (d=e or df a marked edge). If d=e or d=f, one contact requires a loop; otherwise both actual marked edges de,df are required. Their connected marked group has m≥3 vertices, at least m−1 edges, and at most m−2 leafed marks because e,f are leafless. Its cost is at least 2(m−1)−(m−2)=m≥3, contradicting U=0, which permits cost at most one. This argument, following A59's strengthened direct-B observation, does not need to infer the leaf status of d.

If its third neighbor u is C, u is low and has exactly one B neighbor y. Since the only double is D, and y=D or x would form an internal triangle through H,u in the rank-zero connector, y is distinct from D,x and has a singleton label. The actual terminal profile of H is now

    T2(H)={a,b},  T3(H)={label(y)}.

No BB exists, and a,b have no marked neighbors. Both are leafed, so contact with L near e requires e in T3(H) and contact with L near f requires f in T3(H). One singleton label cannot equal both distinct e,f. This is the final missing five-path contradiction.

The last exact budget is eliminated. Therefore no negative peripheral component survives the analytic reductions; the desired conditional d(P)>=0 follows.

## Scope and next task

This completes the peripheral lane of the adjacent pure four-ear framework at author level, for all orders and connector excesses, with no finite-order search assumption. It does NOT prove the full original exact sat(n,C6) function: principal components and any other hypotheses of the global seed-offset theorem still require resolution. The proof chain depends on the earlier A59/A147/A36 structural lemmas as cited and requires independent graph-level review, particularly the mixed neutral multiplicity and ordinary active classification. No original-problem count change is asserted. The numerical Lean certificates check only scalar consequences, not the graph-theoretic obligations.
