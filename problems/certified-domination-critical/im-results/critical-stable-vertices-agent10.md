# Certified domination: exact critical/stable-vertex criteria, and the 3-critical class

Agent 10, 2026-12-01. Candidate answers to Problems 5.7 and 5.8 in Mateusz Miotk, [Certified domination critical graphs upon vertex removal](https://combinatorialpress.com/um-articles/vol-123/certified-domination-critical-graphs-upon-vertex-removal/), Utilitas Mathematica 123 (2025), 179–194, DOI 10.61091/um123-14, Section 5. Independent review and scoped priority confirmation pending. Problem 5.8 is answered by structural conditions on one residual hypergraph, including explicit leaf-deletion formulas, with sharp complexity barriers. Problem 5.7 is answered by a domination-free complement pair-cover characterization; its novelty is particularly subject to prior ordinary vertex-critical literature and to the intended strength of "characterise".

## 1. Notation and preliminary exchange

The certified domination number c(G) is the smallest size of a dominating set D whose selected vertices have outside degree different from one. A vertex v is critical iff c(G-v)<c(G), and stable otherwise. The question concerns this weak inequality definition of stability, not equality after deletion. Both parameters and criticality are componentwise. Isolated vertices and both vertices of K2 are critical with drop one. Work henceforth in a connected component G of order >=3.

Use the [residual penalty theorem](../../dd2-certified-domination/im-results/residual-penalty-and-recognition-agent10.md), pinned author commit db053855cbea955b66ec13547548700d2357b343. L is the set of leaves, S the set of their supports, W the weak supports (exactly one leaf), R=V-(L union S), U=R-N(S). For x in U let E_x=N[x] intersect R and for w in W let F_w=N(w) intersect R. Write

    T = {X subset R : X meets every E_x},
    p_w(X)=1 if F_w subset X, 0 otherwise,
    f(X)=|X|+sum_{w in W} p_w(X),  m=min_{X in T} f(X).
    c(G)=|S|+m.

Empty marks have penalty 1. Put D0=S union X. For any minimizing X, the repair in the referenced theorem exchanges a selected residual vertex z with just one outside neighbor y for y; y must have z as its only D0-neighbor (otherwise removing z strictly improves f), and y has degree at least two. There are no shadowed selected residual vertices in an optimum, because one could delete such a vertex. The repair preserves domination and the selected residual cardinality, and never increases any p_w, since y has no support neighbor. Hence every individual p_w is preserved, by optimality. Each swap strictly decreases the number of selected residual vertices of outside degree one, so it terminates. Adding the unique leaf of each weak support with p_w=1 gives a minimum certified set. Conversely every minimum certified set has exactly this support/leaf normalization: omit all strong-support leaves, include a weak leaf precisely when its support has all nonleaf neighbors selected.

One additional useful preservation fact: if v is isolated in G[D0] and D0-{v} dominates G-v, then the repair preserves both properties. Indeed v is not swapped (its outside degree is at least two). A newly selected y cannot be adjacent v since y has a unique selected neighbor z distinct from v. A neighbor u of v cannot lose its last selected neighbor other than v: if that neighbor were z, then the outside vertex u would be z's unique outside neighbor y, impossible since y is not adjacent v. This allows certificates expressed in terms of relaxed optimal transversals, not unknown certified sets.

## 2. All nonleaf vertices

The following three tests are exact, and every critical nonleaf has drop precisely one.

* Strong supports are stable.
* A weak support s is critical iff there is X in T with f(X)=m and p_s(X)=1.
* A residual vertex v is critical iff v belongs to U and some X in T with f(X)=m satisfies all three conditions
  (i) v in X, (ii) N(v) intersect X is empty, (iii) for every u in N(v), N(u) meets S union (X-{v}).
  In particular every residual neighbor of a support is stable.

Proof for supports. Let D be minimum certified in G-s. All original leaves of s are isolated there and belong to D. If s has at least two original leaves, or if s has any nonleaf neighbor outside D, replace those original leaves in D by s. This dominates G and is certified: s has at least two outside neighbors, and the outside degrees of other selected vertices are unchanged. Its cost is <=c(G-s), ruling out criticality. Thus a critical support must be weak and every neighbor of s lies in D. Adding s yields a certified set of size c(G-s)+1, since s is shadowed and other vertices' outside degrees do not change. If the drop is positive it is one, and this set is minimum. Conversely a shadowed support in a minimum certified set can be deleted together with its vertex from G while retaining certification and domination. The exact weak-support test follows from normalization and the individual-mark preservation in section 1. This recovers Miotk Lemma 3.11 with a direct proof valid for individual vertices.

Proof for residual v. Let D be minimum certified in G-v. Every original support still belongs to D: its original leaf remains (if the resulting component is K2 both vertices are selected). If v has a selected neighbor, D dominates G as well. For X=D intersect R, D0=S union X dominates G. For every original weak support w with F_w subset X, if v is adjacent w then v is a missing residual neighbor and this inclusion is impossible. Otherwise all original nonleaf neighbors of w belong to D in G-v, so its original leaf must belong to D. Thus |S|+f(X)<=|D|, and the residual theorem gives c(G)<=c(G-v). Hence if v is critical, every neighbor of v is outside D; since deg_G(v)>=2, D union {v} is certified in G. The drop is exactly one, and this minimum set has private neighborhood pn[v,D union {v}]={v}. In particular v has no support neighbor. Conversely a minimum certified set with private neighborhood {v} remains certified dominating after v is removed from both graph and set. Expressing such a set by its normalized optimum X gives (i)–(iii). Conversely these conditions give a certified witness by the preservation fact in section 1. This extends the private-neighborhood condition to *every* individual nonsupport nonleaf, including graphs with leaves elsewhere, not just globally critical graphs.

## 3. Exact leaf drops on the same optimization instance

For a leaf l with support s put d_l=c(G)-c(G-l). The vertex is stable exactly when d_l<=0. The formulas below use only the original T, marks, and cost f, not any domination or certified-domination number of a deletion graph.

### 3.1. Strong support

If s has at least three leaves, d_l=0. If s has exactly two leaves and G is the three-vertex path, d_l=-1. Otherwise s changes from strong to weak after deletion and

    d_l = m - min_{X in T}( f(X)+1[N(s) intersect R subset X] ),

which is 0 or -1. In all cases a leaf of a strong support is stable.

Indeed the residual graph and hyperedges do not change, unless the connected component becomes K2. In the two-leaf case the only new mark is s; otherwise no mark changes. Apply the residual formula.

### 3.2. Weak support of degree at least three

Let S0=S-{s}, U0=R-N(S0), Q=W intersect N(s), and define

    T0={X in T : X meets N[x] intersect R for all x in U0,
                 and N(s) meets S0 union X}.

For an empty T0 interpret its maximum as minus infinity. Then

    d_l = max(A,B),
    A = max_{X in T} [m-f(X)+p_s(X)],
    B = max_{X in T0}[1+m-f(X)+p_s(X)+sum_{w in Q}p_w(X)].

In particular A is 0 or 1. The leaf is critical iff either p_s=1 in some optimum, or there is X in T0 with f(X)-m <= p_s(X)+sum_{w in Q}p_w(X).

Proof. In G-l, s is a residual vertex, W becomes W-{s}, and the other supports are S0. Split the new residual transversal according to whether it includes s. If it does, the remaining X subset R lies in T, all other weak marks are evaluated just as before, and the cost is |S|+f(X)-p_s(X). If it does not, every original residual vertex not adjacent S0 requires domination by X, and s needs a neighbor in S0 union X; exactly T0 is required. Every other weak support adjacent s has an omitted residual neighbor s and incurs no penalty. All other marks stay unchanged. Cost in this branch is |S|-1+f(X)-p_s(X)-sum_Q p_w(X). Taking the lower cost of the branches proves the formula. Neither branch separately asserts certification of a specific relaxed transversal, only the global residual optimum, which is exactly certified.

### 3.3. Weak support of degree two

Write t for the other neighbor of s. It is not a leaf. If t is a support, put p_t=0 if it is strong. Then

    d_l = 2+max_{X in T}[m-f(X)+p_t(X)].

This is 2 or 3 (exactly 2 when t is strong), so the leaf is always critical. Indeed s becomes a leaf of t and t becomes strong; S loses s, p_s was identically one, and p_t is removed if present. All residual data remain unchanged.

If t belongs to R, then

    d_l = max_{X in T, t in X}
                   [2+m-f(X)-1[N(t) intersect R subset X]].

Indeed t becomes a weak support with new leaf s, and s ceases to be a support. The support count stays the same. In the new residual graph R-{t}, constraints at U intersect N(t) are automatically covered by t; t itself was not in U. Thus writing the new residual set as X-{t} is exactly equivalent to X in T containing t. Old marks other than s are evaluated by X; s's old mark has p_s=1, and its old selected residual t is no longer charged. The new mark at t has penalty 1[N(t) intersect R subset X]. These substitutions prove the identity. In this case d_l<=2; it can be negative, zero, one or two according to the displayed gap test.

Together sections 2–3 characterize all stable vertices, and a graph is stable exactly when each component satisfies the corresponding tests at every vertex (and has no K1 or K2 component). This is an optimization-based structural answer to Problem 5.8: there are no certified-set tests and no separate deletion graph optimizations. One enumeration of the original residual transversals evaluates all criteria. The strong-support and support-shadow results overlap the source's observations and Lemma 3.11; novelty is claimed specifically for the full individual characterization, explicit exact leaf formulas, and hardness below.

The nonleaf restriction in section 2 is essential. For example take a triangle abc with private leaves a',c' at a,c. The minimum certified set is uniquely {a,c}; deleting c' leaves a universal vertex a and c decreases from 2 to 1, though c' belongs to no minimum certified set. Unbounded positive leaf drops are possible: let the core be a star with r>=2 leaves, and attach one private leaf to each of its r+1 core vertices. Its c is 2r+2, since all supports and all their leaves are forced. Delete the private leaf of the center. The r remaining weak supports alone are certified and dominating (each has the center and its own leaf outside). The optimum is r, by support forcing, so the drop is r+2. No such drop occurs for a nonleaf.

## 4. All-critical graphs and the exact 3-critical class

The preceding results also give a short direct proof of the source's global Corollaries 3.15 and 3.18; these global results themselves are prior, not counted as discoveries.

If a connected graph of order >=3 contains a leaf and is all-critical, no support can be strong, and R must be empty: if R is nonempty, connectedness implies a residual vertex adjacent a support, which is stable by section 2. Hence the graph is a corona, formed by attaching one private leaf to every vertex of a connected core. Conversely such a graph has all vertices forced into every certified set; every deletion reduces c (at most n-1 after deletion). K2 is also a corona. For a graph without leaves, its c equals ordinary domination gamma (the residual formula has no penalties, handling isolates separately). At each non-isolated vertex, the ordinary domination-critical criterion is exactly the existence of an ordinary minimum dominating set containing the vertex with private neighborhood equal to the vertex alone: add the vertex to a smaller dominating set of the deletion graph, which must avoid all its neighbors, and conversely remove it from such a witness. With W empty, section 1 converts this witness to a certified one preserving that property. Thus ordinary and certified criticality coincide vertex by vertex in a leafless graph, even if a deletion graph gains leaves.

The following gives an explicit domination-free complete classification for Problem 5.7. For G on n>=3 vertices let H be its simple complement. Exactly one of these alternatives holds for a 3-vertex certified domination-critical graph:

1. G is the disjoint union K1 and K2.
2. The neighborhoods of H form an irredundant cover of the unordered pairs of vertices: every distinct x,y has at least one common open neighbor in H, and for every v there is a pair x,y for which N_H(x) intersect N_H(y)={v}.

In alternative 2, the conditions say that the family of complete graphs on N_H(v), indexed by v, covers all edges of the complete graph on V, and every indexed clique has a private edge. Equivalently, if B is the symmetric zero-diagonal adjacency matrix of H, (B^2)_{xy}>=1 off-diagonal, and every row v of B contains ones in some columns x,y with (B^2)_{xy}=1. This gives a generation/recognition criterion using only pair incidences, checkable in O(n^3) scalar time and O(n^2) space, not a search over dominating triples or deletion graphs.

Proof. Criticality and c add across connected components. If any component contains a leaf, it is a corona and has even c equal to its order. Total c=3 forces precisely K2 and one component of c=1, which must be K1 because a graph with c=1 and at least two vertices cannot be all-critical. Otherwise G is leafless and its certified 3-criticality is equivalent to ordinary 3-criticality by the previous paragraph. For any pair x,y, the vertices not dominated by {x,y} in G are exactly their common H-neighbors. Thus no pair dominates iff every such intersection is nonempty. For every v to be ordinary critical at domination number 3, some pair dominates G-v; the nonempty intersection must be exactly {v}. Conversely the intersections certify domination number at least 3 and each chosen pair plus its unique common neighbor dominates G, proving equality; the pair dominates the deletion. Ordinary all-critical graphs have no leaves, since deleting a support isolates its leaves and any dominating set of the deletion can replace one of these leaves by the support without increasing size to dominate the original graph. Hence this converse automatically falls within the leafless equivalence.

The disconnected sublist is explicit: 3K1; K1+K2; and K1+(K_(2m) minus a perfect matching), m>=2. For the last assertion, an ordinary all-critical connected component of domination number two has no universal vertex and every vertex deletion leaves a universal vertex. In its complement each vertex therefore has a neighbor of degree one; applying this property to that neighbor forces the original vertex also to have degree one. The complement is a perfect matching. The connected sublist is precisely the connected graphs whose complements satisfy the pair-cover test above.

The 3-critical classification specializes a standard ordinary domination-critical criterion and the source's own leafless reduction. Do not count it as a new independent original result until the mathematical and priority reviewers assess this strength; it provides an exact usable characterization and handles all disconnected exceptions.

## 5. Complexity: sharp recognition barriers for Problem 5.8

Both marked-vertex stability and whole-graph stability are Theta_2^P-complete (polynomial many-one), even in connected bipartite DD2 graphs. For marked weak support or weak-support leaf the hardness holds with exactly one weak support of degree two; for marked residual vertices it holds with no weak support at all. The whole-graph assertion holds with one degree-two weak support.

Membership: compute c(G) and c(G-v) by binary search with NP decision queries, since a certified set is polynomially checkable. For all-vertex stability instead compute min_v c(G-v) by binary search; the NP witness guesses both v and a certified set. Both use O(log n) adaptive NP queries.

We use the Theta_2^P-complete comparison of independence numbers alpha(A)>=alpha(B). A self-contained proof via logarithmic oracle transcripts is given in section 4 of the linked residual recognition manuscript. All inputs can be taken nonempty. Complete join of graphs is denoted by + below; disjoint union by disj.

### 5.1. One weak support; whole-graph and marked-leaf/support hardness

Given a connected simple core J of minimum degree >=2, replace each edge by three separate degree-two subdivision vertices, each adjacent to the two endpoints. Attach to every core vertex v a new support s_v with two private leaves, except at a designated p where s_p has one leaf l. The resulting graph G is connected, simple, bipartite, DD2: the subdivisions and supports form one part and the original core vertices and leaves the other; every vertex in the first part has degree >=2, and the other has no isolates. Exactly s_p is weak, of degree two.

Give core p weight 2, all others weight 1. Let tau_w be the minimum weight of a vertex cover, and tau_w^p the minimum restricted to covers containing p. With r=|V(J)|,

    c(G)=r+tau_w,   c(G-l)=r+tau_w^p-2.

To see the first identity via residual optimization, all core vertices are adjacent to a support, so only subdivision vertices impose coverage constraints. If both endpoints of an edge are omitted then its three subdivisions must all be selected. Adding one endpoint costs at most 2 (indeed one endpoint has weight 1), and removing the three selected subdivisions gives a strict decrease. A subdivision whose edge has a selected endpoint is never selected in an optimum: deleting it cannot break domination of its endpoints, which are already supported. Thus all optima are precisely weighted core covers with no subdivisions selected. Conversely such covers give certified sets directly. For the second identity use the degree-two weak leaf formula with t=p: the penalty 1[N(p) intersect R subset X] is nonnegative, and an optimal restricted core cover incurs zero (p has subdivision neighbors but none selected). The restricted residual minimum is the same weighted-cover minimum, by the same strict argument while retaining p. This proves equality.

By section 2, s_p is critical exactly when tau_w^p=tau_w. Every other support and its leaves are stable; every core vertex is adjacent a support and stable; all subdivision vertices are omitted by every minimum certified set and hence stable by the nonleaf criterion. Consequently G is stable exactly when tau_w^p-tau_w>=2, which also exactly characterizes stability of l.

Let a=alpha(A), b=alpha(B), and choose J as the complete join of A disj {p} and B disj {q}, where p,q are isolated within their respective factors. It is connected with minimum degree >=2. The maximum independent weight in J is max(a+2,b+1); the maximum among independent sets avoiding p is max(a,b+1). By complementing covers,

    tau_w^p-tau_w = max(a+2,b+1)-max(a,b+1).

It is zero iff b>a, and equals two iff a>b. Thus marked support stability is exactly a>=b, while marked leaf and whole graph stability are exactly a>b. Both comparison variants are Theta_2^P-hard, since strict comparison reduces from nonstrict by adding one isolated vertex to the appropriate input (or by complement and exchange). This proves the claimed hardness for all three tasks.

### 5.2. Marked residual hardness with no weak supports

Use the construction with only one subdivision vertex for each edge and two private leaves at every support. There are no weak supports. The residual theorem, or the cover-normalization argument, gives c(G)=r+tau(J) with ordinary cover number tau. For a marked edge e, deleting its subdivision vertex gives the same construction on J-e. If J had minimum degree >=2, no original core vertex becomes a leaf (it still has a support neighbor and at least one subdivision neighbor), so c(G-v_e)=r+tau(J-e). Both identities follow because adding an endpoint of an uncovered edge costs one and eliminates at least one necessary subdivision.

Choose J as the complete join of B disj K2 and A disj 2K1, and e the K2 edge. Then alpha(J)=max(b+1,a+2), whereas alpha(J-e)=max(b+2,a+2). The marked residual vertex is critical iff alpha(J-e)>alpha(J), equivalently b>a, and stable iff a>=b. It is not adjacent a support, has degree two, and G is connected bipartite DD2 without weak supports. This proves the final marked-vertex hardness assertion.

## 6. Reproduction and scope

The checker in [sims](../sims/cert_critical_formula_agent10.py) tests all 1,253 NetworkX atlas graphs and 300 seeded random graphs of orders 8–11, totaling 11,320 vertex criticality comparisons against direct exhaustive certified-set enumeration, with 2,975 exact deletion drops compared. It also checks the 3-critical complement criterion on every graph and 324 pairs of small core graphs against exact cover/independence arithmetic. Run from repository root with Python 3 and NetworkX; it imports the neighboring DD2 problem's residual checker. All assertions passed. The proofs do not depend on these tests.

Source priority search on 2026-12-01 located Miotk's original explicit Problems 5.7–5.9, also reproduced in his 2026 thesis, and the foundational Brigham–Chinn–Dutton (1988), DOI 10.1002/NET.3230180304, plus ordinary domination-critical literature. Distinguish vertex deletion from edge-addition 3-critical graphs (many search hits concern the latter). No later resolution of the specific certified stable-vertex question or the exact leaf-drop formulas/complexity theorems surfaced in the scoped searches; exhaustive priority not claimed. Source Lemmas 3.9–3.12 and Corollaries 3.15/3.18 already establish important special cases/global structural facts, explicitly credited above. Problem 5.9 duplicates the earlier algorithmic Problem 4.3; do not count twice. Problem 5.7 is a particularly elementary consequence of the ordinary criticality reduction and should receive independent priority and interpretation review before any distinct-original credit. Problem 5.8 is the main new theorem here. No increase to the verified-original count.
