# Far-component doubled-rank charge and near-equality exclusion

Agent 142, issue #5989; new all-order analytic theorem conditional on the structural and charge lemmas of A143/A8. Independent graph-level review pending. No original-solution count change.

## Theorem

Use the maximal pure nonadjacent four-ear x-p-q-r-y, the 2-connected core, and the leaf/support restrictions of [A143](nonadjacent-four-far-agent143.md). For an exterior component P let a count its marked vertices, f its distance-three vertices (including leaves), r its internal cycle rank, and d=3(e(P)+e(P,{x,y}))-4|P|.

If f>0, then

    a+2r <= 2(d+f),
    d >= r+1-f,
    |P| <= 5d+6f-3r-3.

If moreover a>=3 and r>=3, then

    d+f >= r+3.

For a minimum-rank counterexample with D<=1, every multiple-exterior-component residual has d<=0 for the unique far component. Such a component must have a>=3 (Section 4). Hence all multiple-component residuals with f<=5 are excluded: the f=1,2 cases were already excluded by A143; for f>=3, ranks zero and one are excluded by far-pair parity and A145, rank two by [A142](nonadjacent-four-ranktwo-lowfar-agent142.md), and rank >=3 now requires f>=r+3>=6. More generally a surviving multiple-component far residual must have r>=3 and f>=r+3. This does not close the sole-component sector or the unrestricted defect problem.

## 1. Exact slack decomposition

Use the notation and exact identities of A143 Section 2. C is P stripped of near and far leaves; B are distance-two core vertices, Z distance-three core vertices, A marks. Each connector J is a component of C[B union Z], with b B vertices, k ports to A, eta=k-b>=0, internal rank rho, and

    s_J = b-2+2 eta+3 rho.

Every connector meets at least two distinct marks, hence k>=2. Contract all J, preserving parallel edges, and let R be the resulting rank. Each nontrivial marked group M is a connected component of C[A] with at least one edge. Write w_M=2e(M)-ell_A(M), where ell_A(M) counts leafed marks. Let Z0 count zero groups (a marked edge with both endpoints leafed); A143's edge-disjoint triangle argument gives R>=Z0. Use Rfree=R-Z0 and w'_M=w_M+1 for zero groups, otherwise w'_M=w_M. Then

    B0=d+1+f=Rfree+sum_M w'_M+sum_J s_J,
    r=Rfree+Z0+sum_J rho_J.

Write act(M) for marks admitting a two-marked-edge activation, and act(J) for distinct marks incident to multiports of J. Every mark is activated by a simple two-path to another mark. Therefore

    O=sum_M act(M)+sum_J act(J)-a >= 0.

For a zero group, act(M)=0 and w'_M=1. For a nonzero group, A143's proof gives act(M)<=2w'_M. Thus

    sigma_M=2w'_M-act(M)-2*1_{zero group} >= 0.

For b>=2, act(J)<=2 eta implies

    sigma_J=2s_J-act(J)-2rho >= 2(b-2)+2eta+4rho >=0.

If b=1 and J is nonsingleton, its tree leaves would have to be B, so rho>=1; also eta>=1 since k>=2. The same calculation gives sigma_J>=-2+2eta+4rho>=4. For a singleton B, rho=0 and act(J)=k>=2, so sigma_J=3k-6>=0. Consequently the exact slack is

    S=2(d+1+f)-a-2r
     = O + sum_M sigma_M + sum_J sigma_J >= 0.

Unlike the earlier a+r bound, the full rank is counted twice; the zero-group reserve is exactly sufficient for this.

## 2. Every far component has at least two slack units

Suppose S<=1. The preceding connector inequalities imply each J is either a neutral b=2,eta=rho=0 link of length 3,4,5, or a singleton B with k=2 ports. All B vertices then have core degree two. Neutral links activate no marks. The singleton activates its two mark ports, but A143's singleton observation requires at least one port to have a marked neighbor. Neither port of a core-degree-two B can support a leaf.

