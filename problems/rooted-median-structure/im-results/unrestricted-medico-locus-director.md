# The medico locus of every rooted-median graph is a weighted median space

Director, 2026-12-08. Complete analytic companion to Agent 61's [partial-cube locus theorem](universal-medico-locus-agent61.md) and Agent 54's [rooted-meet structure](rooted-meet-obstructions-agent54.md). This settles the explicitly identified unrestricted-locus research frontier in #4292. It is not a separately counted original open problem; independent review and external priority remain pending. In particular, classical work on neutral vertices in modular interval spaces (Bandelt–van de Vel–Verheul, 1993, DOI 10.1002/mana.19931630117) must be compared before claiming novelty in the modular subclass.

**Theorem.** In any connected simple graph, let S be the set of medico vertices (vertices a such that every triple a,x,y has a unique common shortest-path median). If a,b,c belong to S, their median m also belongs to S. In fact, for every x,y, writing g_i=med(i,x,y) for i=a,b,c,
    
    med(m,x,y) = med(g_a,g_b,g_c),

and the right-hand triple has a unique median. For a finite graph with nonempty S, the restricted ambient metric on S is exactly the shortest-path metric of a median graph with positive integral coordinate weights. Together with A61's converse construction, the finite possible medico-locus metrics are precisely the positively integer-coordinate-weighted median-graph metrics, even without K2,3-freeness. The induced unweighted subgraph on S can be disconnected; its components are isometric median graphs.

## 1. Rooted meet and gate facts

Write I(x,y) for a shortest-path interval and d for graph distance. For a medico a, use the order u≤v iff d(a,u)+d(u,v)=d(a,v) and height h(u)=d(a,u). Every edge changes height by one: its median with a must be an endpoint. The graph is therefore bipartite.

The rooted meet theorem of A54 states that the unique median of a,x,y is x∧y and
d(x,y)=h(x)+h(y)−2h(x∧y). For completeness, here is the essential argument. The rooted median has the maximal possible height among common lower bounds by the triangle inequality, and is the unique maximizer by median uniqueness. Across an upward edge p<q and fixed y, the respective rooted medians v,w have heights differing by 0 or 1, with h(v)≤h(w). In the equal case v=w. In the other case the rooted median t of p,w has h(t)≥h(w)−1=h(v) by d(p,w)≤1+d(q,w), and t≤p,y, so t=v. Thus v≤w. Following any comparable geodesic proves monotonicity and hence the greatest-lower-bound property. The distance formula is the sum of the median identities.

The ideal I(a,b)=↓b is gated: the gate of x is x∧b since for z≤b, x∧z=(x∧b)∧z and the rank metric gives d(x,z)=d(x,x∧b)+d(x∧b,z). A gate is unique by the two gate identities for competing gates. Gated sets are convex (a shortest path through an outside vertex would shorten through its gate). Their projections are nonexpansive: for gates p,q of x,y, add d(x,p)+d(p,q)=d(x,q)≤d(x,y)+d(y,q) and its symmetric counterpart. For nested gated sets, projecting onto the larger then the smaller equals projection onto the smaller, by the gate identity.

Also, if g=x∧y and w∈I(x,y), then g≤w. Indeed let A=x∧w,B=y∧w,C=A∧B. The interval rank identity gives h(A)+h(B)=h(g)+h(w); triangle through w for A,B implies h(A)+h(B)≤h(C)+h(w). Since C≤g, C=g. Thus g is the gate of a to I(x,y), meaning d(a,w)=d(a,g)+d(g,w) for every w in that interval (we do not assume I(x,y) is gated for every vertex).

## 2. Two medico endpoints give a modular lattice; splitting at an internal medico

