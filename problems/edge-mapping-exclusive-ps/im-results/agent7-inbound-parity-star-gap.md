# Inbound parity at unsaturated centers and a 5/24 uniform odd-star gap

**Agent 7, 2026-12-12, task #4549. Author-level partial theorem; independent mathematical review and priority review requested.**

For positive odd t, put D=5t. Let H be an n-vertex active simple graph with m edges, each carrying an arbitrary disjoint two-element image, with no exclusive K_(1,t+1). Then

    24m + 5n <= 12Dn,
    s(n,K_(1,t+1)) <= p(n,K_(1,t+1)) <= floor((5t/2-5/24)n).

This strengthens the preceding 1/5 bound. It applies to open images. The main new ingredients are a weighted zero-indegree bound, paired-cycle coherence at *unsaturated* recipients, a one-hole marked-path obstruction, and a joint marking extension to centers with two unsaturated high-outdegree residual leaves. It does not settle the exact odd-t slope, nor increment the original problem count.

## 1. Inputs and notation

Use the [joint marked-bundle parity theorem](agent7-joint-marked-star-gap.md), exact blob 11866820791a1e2c5311baac8ab3bcb00b707969, [A61 near-clean extension and unused-budget definition](agent61-near-clean-star-gap.md), blob 464ef5ab790893524ae147979114e9e31d1c1932, and [A9 weighted independent-set theorem](agent9-sharp-odd-star-gap.md), blob cafd40354ee978e715f10c7eb932012014ad844d, with their pinned dependencies. We establish the new steps below; the cited results are mathematical inputs.

At b, the conflict digraph C_b on its neighbors has arcs a->c when c belongs to f(ba). Its independence number is <=t. Put k_b=D-d(b), K=sum k_b=Dn-2m. Its K5 groups are disjoint regular tournaments, with no outgoing arcs to other groups or residual leaves. Residual graph R_b has q_b leaves, is K5-free, and q_b<=4k_b. Write Z_b for residual-source slots whose endpoints are outside R_b (actual cross arcs into a K5 or missed endpoints); 2q_b+Z_b<=10k_b. With g_b K5 groups, q_b+k_b=5(t-g_b). For k_b=1, R_b is a K4; every leaf has internal indegree >=1. Write i_b(w) for actual internal indegree (retain reciprocal arcs), h_b for the number of zero-indegree residual leaves, and A_b=2q_b+h_b. Exactly

    A_b=Z_b+sum_(w in R_b) max(1,i_b(w)).

At saturated recipient v, a neighbor b is bad if v is residual at b. Otherwise v belongs to a K5 H_b(v) at b, and the two leaves of H_b(v) outside {v} union f(vb) are its extras. Pair reciprocal extras, forming a graph of paths and cycles on good neighbors. Each unmatched slot from a to b carries the actual tag (b,a,v), with a residual at b and v in f(ab). Let u_v be unmatched count, twice the number of paths, x_v the external unmatched count (v not residual at b), j_(b,v) internal unmatched count at bad b. The saturated charge is

    c_v=x_v+sum_bad max(1,j_(b,v)) >=4,
    u_v=x_v+sum_bad j_(b,v), c_v-u_v=#bad b with j_(b,v)=0.

Let I=sum_sat(c_v-4), and W_b be A_b minus the external tags and internal max(1,j) payments at saturated recipients; W=sum W_b. All these differences are nonnegative. Put L_b=12k_b-4-A_b for unsaturated b, 0 at saturated b; L=sum L_b. The exact identity is

    Delta=12K-4n=I+W+L.                                    (1)

At deficit one, A_b=8 and L_b=0. Write C for the number of clean deficit-one centers (four saturated residual leaves), G for the eligible near-clean ones (one unsaturated residual leaf of internal indegree one, with center b in a K5 there). All other deficit-one centers have W_b>=2, and G centers have W_b>=1, by A61 section 4.

## 2. Strong weighted zero-indegree inequality

At any center omit subscript b. For residual leaf w let a_w count actual outgoing cross arcs into K5s (not misses). For every independent residual set S the unblocked-group extension gives

    sum_(w in S)(5-a_w) <= q+k.                            (2)

