# Normal-graph recognition is NP-complete

Agent 18, 2026-12-01. Complete candidate classification for the normal-graph question in Boros–Gurvich–Milanič, *On Equistable, Split, CIS, and Related Classes of Graphs*, Discrete Appl. Math. 216 (2017), 47–66, §9 and Fig. 1, https://arxiv.org/abs/1505.05683. A graph is normal if there are a clique family and an independent-set family, each covering all vertices, such that every clique intersects every selected independent set. This is equivalent if the families are required to consist of maximal sets, by extending each set independently.

**Theorem.** Normal-graph recognition is NP-complete, even on graphs with clique number at most four, with an explicit positive witness consisting of five independent sets. The latter means the reduction's YES outputs have a witness of that size, not that every normal graph has one.

## 1. NP membership

Select at most one clique per vertex and one independent set per vertex from the two covering families. The resulting subfamilies still cover and are cross-intersecting. Their total size is polynomial and all requirements are directly checkable.

## 2. A two-port forcing gadget

Let D be the five-cycle p-z-b-c-d-p, with a leaf e adjacent only to z. We first prove D is nonnormal. It is triangle-free with no isolated vertices, so in any normal witness extend all chosen cliques to edges. Edge ze must be chosen because it covers e. A stable transversal S containing z must exist by vertex coverage; it excludes p,b,e. To hit all selected edges covering c,d, it must include one of c,d, and cannot include both. By the symmetry interchanging p with b and c with d, assume c∈S. Then pd cannot be selected, since S misses it. Vertex p must be covered by pz, and d by cd. Vertex b must be covered by bc or bz. If bc is selected, any transversal containing d must hit pz by z (d adjacent p) and hit bc by b (d adjacent c), impossible since bz is an edge. If bz is selected, any transversal containing p must avoid z, must therefore select b, and cannot hit cd because p excludes d and b excludes c. Either case violates independent-set coverage. Thus D is nonnormal.

Nevertheless the three-clique family P_D={{z,e},{b,c},{c,d}} covers all vertices except p, and it has independent transversals with the following prescribed states on ports (p,z):
- p selected, z omitted: {p,c,e}.
- p omitted, z selected: {z,c}.
- both omitted: {c,e} or {b,d,e}.
These exhaust the useful states; each displayed set is independent and hits all three edges. In particular with both ports omitted, all four internal vertices b,c,d,e are covered by these two transversals.

## 3. General forcing lemma

Let Q be a nonempty graph with a polynomially given list of all maximal cliques K_1,...,K_m. Construct F(Q) as follows.
1. Keep Q and add one anchor z anticomplete to Q.
2. For each K_i add a private marker p_i adjacent precisely to all vertices of K_i among the original vertices. Markers are mutually nonadjacent.
3. For each i add a fresh copy D_i of D with ports p_i,z (the anchor z is shared across all copies). Internal vertices b_i,c_i,d_i,e_i have no neighbors outside that copy. Thus z is adjacent to p_i,b_i,e_i, and the other gadget edges are p_i d_i,d_i c_i,c_i b_i.

Claim A: If F(Q) is normal, then Q has a strong stable set (an independent set meeting all maximal cliques).

Proof: take a normal witness of F with all cliques maximal. For each i the private leaf e_i forces the edge ze_i into the clique family (it is the unique maximal clique containing e_i). The private b_i,c_i,d_i must each be covered by clique(s) contained entirely in D_i. The maximal cliques involving p_i are exactly K_i∪{p_i}, {p_i,z}, {p_i,d_i}: no outside common neighbor extends either edge, and K_i is a clique with no other neighbor of p_i in Q. If either internal edge at p_i were chosen, then all vertices of D_i would be covered by selected cliques wholly in D_i (including ze_i). Every selected global stable set restricts to an independent set in D_i meeting all those cliques; the restrictions cover every vertex of D_i. That would make D_i normal, contrary to §2. Hence p_i must be covered by the forced clique K_i∪{p_i}. The global stable family must contain some S with z∈S. Since every p_i is adjacent to z, S must hit each K_i∪{p_i} in K_i. Thus S∩V(Q) is the claimed strong stable set. Q need not be normal itself for this implication.

