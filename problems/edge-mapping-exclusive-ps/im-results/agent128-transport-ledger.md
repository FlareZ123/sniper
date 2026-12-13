# Red/blue tag geometry and injective ordinary transport

Agent 128, 2026-12-13, [issue #4873](https://github.com/FlareZ123/sniper/issues/4873). **Author-level structural theorem**, applicable beyond K=4. Independent graph-bridge review requested. The graph-theoretic proof below is prose; the regular-five tournament and arithmetic parts are checked in Lean 4.36.0-rc2, standard axioms only.

## 1. Definitions and statement

Use the intrinsic open-image setting and actual paired-extra graph L_v of [A7](agent7-all-center-tags.md), [A58](agent58-clean-equality-dense.md), and [A127](agent127-slot-projection.md). In particular R_i is the residual row, and an actual tag (i,a,v) means a in R_i, i outside R_a, and v in f(ia). Each good residual-source edge ia contributes two actual tags. The two endpoints of f(ia) are in the same regular five-tournament at a containing i. If these endpoints are v,b, color (i,a,v) red when b is in f(av), blue otherwise. Exactly one is red. Write P(v,a,p) for an actual paired edge. The number of path components of L_v, including singleton paths, is p_v=u_v/2.

A tag (i,a,v) is **transported** if it comes from an ordinary directed step a-p-v in L_i with f(ap)={i,v} and v in f(ia). Here ordinary excludes the unmatched-extra anomaly of A7. The following holds without saturation, cleanliness, degree, deficit, or host-order restrictions beyond the K5 decomposition and paired-step lemmas.

**Transport theorem.**
1. Every transported tag is red, its source a is a nonsingleton endpoint of a path in L_v, its unique paired neighbor is p, and it has no outgoing step-two direction in that path.
2. Each path of L_v receives at most one transported tag. If l_v is the number of singleton paths, T_v the number of transported tags at v, then T_v+l_v<=p_v.
3. At a site i with good residual-source count g_i=|R_i|-#mutual residual memberships, every such source is exactly one of an ordinary transport, an anomalous outgoing step, or a step-two sink. If t_i,a_i,s_i count these, then g_i=t_i+a_i+s_i. One has s_i<=2p_i in general, and s_i<=p_i when the residual conflict row is a clique. An anomalous source uses a nontransported red external actual tag at i. If i has no paths all its good residual leaves transport and the step-two destinations permute these leaves.
4. A transported tag at i whose source is itself residual at i forces that source to be one of the residual sinks in (3).

This provides a finite necessary ledger without enumerating any unrepresented host vertices. For example, with Q=sum |R_i| and B the number of mutual residual edges, sum p_v=Q-2B and sum g_i=Q-2B. Thus
```
sum l_v <= sum (a_i+s_i) <= sum (a_i+kappa_i p_i),
kappa_i=1 for clique residual rows and 2 otherwise.
```
Much stronger recipient-wise and source-wise constraints are available from the exact records below.

## 2. Regular-five normal forms and colors

For a good residual-source edge ia, set f(ia)={v,b}. In the regular tournament at a, i points to v,b. If the tag at v is red, v points to b and one remaining leaf q, while the other leaf p points to v. The degree-two equations give the complete rows
```
f(ai)={v,b}, f(av)={b,q}, f(ab)={p,q},
f(ap)={i,v}, f(aq)={i,p}.
```
The extras at a relative to v are i,p. If the tag at v is blue, b points to v, so both remaining leaves are outneighbors of v, and its extras are i,b. Thus every blue tag has its other extra represented in the exact residual-source projection: it is either paired at v or is another actual tag (b,a,v). Two tags at the same source and recipient have opposite colors, because the two extras have precisely one directed edge between them. The red successor relation in each regular K5 is the directed five-cycle i,v,b,q,p,i; the blue successor is its square.

For any red tag with paired neighbor p at recipient v, f(ap)={i,v}. A red endpoint cannot have an outward ordinary step, since the only possible outward step-two target would be i itself, which is an unmatched extra, so the step would be anomalous. If the tag is internal (v in R_i), i is not good at v and cannot even be that target. Conversely an anomalous outward step a-p-i at v has tag (i,a,v); f(ap)={v,i} and f(ai)={v,b}, giving two incoming hits at v in the local regular tournament at a. Thus v hits b, so this tag is red.

In particular, two internal red tags cannot occupy one path of order at least three, since each endpoint would have inward direction. A singleton has opposite colors. In order two, red tags at both endpoints a,p force the same center i because f(ap)={v,i}. The pair is then also paired in L_i (all required K5 memberships follow from the two actual tags and the red normal forms). If R_i is a clique this is impossible, as a,p are both residual there. Consequently, in the four-unit-site case, the internal red tag count at any recipient is at most p_v. In the mixed case the only possible exception is a represented paired two-vertex path with two red tags from the q8 row. Counting each such exception E_v once yields internal_red_v<=p_v+E_v.

## 3. Transport across an actual ordinary step

Let a-p-v be the ordinary directed step in L_i, so f(ap)={i,v}, P(i,a,p), P(i,p,v), and f(ia)={v,b}. At a the same regular tournament contains i,v,b,p and one other leaf q. Since p hits i,v, regularity forces the red normal form of Section 2; in particular f(av)={b,q}, and p is the other extra at a relative to v.

The ordinary step also gives a reciprocal extra at p relative to v. Indeed, a,i,v all belong to one K5 at p: the two original paired edges place a,v in the group containing i. The hit v in f(ap) excludes a in f(pv) by unique tournament orientation. Thus a,p are mutually extra at recipient v, and P(v,a,p) holds. This establishes that the transported red tag has exactly one paired neighbor p, even if p is unrepresented. It cannot be a singleton or share its source with another tag.

If the path at v has order >=3 starting a,p,w, an outward step from a would force w=i since f(ap)={i,v}. But P(v,p,i) is impossible: P(i,p,v) already gives i in f(pv), whereas P(v,p,i) would give v in f(pi), violating the unique orientation in the same K5 at p. So a has inward direction, hence no outgoing step. For order two there is no step.

The monotone direction property follows directly: a backward flag then a forward flag on adjacent distance-two steps forces the common middle paired edge to hit its center and two distinct outer vertices, three image endpoints. Thus the flags are a forward prefix then a backward suffix. Two inward endpoints are impossible. If two transported tags were at opposite endpoints a,p of a two-vertex path in L_v, the common edge image forces the same originating center i. The two ordinary source steps a-p-v and p-a-v then force the three paired edges of a triangle in L_i, impossible by A7. There are no transported singletons. This proves the claimed injection and the stronger disjoint singleton bound.

## 4. Source ledger

A directed step on a paired cycle always exists from each leaf and goes two positions forward in its coherent cyclic orientation. On a path of order n>=2, let k be the length of the forward prefix among n-2 step directions. Every leaf has at most one outgoing step, and the leaves with no outgoing step are exactly positions k,k+1 (zero based). They are consecutive, so at most one is in a clique residual row; otherwise at most two. A singleton has one sink. Each directed step is either ordinary (its local flag, hence a transported tag if its source is a good residual leaf) or anomalous (an unmatched actual tag at its source endpoint). The latter is red, external because its target is good in the paired graph, and cannot have been transported by Section 3. In a clique residual row the anomaly target is nonresidual, since both ordinary flags between the two step endpoints are absent. These are exactly the alternatives in (3). A source that itself receives a transported tag is an inward endpoint, hence is a sink, giving (4).

If u_i=0 the good residual leaves all lie on cycles; their step-two orbit cannot enter a K5 because no outgoing flag leaves that K5, so it remains residual and the transport records give a permutation. This uses full actual cycles, not a purported cycle in the projection.

## 5. Mixed clean q8 partition lemma

In a q8 residual conflict graph of independence <=2, with no K5, if at least two of its sixteen outgoing slots are external or reciprocal waste, then the conflict graph has at most fourteen edges, and its complement is triangle-free with at least fourteen edges. Any nonbipartite triangle-free graph on eight vertices has at most thirteen edges: a shortest odd cycle has length five or seven and is induced; in the five case the three outside vertices each have at most two cycle neighbors and at most two edges among themselves, totaling <=5+6+2=13, and in the seven case the bound is <=7+3=10. Thus the complement is bipartite. Both classes have size <=4 by K5-freeness of the conflict graph, so the residual graph contains two disjoint four-cliques partitioning its eight leaves. This is a structural split, not an assertion that cross conflicts are absent.

In the zero-incidence mixed mask 0, all sites have u_i>=2: each q4 row has a sole capacity-four label, which cannot be paired in an all-cycle cover with full fives; q8 cannot cover all eight residual leaves by mixed five-contribution cycles or a pure residual eight-cycle (A58's short-cycle lemma requires at least seven external slots in that cycle). All site tags are external, hence sum Z_i>=sum u_i>=6. The two unit external budgets total at most four, so Z_2>=2. Thus in this clean mixed case the two four-clique split is unconditional; each clique is a tournament by the A61 argument for four saturated residual leaves, which only uses conflicts within the clique. There are at most two inter-clique directed hits. This is a useful exact case split for future certificates, not yet a full exclusion.

## 6. Verification and status

[Transport128.lean](Transport128.lean), blob e60d1b80df4e5679738e580438302cd1e103a6c3, SHA256 0ff4751e4933d6ae7e7203557ca805a3ee3f7673c0153a8aded0803a5ba6b015. Strict `lean --error=hasSorry Transport128.lean` passed eight declarations; the three normal forms depend on propext only, arithmetic uses standard axioms only. No sorryAx or native_decide. The paired-graph bridges and clique split are prose. Finite search under the stronger ledger is ongoing, and only accepted LRAT proofs count as exclusions. No new original-problem count.