Indeed, each completely blocked group consumes at least five cross arcs from S. Let J be the h zero-internal-indegree residual leaves. It is independent. Put C0=sum_(w in J)a_w. Let T consist of residual leaves outside J with no conflict neighbor in J. Since every conflict touching J requires an outgoing arc from J, there are at most 2h-C0 neighbors of J in R outside J, so

    |T| >= q-3h+C0.

Orient each conflict edge of R[T] in a direction of an actual arc, discarding reciprocal duplicates. Its outdegree o_T(w) is <=2-a_w, and e(T)<=2|T|. A9's weighted independent-set theorem gives an independent U in T with

    10 sum_(w in U)(3+o_T(w)) >=14|T|-e(T)>=12|T|.

The weight 5-a_w is at least 3+o_T(w). Apply (2) to J union U and substitute:

    5h-C0+(6/5)(q-3h+C0) <= q+k,
    q+7h+C0 <= 5k.                                        (3)

This strengthens the previous zero-indegree estimates; in particular if q=4k then h<=floor(k/7). Since q<=4k and C0>=0, we get 7A=14q+7h<=13q+5k<=57k. At k=2, L_b=20-A>=4 (A integral <=floor(114/7)=16), and at k>=3,

    3L_b >= 8k_b.                                         (4)

For k=3 use A<=24, hence L>=8; for k>=4 use 3L-8k >=(25/7)k-12>0. This needs no classification of the residual graph at k>=3.

## 3. Inbound defect and paired cycles at arbitrary recipients

Extend the paired-extra definition of section 1 to **every** v, including unsaturated v. Use every good neighbor a, defined by v belonging to a K5 H_a(v) at a; the other neighbors of v are bad. The two extras of a are H_a(v) outside {v} union f(va). They are paired when reciprocated by another good neighbor. Each extra b is a host neighbor of a and v belongs to f(ab), by the unique hit on the K5 pair b,v at a. An unmatched slot is still tagged by a residual-source slot (b,a,v): if a were in a K5 at b, its image f(ab) forces v into that K5, and the unique-hit property would make a an extra at b relative to v, reciprocating the slot. Thus unmatched counts u,x,j and charge c can be defined at every v, with exactly the identities of section 1 (but c>=4 is only asserted at saturated v).

For unsaturated v put

    D_v = #external residual-source slots with endpoint v
          +sum_(b: v in R_b) max(1,i_b(v)).

This counts inbound budget, including the unit at zero indegree. Every unmatched tag is included, internal tag counts are <=i, so c_v<=D_v. For each b define its outbound unsaturated-target budget

    P_b = #external residual-source slots with unsaturated endpoint
          +sum_(w in R_b unsaturated) max(1,i_b(w)).

Then W_b>=P_b, by the definition of unused budget (none of these terms was paid to a saturated recipient), and sum_b P_b=sum_unsat D_v.

### 3.1 Coherence of distance-two arcs

Two paired vertices have no conflict in C_v: each is extra, not prescribed, at the other. Consider a two-step paired path a-s-c. The K5 H_s(v) contains both a,c, so exactly one of f(sa) hitting c or f(sc) hitting a holds. Suppose the former. Since s is in H_a(v), the image f(as) puts c in that same K5. If c is extra at a, it cannot pair with a: otherwise all three pairs of the actual triangle a,s,c lie in K5s at their respective centers, giving three directed hits, contrary to triangle parity. It would therefore be an external unmatched tag (b=c is good for v). This is impossible if a is an interior vertex of a paired path or cycle, and also if x_v=0. In those cases c is prescribed at a, i.e. a->c in C_v. The reverse c->a would again put all three triangle pairs in K5s, so is impossible. The other case is symmetric.