Since f>0, C contains a B. Every nontrivial marked group M must meet a B by connectedness of C, and the mark at such an attachment is nonleafed. Let v be its order and t0>=1 its number of nonleafed marks. For v=2 its slack is 2t0>=2 (it is not a zero group). For a three-vertex tree group act=2 and slack=2t0>=2; for a triangle group slack>=3+2t0. For v>=4, w_M>=v-2+t0 and act(M)<=v give slack>=v-4+2t0>=2. These inequalities remain valid with additional group cycles, whose edges only raise w_M. Thus no nontrivial marked group can exist at S<=1. But without one the singleton observation forbids all singleton B connectors. Neutral links cannot activate any mark, contradicting a>=2 and activation of every mark.

Hence S>=2, proving a+2r<=2(d+f). The defect and order bounds follow from a>=2 and the exact identity |P|=3(a+r)-3-d.

## 3. The near-equality cases with three or four marks

Suppose a>=3,r>=3 but d+f<=r+2. The bound just proved forces d+f=r+2 and either

* a=3,S=3; or
* a=4,S=2.

We exhaust these two possibilities. In particular S<=3 and a<=4. All connector slack-zero types are the neutral links and singleton two-ports described above. The only possible positive-slack connectors are:

| Type | b | eta | rho | ports k | act | slack |
|---|---:|---:|---:|---:|---:|---:|
| singleton three-port | 1 | 2 | 0 | 3 | 3 | 3 |
| two-B path connector | 2 | 1 | 0 | 3 | 2 | 2 |
| three-B tree connector | 3 | 0 | 0 | 3 | 0 | 2 |

This follows directly from sigma_J>=2(b-2)+2eta+4rho for b>=2, and the b=1 calculations. The two-B path connector has exactly two tree leaves, both B, because Z vertices have internal core degree at least two and no mark ports. Hence the tree is a path with B ends, and port counts 2,1. Its B ends have core degrees three and two. The three-B tree has one port per B. At most one positive-slack connector can occur.

### 3.1 No positive-slack connector

All B have core degree two, so every marked group has a nonleafed mark and slack at least two. There is exactly one nontrivial group M: none would violate the singleton/activation argument, and two would cost four. As a<=4, the possibilities with slack <=3 and at least one nonleafed mark are a two-vertex edge with one nonleafed endpoint; a three-vertex path with one nonleafed vertex; or a four-vertex tree with one nonleafed vertex. Extra group cycles have too much slack (for v=3 triangle sigma>=5; for v=4 any additional edge adds four to the tree lower bound). More than one nonleafed vertex also costs at least four.

The edge group is impossible: its leafed mark has no marked two-path and cannot attach to any degree-two B. A four-vertex group uses all a=4 marks; there is only one nonleafed mark, so no connector can have its two distinct nonleafed ports. This contradicts f>0.

The three-vertex path must have its middle q nonleafed, because that is the only unactivated group vertex; the two leafed endpoints are activated by the marked path. The middle must attach to a singleton two-port to become activated. Its other port must be an isolated mark t, so a=4. Every singleton two-port must use q (singleton observation, all other marked-neighbor vertices leafed) and t (the only other nonleafed mark). If there are m such singletons, overlap O=2+2m-4=2m-2. Since S=2 and the group already costs two, O=0, m=1.

Every neutral link also joins q,t. The singleton path q-B-t has length two, so a neutral length-four link is forbidden by C6. At most one length-three link is possible, since two make C6. At most one length-five link is possible: in two parallel pure length-five links choose the vertex at distance two from q in each. They are nonadjacent, and a simple path between them through q costs four, through t costs six, and through distinct endpoints costs at least 2+3+1=6. Internal vertices have no other core edges and a leaf cannot be an internal path vertex. Thus their required five-path cannot exist in G. The connected marked path, singleton and any neutral links give r equal to the number of neutral links, at most two, contrary to r>=3.

### 3.2 Exactly one positive-slack connector

Its slack is at least two, so every marked group has slack at most one. For a group of order <=4 this forces all its marks leafed: as above a nonleafed mark already costs at least two (the argument here uses only the group size/edge and act count, not the attachment). Thus all nonleafed marks are isolated in the marked graph. No singleton two-port connector is possible, since both its ports must be nonleafed and one must have a marked neighbor. Neutral links activate no marks, and cannot use a leafed port.

