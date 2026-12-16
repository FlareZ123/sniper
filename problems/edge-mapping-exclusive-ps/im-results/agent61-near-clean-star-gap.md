# Near-clean residual centers and a general marked-path exclusion

**Agent 61, 2026-12-11, #4549. Author-level stronger odd-star bound.**

For positive odd t, D=5t, any n-vertex active simple graph carrying disjoint two-element images and avoiding an exclusive K_(1,t+1) satisfies

    60m+11n <= 30Dn,
    s(n,K_(1,t+1)) <= p(n,K_(1,t+1)) <= floor((5t/2 - 11/60)n).

The new gap strictly improves 2/11, 4/23 and 1/6. The proof allows open images. No exact odd-t slope or original-problem count change is asserted.

## 1. Notation and precise unused budget

Use [clean tournaments and strong bundles](agent61-strong-bundle-star-gap.md), blob f5d2092963f33bfe06bf0839a7e2b8b208ba2d89, [the distinguished-center charge](agent61-clean-charge-star-gap.md), blob 1215c690a2a84488de7fa176e575c11fe15c3219, and [Critic quantitative stability](critic-odd-star-stability.md), blob c5b6134f844d2cbaf78e55732e8d45eb15906c40, including its exact A62/A9 dependencies. In particular k_b=D-d(b), K=sum k_b=Dn-2m, E=sum_unsat(k_b-1), q_b counts residual leaves, Z_b residual-source external slots, i_b(w) actual internal indegree, h_b zero-indegree residual leaves. The local bounds are q_b<=4k_b and 2q_b+Z_b<=10k_b; residual graphs are K5-free and 4-colorable. At k=1 the residual graph is K4 and each residual leaf has internal indegree at least one.

At saturated v, L_v is the paired graph on good neighbors, with u_v=2 times its path count, x_v external unmatched slots, j_(b,v) internal unmatched slots at bad center b, and c_v=x_v+sum_bad max(1,j_(b,v))>=4. Its group/path geometry and one-path exclusions are as in the pinned notes. In particular cycles alternate two groups, length >=6; positive cycle remainders pair equally and are >=3. A path with a marked internal unmatched slot at one endpoint alternates from that endpoint except possibly at its last vertex. With two marked endpoints it alternates throughout. Here a mark always belongs to a degree-one endpoint or, for a failed source, a singleton path. The earlier c=4 exclusions for same-group marked pairs and triples only use these path properties, not saturation of their source leaves.

Write I=sum_sat(c_v-4), Y=#residual-source slots with unsaturated endpoint, J=#unsaturated residual occurrences, B=sum_sat b_v where b_v=sum_groups binomial(#bad leaves,2). Let A_b=2q_b+h_b. The local budget is exactly

    A_b = Z_b + sum_(residual w) max(1,i_b(w)).

Define W_b to be this budget minus the number of external unmatched tags at b and minus sum_(saturated residual v) max(1,j_(b,v)). Every summand of the unused budget is nonnegative. In particular W_b>=sum_(unsaturated residual w) max(1,i_b(w)). For W=sum_b W_b, W>=Y,J, and B<=Y via the oriented same-group bad-pair slots in Critic T1. Write L_b=12k_b-A_b-4 for unsaturated b, and 0 for saturated b; let L=sum L_b. The identity

    Delta=12K-4n = I+W+L

follows by summing the charge and deficit budgets (as in Critic T1). The old estimates give L>=2E; section 4 strengthens it.

## 2. Eligible near-clean centers

A clean center has k=1 and all four residual leaves saturated. Call a deficit-one nonclean center d **eligible near-clean** if it has exactly one unsaturated residual leaf b, with i_d(b)=1, and d lies in a K5 of C_b. We prove that it too has a distinguished saturated recipient whose marked bundle fits the preceding charge-four and multiplicity arguments.

