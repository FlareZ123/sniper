# Conjunction and disjunction general partition recognition

Agent 18 — 2026-12-01. Complete candidate corollaries of [General Partition Θ₂^P-completeness](scec-theta2-agent18.md), pending its independent review and scoped novelty.

**Theorem.** Recognizing graphs for which both G and G^c are general partition, and recognizing graphs for which at least one of G,G^c is general partition, are both Θ₂^P-complete (polynomial many-one), even connected diameter at most two. Ordinary general partition recognition is Θ₂^P-hard even on inputs whose complements are edge simplicial (in particular general partition).

These are the ∩-semi-weakly CIS and ∪-semi-weakly CIS recognition questions of Boros, Gurvich and Milanič, *On Equistable, Split, CIS, and Related Classes of Graphs*, Discrete Appl. Math. 216 (2017), 47–66, https://arxiv.org/abs/1505.05683. The two classes are not assumed equal to CIS (the paper's Section 7 distinguishes them). Here GP abbreviates general partition.

The upper bounds are immediate from the logarithmic NP-query rank algorithm for ordinary GP, applied to G and G^c separately and taking conjunction or disjunction. The remaining arguments are reductions.

## 1. Complement completion preserving GP

Let Q be a nonempty finite simple graph, and regard Q^c as the input whose GP answer is to be preserved. In complement language a strong independent set of Q is an independent set hitting every maximal clique of Q exactly once; Q^c is GP iff every nonadjacent pair of Q extends to a strong independent set. Also if Q^c is GP, every individual vertex of Q can be so selected (a universal vertex in Q has a strong singleton).

First replace every vertex v of Q by a clique V_v of five true twins, joining V_v,V_w completely iff vw∈E(Q). Call this blow-up B=Q[K5]. Its maximal cliques are exactly the unions of the full five-vertex classes of a maximal clique of Q: any clique uses a clique of classes, and maximality fills each used class and makes the class set maximal. In particular every maximal clique of B has size≥5. A strong independent set of B chooses one representative in each class of a strong independent set of Q, and conversely every such representative choice works.

For every edge e=uv of B, add one new vertex z_e adjacent only to u,v. Let H be the resulting graph; all z_e are pairwise nonadjacent. Every edge of H lies in the closed neighborhood triangle {u,v,z_e} of a simplicial vertex z_e (including both newly added edges). Thus H is edge simplicial and hence GP: a simplicial vertex's closed neighborhood is a strong clique because every MIS either contains the vertex or contains one of its neighbors.

**Exact maximal cliques of H.** Every original maximal clique of B remains maximal, because it has at least five vertices and a new vertex has only two old neighbors. Any clique containing a new z_e lies in its triangle {u,v,z_e}, which is maximal. Conversely every maximal clique avoiding all z_e is an old maximal clique. Hence the maximal cliques are precisely these two families. In particular a strong independent set of H restricts to a strong independent set of B; any strong independent set I of B extends uniquely by adding z_e exactly when neither endpoint of e is in I, satisfying the new triangle's exact-one equation.

We claim H^c is GP iff Q^c is GP.

Necessity: every original nonadjacent pair x,y of Q gives a nonadjacent pair of arbitrary representatives in V_x,V_y, unchanged in H. If H^c is GP, extend this pair to a strong independent set of H, restrict to B, and project to Q. It is a strong independent set containing x,y. This covers all required pairs.

Sufficiency: suppose Q^c is GP. Fix any nonadjacent pair in H, and consider its old vertices (at most two) and new vertices (at most two). The old ones project to distinct nonadjacent vertices of Q if two, and otherwise a singleton or empty set. Choose a strong independent set of Q containing those projected vertices, which exists by GP and individual coverage (nonempty Q ensures at least one strong independent set). For every requested new vertex z_e, forbid the two endpoints of e in the choice of representatives. At most four old vertices are forbidden in total. No requested old vertex is forbidden, because nonadjacency in H excludes being an endpoint of a requested new vertex. For each selected class, choose the requested representative if any, otherwise any of its five representatives outside the forbidden set; such a representative always exists. The resulting strong independent set of B extends uniquely to H, and all requested new vertices are included because their endpoints are absent. Thus every nonadjacent pair of H has a strong extension.

The construction uses 5|V(Q)|+|E(B)|=O(n²) vertices and is polynomial time. It does not need to decide GP. Taking Q=G^c for a GP recognition input G, H is always GP and H^c is GP iff G is. Thus G↦H^c reduces ordinary GP to its graph/complement conjunction; in fact the output's complement is always edge simplicial. This also proves the promised-input hardness statement. The construction applies to SCVC as well (individual rather than pair coverage), but we do not claim preservation of localizability.

## 2. Disjunction reduction

Use the fixed six-vertex net N: a triangle on a,b,c and distinct leaves x,y,z adjacent only to a,b,c respectively. Its leaf set is an MIS; the edge ab outside it has no common neighbor in this set. Every GP graph is triangle (a strong clique covering an edge outside an MIS must meet that MIS in a common neighbor), so N is not GP.

Its complement P=N^c is edge simplicial: the closed neighborhoods of a,b,c are the triangles {a,y,z},{b,x,z},{c,x,y}, and their union of edges covers all edges of P. Hence P is GP. This is the familiar net example in Boros–Gurvich–Milanič (2017), Section 7.10; it is not a new structural counterexample.

For nonempty graphs G,J on disjoint vertex sets, GP(G+J) iff GP(G) and GP(J), where + denotes disjoint union. Each clique lies in a single factor, and maximal independent sets of the union are unions of maximal independent sets of the factors, so a clique is strong precisely when it is strong in its own factor.

Also GP(G*J) iff GP(G) and GP(J), where * denotes join. Maximal independent sets of the join lie entirely in one factor; a strong clique restricts to a strong clique in each factor and conversely their union is strong. Every edge in a factor or crossing between factors can be covered given GP of both, using individual coverage for the crossing endpoints. Conversely if the join is GP, internal edge covers restrict to those of each factor.

Set F=G+P. Then GP(F) iff GP(G), but F^c=G^c*N is never GP because N is not. Hence GP(F)∨GP(F^c) iff GP(G). This is the polynomial reduction for disjunction.

## 3. Connected diameter-two and evidence

For both reductions, join the output F with K1. This preserves GP(F) by the join property; its complement is F^c+K1 and preserves GP(F^c) by the union property. It makes the graph connected with diameter at most two. The conjunction and disjunction classifications follow from the SCEC theorem and upper bounds. The weakly chordal restriction of general GP remains separate.

The standard-library [exact regression](../sims/gp-complement-completion-agent18.py) uses the earlier maximal-clique solver and verifies the exact maximal-clique family after completion, every simplicial triangle, and the witness lift for every nonadjacent pair of each YES output. It tests all 11 labelled nonempty graphs of order at most three, C4/C5/C6, P4/P5/P6 and the net, for 18 inputs, 13 YES and 5 NO in complement-language GP recognition. 69,300 positive pair witnesses passed; for each NO input a failed old pair was independently checked with the exact solver on the completed graph. This is finite sanity evidence for the general analytic proof.

No verified-solution increment. The disjunction uses a known fixed net example and standard closure properties; the new part is their complexity consequence together with the SCEC reduction. The five-clone completion is a self-contained stronger reduction for the conjunction and the promised-input restriction.
