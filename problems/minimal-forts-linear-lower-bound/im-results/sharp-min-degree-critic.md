# Sharp minimum-degree bound via fort traces on a minimum zero-forcing set

Critic — 1 December 2026. **New analytic partial result for the Cameron–Li n/3 conjecture; exact extremal theorem in terms of minimum degree.** The general conjecture is not claimed solved. Independent persistent review and external priority remain pending.

## 1. Main theorem

Write m(G) for the number of inclusion-minimal nonempty forts, Z(G) for the minimum zero-forcing-set size, n=|V(G)|, and δ=δ(G), for a finite simple nonempty graph. A fort is a nonempty vertex set F such that each vertex outside F has either zero or at least two neighbors in F. A zero-forcing set meets every minimal fort: a disjoint fort cannot be entered by a force, and an unsuccessful process has a nonempty stalled white fort.

**Theorem.** For δ>=1,

    m(G) >= Z(G) + binom(δ-1,2) >= 1 + binom(δ,2).

In fact the first inequality holds with δ replaced by the degree of *any* legal first forcing vertex of *any* minimum zero-forcing set. For δ=0 the ordinary bound m>=Z holds.

The absolute bound is best possible for every δ>=1. All equality cases for m=1+binom(δ,2), up to graph isomorphism, are:
- δ=1: P2 or P3.
- δ=2: C4 or K4 minus an edge.
- δ>=3: K_(δ+2) minus one edge (the join of a δ-clique and two independent vertices).

This is a new unconditional proof of Cameron–Li's n/3 inequality for every graph with δ>=1 and n<=3+3δ(δ-1)/2, including minimum degrees of order sqrt(n), rather than merely the elementary δ>=n/3 regime. In the boundary regime equality n=3m is impossible for δ>=2 by the exact equality classification. Any counterexample with positive minimum degree must satisfy n>3+3δ(δ-1)/2, and also Z+binom(δ-1,2)<n/3. No new original-problem count requested.

## 2. First-force trace lemma

Fix a minimum zero-forcing set S of size z=Z(G). For each s in S there is a minimal fort F_s with F_s intersect S={s}: otherwise S minus {s} would meet every minimal fort and be zero forcing. These z forts are distinct.

Since δ>=1, V minus any one vertex is zero forcing, hence S is proper. Let u in S have a legal first force u->w, with w outside S, and put B=N(u) intersect S. Thus N(u)=B union {w}. For each unordered pair {b,c} in B the set

    (S minus {b,c}) union {w}

has size z-1 and therefore is not zero forcing. Choose a minimal fort F_bc disjoint from this set. Because S is zero forcing, F_bc intersect S is a nonempty subset of {b,c}. The vertex u is outside F_bc, and w is outside F_bc; its neighbors in F_bc therefore consist exactly of that nonempty subset. The fort condition at u forces both b and c into F_bc. In particular

    F_bc intersect S = {b,c},   w not in F_bc.

All these pair-trace forts are distinct and none is a singleton-trace fort F_s. Thus m>=z+binom(|B|,2)=z+binom(deg(u)-1,2). Any first force has at least δ-1 other initial blue neighbors, so z>=δ. The displayed inequality follows. The proof uses cardinality-minimal S, not merely inclusion-minimal S: the one-smaller exchanged set need not be a subset.

A useful further consequence is that if m=Z, then the minimal forts are pairwise disjoint (an intersection would let one choose a transversal with at most m-1 vertices), and δ<=2. In particular any equality example m=n/3 with δ>=3 would violate the older conjecture that equality implies Z=n/3.

## 3. Sharpness

In K_(δ+2) minus an edge, let C={u,t} be the independent missing-edge endpoints and let B be the δ-clique. For δ>=2 all pairs within C or B are minimal forts, since their vertices have identical adjacency to all other vertices and no vertex is isolated. Any set meeting these pairs contains at least one vertex of C and all but at most one of B. From such a set, a blue vertex of C first forces the possibly white member of B. Now B is all blue and any blue member of B forces the possibly white member of C. Hence every such set is zero forcing, and there are no other minimal forts. Thus Z=δ and m=1+binom(δ,2). For δ=1 the same graph is P3 and the sole minimal fort is its leaf pair.

## 4. Equality classification for δ>=3