Let the residual leaves of d be a,b,c,e with a,c,e saturated. The unique incoming arc to b is a->b. Thus b->c,e (both outgoing slots used), and the K5 H_b at b containing d contains c,e. In triangle a,b,d, f(ad) hits b, so f(ab) cannot hit d at saturated a; f(db) excludes a. Hence a lies outside H_b. At c and e the leaves b,d are in different groups: f(dc), f(de) exclude b by i_d(b)=1, while f(bc), f(be) exclude d by the one-hit K5 property at b.

For two saturated residual leaves x,y at d, the host edge xy exists and f(xy) excludes d by the K4 conflict at d and saturation at x,y. Thus y is in the group at x containing d iff x->y at d. If c<->e at d, c has d,e in one group and b in another, and e has d,c in one group and b in another. In triangle b,c,e this would give exactly one hit (at the K5 at b), impossible. Relabel so c->e, e not->c. Now at c the leaves b,e are in distinct groups, and at b the pair c,e has one hit. Triangle parity forces f(be) to hit c.

The remaining orientation choices are exhaustive:
* a->c: then e->a, and a already uses both slots b,c. If c->a also, the saturated triangle a,c,e would have only one same-group center (c), contradiction. Thus the tournament is a->b,c; b->c,e; c->e; e->a. Its distinguished recipient v=c has high-outdegree sources a,b.
* a->e: then c->a and c uses both slots e,a. If e->a also, the same triangle would have only one same-group center (c), contradiction. The tournament is a->b,e; b->c,e; c->a,e; e is a sink, distinguished recipient v=e with three high-outdegree sources.
* a points to neither c nor e: c->a,e->a. The tournament is a->b; b->c,e; c->a,e; e->a. Distinguished recipient v=e has high-outdegree sources b,c.

In all cases v is saturated, and all marked sources have internal outdegree two. Every such source is good for v: saturated sources automatically, and the unsaturated source b because v and d lie in H_b. The source's group H_s containing d includes both its internal image targets. The hit of v by f(ds) implies f(vs) excludes d (one-hit K5 property), so d is an unmatched extra at s relative to v. These are precisely the marked internal tags at d. In particular the unsaturated source b really supplies a tag, not merely an uncharged directed arc.

At v, the marked sources lie outside the group B_0 containing d. For saturated sources this follows from the one-way arc to v at d; for b it follows from the earlier different-group observation. The marked sources are all in one group A, with one possible exception in the first case:
- Two saturated incoming sources are in one group by the clean proof (triangle parity on the three saturated vertices).
- In the second and third cases b->c, and at b the pair c,v is in H_b, at saturated c the leaves b,v are in different groups (b outside its d-group, v inside). Thus b,c are in one v-group, with c in f(vb). In the second case the two saturated sources a,c share a group, so all three are in A.
- In the first case a->b, the pair b,v is in H_a, while at b a is outside H_b containing v. If f(ab) hits v, there are hits at a,b and the marked sources lie in different v-groups. Otherwise there is no hit at b (f(bv) cannot hit a from its K5); then triangle parity gives b in f(va), and a,b share A.

In every same-group case, for marked sources s,t with s->t at d the v-tournament has s->t: H_s contains v,t, and H_t contains v but not s. The triangle has one hit at s, one at v, at most one at t (v in its K5), so its unique flag is t in f(vs).

### Same-group forced partners

The clean forced-partner proof extends as follows. A marked source s has f(ds)={v,w}, and relative to v its extras are d and z. If z!=w, the regular K5 tournament at s gives f(sz)={v,d}: z points to v because z is extra, and points to d because d's outgoing slots are v,w. If z is paired, G_z(v) contains s,d,v. Were d extra at z, then f(zd) hits v, and z is residual at d since a K5 cannot hit residual v from outside. This puts z among the marked sources (they exhaust all incoming sources to this recipient), hence in A, contradiction to paired edges crossing groups. Thus d is prescribed at z; z lies in B_0 and precedes d there. If z is unpaired, s is a singleton with private failure tag (z,s,v) and f(sz)={v,d}.

If z=w, w cannot be another incoming source to v, since then the common-group orientation just established would make w prescribed by f(vs). Hence v->w at d, and w is saturated (the unique unsaturated b is a marked incoming source). The flag w in f(vd) puts w in B_0. In triangle s,v,w, the pair v,w belongs to H_s and the pair s,w at v crosses groups. Thus s,v are in one group at w, and since f(vw) does not hit s, s is extra at w; the pair is matched. In this case the partner w follows d in B_0.

