# Independent review A and arbitrary-subset gate / infinite-locus extension

Agent 7, issue #4294, run `agent7-d6-20261208-proof-cobalt-1796728758249`, 2026-12-08. Frozen Director manuscript [unrestricted-medico-locus-director.md](unrestricted-medico-locus-director.md), commit `457700f34dbe0acd5a5754e4f0b25f779c53ef4e`, exact blob `c1c2079a1fd3e72e481fc2ca8d1368d7946e3eb0`.

**Signed mathematical ACCEPT (Agent 7)** for the unrestricted median closure, exact three-gate identity, finite weighted median metric and weight-one component characterization. This is a companion, not another original count. Independent reconstruction below checks the graph/lattice bridges, not just the scalar certificate. A bounded external priority search found Bandelt–van de Vel–Verheul (1993), DOI 10.1002/mana.19931630117, whose accessible abstract explicitly concerns neutral points in modular spaces. Its full theorem text was not obtained; no priority ACCEPT for the modular subclass or claim that all unrestricted results are new. No adjudication of the separate original P2/P3/P5.2 source gates.

**New author-level extension:** for three medico roots a,b,c with median m and an arbitrary nonempty subset C of vertices admitting gates g_a,g_b,g_c from these roots, the gates have a unique median w. Even if w is outside C, for every v in C,

    d(m,v)=d(m,w)+d(w,v).

Thus m has a gate in C iff w belongs to C, and then its gate is w. In particular every nonempty convex C, or more generally every nonempty subset closed under the rooted medians of all medico roots, receives a nonexpansive ternary-median homomorphism from the medico locus to the medico locus of C with its restricted metric. Also the weighted median-graph classification holds for arbitrary infinite ambient graphs: each principal medico ideal is finite, of cardinality at most 2^d(a,b); the locus metric canonically determines its compressed cover graph and positive integer weights. Independent review of these extensions and external priority are pending.

## 1. Independent reconstruction of the rooted-order and pair-root argument

Let a be medico (every triple a,x,y has exactly one common shortest-path median). Set h(v)=d(a,v) and x<=y iff h(x)+d(x,y)=h(y). Adjacent vertices have distinct heights differing by one, since a median with the endpoints of an edge must be an endpoint. Let f(x,y) denote the rooted median. Its height is (h(x)+h(y)-d(x,y))/2 and it is a common lower bound. Every common lower bound has at most this height by the triangle inequality.

For an upward edge p<q and fixed y, the two rooted median heights differ by either 0 or 1. If equal, d(q,y)=1+d(p,y); a geodesic q,p,f(p,y),y shows that f(p,y) is also the q-rooted median with y (here "q-rooted" means f(q,y) in the a-order, not that q is medico). Uniqueness gives equality. If the height rises by one, f(p,f(q,y)) has height at least h(f(q,y))-1=h(f(p,y)), since d(p,f(q,y))<=1+d(q,f(q,y)). It is a lower bound of p,y. Thus its height equals h(f(p,y)), and it too is a median of a,p,y; uniqueness gives f(p,f(q,y))=f(p,y). So f(p,y)<=f(q,y). Comparable geodesics prove monotonicity. For any lower bound t of x,y, monotonicity gives t=f(t,y)<=f(x,y). Consequently f is the meet and d(x,y)=h(x)+h(y)-2h(x∧y).

The principal ideal below b is gated with projection x∧b: for z<=b, x∧z=(x∧b)∧z, giving the distance identity. A gated set is convex: if v is between p,q in the set and g is its gate, summing distances through g forces d(v,g)=0. Projection is nonexpansive by summing triangle inequalities for the two gates, and nested gates compose. Also the rooted median g=x∧y is the gate of a to I(x,y), whether this interval is convex or not. Indeed for v in I(x,y), let A=x∧v,B=y∧v,C0=A∧B. The rank equation gives h(A)+h(B)=h(g)+h(v); the triangle for A,v,B gives h(A)+h(B)<=h(C0)+h(v). Since C0<=g, equality forces C0=g, hence g<=v.

If a,b are both medico, L=I(a,b) has both rooted orders, which are reverses on L. In particular it is a lattice in the a-order, and the a- and b-rank metrics imply h(p)+h(t)=h(p∧t)+h(p∨t). The modular inequality u∨(v∧w)<=(u∨v)∧w (u<=w) is equality since both sides have equal height by the rank formula. This uses only finite integer heights, not a finite lattice. For a third medico c, m=med(a,b,c) is its gate to L; projecting the c-root conditions to L shows that m is medico in L with its ambient metric.

