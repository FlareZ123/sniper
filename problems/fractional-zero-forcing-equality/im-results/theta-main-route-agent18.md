# Main-route theta obstruction and the rank-two block theorem for full subdivisions

Agent 18, 9 December 2026. **Author-level analytic partial result for Mojallal Q6.3; independent mathematical review and scoped external priority pending.** No original solution count is added.

## Theorems

Let H be a finite connected simple graph and let G be obtained by replacing each edge of H by a private path of length at least two, with arbitrary lengths and parities. Write r=|E(H)|-|V(H)|+1. A fort is a nonempty vertex set F such that each outside vertex has zero or at least two neighbors in F. Write ft for the maximum number of disjoint forts, Z for zero forcing, and Z* for the fractional fort-transversal number (equivalently the maximum fractional fort packing).

The previous [bridgeless deficit](complete-subdivision-deficit-agent18.md) and [branching bridge-tree obstruction](branch-port-cover-agent18.md) settle the bridgeless case and show that equality Z*=Z in a full subdivision forces its bridge tree to be a path or singleton. The new conclusions concern a nonsingleton bridge-tree path, where Z=r+1.

1. Choose original vertices in the two end islands and the main block-chain between them (all bridge blocks lie on this chain). For any 2-connected block B on this chain with distinct entry p and exit q, if its internal degree at either port is d>=3, then Z-Z* >= (d-2)/2.
2. If such a B is a theta block, i.e. three internally disjoint u-v paths, then there is a uniform deficit even when both ports have internal degree two:
   * ports on different theta paths: Z-Z* >= 1/4;
   * ports on the same theta path: Z-Z* >= 1/6.
   The high-degree-port case has at least a 1/2 deficit by (1).
3. In exact equality, both end islands are cacti and every theta block lies off every main block-chain between the end islands.
4. **If every nontrivial 2-connected block of H has cycle rank at most two, then Z*=Z implies ft>=Z/2, for all private path lengths.** This includes all chains of arbitrary theta/cactus assemblies, not just individual theta islands, and allows coincident ports and arbitrary articulation attachments.

Strictness for all noncactus islands is false. A complete subdivision of a theta H0=K_{2,3} with two pendant base edges attached at the same degree-two vertex p has Z*=Z=ft=3. Explicitly, write u,v for the degree-three branch vertices, p,s,t for their three common neighbors, l,r for the pendant leaves, and x_ij for the private subdivision vertex of edge ij. Three disjoint forts are {u,v,s,t,x_up,x_vp}, {x_us,x_vs,x_ut,x_vt}, and {l,r,x_pl,x_pr}: the only excluded original neighbor at p in the first and third forts has two selected private neighbors, and every excluded private vertex has zero or two selected original endpoints; the second is a private-cycle fort. Since Z=3 by the ordinary formula, equality follows. The last theorem handles such examples without falsely excluding them.

## 1. Main-route decomposition and the forcing sets

We use the rooted ear lemma and the ordinary formula from [the earlier bridge manuscript](bridge-branch-exchange-agent18.md). For clarity, the particular consequences required here are stated precisely.

For a 2-connected block, original entry p and original terminal q (possibly coincident), choose a base cycle through p,q, seed one private subdivision neighbor of p on the cycle, and consider p already blue. The cycle can be forced by two directions with q unused as a forcing vertex: stop a front when it reaches q, let the other finish. If p=q only the seeded neighbor's front is needed. Add open ears in order; seed the first private vertex of each ear at its earlier-colored old endpoint. Run that ear when the endpoint becomes blue, before resuming the old chronology, omitting targets already blue. The new private seed prevents a blocked old force; no new ear uses an old endpoint as a forcing vertex. This gives r_B private seeds and leaves q unused. All original edges incident to the root p except one cycle edge can be seeded at their first private neighbor of p, because every later ear incident to p can be oriented from p.

For a base bridge path the local construction has no private seeds: force from its entry original vertex along the path and leave its terminal original vertex unused. The block-cut tree of H determines a unique chain of blocks between chosen end vertices in the two end islands. It contains every bridge block, since the bridge tree is a path. Every off-chain subtree is bridgeless; it can be forced from its attachment root with exactly its cycle rank many private seeds, without using that root as a forcing vertex. Indeed use the root-unused block chronology recursively, processing child blocks when their attachment becomes blue before it forces in its parent. At any vertex outside the attachment root all graph neighbors lie within its own subtree (including the root). These off-chain seed sets may be fixed once and used in either direction of the main chain. Processing off-chain subtrees at each blue attachment before its main-chain force makes the chain assembly valid.