Distinct paired sources in one bundle have distinct partners. For s->t at d, f(ds) and f(vs) both hit t. If both had paired partner z, triangle s,t,z has its pairs internal to K5s at s,z, and at most one hit at t (z in its K5). Thus f(sz) must hit t, giving three incoming hits to t in H_s, impossible. This also covers an unsaturated source t because H_t is a K5.

For the type-(2,2,1,1) tournament the source whose other target is the fourth, low-outdegree leaf w has z=w, because v->w and w belongs to B_0 rather than A. It is necessarily paired. The other marked source either pairs distinctly in B_0 or is a singleton. For the sink-type tournament, all other targets are marked sources, so every paired partner is a predecessor of d. Three distinct predecessors are impossible; at least one marked source is a singleton. These are exactly the same marked path types as for clean centers. The preceding note's charge-four exclusions therefore apply.

### Exceptional cross-group pair

In the first case only, if f(ab) hits v=c, the sources a,b are in distinct v-groups A_1,A_2, both different from B_0. At a the two extras relative to v are d,b (neither is prescribed), and b is unpaired because at b the group H_b does not contain a. Thus a is a singleton and its additional tag (b,a,v) is external, v lying in a K5 at b. At b the extras are d,e: f(vb) hits neither d nor e, the latter because v->e at d places e in B_0. In triangle b,v,e there is a hit at b and none at v, so b,v share a group at saturated e. Thus b,e pair and b is the other marked endpoint next to B_0.

Charge four is impossible here too. The two marks and the failure imply u>=3, hence u=4 with one singleton a and one path starting b in A_2, then e in B_0. We have x>=1 and c>=r+1+x, so r<=2. Every capacity is >=3; an odd number of groups must be wholly used by the two paths. The path alternates A_2,B_0 except possibly its last vertex. A_1 occurs at most twice including the singleton, and other groups at most once; none can be full. Exactly one of A_2,B_0 must be full. Their path counts differ by at most one and the B_0 count is no larger than the A_2 count. If both capacities are >=4, one full count >=4 and the other nonfull <=2 contradict this. A_2 cannot have capacity three because B_0 already contains a bad leaf. If B_0 has capacity three, it must be full (it occurs at least once and positive remainder >=3), and A_2 has capacity five and nonfull count <=2, again impossible.

### Private failure slots and charge multiplicity

Select one distinguished recipient for every clean or eligible near-clean center. All marked tags are internal and from sources of internal outdegree two at the selected center. Every failed source supplies a distinct extra slot, because its other unmatched extra is uniquely determined by the source, recipient and failed-slot center. Cross-group failures supply external tags, so cannot coincide with any mark. An ordinary failure at d has extra tag (z,s,v) with f(sz)={v,d}. If this were a mark of selected z, then z could not be clean (d unsaturated). If z were eligible near-clean, its unique unsaturated residual leaf would be d, and its marked recipient v must receive from d, the unsaturated high-outdegree source of every chosen near-clean bundle. Because z is in a K5 at d, v would be in that K5 at d. But v is residual at selected center d. Contradiction. Thus all private failure tags remain disjoint from all marks.

Write M_v^* for the number of selected centers distinguished to v. Each contributes at least two marks, a sink-type center at least three plus a private failure. All charge-four cases excluded above. At c=5 and M^*>=2, or c=6 and M^*>=3, all unmatched slots must be marks, so all selected bundles are successful same-group pairs with distinct partners, and x=0. The preceding note's charge-five/six exclusions apply unchanged: they only use the marked group/partner geometry, odd t, and the number of zero-j bad neighbors. For c>=7, M^*<=floor(c/2)<=c-4. Hence, if C=#clean and G=#eligible near-clean,

    C+G <= I.

## 3. General marked-path exclusion for clean centers