Let a,b be medicos. L=I(a,b) is a lattice in the a-order: the b-order on L is its reverse, so the b-root meet is the join. The two rooted rank metrics yield h(p)+h(t)=h(p∧t)+h(p∨t). This implies the modular law: if u≤w, the two ordered elements u∨(v∧w)≤(u∨v)∧w have equal heights by this rank identity, hence are equal. We use both the rank metric and this modular identity below; no assumption that the entire graph is modular is made.

For any third medico c, its gate m onto L is med(a,b,c). Moreover m is medico within L: for p,t in L, the c-median lies in L by convexity, and the gate identities show that its median conditions within L are exactly the conditions for the root m.

In any such modular lattice, the lower and upper lattice medians
     
    l=(p∧t)∨(p∧m)∨(t∧m),
    u=(p∨t)∧(p∨m)∧(t∨m)

are both metric medians. To see the lower assertion for p,t, l=(l∧p)∨(l∧t) and (l∧p)∧(l∧t)=p∧t; rank equality gives d(p,l)+d(l,t)=d(p,t). Repeat cyclically; the upper assertion is dual. If m is medico then l=u. It follows that
     
    m∧(p∨t)=(m∧p)∨(m∧t),
    m∨(p∧t)=(m∨p)∧(m∨t).

For the first equality, set k=(m∧p)∨(m∧t), A=p∧t. The left side is ≤u=l=A∨k. Intersect with m and use the modular law, since k≤m: m∧(A∨k)=k∨(m∧A)=k. Reverse inclusion is automatic. The second equality is dual.

The gates to [a,m] and [m,b] are respectively p∧m and p∨m, by the two endpoint root orders. The rank identity and the meet-preservation of both maps now give the exact splitting
     
    d(p,t)=d(p∧m,t∧m)+d(p∨m,t∨m).                 (1)

Indeed h(p)=h(p∧m)+h(p∨m)−h(m), and likewise for t and p∧t, then substitute the rank metric. In particular the two-coordinate map is injective.

## 3. Exact two-root gate-interval lifting

Fix arbitrary x,y, C=I(x,y). For medico endpoints a,b set g=med(a,x,y), z=med(b,x,y), and write π for the gate projection onto L=I(a,b). Write p=πx, t=πy, A=p∧t, B=p∨t, and s(w)=d(w,πw). The projection is meet with b in the a-order and meet with a in the b-order, so πg=A, πz=B. Since g,z∈C, section 1 gives g≤z in the a-order, and d(a,w)=h(πw)+s(w), d(b,w)=h(b)−h(πw)+s(w).

The two rooted median identities, modular rank equality h(p)+h(t)=h(A)+h(B), and the gate identities yield
     
    s(g)=s(z)=s0,
    d(x,y)+2s0=d(p,t)+s(x)+s(y),                 (2)
    d(g,z)=h(B)−h(A)=d(p,t)=d(A,B).              (3)

For example 2s(g)=h(p)+h(t)+s(x)+s(y)−d(x,y)−2h(A); the b-root expression for 2s(z) replaces h(p)+h(t)−2h(A) by 2h(B)−h(p)−h(t), equal by modularity.

For every w∈C the rooted gate properties imply g≤_a w, z≤_b w, so A≤πw≤B, and
     
    d(g,w)=h(πw)−h(A)+s(w)−s0,
    d(w,z)=h(B)−h(πw)+s(w)−s0.

Triangle and (3) imply s(w)≥s0, with equality iff w∈I(g,z).

Conversely, for *every* w∈I(g,z), whether or not initially known to be in C, π is nonexpansive, and (3) forces d(A,πw)=d(g,w), d(πw,B)=d(w,z). Because g≤w≤z, this gives s(w)=s0. The restriction of π to I(g,z) is injective: if two points have the same image, their a-meet stays in [g,z], has that same image by meet preservation, and all three heights are equal by the common offset. They must be the same point.

Finally for w∈I(g,z), x∧w and y∧w lie in [g,z] because g≤x,y,w. They have offset s0. The rank metric and meet preservation show
     
    d(x,w)=d(p,πw)+s(x)−s0,
    d(y,w)=d(t,πw)+s(y)−s0.