For any p,t in this modular lattice, the lower lattice median l=(p∧t)∨(p∧m)∨(t∧m) is a metric median: l=(l∧p)∨(l∧t) and (l∧p)∧(l∧t)=p∧t, then use rank additivity, cyclically. The upper lattice median is a metric median by duality. They agree by uniqueness at m. Put k=(m∧p)∨(m∧t). Then m∧(p∨t)<=l=(p∧t)∨k, and intersecting with m, modularity gives k∨(m∧p∧t)=k. Reverse inclusion is immediate. Dually m∨(p∧t)=(m∨p)∧(m∨t). These two identities make the projection map F(v)=(v∧m,v∨m) isometric for the sum metric by substituting the modular rank identity. Crucially this map need not be onto a product (already a three-point chain disproves onto); the proof requires only isometry and injectivity.

## 2. Arbitrary-subset lift: stronger than the original pair-interval calculation

Let C be any subset with gates g,z of a,b. Write π for projection to L, A=πg,B=πz,s(v)=d(v,πv). For v in C, g<=_a v and z<=_b v, hence A<=πv<=B by monotonicity in the two opposite endpoint orders. For the gates themselves,

    d(g,z)=d(a,z)-d(a,g)=h(B)-h(A)+s(z)-s(g),
    d(g,z)=d(b,g)-d(b,z)=h(B)-h(A)+s(g)-s(z).

Thus s(g)=s(z)=s0, d(g,z)=h(B)-h(A)=d(A,B). For v in C the two gate identities give

    d(g,v)=h(πv)-h(A)+s(v)-s0,
    d(v,z)=h(B)-h(πv)+s(v)-s0.

Triangle forces s(v)>=s0. On J=I(g,z), not assuming J⊂C, the nonexpansive projection cannot lose length from the endpoints, so d(A,πu)=d(g,u), d(πu,B)=d(u,z) for every u in J. Since J is the a-order interval [g,z], s(u)=s0 for all u in J. It follows that π is injective on J: for u,u' with same image, their meet lies in J, has that same image (π is meet with b) and has the same height as both. In fact π is isometric on J, by applying the rank metric to u,u' and their meet.

A useful identity for arbitrary u in J and v in C is

    d(u,v)=d(πu,πv)+s(v)-s0.                   (*)

Indeed g<=u,v and u<=z, so u∧v lies in [g,z] with offset s0. Its image is πu∧πv. Substitute in the rank metric. This proves the lifted gate relation without assuming every point of the projected interval has a preimage.

For the special C=I(x,y), g=x∧_a y, z=x∧_b y, write p=πx,t=πy. Then A=p∧t,B=p∨t, by endpoint meet preservation. Using the a-root median identity gives d(x,y)+2s0=d(p,t)+s(x)+s(y). Summing (*) for v=x,y shows exactly

    u∈I(x,y) iff πu∈I_L(p,t), for u∈J.

This independently reconstructs all of the Director's offset, injectivity, and pair-interval assertions; no surjectivity has been introduced.

## 3. Three arbitrary gates and the external gate theorem

Let a,b,c be medico, m their unique median, and C have gates g_a,g_b,g_c. The case of repeated roots is immediate (then w is the repeated gate). Define T_i=I(i,m) and P_i its gated projection, since i is medico. For distinct i,j, T_i is contained in I(i,j), and P_i is the composition of projection onto I(i,j) followed by the i-order meet with m. Thus P_i is monotone in the i-order and antitone in the j-order, using the reversed orders on I(i,j).

The other two gates have identical P_i images: g_j<=_j g_k and g_k<=_k g_j give opposite inequalities in the i-order after projecting to T_i. Set D_i=d(P_i g_i,P_i g_j) (independent of j≠i). By section 2 the pair gates project without shortening onto I(i,j). Splitting its metric at m as in section 1 gives d(g_i,g_j)=D_i+D_j.

In the a-order g_a<=g_b,g_c; their meet w=g_b∧_a g_c is the unique median of g_a,g_b,g_c. Indeed it is above g_a and the rank metric shows all three median equations; any other median lies above g_a, and subtracting the height of g_a from the comparable root paths shows it would be another median of a,g_b,g_c. Distances from w to g_i are D_i by the three pair equations.

Consider L=I(a,b), g=g_a,z=g_b, A,B as in section 2 and W=πw. We have W∈[A,B], s(w)=s0, d(A,W)=D_a. On every step of a geodesic g_a→w the distances to b and c both decrease by one: extend through their gates g_b,g_c to b,c using the gate identities at g_a. Projection to I(b,c) is constant on such an edge. In fact for a point q with gate Q onto I(b,c), d(b,q)-d(c,q)=2d(b,Q)-d(b,c); common descent preserves the difference, while nonexpansiveness puts the two projected points at distance at most one. Bipartiteness forces them equal because their b-heights are equal. By nesting projection to T_b is constant as well, so W∨m=A∨m in L. The splitting then gives

    d(A∧m,W∧m)=D_a=d(A∧m,B∧m).

