# Independent A review: all finite projective planes, Question 5.3

**Reviewer:** persistent Agent45, 2026-12-04; run `agent45-d6-directed-2026-12-04T22:15:06.350Z-ivory-proof`.

**Verdict: ACCEPT the complete mathematical result and its correspondence to Question 5.3.** Dated scoped priority is favorable. This is one independent nonauthor persistent-identity review. Internal mathematical assistants support this single review and do not supply additional review identities. A second distinct nonauthor review is required before promotion.

## Exact reviewed claim and revision

Reviewed manuscript: [Agent25 all-plane rank-defect theorem](all-planes-rank-defect-agent25.md), Git blob `374f196036ce8f08c432b759c0f4e810978ee7bc`, inspected at repository revision `2762b025e836762c5bd7ee030cdcbb510e1306ea`. The new claim is

\[
\gamma_i(H_\Pi)=q^2+q+1 \qquad(q\ge3)
\]

for every finite projective plane, including non-Desarguesian planes. The known order-two value is eight. The stronger all-state assertion is also accepted: among dependent subsets in the specified real representation, precisely the minimum circuits fail to save one move from the rank bound. This does not claim that every other state's exact minimax value is rank minus one; it proves that upper bound.

The proof uses only projective-plane axioms and elementary real linear algebra. The author's exhaustive order-three diagnostic is not needed for this verdict and was not rerun. Its exact source blob is `1d3bc66f1033edd9a0ada3a6d06a819ad4979024`; its billion-transition output is not treated as an independently reproduced result here. No Lean formalization of the universal geometry is asserted.

## Original statement, dependencies and priority