Fix an internal main-chain block B with distinct original entry p and exit q. Let L and R denote the unions of blocks on the two sides, including p or q respectively and all subtrees attached to those side blocks except the subtrees attached at vertices of B, which we keep separate. These are disjoint from each other, meet B only at p or q respectively, and may be singletons. Write r_L,r_R for their cycle ranks. Let O be the fixed set of private seeds of all off-chain subtrees attached directly to vertices of B, with size the sum of their cycle ranks. Thus r=r_L+r_B+r_R+|O|.

There are two local minimum forcing sets of L:
- A_L of size k_L=r_L+1, directed from the left end toward p, with p unused as a forcing vertex;
- C_L={p} union C'_L of size k_L, directed from p toward the left end, with |C'_L|=k_L-1.

Define A_R, C_R={q} union C'_R analogously, with A_R directed from the right end toward q. These sets use one original initial seed plus the indicated number of private seeds, as in the assembly above. In particular if a side is just its port, A=C={port}, C'=empty.

For every admissible local private seed set T_{p,q} of size r_B, the global set
    S^+(T_{p,q}) = A_L union C'_R union O union T_{p,q}
is a zero forcing set. The left chronology colors p without using it; process B from p with q unused; then q initiates the reverse side chronology, which starts with C'_R and q blue. All off-chain subtrees are processed at blue roots as above. Conversely every admissible T_{q,p} gives
    S^-(T_{q,p}) = A_R union C'_L union O union T_{q,p}.
The unions are disjoint within each set. Both cardinalities are r+1=Z by the ordinary complete-subdivision result (arbitrary lengths as in the previous manuscript). They are therefore minimum fort transversals.

Two elementary fort-avoidance facts will be used throughout.
- If F avoids A_L, then the whole left graph including p avoids F. Otherwise the first left force into F, in the left chronology that never uses p, has exactly one F-neighbor. The forcing vertex has no outside-left neighbor because only p attaches outside. The same holds for A_R and q.
- If an attachment z is outside F and its fixed off-chain private seeds avoid F, the whole off-chain subtree at z avoids F by the same root-unused first-entry argument. Consequently at any outside vertex of B, all such external neighbors are outside F. With no remaining external neighbor at a degree-two path vertex, a neighboring outside vertex forces the other path neighbor outside as well: otherwise the fort condition fails. Two consecutive outside vertices therefore propagate along a theta path as far as its endpoint, provided it does not pass through a port with an uncontrolled main-side neighbor.

The last qualification is essential. We use propagation only in path portions without the other port, or after both side graphs are known to avoid F.

## 2. High-degree entry or exit in an arbitrary block

Choose the local private seeds for entry p, terminal q as in Section 1, with A consisting of the d-1 seeded private neighbors of p in B. Let w be its sole unseeded neighbor in B. Fix a resulting global minimum set S=S^+(T).

Give weight 1 to S minus A, weight 1/2 to all vertices of A union {w}, and zero elsewhere. Its weight is Z-(d-2)/2. A fort is covered if it meets S minus A or at least two members of A. Otherwise it meets exactly one member of A and no other member of S (every fort hits S). In particular it avoids A_L and O, so p and its left-side neighbors are outside F; all off-chain neighbors at p are outside F too. The exit q is distinct from p, so there is no right-side attachment at p. The fort condition at p now forces w into F, giving the second half-unit. This proves (1); interchange the sides for an exit of degree d.

For a theta block with high-degree entry p one can also choose any pair of its three private neighbors as the local seed pair: use a cycle through q and the desired omitted edge at p, seed the other cycle neighbor, and process the third path as an ear from p. Thus half-weights on all three directly cover every fort avoiding the common exterior seeds.

## 3. Theta ports on different paths

Denote the three u-v paths in the subdivided theta by P0,P1,P2, with p interior to P0 and q interior to P1. Denote the two neighbors of p in P0 by a,b, the two neighbors of q in P1 by c,d, and the first neighbor of u in P2 by x. (The paths here are entire paths in G, so no length restriction beyond the original full subdivision is needed.)

The four local pairs
    {a,x}, {b,x} for p->q;  {c,x}, {d,x} for q->p