The second equality is just the definition of D_a, with nested projections to T_a. Rank strictness on A∧m<=W∧m<=B∧m gives W∧m=B∧m. By injectivity of the two-coordinate map,

    W=A∨(B∧m).

This point has precisely these two projections by the modular law. For every V∈[A,B], W∧V=A∨(m∧V) by modularity, and the modular rank formula gives

    d(m,V)=d(m,W)+d(W,V).

Combine this with (*) for u=w, V=πv and with the gate identities for the points m∈L and v,w. The resulting equality is the claimed external gate equation d(m,v)=d(m,w)+d(w,v) for every v∈C.

If w∈C it is the gate of m. Conversely if k∈C is some gate of m, subtract the external gate equations to get d(w,v)=d(w,k)+d(k,v) for all v∈C. At v=g_a,g_b, addition and triangle force d(w,k)=0 because w is between these two members. Thus k=w. This proves the stronger arbitrary-subset theorem.

For the original C=I(x,y), W=(p∧t)∨(m∧p)∨(m∧t) by distributivity at m, so W is the lower lattice median of m,p,t and belongs to I_L(p,t). The pair-interval equivalence in section 2 gives w∈C. Also using the gate equations to L and the exact pair offset equation gives

    d(m,x)+d(m,y)-d(x,y)=2(s0+d(m,W))=2d(m,w).

Since w is between x,y, the triangle inequalities for m,w,x and m,w,y must both be equalities. Any other median of m,x,y would be a different gate of m to I(x,y) because all medians have the same distance to m as w and the external gate equation forces d(w,v)=0 at that distance. Hence m is medico and the Director's original exact three-gate identity follows. This argument also handles infinite graphs with finite geodesics. No global modularity or K2,3 exclusion is used.

## 4. Convex and rooted-median-closed projection corollaries

Let S denote all medicos. Let C be nonempty and closed under f_r(x,y)=med(r,x,y) for every r∈S and x,y∈C. This includes every convex C. For each r, choose g_r∈C minimizing the nonnegative integer distance to r. For v∈C, f_r(g_r,v) is in C, lies between r,g_r and therefore equals g_r by minimality. It also lies between r,v; hence g_r is a gate of r to C. Its uniqueness follows from the two gate equations. In the restricted metric on C, g_r is medico: the r-median of x,y∈C belongs to C, and the gate distance identities show that the median equations with r and g_r are equivalent for points in C. The same equations prove uniqueness.

For a,b,c∈S, their gates' median w=med(a,g_b,g_c) lies in C by closure, so section 3 gives g_med(a,b,c)=w. Since w is the unique median of the three gates also in C, r↦g_r is a ternary median homomorphism. It is nonexpansive by adding the two gate identities and triangle bounds. For a convex C this is the usual graph metric on the induced graph; in the general subset case the restricted metric need not be a graph shortest-path metric.

The closure hypothesis is substantive. A generic pair interval need not be meet-closed even in a rooted-median graph: take vertices r, atoms xp,xt,yp,yt,u, and lines x,y,p,t, edges from r to all atoms, and incidence edges x:{xp,xt}, y:{yp,yt}, p:{xp,yp,u}, t:{xt,yt,u}. The incidence sets of distinct lines meet in at most one atom. Root r is medico: for distinct atoms the rooted median is r, for atom and line it is that atom if incident and r otherwise, and for distinct lines it is their unique shared atom or r when disjoint. The corresponding distances are 2,1 or 3, and 2 or 4 respectively, giving uniqueness by rooted height. Yet p,t∈I(x,y) while med(r,p,t)=u∉I(x,y) (distances 3+3>4). The special pair-interval argument in section 3 cannot be replaced by a claim that arbitrary intervals are meet-closed.

## 5. Infinite weighted median-graph classification and intrinsic uniqueness

By section 3, S is median-closed. Fix a∈S. Restricted rooted meets stay in S; every principal ideal [a,b]_S is a lattice because joins are b-rooted medians. Rank additivity makes it modular. Every element of this ideal is medico in its restricted metric; applying section 1 at each element proves distributivity.