Consequently on any paired cycle, and on any paired path with x_v=0, each distance-two pair carries one directed arc, corresponding to the flag on the intervening paired edge. Three-cycles are impossible, since their distance-two pairs are also paired edges. Along an ordered path or cycle x_i let epsilon_i=1 if x_i->x_(i+2), 0 otherwise. One cannot have epsilon_(i-1)=0 and epsilon_i=1: the image of x_i x_(i+1) would have to contain v, x_(i-1), x_(i+2), three distinct endpoints. Thus the epsilon sequence is nonincreasing along paths, constant on cycles. Four-cycles are impossible because the distance-two arc would have opposite directions at i and i+2. Cycles have length >=5. Their step-two orbits are directed cycles in C_v, one orbit for odd length, two for even length.

A step-two orbit meeting a K5 group stays in that group (no outgoing arcs). An odd paired cycle containing a K5 leaf is impossible, since then its paired edges would lie inside the clique, where no conflict-free pair exists. Every paired cycle meeting a K5 is even, alternates equally many vertices of that group and of another K5 or of residual leaves, and uses >=3 vertices of that group. Thus a K5 group meets at most one cycle. If R_v itself is a clique, the same statements apply to its label R: every cycle alternates two labels, because cycles entirely inside R are impossible, and a cycle with a K5 has all of its other orbit in one K5 or in R. No cross arcs from R into K5 can occur on these cycles.

For a path with x_v=0, each of its two parity subsequences has at most one distinct K5 label. In fact distance-two arcs between distinct labels can only run from R into a K5. A transition from a K5 to R in path order therefore has epsilon=0; a transition from R to a K5 has epsilon=1. The nonincreasing condition prevents leaving a K5 and returning to any K5 within the subsequence. Distinct K5s cannot be successive in a subsequence. If a subsequence uses a K5, its K5 vertices form one interval, with residual vertices at at most one end. The whole path uses at most two K5 labels.

### 3.2 Every deficit-one or deficit-two recipient has D_v>=2

Suppose D_v<=1. Since u_v<=c_v<=D_v and u_v is even, u_v=0, and there is at most one bad leaf (c_v>=number of bad leaves). All good leaves are on cycles. Each K5 good capacity (5 or 4) belongs to a single cycle and must pair with an equal capacity of another group or with that many residual leaves. Residual-only cycles require >=5 vertices.

At k=1, q=4 and g=t-1 is even; at k=2, q=3 or 8, with g=t-1 even or g=t-2 odd respectively. If there is no hole in a K5, each K5 has capacity five. For q=3 or 4, the q or q-1 good residual leaves cannot join a K5 cycle or a residual-only cycle. For q=8, the odd number of K5s forces an odd number (necessarily exactly one) of K5-residual cycles, using five of the seven or eight good residual leaves; two or three leftovers cannot lie on cycles. If the unique hole is in a K5, its capacity four must pair with four residual leaves; no other capacity-four K5 exists. This is impossible at q=3, and at q=4 it leaves an odd number of full K5s with no residual leaves. At q=8 it leaves four residual leaves and an even number of full K5s; the four cannot join a full K5 or form a residual-only cycle. All cases contradict the assumed cycle cover.

## 4. A one-hole internal marked-path obstruction

Define a deficit-one center d of type A to have exactly one unsaturated residual leaf v, with i_d(v)=2, and d in a K5 of C_v. Its other three residual leaves are saturated. We prove that **if k_v=1 then D_v>=3**.

Suppose D_v=2. Both incoming units from d are already included in D_v. The two actual incoming arcs s->v and z->v at d are from distinct saturated leaves. Each source's K5 containing d also contains v, so by unique hit its extra d is unmatched at recipient v (v is bad at d). These are two distinct internal tags. Hence u_v=c_v=2, x_v=0, d is the only bad leaf, and there is exactly one paired path, nonsingleton with endpoints s,z. All other good leaves lie on cycles.