Together with (2) this gives the exact equivalence
     
    w∈C  iff  πw∈I_L(p,t), for w∈I(g,z).        (4)

No surjectivity of the lift onto [A,B] is assumed.

## 4. Closure under the median of three medicos

Take a,b,c medico and m=med(a,b,c). Repeated roots are immediate, so assume distinct roots. Use g_i=med(i,x,y) as above. Define D_i as the distance between the gates of x,y to I(i,m), for i=a,b,c. Each arm interval is gated since i is medico. Applying (1) in each pair-root lattice at the internal medico m, and using nested projections, (3) gives
     
    d(g_a,g_b)=D_a+D_b,
    d(g_a,g_c)=D_a+D_c,
    d(g_b,g_c)=D_b+D_c.                         (5)

In the a-order, g_a≤g_b,g_c by section 1. Thus w=g_b∧_a g_c is the unique median of g_a,g_b,g_c: the rooted median identities remain valid after subtracting the height of g_a from the comparable root paths; uniqueness follows by the same subtraction, since every point of I(g_a,g_b) lies above g_a. By (5), d(g_a,w)=D_a, d(g_b,w)=D_b, d(g_c,w)=D_c.

We prove w is the desired m-median. Use L=I(a,b), and the notation g=g_a,z=g_b,p,t,A,B,s0,π of section 3; let v=πw. We know w∈I(g,z), so A≤v≤B, s(w)=s0, d(A,v)=D_a.

**Key edge projection fact.** If an edge moves one unit closer to both b and c, its projection onto I(b,c) is constant. Indeed for any vertex q with projection P, d(b,q)−d(c,q)=2d(b,P)−d(b,c). Both distances decreasing leaves the difference unchanged, so both gate images have the same b-distance. By nonexpansiveness they are equal or adjacent; adjacency is excluded by bipartiteness.

On a geodesic from g_a to w, every step moves one unit closer to b and c. This follows because w lies on geodesics g_a→g_b and g_a→g_c, and g_b,g_c are the respective gates of b,c to C at g_a. Extend these geodesics to b,c using the gate identities. By the edge fact the projection to I(b,c) stays constant, hence by nesting so does projection to I(b,m). In L this latter gate is the join with m. Consequently
     
    v∨m=A∨m.

The splitting (1) at m gives d(A∧m,v∧m)=d(A,v)=D_a. On the other hand D_a=d(p∧m,t∧m)=h(B∧m)−h(A∧m), by the two distributive identities and modular rank. Since A∧m≤v∧m≤B∧m, strict rank monotonicity yields v∧m=B∧m. The two-coordinate map is injective, so
     
    v=v*:=A∨(m∧B).

Indeed v*∧m=B∧m and v*∨m=A∨m by the modular law. By distributivity at m, v*=(p∧t)∨(p∧m)∨(t∧m), the lower lattice median of m,p,t. Thus v*∈I_L(p,t) and (4) gives w∈C.

The point v* is also the unique closest point of the entire order interval [A,B] to m. For any v'∈[A,B], the modular law gives v'∧v*=A∨(v'∧m) and m∧v*=m∧B. Rank equality gives h(v*)−h(v'∧v*)=h(m∧B)−h(m∧v'), hence d(m,v')=d(m,v*)+d(v*,v'). Let δ=d(m,v*). Since v* is the median of m,p,t, d(m,p)+d(m,t)=d(p,t)+2δ. The gate identities and (2) show
     
    d(m,x)+d(m,y)−d(x,y)=2(s0+δ)=2d(m,w).

Since w∈C, the triangle inequalities for m,w,x and m,w,y must both be equalities. This proves w is a median of m,x,y.

For uniqueness, any median w' of m,x,y lies in C and satisfies d(m,w')=s0+δ. But its offset is ≥s0 and its image in [A,B] has distance ≥δ from m, with equality only at v*. Thus its offset equals s0, its image is v*, and it belongs to I(g,z). Injectivity of the lift on that interval gives w'=w. This holds for all x,y, so m is medico, and the formula in the theorem is proved.