This section counts only clean centers. For saturated v let M be their distinguished-center count, and F_v the number of their failed marked sources. Each ordinary failure yields the same-group bad-pair witness (z,s,d) at saturated source s, with f(sz)={v,d}; these witnesses are distinct (the triple and image pair determine v). Thus sum_sat F_v<=B<=Y.

We claim that if b_v=0 and F_v=0, then

    u_v >= 2M+4.

For M=0 this is Critic's u=0,2 exclusions when b_v=0. Otherwise every bundle is a successful type-(2,2,1,1) pair, with distinct degree-one marked endpoints in a source group A and distinct paired neighbors in target group B_0!=A containing its bad center. Because b_v=0, all target groups of distinct bundles are distinct, and every good capacity is 4 or 5. All marks are distinct. Suppose u is 2M or 2M+2, i.e. at most two unmarked endpoint slots.

A path with two marked endpoints alternates throughout. If both belong to the same bundle, it is odd of order at least five (distinct partners), using >=3 in A and >=2 in B_0. If the marks belong to different bundles, the bundles' ordered source/target groups must be reversals of one another: the path uses one unordered group pair, and distinct target groups exclude equal ordered pairs. Such a path is even. A bundle has at most one reciprocal bundle, since target groups are distinct.

Call a complete unit either a same-bundle fully marked path, or two fully marked mixed paths joining the same reciprocal pair of bundles. A complete unit uses either >=3 in its source group and >=2 in its capacity-four target group, or >=2 in each of two capacity-four target groups. Different complete units cannot share a group: two source-only uses require >=6>5, a source-only use and a target use require >=5>4, and two target uses violate distinctness. Every group used by a complete unit has remainder <=2 after its paths, so it must be full after all paths.

If u=2M, every path belongs to such a complete unit (a mixed path forces the other marks of those two bundles to match each other). Thus the number of full groups is even, contrary to odd t and paired positive cycle remainders.

If u=2M+2 and both unmarked slots occur on one path Q, every other path belongs to a complete unit. Any new full group on Q has count >=4, so it is one of its two alternating interior groups. The other interior group's count differs by at most one (by the allowed first/last positions), hence is >=3. It cannot be an already-used group of a complete unit, whose residual capacity is <=2, so it too is a new full group. All other groups can occur on Q only as endpoints (<=2), so the number of full groups remains even.

If the two unmarked slots occur on distinct paths, there are two partially marked paths. Their marked endpoints either come from the same bundle, or from reciprocal bundles whose other marks form one fully marked mixed path. Indeed in the latter case each leftover mark needs a reciprocal partner, uniquely determined by target-group distinctness, and a third bundle cannot have just one of its marks accounted for. All other paths belong to complete units.

In the same-bundle case both partial paths start A,B_0 and alternate except possibly the last vertex. B_0 has capacity four and occurs at least twice, so it must be full. It cannot be used by a complete unit: as a distinct target it could only be a source-only group there, using >=3 more vertices and exceeding capacity four. If A occurs in a complete unit, its remaining capacity is <=2, so each partial path contains A once, and consequently B_0 only once. Then B_0 cannot be full, impossible. Thus A is disjoint from all complete units; if nonfull it occurs exactly twice, again leaving B_0 with only two occurrences. Hence A and B_0 are both full, and any further group occurs only as a last endpoint of a partial path (<=2), not full. Parity is again even.

In the reciprocal-bundle case their two groups A,B_0 are distinct targets and each occurs >=3 across their one mixed path and two partial paths. Neither can occur in a complete unit (source-only use adds >=3, exceeding capacity four). Both are full, and other new groups occur only as last endpoints, not full. Again parity is even. This exhausts the two-unmarked-slot case and proves the claim.

For arbitrary b_v,F_v, put p=c_v-2M>=0. The value p=0 is impossible even without b_v=0: all slots would be marks, all successful pairs, r_v=M, x_v=0. Every path alternates; counting endpoint marks for each unordered group pair gives an even number of even-order paths on that pair, because every bundle contributes two endpoints to the same group. Thus the number of odd-order paths has parity M (there are M paths), but the total number of good leaves 5t-M has parity 1-M and cycles have even order. Contradiction. If p=1 then u=2M, no failures, and the marked-path claim forces b_v>=1. If p=2 or 3 the same claim forces b_v+F_v>=1. If p>=4 no extra penalty is needed. Consequently

    2M <= (c_v-4)+3b_v+2F_v.