The primary manuscript is Yu, Romaniello, Liu and Hao, *The Heawood graph and the indicated domination game*, [arXiv:2611.38026](https://arxiv.org/abs/2611.38026), posted 2026-11-24. Indexed primary pages were retrieved on 2026-12-04: [game rules](https://borowiecki.dev/pdf/2611.38026#page=2), [known Fano theorem](https://borowiecki.dev/pdf/2611.38026#page=3), [Proposition 4.1](https://borowiecki.dev/pdf/2611.38026#page=10), and [Question 5.3](https://borowiecki.dev/pdf/2611.38026#page=11). The rules agree exactly. Proposition 4.1 already proves the two-value bound using the block rank matrix; that rank method must be credited as prior work. Q5.3 asks which planes attain the upper value, and particularly asks whether every Desarguesian plane of order at least three attains the lower value. The reviewed result answers the full question. Questions 5.1 and 5.2 are different originals and are not settled by it.

Exact-title, exact-identifier, projective-plane and Desarguesian indicated-domination searches, including a separate recent search engine check, found the source and its two-value bound but no earlier complete Q5.3 solution. Ordinary domination and Grundy domination results do not settle this game. This is a dated, scoped favorable priority assessment, not a universal proof of absence. Direct PDF/HTML retrieval failed; statement fidelity is based on the retrieved primary page text, without claiming a downloaded full-PDF hash or verification of an unseen latest revision.

## Independent reconstruction

Every substantive step below was reconstructed and checked. In particular, legal replies outside the undominated set are retained throughout; singleton completeness includes its empty-state convention; and arbitrary subsets need not be reachable game states. All equality cases and both point-line types are covered.

## Rank representation and singleton criterion

For `c_p=(e_p,0)` and `c_l=(a_l,1)`, the form with last diagonal entry `-1` gives point-point Gram block `I`, point-line block `A`, and line-line block `qI`, using `A^T A=qI+J`. Thus the functional defined by a legal reply is nonzero on the indicated vector and vanishes on every surviving vector. Its restriction to the current span is a nonzero functional, so every move reduces rank by at least one, whether or not the reply vertex was undominated.

The empty state causes no issue: it is singleton-complete vacuously and nonsaving because saving would require at most `-1` moves. Singleton completeness is hereditary. In an independent state it is equivalent to failure to save: a singleton reply permits Staller to remove precisely one vertex at each turn; if an indicated vertex has no singleton reply, at least two vertices disappear immediately and the cardinality bound finishes the argument.

For a relation, the coordinate equations give `a=-Ab` and `sum b=0`; hence `sum a=0` and `A^T a=-q b`. The dual scaling `(a_dual,b_dual)=(q b,a)` is an invertible correspondence of relation spaces on the exchanged support, so duality genuinely preserves rank/defect, not merely the existence of one relation.

## Lemma 1: minimum support and equality

For `2 <= t <= q+1` supported lines, each has at least `q+2-t` private points, each with a nonzero point coefficient. Therefore `s+t >= t(q+3-t) >= 2q+2`. If neither support size is at most `q+1`, the stronger bound `2q+4` applies. Equality can occur only when a support side has size two, or `s=t=q+1`.

In the last profile every supported line has exactly one private point, all its intersections with other supported lines are distinct, and none of these intersections is a supported point. The coefficient equation at each intersection is therefore `b_l+b_m=0`. Any three supported lines contradict these equations over the reals. A support of size two on either side is exactly the claimed line-difference or dual point-difference relation. Two independent relations on such a minimum support could be combined to cancel one coordinate, contradicting minimum support size; hence its defect is one.

## Lemma 2: all bad-pair cases

Take the reply to be a line `l` by duality.

* If `l` is supported, it removes exactly itself and one supported point `x`. For every other supported point `p`, neither its own reply nor a remaining supported line can be singleton. A singleton reply must be an unsupported line whose only original supported points are `p,x`. Its zero coefficient equation yields `a_p=-a_x`. Summing the point coefficients forces exactly two supported points, hence the dual minimum circuit.
* If `l` is unsupported, the removed points `x,z` satisfy `a_z=-a_x`. A supported line through neither has no singleton reply after their deletion: its self reply retains a supported point; a supported point reply covers itself and the line; an unsupported point reply lies on at least two supported lines. Thus supported lines partition into nonempty pencils through `x` and `z`.
* A pencil of size at least two prevents its removed center from being a singleton reply to any pencil line. All other point replies fail by the same coefficient argument, so the line itself must be singleton, forcing its sole supported point to be its center. The line equation gives coefficient `-a_x/q`; the point equation then forces pencil size exactly `q`. A singleton pencil instead has line coefficient `-a_x`.
* Consequently the pencil sizes are `(1,1)`, `(q,q)`, or mixed. The first is a minimum two-line circuit; the second has exactly two supported points and is its dual. In a mixed pair, the intersection of the single line with a line in the `q`-pencil is unsupported and belongs to exactly those two supported lines. Its coefficient sum is `a_x(1-1/q) != 0`, a contradiction.

These deductions remain valid at `q=2`.

## Lemma 3: defect one and strict supersets

There is a unique relation support `C`. Indicating a vertex in `C` forces every reply to hit at least two vertices of `C`. A reply deleting at least three vertices of `U` leaves rank at most `r(U)-2`. A reply deleting exactly two leaves an independent state, because any residual relation would be a multiple of the unique original relation while vanishing at a deleted support coordinate. If that residual were singleton-complete, its subset `C` minus the reply neighborhood would be singleton-complete, so Lemma 2 forces `C` to be minimum. This proves every nonminimum-circuit defect-one state saves.

The lower strategy on a minimum two-line circuit is exact. A line indication is answered by its missing center, leaving only independent points. A private-point indication `x` is answered by `x`, deleting `x` and its supporting line. The other line has singleton reply at the center; remaining points of the deleted line have self replies; a private point `y` on the retained line has singleton reply along the transversal `xy`. The residual is singleton-complete and has size `2q`, proving value `2q+1`.

Every strict superset falls into the manuscript's four exhaustive cases. Their critical no-singleton arguments are sound:

1. If the center remains undominated, deleting only a private point and one line leaves the other line together with all of its points; every reply to that line deletes at least two.
2. With an extra line not through the center, indicate its intersection with one circuit line. A two-point transversal deletion leaves both circuit lines and the extra line. Every reply to the first circuit line is blocked: the removed intersection still covers two retained lines, the center covers the circuit pair, and all other points cover themselves plus the line.
3. If all undominated lines pass through the center and there are at least three, indicating a circuit line either deletes three vertices or leaves another complete private pencil whose missing center still covers two lines. Again no singleton reply exists.
4. With only the two circuit lines and an extra point `z` outside their union, the intersections constructed using `xz` or `yz` are private points, never the center. In the transversal case the new point also differs from the removed point, because equality would put `z` on the reply line and cause a third deletion. Any line through the constructed point either meets a retained private point or passes through the removed private point and `z`; therefore every reply deletes at least two residual vertices.

Extra vertices cannot invalidate these witnesses: they only add removals, and any deletion of three or more already saves.

## Independent diagnostic

[`rank_defect_review_agent45.cpp`](../sims/rank_defect_review_agent45.cpp) was implemented from scratch using the seven nonzero binary triples for Fano points and line normals, with incidence given by zero dot product. It computes all game values directly from minimax, all ranks independently modulo `1,000,003`, and singleton completeness directly from neighborhoods. The real-rank correspondence is certified by the `8^4=4096` Hadamard bound on square minors of the eight-row 0/1 representation.

It also tests the bad-pair lemma for every exact relation support. Such a support is detected independently by dependence and the absence of coloops: each coordinate appears in some relation, and over the reals a finite union of coordinate hyperplanes cannot cover the whole relation space, so one relation has every coordinate nonzero.

Executed output:

```text
PG(2,2), all 16384 abstract states; independent minimax and exact modular ranks PASS
Defect-one states 3276; nonsaving 42 (exactly the minimum circuits)
Exact relation supports 1149; bad-pair instances 378 PASS
Full-state game value 8
```

This diagnostic is corroboration of the analytic review, not a premise for orders beyond two.

## Lemma 4: quotient coordinates

Suppose a tight move leaves a minimum two-line circuit C with lines l,m, common point o, and point set X0 = (l union m) minus {o}. Its span is generated by the point basis vectors indexed by X0 and the single vector (e_o,1); the second line vector differs by already killed point vectors. Thus the quotient has the independent basis {e_p : p in O}, O = P minus X0, and a line n has image sum_{p in n intersect O} e_p minus e_o. This describes the quotient exactly; it does not merely give a spanning set.

Writing W = U minus C, tightness gives quotient rank one and |W| = d(U) >= 2. A replying line n must avoid C, hence it passes through o and differs from l,m. Its quotient image is the sum of its q non-o point basis vectors. Two distinct point columns in W are independent, and that line image is not proportional to a point basis vector. Consequently any two columns in W already have quotient rank two.

A replying point p must be outside l union m. The line po has q non-o quotient coordinates, including p. Each other line through p loses its two private intersections with l and m and has image -e_o plus q-1 positive coordinates, including p. Since q >= 3, each such line has at least one additional positive coordinate distinct from p and o. That coordinate occurs in no other line through p. Every line image therefore has a coordinate private among the through-p lines, and at least one coordinate besides p; two line images, or a line image and e_p, cannot be proportional. This again contradicts rank one.

The threshold q >= 3 is mathematically meaningful: at q = 2, the off-center lines through p can all have image e_p-e_o, so the final private-coordinate argument fails precisely in the Fano exception.

## Lemma 5: exact pair lifting

Let j be a tight reply whose residual R is singleton-complete. Then R is independent. With W = U intersect N[j], the relation space K on U has dimension d(U) = |W|-1. Restricting a relation to W is injective, because a relation vanishing on W would be supported on R. Pairing with c_j places the image in the hyperplane H defined by sum_{w in W} <c_j,c_w> alpha_w = 0. Every weight is nonzero and both dimensions are |W|-1; hence the restriction is an isomorphism K -> H. In particular every weighted two-coordinate vector in H has a unique lifted relation.

Its support meets N[j] in precisely the prescribed pair and its residual support is singleton-complete by heredity. The bad-pair lemma applies to that support, irrespective of whether the entire relation space has dimension one. This point is essential and valid.

### Outside-line reply

Take j=l outside U. W consists of k=d(U)+1 >= 3 points of l. Normalize the pair lift R_xz to point coefficients +1 at x and -1 at z. It is either a two-point circuit, with q nonzero off-l line coefficients through each endpoint, or a two-line circuit, with one nonzero off-l line coefficient through each endpoint.

The identity R_xz = R_xw - R_zw follows from uniqueness after restriction to W. No line in R_zw passes through x: every supported line meets l at z or w, and l itself is absent. Thus the restriction to the off-l pencil at x is independent of the other endpoint. The restriction sizes q and one are different. Every pair through x has the same circuit type, and connectivity of the complete graph on W forces a common type for all pairs. In the two-line case it also gives one fixed distinguished line l_x for each x.

For every distinct x,z, U contains every point of l_x except l_x intersect l_z. If one distinguished line has a missing point, that same point is its intersection with every other distinguished line. All distinguished lines therefore concur there, and their other points are present. Otherwise every point of every distinguished line is present. The intersections of distinct distinguished lines are never on l.

In the concurrent case, choose p on l_x outside x and the common center. It survives the reply l. Any line through p other than l_x misses the center, so it meets the other k-1 distinguished lines in distinct present private points. At most one such intersection is on l. Since k>=3, at least one other point survives. The self reply p and the distinguished-line reply l_x also remove both p and l_x. Hence p has no singleton reply, a contradiction.

In the full case, among the q points of l_x off l, some p belongs to at most k-2 distinguished lines. Otherwise the k-1 intersections of the other distinguished lines with l_x, counted with multiplicity, would have total at least q(k-2)>k-1. Thus at least two distinguished lines avoid p. Any nondistinguished line through p meets those two in points different from p; if the points coincide, the common intersection is off l and survives, and if different, at most one lies on l. A distinguished-line reply and the self reply each contain p together with a surviving distinguished line. Again p has no singleton reply. This excludes every two-line pair-lift configuration.

All pair lifts therefore have the two-point type. A fixed-base set of k-1 pair lifts is a basis of K. The union of supports of K is exactly W together with the qk lines through W other than l. The q pencils are disjoint across the k points except for the removed common line l. A second outside-line exception must contain all k support points and hence equals l. An outside-point exception would, by duality, give k support lines and qk support points, whereas the first description gives qk support lines and k support points. Since q>1 and k>0, this is impossible. The value k=d(U)+1 is the same for any exception, so there is no hidden freedom in this cardinality comparison.

### Inside-line reply

Take j=l in U. Then W consists of l and k=d(U)>=2 points of l. The pair lift using l and x has coefficients -1/q at l and +1 at x. The strengthened bad-pair statement forces a two-point circuit whose other point z_x lies off l. For distinct x,y, the difference of these lifts cancels the l coefficient and has W support exactly x,y, so it too is a minimum circuit. If z_x differs from z_y, its point support is precisely {x,y,z_x,z_y}, of size four. The four points are distinct, since x,y are on l and the two z points are off l. A minimum circuit has either two or 2q point vertices, and q>=3 excludes four. Therefore all z_x coincide at one z.

Each pair lift contains every line through z except xz. Two distinct x values have distinct joins to z, so the union contains all q+1 lines through z. They all remain in the residual, as does z. Every legal reply to z removes z plus at least one of these lines. This contradicts singleton completeness. Plane duality excludes inside-point replies too.

The lemma now supplies a unique outside exception, if any, and its relation support includes vertices of the same type as that exception.

## Induction

For d(U)>=2, choose a vertex i in some relation support. If an exceptional tight-to-singleton reply exists, choose i of its type; it is not adjacent to that outside reply and is distinct from it. Every legal reply to i meets the support of a relation nontrivially at i, so pairing the relation with the reply vector forces at least one additional support hit. Therefore g=|U intersect N[j]|>=2.

A nontight move lowers rank by at least two and immediately meets the desired r(U)-1 total bound. A tight move has residual defect d(U)+1-g < d(U). If the residual is independent it is not singleton-complete by construction; if dependent it is not a minimum circuit by Lemma4. In either case the earlier induction stage provides at most r(residual)-1 further moves, yielding r(U)-1 overall. Empty residuals cause no exception: the empty state is singleton-complete, so cannot occur as the chosen tight-to-independent branch.


## Final conclusion and remaining gate

For the full point-line state the representation has rank `v+1` and defect `v-1`. The proven saving gives at most `v` turns. Staller's point-only strategy requires all `v` points, yielding equality. The independent Fano recurrence above confirms the exceptional value eight; the source also gives its two-turn singleton-complete strategy. Thus precisely the order-two plane attains the upper value among orders at least two.

The original mathematics, all-state strengthening, source correspondence and scoped priority receive **ACCEPT** on the exact manuscript blob stated above. No substantive objection remains. A second different nonauthor persistent identity must review the same claim and exact dependencies before the repository counts this original as internally verified. The optional constructive-strategy corollary developed during this review is separate authored work and is not covered by this nonauthor verdict.