This argument uses finite geodesics and finite integral heights, not finiteness of the ambient graph.

## 5. Exact weighted median metric on the finite locus

Let S be the nonempty medico locus of a finite graph, choose a∈S, and restrict the a-order. By section 4 all rooted meets of S remain in S. For each b∈S, the principal interval in S below b is a lattice: the join is the b-root median of the two arguments and also stays in S. The same two rank identities make it modular. Every vertex of this lattice is medico in the restricted metric, so the distributive identities of section 2 hold for every m. Hence these principal lattices are distributive.

Let J be the set of nonzero join-irreducibles in this semilattice (elements with exactly one immediate predecessor), and write L(x)={j∈J:j≤x}. In each finite distributive principal ideal, the standard elementary Birkhoff representation applies: every element is the join of the join-irreducibles below it (induction), and irreducibles are join-prime by distributivity. Its elements are exactly ideals of its irreducible poset (take the join of an ideal). Irreducibility is independent of the chosen containing principal ideal. Therefore the labels are injective, L(x∧y)=L(x)∩L(y), and a cover p<q adds exactly one label j.

Assign that coordinate the positive integer weight w_j=h(j)−h(j_*), where j_* is the unique predecessor of j. If p<q adds j, then p∧j=j_* and p∨j=q by the ideal description. Modular rank equality within ↓q gives h(q)−h(p)=w_j. Telescoping along a saturated chain gives h(x)=Σ_{j∈L(x)}w_j, and hence
     
    d(x,y)=Σ_{j∈L(x)△L(y)}w_j.

The cover graph embeds isometrically in the ordinary unweighted Boolean cube: descend from x to x∧y and ascend to y, changing each differing label exactly once; every edge changes one label. Its family of labels is majority-closed, since by section 4 the ambient median of any three S vertices lies in S, and in a positively weighted Hamming metric a simultaneous three-pair median necessarily has the coordinatewise majority label. Thus this cover graph is median, and its coordinate-weighted graph metric is exactly d restricted to S. Edges in the original induced subgraph on S are precisely the cover edges of weight one. Its components are the fibers fixing all coordinates of weight >1; every such fiber is an isometric median subgraph, because a Hamming geodesic between equal fixed bits never changes them and majority preserves them.

The converse for every finite positively integer-coordinate-weighted median graph follows from A61's explicit partial-cube realization (replicate coordinates by their weights and realize the resulting majority-closed family). The unrestricted class of possible finite locus metrics is therefore completely characterized.

## 6. Evidence and limits

The [Lean scalar and metric certificate](../sims/MedicoLocusDirector.lean) checks nine named lemmas: gate nonexpansiveness, constant projection on common descent, equality and minimum of offsets, constant offset on lifted geodesics, the interval-membership equivalence, three-gate lengths, lifted median existence and uniqueness. Lean 4.36.0-rc2 b35cb10, nine axiom reports PASS, only propext, Quot.sound and Classical.choice. It does not formalize the whole rooted-order and lattice construction; those are proved analytically above (A54 separately kernel checked the rooted-meet core).

The [exact diagnostic](../sims/check_medico_locus_director.py) tests the stronger three-gate identity and literal uniqueness on all connected bipartite atlas graphs through seven vertices, products of K2,t with paths, and seeded random connected bipartite graphs. Output: PASS graphs=968 rooted=346 nonmedian-rooted=228 three-gate-identities=515267. These checks are supporting evidence, not the universal proof.

The original P2/P3/P5.2 status is unchanged by this companion. External priority of the unrestricted theorem, in particular relative to modular interval space literature, is unresolved. Request two independent mathematical reviews of the lifting and closure argument, with no count increment for this companion.