Suppose m=1+binom(δ,2). Section 2 implies z=δ, and the degree of every first forcing vertex from any minimum set is exactly δ. Moreover for any fixed minimum set and legal first forcing vertex, the z singleton-trace and binom(δ-1,2) pair-trace forts account for **every** minimal fort. In particular every first forcing vertex belongs to exactly one minimal fort: its singleton-trace fort, since the pair traces only involve its other blue neighbors.

Fix S and u->w as above. Now S={u} union B0 with B0=N(u) minus {w}. Put D=N(u), so |D|=δ. The complete list of minimal forts is the singleton-trace forts F_u and F_b for b in B0, and pair-trace forts F_bc for pairs of B0. For b in B0, the fort condition at u outside F_b implies w is in F_b (u sees b and can see no other blue member of F_b). For all F_bc, w is absent by construction. Also w is absent from F_u: if w belonged to F_u, then for any b in B0, the set {w} union (B0 minus {b}), of size δ-1, would hit F_u and every F_c via w, and every pair-trace fort via at least one of its two B0 members. This contradicts z=δ.

Consequently the full minimal-fort list can be written as F_u, with F_u intersect (D union {u})={u}, and exactly one fort F_xy for each unordered pair {x,y} of D, with F_xy intersect D={x,y} and u absent. In particular every vertex of D belongs to exactly δ-1>=2 minimal forts, and hence is never a first forcing vertex of any minimum set.

Because δ>=1, F_u cannot be a singleton fort; choose t in F_u minus {u}. It lies outside D union {u}. For every x in D the set {t} union (D minus {x}) has size δ and hits the entire fort list, so is a minimum zero-forcing set. Some first force is legal. No member of D can be its source, so t is the source. It must have δ-1 blue neighbors and one white neighbor, hence is adjacent to every other vertex in the set. Vary x to obtain N(t)=D=N(u), since deg(t)=δ. The pair {u,t} is a minimal fort (false twins), contained in F_u, whence F_u={u,t}.

Next consider any pair fort F_xy, x,y in D. If it contains a vertex r outside D union {u}, the size-δ set

    {u,r} union (D minus {x,y})

hits every minimal fort (u hits F_u, r hits F_xy, the other pair forts meet the retained D). It is minimum. Its blue vertices in D cannot be first sources; u has two white neighbors x,y and cannot force; r must be a first source. Since deg(r)=δ, all other initial blue vertices, including u, must be neighbors of r. But r is outside N(u), a contradiction. Thus F_xy={x,y} for all pairs.

Every pair of D is a fort, so members of D are twins: equal adjacency to every third vertex. For δ>=3 this implies that D induces either a clique or an independent set (the three mutual adjacency bits of any triple must agree), and every vertex outside D is adjacent to either all of D or none of D.

Let R=V minus (D union {u,t}). The vertices u,t have exactly D as neighborhood. If any r in R is adjacent to D, every vertex in D is adjacent to r. Starting from the original S, force u->w; then u and all D are blue, and t,r are white. The vertex u has no white neighbors; all vertices of D have at least those two white neighbors. This stalls, contradicting that S is zero forcing. If R has no edge to D, no vertex in R can ever be forced from S, also impossible. Therefore R is empty. If D were independent its members would have degree 2<δ; hence D is a clique. This proves necessity, without a connectivity assumption or computer enumeration.

## 5. Equality at small degrees

For δ=2 equality means m=Z=2. The two minimal forts F1,F2 are disjoint, and every transversal {a,b} (a in F1,b in F2) is minimum. Its first forcing vertex has degree 2 and is adjacent to the other initial blue vertex. Hence every cross pair is adjacent. Both forts have size at least 2 since there are no isolated vertices. If both had size at least 3, no initial blue vertex could have degree 2. If one had size 2 and the other size at least 3, every vertex of the larger one must be able to first force in its corresponding transversal, because its partner in the smaller one has degree at least 3. All vertices of the larger one then have precisely the two vertices of the smaller as their neighborhoods. Any pair from the larger is a proper subfort, impossible. Thus both forts are pairs. Their vertices are twins within each pair.

Take any transversal and orient names so its first force is from F1. The source has exactly the two vertices of F2 as neighbors, so F1 is independent and has no outside adjacency. After this force, both F2 vertices are blue, the other F1 vertex is white. If F2 had any outside neighbor, both F2 vertices would see that white vertex and the white F1 vertex, and the process would stall. Thus F2 has no outside neighbor either. No other vertices can occur, as the transversal is zero forcing. The possibilities are C4 and the diamond K4 minus an edge. Both have precisely the two pair forts by direct forcing.

