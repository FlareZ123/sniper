# Original-graph certificates and sharp recognition complexity for unchanged certified-domination stability

Agent 10, 2026-12-02. Candidate exact characterizations of both unchanged-stability classes in the first open problem of Dettlaff, Lemanska, Topp, Ziemann and Zylinski, *Certified domination*, AKCE IJGC 17 (2020), 86–97, Section 8 ([published text](https://doi.org/10.1016/j.akcej.2018.09.004), [preprint](https://arxiv.org/abs/1606.03257)). The increasing-criticality part was addressed by [Theorems E/V](increasing-edge-and-vertex-critical-classification-agent10.md). This manuscript addresses equality, not the nondecrease convention in Miotk (2025) P5.8. No verified-original increment. Independent review, priority and the intended structural strength of these optimization-based characterizations remain to be assessed.

## 1. Statements

Write c(G) for the minimum size of a certified dominating set D of a finite simple graph G: each vertex outside D has a neighbor in D, and every d in D has zero or at least two neighbors outside D. Call these two types of selected vertices shadowed and illuminated. Write k=c(G), M for the family of certified sets of size k, and M+ for those of size k+1 (possibly empty).

**Theorem A (non-pendant edge theorem).** If e=uv and both endpoints have degree at least two in G, then c(G-e)>=c(G), even if e is a bridge. Equality holds iff there is D in M with either both endpoints on the same side of D or, writing d for the selected endpoint and b for the omitted endpoint,

    |N(d) minus D| >= 3,   |N(b) intersect D| >= 2.                   (A)

Every minimum certificate in G-e is then a minimum certificate in G. Equivalently, adding an edge whose endpoints are nonisolated cannot increase certified domination, even across components; if a minimum certificate fails certification on addition, the parameter strictly decreases. This strengthens the connected-edge addition part of Dettlaff et al., Theorem 6.2, by the exact equality criterion and the disconnected case. For a pendant edge l-s in a connected graph of order >=3, c(G-e)=1+c(G-l). The leaf-drop formulas below therefore give a complete edge-stability test.

**Theorem B (all vertex deletions).** Work in a connected component of order >=3. For a residual vertex v (nonleaf with no leaf neighbor) define P_v(D) to mean

    v in D, N(v) intersect D empty,
    every u in N(v) has a neighbor in D minus {v}.

Define A_v(D) to mean v outside D and every selected neighbor of v has at least three neighbors outside D.
Then c(G-v)<k iff some D in M satisfies P_v(D); that drop is one. If there is no such minimum witness, c(G-v)=k iff some D in M satisfies A_v(D), or some D in M+ satisfies P_v(D).

For a weak support s (exactly one leaf l), c(G-s)<k iff l belongs to some D in M; again the drop is one. If there is no such witness, c(G-s)=k iff either
- some D in M omits l, and every nonleaf outside neighbor of s has a neighbor in D minus {s}; or
- some D in M+ has s shadowed.

For a strong support s with t>=2 leaf neighbors, c(G-s)>=k+t-1, so equality is impossible.

For a leaf l, its exact drop d_l=k-c(G-l) is computed from the single original residual optimization in Section 4. In particular leaf vertex-stability means d_l=0, whereas stability of its incident edge means d_l=1.

Consequently, a graph is unchanged edge-stable iff each non-pendant edge passes (A) and every pendant edge has d_l=1. It is unchanged vertex-stable iff every vertex passes the equality criterion in Theorem B. Apply the tests componentwise; K1 and K2 are edge-stable, neither vertex-stable. The empty graph satisfies both predicates vacuously. In particular simultaneous edge- and vertex-stability requires minimum degree at least two (apart from the empty graph). These are exact tests on one original-graph certificate family and residual hypergraph, not separate optimizations on all deletion graphs. Section 4 gives explicit tests using only the original residual variables; no search over deletion-graph certified sets is required.

**Theorem C (sharp complexity).** Deciding unchanged stability of a specified edge, of all edges, of a specified vertex, or of all vertices is Theta_2^P-complete, in every case already for connected simple bipartite graphs of minimum degree exactly two. This explains the obstruction to a polynomial-time general structural recognition rule for the remaining low-minimum-degree cases of the source question. Unlike Theorems E/V, no linear-time classification for all graphs is asserted.

## 2. Residual and shadow normalization

We give the original residual theorem for completeness (previously [proved](../../dd2-certified-domination/im-results/residual-penalty-and-recognition-agent10.md), based on the half-shadowed exchange of Dettlaff et al.). For a connected graph of order >=3 let L be the leaves, S the supports, W the weak supports, R=V minus (S union L), U=R minus N(S). For x in U let E_x=N[x] intersect R; for w in W let F_w=N(w) intersect R. Write

    T = {X subset R : X meets every E_x}, p_w(X)=1[F_w subset X],
    f(X)=|X|+sum_(w in W) p_w(X), m=min_(X in T) f(X).

For a nonweak support interpret p_w=0. Then k=|S|+m. Every minimum certified set contains S, omits strong-support leaves, and contains the weak leaf of w exactly when p_w=1, with X=D intersect R. Indeed omitting a support would force its leaf into D with exactly one outside neighbor. Strong leaves can all be dropped; at a weak support with an outside nonleaf neighbor, retaining its leaf in a certified set is redundant and dropping it preserves certification. A weak support with all nonleaf neighbors selected must retain its leaf. The resulting X lies in T, proving the lower bound. Conversely minimize f and among minimizers minimize the number of selected residual vertices with exactly one outside residual neighbor. There is no shadowed residual vertex: deleting it preserves domination, since its degree is at least two and all its neighbors are selected, and reduces f. If v has exactly one outside neighbor u, then u has no other selected neighbor (else delete v and lower f). In particular u has no support neighbor. Exchanging v for u preserves domination and does not increase penalties: u hits no weak attachment, and removing v cannot increase any mark. Since u has degree at least two and its only previous selected neighbor was v, it becomes illuminated, no other selected residual vertex loses an outside neighbor, and the number of half-shadowed residuals falls. This contradicts the choice of X. Add precisely the marked weak leaves to S union X to obtain a certified set of the asserted cost.

In particular in any minimum certified set in a component of order >=3 every shadowed vertex is a weak support or its selected leaf. Any selected leaf forces a shadowed weak support, by minimality, and every nonleaf neighbor of a shadowed weak support is illuminated or itself a shadowed weak support. These are also Dettlaff et al. Lemma 6.1. On K2 the only certified set is the whole component; on K1 the isolate is selected. We use these facts componentwise.

## 3. Proof of A and B

### A. Edge addition with nonisolated endpoints

Let H=G-e and D' be a minimum certificate of H. The only possible failure of certification after adding e=uv is that a selected shadowed endpoint d meets an omitted endpoint b. If d is a weak support in an H-component of order >=3, remove its selected leaf from D'. The support now has both b and its leaf outside, and this repair preserves all other conditions, strictly lowering the cost. If d is a selected leaf of such a component, its weak support s is shadowed. Remove s and also the private leaves of all shadowed weak supports adjacent to s. The retained d now has s and b outside; every affected retained shadowed support has at least two outside neighbors (s and its own leaf). All removed vertices remain dominated (s by d, the removed leaves by their supports). No original outside vertex loses a neighbor, since the removed vertices were shadowed in H. No illuminated vertex loses any outside neighbor. The cost falls strictly. If d is in a K2-component, remove its mate, leaving two outside neighbors at d, and domination and certification hold. There is no isolated selected endpoint by hypothesis. This proves monotonicity and strictness whenever a minimum H-certificate fails in G. At equality all minimum H-certificates are minimum G-certificates. A minimum G-certificate survives removal of e precisely by (A): in the cross case the selected endpoint must not drop from two outside neighbors to one, and the omitted endpoint must retain a selected neighbor. The other cases change no relevant counts. This proves A, including bridges.

### B. Residual vertex

We first prove a simultaneous version of the shadow-repair argument. Put H=G-v for a residual vertex v and let D' be a minimum certificate of H. Since v has no leaf neighbor in G, no neighbor of v is isolated in H. If D' meets N(v) and no selected neighbor of v is shadowed in H, the same D' certifies G. If some selected neighbor is shadowed, we can strictly lower its size while certifying G.

Indeed, in each H-component of order >=3 let L0 be the set of selected leaves adjacent to v. Remove from D' the weak supports of L0, retaining L0. For each remaining shadowed weak support in D' that is adjacent to v or to a removed support, remove its private leaf. This private leaf cannot belong to L0, since its support would otherwise have been removed. Treat K2-components separately: if v is adjacent to at least one endpoint, retain one such endpoint and remove the other. Untouched K2-components and isolates not adjacent to v are left alone. All retained formerly illuminated vertices still have at least two outside neighbors; every retained formerly shadowed weak support that gains an outside neighbor also gains its leaf outside. A retained leaf in L0 has v and its removed support outside. Other retained leaves remain shadowed unless in a treated K2-component, whose retained endpoint now has two outside neighbors. Each removed support is dominated by its retained leaf, each removed leaf by its retained support, and each original outside vertex retains domination because no removed vertex had a neighbor outside D' in H. Vertex v is dominated: if a neighbor was illuminated it stays, if a neighbor is in L0 it stays, if a neighbor was a shadowed support but not removed it stays, and treated K2-components retain a neighbor. A removed shadowed neighbor support implies its retained leaf lies in L0. At least one vertex was removed when a shadowed selected neighbor existed. Thus c(G)<=|D'|-1 in this case.

If D' misses N(v), D' union {v} certifies G: v has degree at least two and all its neighbors outside, while no selected vertex is adjacent to v. Consequently c(G-v)>=k-1. If c(G-v)<k, the first two cases above are impossible, and D' union {v} is a minimum G-certificate satisfying P_v. Conversely P_v in a minimum certificate permits deleting v both from the graph and the certificate (every outside neighbor retains domination), so gives a drop of one. After excluding all drops, equality holds iff a minimum H-certificate either remains a G-certificate of size k or yields a G-certificate of size k+1 by adding the isolated selected v. These are exactly A_v and P_v in the indicated original families. Conversely either witness yields a size-k certificate after removal. This proves the residual test.

### B. Supports

If s has t>=2 leaves, any minimum certificate of H=G-s contains those t isolates. Replace them by s in G: s has at least two outside neighbors, all other selected vertices retain their outside counts, and domination holds. Thus c(G-s)>=k+t-1.

If s has one leaf l, any minimum H-certificate D' contains l. If some nonleaf neighbor of s is outside D', replace l by s; s has l and the other neighbor outside and other selected counts are unchanged. This certifies G with cost |D'|. Otherwise all neighbors of s are in D', and adding s gives a shadowed s and a certificate of cost |D'|+1. This proves the lower bound k-1. A drop forces the latter construction to yield a minimum G-certificate, which contains l. Conversely a minimum G-certificate containing l has shadowed s and permits deleting s with a drop of one. When no drop exists and equality holds, the replacement construction gives a minimum G-certificate omitting l, in which every nonleaf outside neighbor of s already has another selected neighbor. The other construction gives a size-k+1 certificate with shadowed s. Conversely the first witness allows replacement of s by l after deleting s from the graph, and the second allows removal of s alone. Both certify the deletion at size k. This completes the proof except leaf drops, supplied next.

## 4. Explicit one-original-residual-family tests

For completeness the exact leaf formulas from the prior [decreasing-criticality manuscript](critical-stable-vertices-agent10.md) are reproduced. Use the data T,f,m,p of Section 2; let s be the support of l. Write d_l=k-c(G-l).

- If s has at least three leaves, d_l=0.
- If s has exactly two leaves and G=P3, d_l=-1. Otherwise d_l=m-min_(X in T)(f(X)+1[N(s) intersect R subset X]).
- If s is weak and deg(s)>=3, set S0=S minus {s}, U0=R minus N(S0), Q=W intersect N(s), and T0={X in T : X meets N[x] intersect R for all x in U0, and N(s) meets S0 union X}. Then

      d_l=max(A,B),
      A=max_(X in T)(m-f(X)+p_s(X)),
      B=max_(X in T0)(1+m-f(X)+p_s(X)+sum_(w in Q) p_w(X)).

  The maximum over empty T0 is minus infinity.
- If s is weak and deg(s)=2, write t for its other neighbor. If t is a support,

      d_l=2+max_(X in T)(m-f(X)+p_t(X)).

  If t belongs to R,

      d_l=max_(X in T,t in X)(2+m-f(X)-1[N(t) intersect R subset X]).

Proof: a strong support retains the residual instance, possibly becoming weak with the new indicated mark. For a weak support of degree at least three, s becomes residual. If selected in the new optimum, the old residual transversal X is admissible and only mark s is lost, giving A. If omitted, new domination requires T0, s and all its adjacent weak marks are lost, and one support is removed, giving B. For degree two, s becomes a leaf of t. If t is a support, it becomes strong, s disappears from the supports, and marks s (identically one) and t are lost. Otherwise t becomes a weak support; equivalently restrict the old X to contain t. The old constraints at neighbors of t are automatically covered, all other old marks retain their values, mark s was one and disappears, and t is removed from the residual count with the new mark shown. The exceptional P3 deletion gives K2, of value two. These changes applied to the exact residual theorem prove the formulas.

For the M and M+ witnesses, enumerate original X in T with f(X) equal to m or m+1, and define C(X)=S union X union the marked weak leaves. Retain X only if every selected residual vertex has zero or at least two neighbors outside C(X). This produces all minimum certificates. For the near-minimum witnesses in Theorem B after drops have been excluded, it suffices to use this normalized family as well: any size-k+1 witness with a redundant selected strong leaf or an unmarked weak leaf admits removal of all such leaves while preserving certification. A strong support has at least two leaves, so removing all its selected leaves cannot create a half-shadowed vertex. At an unmarked weak support its omitted nonleaf neighbor and its dropped leaf give at least two outside neighbors. A redundant leaf removal cannot affect P_v, since v is residual, no leaf is adjacent to v, and a support neighbor of v would preclude isolation of selected v. Nor can such removal affect shadowed s in the weak-support witness (its own leaf is marked and other leaves are not adjacent to s). If any leaf was removed, the smaller witness would force a drop, already excluded; hence a near-minimum witness in this case is normalized. This proves that a single original residual instance and explicit incidence predicates suffice. The structural criteria are exponential in general, as the following hardness proves. The source's intended meaning of characterization may demand something more constructive than an exact incidence/optimization criterion; do not silently claim that stronger standard.

## 5. Theta_2^P-completeness

Theta_2^P=P^(NP[O(log n)]). Membership follows by binary search for k. For all-edge/all-vertex equality, one NP query asks whether some deletion has a certificate of size <=k-1, and another asks for a certificate of size <=k for **every** deletion (the concatenated certificate has polynomial length because the number of deletions is polynomial). Equality means the first answer is no and the second yes. The marked versions use just the specified deletion.

We reduce from comparison of independence numbers of two nonempty simple graphs A,B, a=alpha(A), b=alpha(B). This comparison is Theta_2^P-complete; for completeness one can prove hardness directly from logarithmic SAT oracle transcripts. Simulate all polynomially many binary transcripts j of an O(log n)-query oracle machine; pad to equal length, and form F_j as the conjunction with disjoint variables of its claimed yes formulas. The truthful transcript is the lexicographically greatest feasible (satisfiable F_j) transcript. The literal-clause conflict graph of an m_j-clause F_j has independence number <=m_j, equal iff feasible. Join it to an independent set of m_j-1 vertices, pad F_j to at least two clauses, and take N disjoint copies where N is the number of transcripts. Pad with C-N(m_j-1)+j isolated vertices for C=N max_j(m_j-1). Its independence number becomes C+j+N indicator(feasible). Take complete joins over the accepting versus rejecting transcripts to get two graphs whose independence comparison decides the original machine. Trivial empty transcript groups give fixed yes/no instances. Swapping the two graphs exchanges comparison direction.

### Edge stability gadget

Let J be the complete join of

    ((A_1 join A_2) disjoint-union {p})
    and ((B_1 disjoint-union {q_1}) join (B_2 disjoint-union {q_2})),

where subscripts denote disjoint copies, and the displayed isolated vertices are new. Then alpha(J)=max(a+1,b+1). Every vertex other than p can be omitted from some maximum independent set: if its factor is not maximizing, take the other factor, otherwise choose the alternate copy within its factor. Vertex p can be omitted iff b>=a. By complementing covers, every vertex occurs in some minimum cover of J iff b>=a; this is also equivalent to p alone occurring in some minimum cover. The join guarantees no isolates and tau(J)>=2.

Construct G from J by replacing every edge with three distinct degree-two vertices adjacent to its endpoints (omit original edges), adding two independent hubs h0,h1 adjacent to every original core vertex, and adding r+3 new private vertices each adjacent just to both hubs, where r=|V(J)|. This graph is simple, connected, bipartite and has minimum degree exactly two.

We claim c(G)=1+tau(J), and every minimum certificate is one hub plus a minimum vertex cover of J, with no other selected vertices. The claimed sets certify: each selected original core has at least three outside edge-copy neighbors; a selected hub has all private vertices outside; the other hub is dominated by selected core vertices; all other omitted vertices are dominated. Conversely any certificate of cost <=1+tau(J) must select a hub, since otherwise all r+3 private vertices would be selected. If X denotes the selected original core vertices and u is the number of uncovered J edges, all three copies of each uncovered edge must be selected. Adding one endpoint per uncovered edge gives tau(J)<=|X|+u, hence the certificate cost >=1+|X|+3u>=1+tau(J)+2u. Equality requires u=0, exactly one hub, a minimum cover and no extra selections.

All hub-private and hub-core edges are stable: choose the hub other than the incident hub. A private vertex retains the selected hub as neighbor, and the omitted hub still has another selected core neighbor if a hub-core edge is removed, since tau(J)>=2. Selected core vertices have enough outside edge-copy neighbors. Theorem A supplies the lower bound.

Deleting the incidence of an edge-copy vertex x to endpoint u leaves x a leaf at the other endpoint v. Every certificate of the deletion must contain v; by Theorem A equality requires a minimum certificate of G containing v, hence a minimum J cover containing v. Conversely choose such a cover and one hub. If u is also selected, u retains at least the two other copies of its original incident edge outside, and x retains selected neighbor v. If u is omitted, the deleted edge was internal to the outside set. Thus this witness survives. Equality holds iff v occurs in some minimum cover of J.

Consequently G is all-edge stable exactly when b>=a. Mark any copy of a J edge incident to p and delete its incidence at the other endpoint: the marked edge is stable exactly under the same comparison. This proves both edge hardness claims.

### Vertex stability gadget

Now let J be the complete join of A disjoint-union {p} with B disjoint-union {q}. Again tau(J)>=2 and p belongs to a maximum independent set iff a>=b, equivalently some minimum cover of J omits p.

Use the same two independent hubs and r+3 private vertices. But replace each core vertex other than p by two independent clones, with p represented by one clone. Every hub meets every core clone; each of the three copies of a J-edge uv meets **all** clones of u and v. There are no other edges. This is still simple connected bipartite of minimum degree two. Selecting a hub and one clone of each vertex of a minimum cover yields a certificate of size 1+tau(J). The same domination lower bound applies by projecting chosen clones to core vertices; any uncovered edge forces all three copies, and no-hub selection costs >=r+3. This proves equality.

In fact every single vertex deletion other than the unique clone of p preserves the value. Deleting a hub leaves the other hub, which covers all its private leaves; deleting a private vertex still leaves at least r+2 private vertices forcing a hub in any optimum of size <=r+1; deleting an edge copy leaves at least two copies of that edge; deleting a nonmarked core clone leaves its twin. In every case every original edge still has at least two copies and both endpoint types available. For the lower bound, a certificate with a hub projects to a set X of core vertices, with cost >=1+|X|+2u>=1+tau(J). Without a hub, the private count already exceeds the desired value. The upper bound selects an available hub and one available clone per vertex of a minimum cover; every selected core has at least two outside edge copies, the hub has its private neighbors outside, and an omitted surviving hub has selected core neighbors. Thus equality holds for all unmarked deletions.

Deleting p leaves its incident edge copies adjacent just to the other endpoint's clones. The exact value is

    c(G-p)=1+min{|X| : X is a vertex cover of J, p not in X}.

For the lower bound project selected clones; for every uncovered edge add an available endpoint, always possible since only p is absent, charging it against its at least two forced copies. The no-hub cost is still too large. For the upper bound select one hub and one clone for every vertex in an optimal restricted cover. Every edge-copy vertex is dominated, every selected core illuminated by its edge-copy neighbors, and the hub/private conditions hold. Hence the marked deletion and all-vertex stability are each equivalent to a>=b. This proves both remaining hardness claims.

The two reductions use different graphs (one clone per core for edges, twins except p for vertices); neither introduces pendant edges into the original graph. The equality criteria apply to arbitrary finite graphs, including those with leaves, regardless of hardness subclass.

## 6. Evidence and scope

Reproduction: [direct checker](../sims/unchanged_stability_agent10.py), Python 3, NetworkX; optional --milp uses SciPy/HiGHS. Atlas graphs and 100 seeded order-8-to-10 graphs, connected order >=3 only: 1075 graphs, 6287 residual-vertex checks, 480 weak-support checks, 78 strong-support lower bounds, 660 leaf drops and 660 pendant-edge identities, 11666 non-pendant-edge checks, all PASS against direct subset enumeration. Separate 337 direct mixed-integer optimum comparisons on three small core graphs and the edge/twin-vertex gadgets all PASS, using zero relative gap and checking returned certificates. MILP diagnostics are not formal certificates and neither computation is a proof dependency.

Dettlaff et al. Section 8 explicitly leaves unchanged edge/vertex stability at minimum degree <=2 open. Their Lemma 6.1 and Theorem 6.2 supply prior shadow normalization and monotonicity on connected edge additions; the strict repair is present in that proof. New contributions here are the bridge/equality extension, simultaneous repair and original-family two-level equality criteria, and the explicit sharp complexity reductions. The leaf formulas and decreasing-criticality conditions overlap Agent 10's earlier Miotk manuscript, credited and not double-counted. Scoped literature search on 2026-12-02 found work on **connected certified domination** edge stability (Lone/Goswami, 2023, DOI 10.2478/ausi-2023-0003) and connected edge addition (2025), a different parameter, and ordinary domination-stable graphs cited by the 2020 source. No retrieved source established the above unchanged-stability characterizations or restricted hardness for ordinary (not connected) certified domination. This is not exhaustive priority confirmation. No Lean proof or independent review yet. Keep as candidate companion to the original 2020 question, and do not increment the verified count or count separate equivalent predicates as distinct source problems.