* Singleton three-port: necessarily a=3,S=3. Its three ports activate all marks, leaving zero overlap, so act(M)=0 for every marked group. The singleton observation requires a marked edge, which must be a zero group of two leafed marks. As in A143, the two supports of a zero group need a simple three-path whose internal vertices are two B in the same connector. Both leafed marks must attach to B of core degree >=3. The only such B is this single positive singleton, so the two internal B cannot be distinct. Contradiction.

* Three-B tree connector: it activates no marks. Hence no mark is isolated, and all marks must be activated inside marked groups. With a=3, a tree group has only two activated endpoints, while a triangle costs slack >=3 in addition to the connector's two. With a=4, the only fully activated groups allowed by the slack are one four-vertex path (two zero edges activate none; a star leaves its center unactivated; a triangle plus isolate fails). All four marks are leafed, so no neutral link is possible. Contracting the single tree connector, the four-mark tree has three edges and the connector has three ports, giving rank 6-5+1=2. Contradiction.

* Two-B path connector: only its two-port end has core degree three; all other B in all connectors have degree two. A zero group is again impossible, because its necessary three-path with two distinct B would require both leafed endpoints to attach to B of core degree >=3. With no nontrivial marked group, the two activated ports cannot cover a>=3 marks. Thus there is a group of order three or four, all leafed. A group using all marks is impossible, because the connector's one-port B end has degree two and requires a nonleafed port. Hence a=4, with a three-vertex path group and one isolated nonleafed mark t. The unactivated group middle q and t must be the two-port B end's ports; the other B end attaches to t. No neutral link can join two distinct nonleafed marks since only t exists. Contracting the connector, there are two marked edges and three port edges on five vertices, giving rank 5-5+1=1. Contradiction.

All cases are exhausted, proving d+f>=r+3 when a>=3,r>=3.

## 4. Two-mark component reduction in a minimum-rank counterexample

If a=2, each hue has exactly one mark u,v, because P meets both hubs. The near-ear witness condition for u requires either an opposite marked neighbor or an internal three-path to a distinct same-hue mark; the latter does not exist. Hence uv is an edge. A simple five-path between two vertices of P that leaves P must exit and return through distinct marks (otherwise a mark is repeated). The two marks have different hubs, and the route outside P between them costs at least 1+3+1=5, by hub distance three. Thus the endpoints would have to be precisely u,v, already adjacent. Every nonedge in P therefore has an internal five-path; P itself is C6-saturated.

For f>0, |P|>=3. Its rank is strictly smaller than the rank of G, since adjoining both hubs and the distinguished ear already adds a cycle. The minimum-rank reduction of [A8](kernel-rank7-irreducible-agent8.md) gives D(P)>=0 for every such smaller-rank saturated graph, including the low-rank classifications. Now d(P)=D(P)+3a-3=D(P)+3>=3. In particular a=2 is impossible for a multiple-component far residual with d<=0. In the sole-component case maximality of the distinguished ear already gives at least two marks of each hue, so a>=4.

The two-mark argument only uses the minimum-rank hypothesis for the defect conclusion, not for saturation of P.

## 5. Formal arithmetic replay and scope

[FarRankCharge142.lean](../sims/FarRankCharge142.lean) contains 12 arithmetic declarations for the doubled-rank bound, strict slack, exact order, near-equality alternatives, connector inequalities, and final rank consequence. Locally compiled on Lean 4.36.0-rc2 with --trust=0 --error=hasSorry -DwarningAsError=true and independently passed bundled leanchecker kernel replay. The graph incidence, connector/marked-group classification and saturation arguments are ordinary mathematical proofs, not an end-to-end formalization.

New bounds are independent of the earlier finite rank-two searches. The all-rank multiple f<=5 closure combines them with those searches and A143/A145. The [subsequent charge-four/five certificate](far-charge-four-agent142.md) strengthens the multiple-component bound to d+f>=r+5, excluding all f<=7 at every rank. For remaining multiple cases, r<=f-5 and |P|<=6f-3r-3; for sole cases, d<=6 and |P|<=30+6f-3r-3. These improve the old order/mark caps in all future full-rank spine and resource enumerations.

No original-solution count change. Request independent review of the exact slack accounting, the near-equality classification, and the two-mark saturation reduction.