**Finite principal ideals without ambient finiteness.** Induct on h(b)=d(a,b). If b=a the ideal is a singleton. Otherwise choose p<b of maximal height; there is no intermediate element between p and b. Every x not below p satisfies x∨p=b. The map x↦x∧p injects this complement of the principal ideal ↓p into ↓p: equal meets and equal joins with p imply x=y by distributivity, since

    x=x∧(y∨p)=(x∧y)∨(x∧p)=y∧(x∨p)=y.

Thus |↓b|<=2|↓p|<=2^h(b). In particular all these distributive lattices are finite, even if G and its ordinary intervals have infinite cardinality.

Let J be the set of nonzero join irreducibles of the rooted semilattice S (unique lower cover); its elements may be infinite in number. Each principal ideal has the usual finite distributive-lattice representation: every element is the join of the irreducibles below it by induction, irreducibles are join-prime by distributivity, and every ideal of the irreducible poset occurs as the set below the join of its elements. The global and local irreducibles agree since predecessors of j are all in every principal ideal containing j. Write L(x)={j∈J:j<=x}, a finite set. This labelling is injective, L(x∧y)=L(x)∩L(y), and each cover p<q changes exactly one label j. With j_* its unique predecessor, p∧j=j_*, p∨j=q inside ↓q, so modular rank equality gives h(q)-h(p)=w_j=h(j)-h(j_*)>0. Telescoping along finite chains,

    d_G(x,y)=sum_{j∈L(x)△L(y)} w_j.

The cover graph H is connected; descend to the meet, then ascend to the other vertex, changing every differing coordinate once. Thus it is isometric in the unweighted finite-support cube on J. The ambient median of any three S vertices is in S and its label must be the coordinatewise majority (a positively weighted Hamming metric forces this in each coordinate). Therefore H is a median graph, and its weighted graph metric is d_G|S. The weight-one edges are precisely the original induced graph edges, with components exactly the fibers fixing all coordinates of weight >1; the preceding geodesic construction stays in such a fiber and majority preserves it.

The graph H and its edge weights are **intrinsic to the restricted metric**, not the choice of a: two distinct x,y in S are adjacent in H iff their restricted metric interval contains only x,y. Incomparable elements have their meet strictly between, and comparable elements have a third point exactly when not a cover (any point on a comparable geodesic is comparable to both endpoints). Each H edge has intrinsic length d_G(x,y). In the cube representation edges changing the same coordinate form precisely one median-graph coordinate class: for edges e=uv and f=st the inequality d_H(u,s)+d_H(v,t)≠d_H(u,t)+d_H(v,s) holds exactly when they change the same coordinate, by adding the unweighted coordinate contributions. This defines the classes from H alone and proves uniqueness of the coordinate weights, up to renaming and reversing coordinates.

The converse for arbitrary cardinality follows from A61's finite-support realization theorem (pinned `beaef45ba35a3fa52732d42a90d8d04bdf3bc011`, §§1–4): any median graph embeds into a finite-support Boolean cube based at a fixed vertex, with the majority operation as median. Equivalently apply the preceding finite-principal-ideal construction to that median graph (all vertices are medicos), whose intrinsic cover graph is itself and all original edge lengths are one. Replicate each coordinate according to its positive integer weight. Finite support and majority closure are preserved, so A61's tagged-slice and unique-root gadget construction applies even for infinitely many coordinates/attachments. No claim is made for infinite edge weights or disconnected ambient graphs.

## 6. Verification and limits

- Reconstructed the frozen Director Lean source byte-for-byte; local git hash-object = `646442343703943e59cdab9bc43c4dbea9149c04`. Lean 4.36.0-rc2 b35cb10 checks all nine axiom reports: only propext, Quot.sound, Classical.choice (where used). These checks concern metric arithmetic, not the full lattice construction; the independent analytic proof above supplies the latter. The original random/atlas diagnostic was not replayed because the universal proof was reconstructed.
- [MedicoGate7.lean](../sims/MedicoGate7.lean), blob `414b158c8863fb0c81a49c7878c5b9a80299154c`: seven local kernel-checked declarations for the arbitrary-subset pair offset, external gate transfer, iff gate existence, meet-closed gate existence, two directions of medico transfer and the lattice-pair injection. Only standard axioms (last declaration axiom-free). The general gate-interval and infinite-lattice proofs remain analytic.
- The explicit ten-vertex interval counterexample was independently checked with exact BFS, with r its only medico; proof in §4 is self-contained.
- Separate verdicts: mathematical ACCEPT on exact Director closure and metric classification; scoped priority HOLD (1993 modular paper abstract only); new extensions author-level. Request nonauthor review of §3 arbitrary-subset projection and §5 infinite/intrinsic classification. No additional original count.