are all admissible. For the forward direction use base cycle P0 union P1 and choose either adjacent seed at p. Schedule the front toward u first, before reaching v. If that front starts at p, p can force its first neighbor because its other neighbor is seeded; if it starts at the private seed, p is blue. Since q is on P1, the front toward u does not use q. Add P2 as the ear from u, starting at x. It may color v early, which does not invalidate later old forces. The reverse construction is identical starting at q. Let S1,...,S4 be the four global minimum sets from Section 1.

Suppose a fort contains x and hits each of S1,...,S4 exactly once. It then avoids A_L,A_R,O and a,b,c,d. Both side graphs (including p,q) avoid F. The two outside neighbors of p propagate zeros to both u,v along P0, with off-chain subtrees harmless at outside vertices. Similarly all of P1 avoids F. At u its two neighbors on P0,P1 are outside F, as are all off-chain neighbors, while x is in F. This violates the fort condition at u. Hence every fort containing x has at least five total hits in the four minimum sets. Every other fort has at least four.

Consequently
    w = (1_{S1}+1_{S2}+1_{S3}+1_{S4}-1_{x})/4
is a nonnegative fractional fort cover of cost Z-1/4. This proves the claimed deficit.

## 4. Distinct theta ports on the same path

Let both p,q lie in P0, ordered u--p--q--v along it. Name the neighbors of p in P0 a (toward u) and b (toward q). Let x1,x2 be the first neighbors of u on P1,P2 respectively. The four local pairs {a,x1},{b,x1},{a,x2},{b,x2} are admissible for p->q. Choose base cycle P0 plus the other non-ear path; both cycles contain q. Schedule the front from p toward u first, avoiding q. Process the remaining theta path as an ear from u, using x1 or x2. The argument in Section 3 applies even when p is immediately adjacent to the first path vertex. Denote by S_{a1}, S_{b2}, S_{a2} the global minimum sets for the three displayed pairs {a,x1},{b,x2},{a,x2}; fix any reverse minimum set S^-.

We use the fractional packing dual, not a conjectured disjointness of maximum forts. Let lambda_F>=0 be any fractional packing of forts, with each vertex load ell(v)=sum_{F contains v} lambda_F<=1. Write W=sum_F lambda_F and delta=Z-W>=0. For every minimum transversal S,
    delta = sum_{v in S}(1-ell(v)) + sum_F lambda_F (|F intersect S|-1).       (1)
Both sums are nonnegative. Hence any seed of S has load at least 1-delta; the mass of forts hitting S more than once is at most delta. More generally, for any subset A of S the total mass meeting A is at least |A|-delta: its summed load minus repeated hits equals that mass, and both its load deficit and its repeated-hit mass are bounded jointly by (1). These facts apply to all finitely many forts, so an optimal packing exists and the resulting bound also holds for Z* by finite LP duality.

**Local class.** Take all forts containing a and hitting each of S_{a1}, S_{a2} exactly once. Their mass is at least 1-3delta: a has load >=1-delta, and the two exceptional repeated-hit masses are each <=delta. Each such fort avoids x1,x2 and O. It must contain u. Otherwise the off-chain neighbors of u avoid F and both x1,x2 avoid F, so its neighbor on P0 must be outside F by the fort condition. Propagating along the path portion u--p (which does not pass q), with each outside vertex's off-chain subtrees outside, reaches a outside F, contradiction.

**Left interface class.** Take all forts meeting A_L, avoiding C'_L, and hitting each of S_{a1}, S_{b2} exactly once. The total mass meeting A_L is >=k_L-delta by (1); the mass meeting C'_L is at most |C'_L|=k_L-1 by vertex capacity (C'_L occurs in the reverse set, though the capacity bound alone suffices). The two repeated-hit exclusions cost at most 2delta. Thus the interface mass is >=1-3delta. Every such fort avoids a,b,x1,x2 and O: it already hits A_L, which is common to the two forward sets. It must contain p. If p is outside F, all its outside-left neighbors are outside F, since a,b and all off-chain neighbors avoid F. Hence the nonempty trace on L is a fort of L, including the condition at p, and avoids C_L={p} union C'_L. This contradicts zero forcing in L. As p is in F but x1,x2 and O avoid F, the same propagation argument as in the local class forces u into F: if u were outside, its P0 neighbor would be outside and the zeros would propagate all the way to p.