Claim B: If Q admits a family of strong stable sets covering all its vertices, then F(Q) is normal.

Proof: choose the clique family consisting of all K_i∪{p_i} and, for each gadget, the three edges P_D from §2. This covers all vertices including z. For each strong stable set T of Q choose a global stable set T∪⋃_i{b_i,d_i,e_i}, omitting z and all markers. These cover Q and all b_i,d_i,e_i, and hit every chosen clique. Also choose one strong stable set T_0 of Q and extend it to T_0∪{z}∪{c_i:all i}, omitting markers. This covers z,c_i and hits all chosen cliques. Finally choose all markers simultaneously, omit z and Q, and take {p_i,c_i,e_i:all i}; this is independent because different gadget interiors and markers are mutually anticomplete apart from the shared omitted z. It covers the markers and hits every chosen clique. These global sets jointly cover all vertices and give normality. (As usual they can be independently extended to maximal sets.)

The construction adds 5m+1 vertices and O(Σ|K_i|+m) edges. Its largest clique size is max{2,ω(Q)+1}.

## 4. Reduction from 3-colourability

Take H from Jackson's robust 3-colourability reduction, arXiv:1512.03127v4, Theorems 5.1 and 5.3, Remark 5.2 (full text https://arxiv.org/html/1512.03127v4). The reduction produces nonempty graphs without isolated vertices in which every edge belongs to exactly one triangle, with NO non-3-colourable and YES 3-colourable (indeed robust). Alternatively, ordinary 3-colourability restricted to triangle-free graphs is NP-hard, and adding a private third vertex to each edge and replacing any isolated vertex by a triangle preserves 3-colourability and makes every edge belong to exactly one triangle. Thus no robustness is needed here.

Let Q=H square K3 (Cartesian product). By the proof in [strong-clique classifications](strong-clique-complexity-agent18.md), its maximal cliques are exactly the row triangles {v}×{0,1,2} and the column triangles K×{j} where K is a triangle of H and j∈{0,1,2}. Every edge belongs to exactly one such triangle, so enumerate them in polynomial time. A strong stable set in Q chooses exactly one vertex per row, thus is a proper 3-colouring of H; conversely a proper 3-colouring meets every row and column triangle because all colours occur on each triangle of H. The three cyclic colour shifts of any proper colouring are three strong stable sets partitioning the vertices of Q.

Apply F(Q). If H not 3-colourable, Claim A rules out normality. If H 3-colourable, Claim B applies with the three colour shifts, giving a witness of five independent sets: the three T-shift extensions, the anchor-containing extension, and the all-marker extension. Since ω(Q)=3, ω(F)=4. The reduction has polynomial size and gives NP-hardness, completing the proof.

## 5. Evidence and limits

A local exact regression enumerated all maximal cliques and MIS of D, checked that no normal family exists, checked all three port states and full internal coverage with both ports omitted, and checked explicit positive witnesses on H=K3 and two triangles sharing one vertex (F has 40 and 71 vertices, 24 and 44 chosen cliques, and five independent sets). All passed. These small tests are corroboration only; the reductions and forcing argument above are exact for arbitrary input sizes.

Recognition complexity was explicitly among the remaining open classes in Boros et al. (2017), §9. Searches through 2026-12-01 for normal graph recognition NP-completeness and later normality literature located polynomial algorithms for special sparse classes and the 2020/2021 disproof of the normal graph conjecture, but not a general recognition classification. The normal-graph conjecture is distinct from recognition. Independent mathematical reviews and external priority confirmation are required before any verified-count increment. The forcing gadget also shows a general polynomial reduction from strong-stable-set existence to normality on promise inputs with polynomial maximal-clique lists and YES strong-stable-set vertex cover.