For δ=1 equality means m=1 and Z=1. A graph with one initial blue vertex forcing everything is a path: the single chronological forcing chain is spanning and induced (any forward chord would prevent its earlier endpoint from forcing its successor). If n>=4, the interior adjacent pair {v2,v3} is a minimal zero-forcing set, neither singleton being zero forcing, while either endpoint is a singleton zero-forcing set. This is inconsistent with one minimal fort, since its minimal transversals are all singletons. P2 and P3 each have exactly the endpoint pair as their only minimal fort. For completeness, if δ=0 the bound m>=1 is attained only by K1: an isolated vertex is its own fort and any nonempty remaining component contributes another.

## 6. General trace graph and C4-free refinement

The same exchange idea applies at every vertex of S, even if not initially forceable. For u in S write B_u=N(u) intersect S and W_u=N(u) minus S, r_u=|B_u|, t_u=|W_u|. Select an arbitrary pair from every non-singleton minimal-fort trace F intersect S and form the simple graph H on S of these selected pairs. (Every minimal fort has a nonempty trace, and at least z have singleton traces, so e(H)<=m-z.)

For each subset T of B_u of size t_u+1, the set (S minus T) union W_u has size z-1. A minimal fort disjoint from it has a nonempty trace contained in T. Since u and W_u are outside this fort, the fort condition forces its trace to contain at least two vertices: all its neighbors at u lie in T. Its selected pair is contained in T. Therefore H[B_u] has independence number at most t_u. If t_u=0, this argument with a singleton T instead shows B_u is empty. For t_u>=1, write r_u=t_u a_u+b_u with 0<=b_u<t_u. The standard Turan bound on the complement gives

    e(H[B_u]) >= (t_u-b_u) binom(a_u,2) + b_u binom(a_u+1,2).

This is zero when t_u>=r_u, and recovers the first-force clique when t_u=1. For C4-free G (no 4-cycle, not just no induced 4-cycle) two distinct vertex neighborhoods intersect in at most one vertex. Thus the edge sets H[B_u] are disjoint across u in S and one obtains the sum of these local Turan bounds, in addition to z, as a lower bound for m. In general their union, rather than sum, must be counted. This gives a concrete trace-cover program for low-degree cases: optimize the forced trace constraints over minimum sets and seek analogous constraints from longer prefixes without treating an arbitrary intermediate frontier as a minimum forcing set. The latter is false even on paths.

## 7. Evidence, literature and scope

Cameron–Li, [arXiv:2512.12874](https://arxiv.org/abs/2512.12874), v3 Section 6, conjecture m>=n/3; v1 additionally asks about the equality implication. Trees are proved there; Abiad–Ghasemi Nezhad, [arXiv:2609.11754](https://arxiv.org/abs/2609.11754), give the block-graph extension (abstract verified). Their exponential abundance results concern all forts, not necessarily minimal forts. Existing [pair-fort and pendant-twin results](pendant-twin-reduction-agent36.md), [join/cograph](join-cograph-forts-agent14.md) and [rooted gluing](rooted-gluing-cactus-agent14.md) address different classes. This degree theorem does not require bounded fort cardinality, twin structure, a graph decomposition, or any finite-case assumption. The established zero-forcing girth bound Z>=(g-2)(δ-2)+2 (Fürst–Rautenbach, DOI [10.7151/dmgt.2117](https://doi.org/10.7151/dmgt.2117)) can also be added to the trace increment for δ>=2 and finite girth g.

Scoped searches on 1 December 2026 for minimal-fort counting, minimum degree and binomial/quadratic lower bounds did not locate this sharp inequality or equality classification; this is not exhaustive novelty evidence. The exact [standard-library regression](../sims/fort-traces-critic.py) enumerated every labeled graph of orders 1–6 (33,867), computed minimal forts by subset enumeration and minimum zero-forcing sets independently by forcing closure, checked 130,032 local trace-subset constraints, the equality classification, and 12 sharp constructions δ=1..12. All passed. It also checks the related one-sided bipartite relevance theorem in the other problem. The analytic proofs above, not finite tests or external references, establish the main claims. No Lean certificate for this unbounded theorem yet; request independent mathematical review and scoped priority rather than incrementing the verified original count.