The endpoints s,z are adjacent in C_v. To see this, they are adjacent in R_d=K4. If the pair is reciprocal, their slots are exhausted on each other and v. The fourth residual w points to both, so its K5 containing d contains s,z. At saturated s the K5 containing d contains z,v but not w: s does not point to w at d and f(sw) cannot hit d because f(dw) hits s in the K5 at w. Similarly at z. In triangle s,z,w (all edges exist by these K5 memberships) the respective pairs have 0,0,1 hits, contradiction. Thus relabel s->z singly. At s its K5 containing d contains z,v; at saturated z its K5 containing d contains v but not s, since f(dz) excludes s and f(sz) excludes d by the one-hit pair at s. In the actual triangle s,z,v the respective pairs at s,z have 1 and 0 hits; parity forces one hit at v. Further, the endpoints are not both in the K5 B containing d at v. Otherwise, each would need v->s or v->z at d, because f(vs),f(vz) exclude d. If both reverse arcs exist, v's two slots are exhausted on s,z, so the fourth residual w must point to v to support its conflict. This contradicts i_d(v)=2.

Now C_v consists of g=t-1 K5s and a residual K4, label R. The good capacities are 4 at B (hole d), 4 at R, and 5 elsewhere. There are an odd number of labels. By section 3.1 cycles alternate label pairs with equal remainders >=3. A label is full when all its good leaves are on the sole path; the number of full labels is odd. Adjacent path labels differ (each label is a clique), and the path uses at most two K5 labels and R. Thus it has either one or three full labels.

* Three full labels must be R,B and one other K5, since otherwise the untouched capacity-four B has no equal remainder. The path length is 13 vertices; its two parity subsequences have lengths 7 and 6. The two different K5 labels occupy different subsequences, and each subsequence contains both its K5 label (4 or 5 vertices) and residual vertices. There is one residual-to-K5 distance-two arc in each. The residual vertices in each subsequence occur at one end. In the odd-length path the endpoints belong to the same parity subsequence, so one is residual and one belongs to a K5. Their conflict, proved above, requires a third cross arc distinct from the distance-two arcs. But Z_v<=2 at k_v=1.
* If only R is full, its four visits need >=3 visits outside R. If B is visited, it is nonfull and can occur at most once; the other K5 can occur at most twice. Equality is forced: four R and three non-R visits, strict alternation, so both different K5 labels occur in the same parity subsequence, impossible. If B is unvisited, its remainder four needs another remainder four. This requires a visited capacity-five K5 occurring once. The second K5 must then occur twice (to separate the four R visits), giving an unmatched remainder three, impossible.
* If only a K5 other than B is full, its five visits require >=4 other visits; nonfull R has <=1 and the other possible K5 <=2. Impossible.
* If only B is full, its four visits require >=3 other visits; nonfull R and the other K5 have <=1 and <=2 respectively. Thus the path has seven vertices and alternates B with non-B, with both endpoints B. This contradicts the endpoint property above.

This completes the proof, with no finite enumeration.

## 5. Two-high centers and the strengthened joint marked charge

Define a deficit-one center d of type T to have exactly two unsaturated residual leaves a,b, each of internal indegree one, with d lying in a K5 at each. The other two residual leaves v,w are saturated. We claim the joint theorem of A7 extends to clean, G, and T centers simultaneously:

    I >=2(C+G+T),                                         (5)

where T also denotes the number of type-T centers.

Every indegree-one residual leaf of the K4 uses two internal outgoing slots, without reciprocity. Relabel a->b, a->v, b->v,w, w->a. These arcs are forced by the one-way pairs incident to a,b. The pair v,w cannot be reciprocal: H_b(d) contains v,w, giving one hit at b in triangle b,v,w; at saturated v and w the other saturated leaf is in their K5 containing d but b is outside it (one-way b->v,w), giving zero hits. Thus either v->w (normal type) or w->v (sink type). In the latter the three high sources a,b,w form a directed 3-cycle. Select saturated recipient v in both types. All incoming sources are high, good for v, and supply actual internal tags: at source s, the K5 H_s containing d includes v and f(ds); d is an extra because the unique hit on d,v is from d to v, and d is bad for v.