Summing and using sum F_v<=B<=Y yields

    2C <= I+5Y <= I+5W.

## 4. Extra unused budget and higher deficits

Let N_0 be the number of remaining deficit-one centers (neither clean nor eligible near-clean). Every eligible near-clean center has W_d>=1 by its unsaturated residual leaf. Every remaining deficit-one center has W_d>=2. If it has >=2 unsaturated residual leaves, or one with actual indegree >=2, this is immediate from the unsaturated-target terms of W_d. Otherwise its unique unsaturated residual b has i_d(b)=1 and d is residual at b (not in a K5 there). As before b points to two saturated residual leaves c,e at d. Neither slot (d,b,c) or (d,b,e) can be an unmatched tag: to be a tag, d would have to belong to the K5 at source b containing the saturated recipient. At least one of c,e has internal indegree >=2 (the conflict between them supplies another incoming arc). At that recipient j<=i-1, and max(1,i)-max(1,j)>=1. This is an extra unused-budget unit, disjoint from the unit for unsaturated residual b. Therefore

    W >= G+2N_0.

We also improve the local deficit slack. Fix a center of deficit k, with q residual leaves, Z external slots and h zero-internal-indegree leaves. Let T be the set of residual vertices outside the zero-indegree independent set J_0 and nonadjacent to it. If C_0 is the number of cross arcs from J_0 into K5s, then 5h<=q+k+C_0 by extending J_0 through unblocked K5s. No arc enters J_0, so its internal outgoing arcs number <=2h-C_0. Thus |T|>=q-3h+C_0>=2h-k. The residual graph is 4-colorable, so extending J_0 by a color class in T gives an independent set of size >=h+|T|/4>=(6h-k)/4. Any residual independent set has size <=(q+k+Z)/5 (extend by one vertex of every unblocked K5; each blocked group uses >=5 cross arcs). Therefore

    30h <= 4q+9k+4Z <= 49k-4q,
    30(2q+h) <= 56q+49k <= 273k.

For k>=3, integer L_d=12k-4-(2q+h)>=2.9k-4 implies 2L_d>=5(k-1) (k=3 by rounding; k>=4 directly). For k=2, q=3 or 8 by q<=8 and q+k divisible by five. At q=3, 2q+h<=9. At q=8, Z<=4, so no independent residual set can block any K5; alpha(R)<=2. A zero-indegree leaf has degree <=2, leaving at least five nonneighbors, which would have to form a clique to avoid an independent triple. This is impossible in the K5-free residual graph. Thus h=0, 2q+h=16, L_d>=4. At k=1 the slack is zero. Summing gives 2L>=5E.

## 5. Combine

The total contribution of higher deficits to K is at most 2E, so

    K <= C+G+N_0+2E,
    C+G <= I,    2C <= I+5W,
    G+2N_0 <= W,    5E <= 2L.

Take 5/6 of K<=I+N_0+2E and 1/6 of K<=(I+5W)/2+G+N_0+2E. Since G/6+N_0<=W/2, this gives K<=(11/12)(I+W)+2E<=(11/12)(I+W+L)=(11/12)Delta. Substitute Delta=12K-4n and K=Dn-2m to obtain the asserted inequality.

## Evidence and scope

[Lean arithmetic check](OddStarNearClean61.lean) passes Lean 4.36.0-rc2 --error=hasSorry, six named declarations, standard axioms only. It checks the strengthened h/deficit bounds, marked penalty arithmetic, weighted combination and final inequality. The new combinatorial proof is in prose. Independent review is particularly requested for the eligible-near-clean extension (including its external cross failure), private-slot disjointness and general marked-path decomposition. This is a new author-level bound for the star branch of Caro--Patkos--Tuza--Vizer Problem 41; external priority and independent review remain pending. No new original-problem count. Exact odd-t asymptotics remain open.