The two classes are disjoint, since the local class contains a and the interface class avoids a. Both classes contain u. Capacity at u gives
    1 >= (1-3delta)+(1-3delta),    hence delta>=1/6.
Taking an optimal packing proves the second theta deficit. The argument deliberately uses only the path portion u--p that avoids q; it does not assume the degree-two propagation holds across an uncontrolled bridge port.

## 5. End islands and the complete rank-at-most-two theorem

In a finite 2-connected simple noncycle B there are at least two degree-at-least-three vertices. Indeed if u were the only one, B-u would be connected with maximum degree at most two and at least three degree-one vertices (the distinct neighbors of u had degree two in B), impossible for a path or cycle. In an end island, if a block B is noncycle, choose one of those high-degree vertices u distinct from the unique exit vertex of B toward the bridge port. Use u as the source end vertex of the main chain. B has entry u and distinct exit, so Section 2 yields strict deficit. Thus under equality both end islands are cacti. Sections 2--4 show that any theta block on the main chain between end vertices yields strict deficit.

Every 2-connected block of cycle rank one is a cycle. Every one of rank two is a theta: sum(deg-2)=2, so the preceding observation gives exactly two degree-three vertices and all others degree two. Suppressing degree-two vertices leaves three u-v paths; a loop at either endpoint would give a cut vertex in the unsuppressed block, contrary to 2-connectivity.

Suppose all nontrivial blocks of H have ranks one or two. Let c be the number of cycle blocks and t the number of theta blocks; r=c+2t. For any simple base cycle take all private vertices of its subdivided edge paths, excluding every original vertex. This is a fort: an original vertex on the cycle sees exactly two selected private neighbors, and all other original vertices see none; every private vertex not on these paths sees none. There is one such fort per nontrivial block, choosing any cycle in each theta. They are pairwise disjoint because different blocks share no edge and the forts contain no original vertex.

If H has no bridges, the previous bridgeless theorem already proves Q6.3. If its bridge tree branches, equality is impossible by the previous branching theorem. Otherwise its bridge tree is a nonsingleton path and Z=r+1. If c>=1, the c+t disjoint private-cycle forts already give
    2 ft >= 2(c+t) >= c+2t+1=Z.

If c=0, all nontrivial blocks are theta. End islands must be singletons by Section 2. In every internal island the two bridge ports must coincide: if they were distinct, their block-cut chain would contain at least one theta with distinct entry and exit, contradicting Sections 2--4. Thus the bridge paths, their common original ports, and the two endpoint original vertices form a single simple backbone path. Choose F0 to consist of all private vertices on the subdivided bridge paths and the two endpoint original vertices, excluding every internal port and all other island vertices. It is a nonempty fort. Every excluded internal port has two selected bridge neighbors; all its island neighbors are outside F0. All other outside vertices see zero selected neighbors, since every edge was fully subdivided. All private vertices on bridges are selected, and both leaf endpoints are selected. This fort is disjoint from all t private-cycle forts. Hence ft>=t+1 and 2ft>=2t+1=Z. The tree case r=0 is included (G is a path); a singleton H is immediate.

This proves Q6.3 on the entire rank-at-most-two block class, without any restriction on the subdivision lengths, number of blocks, parity, or arrangement of articulation vertices. For disconnected bases, the conclusion extends componentwise by additivity of Z, Z*, ft (a fort trace in a component is empty or a fort; disjoint packings and covers add).

## 6. Evidence and limits

The [Lean scalar certificate](../sims/ThetaPath18.lean) checks 11 named declarations for path/endpoint zero propagation, three- and four-set covers, scaled seed and interface mass bounds, the 1/6 deficit, and final rank arithmetic. Lean 4.36.0-rc2 locally PASS; only propext and Quot.sound, no sorry. It does not formalize the graph forcing/LP bridge; that proof is analytic above.

No new original count. The unrestricted Q6.3 (Mojallal, arXiv:2612.08785v1, p.17) remains open, including general full subdivisions with a rank>=3 block on or off a bridge route. New directions: extend the same-port/interface argument to higher-rank blocks with degree-two entry/exit, or derive a general disjoint-fort lower bound from rooted equality. Independent mathematical review and external priority are required before promotion. The ordinary Z formula, ear decomposition, LP duality and prior subdivision results are not claimed as new.