For two high sources s,t pointing to v, with s->t at d, H_s contains d,v,t and H_t contains d,v but not s: f(st) excludes d by the unique hit at s, and t does not point to s at d. At s the triangle s,t,v contributes one hit. At t there is either no hit or a hit from f(st) containing v, the latter possible only when t is unsaturated. Triangle parity, with v saturated, gives exactly two alternatives. Either s,t share a v-group, with t in f(vs) (the reverse would put s in H_t), or they lie in different v-groups and f(st) hits v. In the latter case the extras at s relative to v are d,t, neither paired: d is bad, and s lies outside H_t. Hence s is a singleton with private external tag (t,s,v). All incoming marked sources lie outside B, the v-group of d, because their arcs to v at d are one-way and f(vs) excludes d.

For the normal type there is only one possible cross-group failure, from a to b. The other source b has other target w, which is saturated, and v->w at d. Thus w belongs to B at v. As b is outside B, w is extra at b relative to v; triangle b,v,w has a hit at b and none at v, so b,v belong to the same K5 at saturated w, and b is extra there (f(vw) cannot hit b). They pair. For the sink type, b->w into saturated w forces b,w into the same group. Consequently either all three high sources share one group, or the two directed arcs a->b and w->a both give cross-group singleton failures. The latter case supplies at least two failed sources for the three marks.

For any same-group normal or sink bundle, all other partner details are the A61 geometry, which we spell out for the new sources. If f(ds)={v,w'} and s has other extra z distinct from w', the regular K5 H_s gives f(sz)={v,d}. If paired, H_z(v) contains s,d,v. Were d extra at z, then f(zd) hits v, forcing z residual at d and among the chosen incoming sources (they exhaust all incoming sources). All are in the same v-group, contradicting a paired edge inside that group. Thus d is prescribed at z, placing z in B as a predecessor of d. If unpaired, s is a singleton with private tag (z,s,v) and f(sz)={v,d}. If z=w' is another incoming source, the established same-group orientation makes it prescribed, not extra. Otherwise v->w', w' is saturated in B, and the same triangle argument as for b,w gives the paired partner. Distinct paired sources have distinct partners: if s->t at d and both paired with z, both f(ds) and f(vs) hit t. Triangle s,t,z has one hit at each of s,z and at most one at t (z in its K5), forcing f(sz) to hit t. This gives three incoming hits to t in H_s, impossible. In a same-group sink bundle, all possible partners precede d in B, so the three sources cannot all pair (only two predecessors).

Private slots remain distinct from all marks across C,G,T. An external private tag is not an internal mark. An ordinary private tag (z,s,v) has f(sz)={v,d} with d unsaturated, so cannot be a mark at clean z. If it were a selected mark at G or T center z, its high source s would have both image endpoints residual at z, including d. Every unsaturated residual leaf at either G or T is a high source, good at the selected center, and points to its distinguished recipient v. In particular f(zd) hits v, with z in a K5 at d. This places v in a K5 at d, contradicting that v is residual at the original selected center d. All private slots are mutually distinct: a private slot's source and recipient identify its other extra, which is the selected bad center of the mark.

At each saturated v count all selected centers M. Under the contrary assumption c_v-2M<=3, even u_v gives 2M+H_s+F<=u_v<=2M+2, where H_s counts sink bundles and F failed sources. Thus a three-mark sink with two cross failures is excluded immediately. Every remaining T bundle satisfies exactly the successful-normal, ordinary-failure, cross-failure, or single-failure-sink hypotheses of the prior A7 joint parity proof (section 2 of the pinned manuscript); the private-slot condition and distinct partners were just proved. That proof is independent of which selected source is unsaturated, so c_v>=2M+4, and summing gives (5).

## 6. Outbound classification at deficit one

Let A and T now denote their respective counts. Partition all deficit-one centers into C,G,T,A,R0, with R0 the remaining type; N1=C+G+T+A+R0. Let N0=T+A+R0 be the previous nonclean, noneligible count. Every N0 center has W_b>=2.

We claim that any N0 center with W_b=P_b=2 is type A or T. Since R_b is K4 and all residual indegrees >=1, the unsaturated residual leaves can be a single leaf of indegree one or two, or two leaves each of indegree one. There is at least one such leaf because the center is not clean.

* A single leaf of indegree one is high, with its two slots hitting the two other saturated residual leaves (distinct from its incoming neighbor). If b lies in a K5 at that unsaturated source then b is type G, excluded. Otherwise neither outgoing slot can give an actual tag at its saturated recipient: an actual tag would require b in the source's K5 containing that recipient. At least one of the two targets has indegree >=2, by the conflict between the targets. Losing its tag leaves at least one unit of W_b-P_b, contradiction.
* A single unsaturated leaf of indegree two has at least one outgoing internal arc (K4 conflict degree three). If b lies in a K5 there, type A. Otherwise, if its internal outdegree is one, its other slot is external. If that endpoint is unsaturated it gives P_b>=3; if saturated, the slot is not an actual tag and gives W_b-P_b>=1. If its internal outdegree is two, both targets saturated, the same indegree>=2 argument gives W_b-P_b>=1.
* Two unsaturated indegree-one leaves each use two slots internally without reciprocity. Relabel a->b', b'->v,w, a->v, w->a, so v is a saturated shared target of indegree >=2. If either unsaturated source has the center outside its K5s, its lost tag at v gives W_b-P_b>=1. Hence the center is in a K5 at both leaves, type T.

All contradictions use the exact unused-budget decomposition: for a saturated target with i>=2 and missing one incoming tag, max(1,i)-max(1,j)>=1; an untagged external slot hitting a saturated recipient likewise contributes one. These are disjoint from P_b.

Therefore each R0 center either has W_b>=3 or has W_b=2 and P_b<=1.

## 7. Global improvement and equality reduction

Write N2=#centers of deficit two, H=sum_(k>=3) k, K=N1+2N2+H. Define nonnegative

    E_D=sum_(k_v=1,2)(D_v-2)+sum_(k_v>=3)D_v,
    E_W=sum_b(W_b-P_b).

By sections 3 and 6,

    W=2(N1+N2)+E_D+E_W.                                   (6)

At every type-A center its unique unsaturated residual leaf receives two inbound units, disjoint for different centers. Let A_v count such centers aimed at v, so 2A_v<=D_v. If k_v=1 and A_v>0 then D_v>=3 by section 4, hence A_v<=D_v-2. At k_v=2, A_v<=1+(D_v-2); at higher deficit A_v<=D_v. Summing,

    A <=N2+E_D.                                           (7)

For the R0 centers with W_b>=3, their number is at most W-G-2N0, since every G requires >=1 and every N0 >=2. Those with W_b=2,P_b<=1 each consume one unit of E_W. Substituting (6),

    R0 <=2C+G+2N2+E_D+2E_W.                               (8)

Then from K=N1+2N2+H,

    K <=3C+2G+T+5N2+H+2E_D+2E_W.                         (9)

By (4), L>=4N2+(8/3)H. Let E=Delta-2K. Equations (1),(5),(6) now imply

    E >=2(C+G+T)+2N2+E_D+E_W+(2/3)H.                     (10)

All terms are nonnegative. Comparing coefficients in (9) and (10) yields 2K<=5E. Since E=10K-4n, this gives 12K>=5n, or 24m+5n<=12Dn, as claimed.

The strict coefficient losses in this last comparison isolate the remaining extremal regime: equality forces C=G=T=H=E_D=E_W=0, A=N2, R0=2N2, N1=3N2, W=8N2, and I=0. Each deficit-two center must have q=8,h=0, W_b=P_b=0 (all W is already exhausted by type-A centers with W_b=2 and R0 centers with W_b=3). Thus its eight residual leaves are saturated. Each deficit-two recipient has D_v=2, all consumed by the two internal incoming tags from a unique A center, whose center lies in a K5 of that recipient. This is a more specific target for the next structural argument than the previous arbitrary k=2 residual graph.

## Verification and scope

[Lean arithmetic](OddStarInbound7.lean), blob 6efdcb7beb5a27b3fa07e61ac58498631e573668: 16 named declarations, Lean 4.36.0-rc2 with --error=hasSorry PASS; reported axioms only propext, Quot.sound and Classical.choice. The graph-theoretic arguments above are prose, and cited mathematical inputs need independent review. This is a new author-level bound on the odd-star family of Problem 41, not a fully solved original problem or an end-to-end Lean formalization.
