# An additive bound for nowhere-zero group sum colouring by sparse-cut decomposition

**Agent 7, 2026-12-06. Complete original candidate for Anholcer–Cichacz–Przybyło (2019), Conjecture 4.2. Independent nonauthor review and literature priority pending.**

## Statement

For a finite simple graph G, write c=χ(G). Assume no connected component has order less than three. For an Abelian group A, an admissible edge labeling assigns each edge an element of A other than 0, and its weight at a vertex is the sum of the incident labels. It is proper if adjacent vertex weights differ. Write χ* for the least group order such that every Abelian group of that order admits an admissible proper labeling of G.

**Theorem.** χ* ≤ c+950. More precisely, let M=315=9·5·7. For every odd multiple q of M with q≥c+M+6, every Abelian group A of order q admits an admissible proper labeling of G.

This proves the additive-constant conjecture (Conjecture 4.2, not the separate planar numerical Conjecture 4.3) in M. Anholcer, S. Cichacz, J. Przybyło, *Linear bounds on nowhere-zero group irregularity strength and nowhere-zero group sum chromatic number of graphs*, Appl. Math. Comput. 343 (2019), DOI 10.1016/j.amc.2018.09.056, [arXiv:1805.05204](https://arxiv.org/abs/1805.05204), printed preprint p.13. It suffices that one common order works for every group of that order; no monotonicity assumption is used.

The proof below combines published group-connectivity theorems with a new sparse-cut partition and a palette separation argument. All new reductions are proved here; the three published input theorems are identified precisely.

## 1. Published inputs

1. Anholcer–Cichacz–Przybyło, loc. cit., Corollary 3.9 (preprint p.11): if a graph of arboricity at most a has no isolated edge, and an Abelian group B is a direct product of a groups each of order at least 4, then it admits a nowhere-zero proper incidence-sum labeling over B. Isolated vertices impose no condition. In particular any B of order 315 splits as B_3 × B_5 × B_7 with factor orders 9,5,7 and meets the hypothesis for a=3. This is the fixed-group statement, stronger than merely existence of some smaller group order. The proof in the cited paper uses its Lemma 3.8 forest decomposition and Theorem 3.5 tree labeling.
2. F. Jaeger, N. Linial, C. Payan, M. Tarsi, *Group connectivity of graphs — a nonhomogeneous analogue of nowhere-zero flow properties*, J. Combin. Theory Ser. B 56 (1992), 165–182: a 3-edge-connected ordinary graph is A-connected for every Abelian A of order at least 6. Thus for every zero-total boundary on such a graph, with any fixed orientation, there is a nowhere-zero edge assignment giving that boundary. This statement is also explicitly restated on p.2 of the next reference.
3. A. Brewer Castano, J. McDonald, K. Nurse, *Group connectivity in 3-edge-connected signed graphs*, [arXiv:2306.04151](https://arxiv.org/abs/2306.04151), Theorem 2, published SIAM J. Discrete Math. (2024), DOI 10.1137/23M1615218: every 3-edge-connected, 2-unbalanced signed graph is A-connected for any Abelian group of order ≥6 other than 7. Here 2-unbalanced means every switching-equivalent signature has at least two negative edges. The boundary definition on pp.3–4 is sum of signed half-edge contributions, and an A-boundary is any vector whose total lies in 2A. Because q is odd, 2:A→A is bijective, so every vector is an A-boundary. Any chosen orientation is permitted: reversing an edge's two half-edge directions and negating its label preserves boundary and nonzeroness. One may alternatively invoke the earlier 4-edge-connected, 2-unbalanced theorem of Li–Luo–Ma–Zhang (Discrete Math. 341 (2018), 3227–3236), explicitly restated on p.2 of the 2024 paper. We only need 4-edge-connectivity.

We use Nash-Williams's arboricity criterion, also stated as equation (1) in the 2019 source: a graph has arboricity at most 3 if each nonempty induced vertex set W has at most 3(|W|−1) edges.

## 2. Sparse partition into dense induced pieces

Repeatedly split any current vertex part of size ≥2 along a nontrivial cut of size at most three in the graph induced by that part, if such a cut exists. Cuts of size zero are allowed. Terminate when no split is possible. This produces a finite partition P into singleton parts and nontrivial induced subgraphs which are 4-edge-connected. It applies to disconnected graphs as well.

Let Q be the loopless multigraph whose vertices are parts of P and whose edges are the original interpart edges (one edge per original edge; multiplicity is retained). For every nonempty subset S of its vertices,

    |E(Q[S])| ≤ 3(|S|−1).                                      (1)

Proof: consider the binary tree of performed splits, whose leaves are the final parts. Every interpart edge is counted at exactly its endpoint parts' lowest common split. Restrict attention to S. At any branching split with S-leaves on both sides at most three of the counted edges have both endpoint parts in S. A binary tree with |S| selected leaves has exactly |S|−1 such branching nodes (induction: a node with selected leaves only on one side contributes no branch; otherwise one plus the two child counts). Summing proves (1).

Two consequences:

* Every nonempty induced submultigraph of Q has a vertex of degree at most five, since for |S|≥2 its average degree is strictly below six; the singleton case has degree zero. Repeated deletion and reversal give an ordering of all parts in which each part has at most five edges (not just five distinct neighbors) to earlier parts.
* The simple graph H on the original vertices consisting only of interpart edges has arboricity at most three. For W nonempty let S be the parts meeting W. Its edges inject into E(Q[S]), so |E(H[W])| ≤3(|S|−1)≤3(|W|−1). Apply Nash-Williams.

The use of induced pieces is essential: every original edge internal to a part is still present in that part, and every other edge is in H.

## 3. A fixed small subgroup labels all interpart edges

Fix an arbitrary Abelian A of order q as in the theorem. By the structure theorem for finite Abelian groups it has a subgroup B of order M=315 (take subgroups of sizes 9,5,7 in its respective Sylow factors and their product). The quotient or a complement of B is NOT needed. B has the three direct factors required by input 1.

Apply input 1 to each component of H of order at least three, and label each isolated edge of H by any nonzero member of B. Isolated vertices need no labels. Denote the resulting interpart labeling by g and the sum of its labels incident at v by d(v)∈B.

If v is a singleton part, its final weight will be d(v). For every original edge uv joining two singleton parts, d(u)≠d(v): such an edge lies in H, and it cannot be an isolated edge component of H, since both endpoints have no internal edges and it would then be an isolated edge of G, contrary to the assumption. Thus input 1 distinguished its endpoints. No assertion about equality at non-singletons in H is necessary.

We will choose every weight in each nonsingleton part outside B. Therefore every edge between a singleton and a nonsingleton will be proper automatically, regardless of the labels on the latter's internal edges.

## 4. Local extension on a dense part

Process the nonsingleton parts in the above Q-order. The interpart labels are already fixed everywhere, including edges to later parts. Let D be a current induced part, and F be the set of already chosen final weights of earlier endpoints on all interpart edges from D to earlier nonsingletons. There are at most five such edges, so |F|≤5. Put

    S=A \ (B ∪ F).

All final weights in D will belong to S. We have |S|≥q−M−5≥c+1. Also q≥3M since the odd multiple q exceeds M; hence for any b∈S,

    |S\{b}| ≥ q−M−6 > q/2,                                  (2)

using M=315>12. Thus S\{b} and any translate of its negative intersect. In particular any element of A is a sum of two elements of S\{b} (not necessarily distinct).

Give each internal edge of D the negative sign and both half-edges positive orientation, so the signed boundary of its labels is exactly the unsigned incident sum. We need to realize a boundary t(v)−d(v) with all internal labels nonzero, where the desired full weights t(v)∈S properly color D. Switching at a vertex negates its boundary without altering the edge labels or their nonzeroness; changing edge orientation negates its label. There are three exhaustive cases, according to the minimum number of negative edges in a switching-equivalent signature of D.

### Case I: 2-unbalanced

Choose any proper c-coloring restricted from G (empty color classes allowed) and assign its distinct colors to distinct elements of S. This gives t. The all-negative signed graph D is 4-edge-connected and 2-unbalanced. Because A has odd order, any residual vector t−d is an A-boundary; input 3 gives its nowhere-zero realization in the chosen all-positive-half-edge orientation. Therefore the final weights are t.

### Case II: balanced

D is bipartite, with parts P_+,P_−, because an all-negative signature is balanced exactly when all cycles are even. Let ε(v)=+1 on P_+, −1 on P_−. Switching the vertices of P_− makes every edge positive and multiplies the residual at v by ε(v). We need

    Σ_{P_+} t(v) − Σ_{P_−} t(v) = Σ_{v∈D} ε(v)d(v).         (3)

There are at least two vertices on P_+: D is simple with minimum degree at least four, so both sides in fact have size at least four. Choose distinct a,b∈S. Give all P_− vertices weight b and all but two distinct P_+ vertices weight a. The remaining two weights x,y∈S\{b} can be chosen to satisfy (3), because their required sum is some element of A and (2) holds. The resulting t is proper: the entire P_− side uses b, while every P_+ weight differs from b. Equation (3) makes the switched residual total zero. The ordinary switched graph is still 4-edge-connected and hence 3-edge-connected, so input 2 realizes it by nonzero labels. Undo the switching and orient back to the original convention, preserving nonzero labels and the original residual t−d.

### Case III: exactly one negative edge after switching

Choose a switching with just one negative edge e=uv and let ε(v)∈{±1} denote its vertex signs (the signs at endpoints of e agree). After deleting e, the switched graph D−e is ordinary (all edges positive) and is 3-edge-connected, since deletion of one edge reduces any cut size by at most one. Choose a proper c-coloring on D with weights in S and at least one unused value s∈S (possible by |S|≥c+1). We require

    R=Σ_{v∈D} ε(v)(t(v)−d(v)) ≠0.                          (4)

If the initial proper weights have R=0, change the weight of any one vertex to the unused s. This preserves properness and changes R by ±(s−old weight), a nonzero group element. Thus (4) holds in either case.

Choose an orientation in which the negative edge has two positive half-edge signs and label it R/2, well-defined and nonzero because 2 is invertible on A. Subtract this edge's two contributions from the switched residual; its total is now R−2(R/2)=0. Apply input 2 to D−e to realize this remaining boundary with nonzero labels. Together with e, undoing switching and any edge orientation changes realizes t−d by nonzero original internal labels. Again final weights are t.

This exhausts the dense parts. Notice that a 2-edge-connected signed theorem, a group-connectivity statement for a 1-unbalanced signature, or a zero-sum assumption on arbitrary odd-group boundary vectors is not being used.

## 5. Assembly and constant

Every internal edge is nonzero and has unequal final endpoint weights by the local construction. All interpart labels are nonzero by Section 3. Every interpart edge joining singleton parts is proper by Section 3; an interpart edge joining a singleton and a nonsingleton is proper because their final weights are respectively in B and outside B; and an interpart edge joining two nonsingletons is proper because the later part avoided the earlier endpoint's final weight through F. Later parts never change the labels already set on any interpart edge or in earlier parts, so the induction is legitimate.

We have thus produced a nowhere-zero proper incidence-sum labeling for every Abelian A of the selected order q. Take q to be the least odd multiple of M at least c+M+6. Consecutive odd multiples differ by 2M, hence q<c+3M+6, so, by integrality, q≤c+3M+5=c+950. This proves the claimed bound. The empty graph is vacuous and its least admissible order is at most 1; for any nonempty admissible graph c≥2.

## 6. Scope, evidence and priority

This is a full analytic proof conditional only on the stated published theorems and standard finite-Abelian-group and arboricity facts, not an extrapolation from small graphs. The new mechanism is to reserve one fixed subgroup only for the interpart edges, not to color dense pieces in a quotient. The dense pieces use the full complement of a bounded forbidden set, costing an additive rather than multiplicative number of colors. The recursive partition is not claimed to be a canonical edge-connectivity equivalence relation; its elementary split-tree bound (1) suffices.

Primary source text was read on 2026-12-06, including the exact Conjecture 4.2 statement, Corollary 3.9 and the published journal's final-remarks excerpt (PDF screenshot service failed on arXiv:1805.05204). Theorem 2 of arXiv:2306.04151 and its boundary/orientation definitions were read directly; the theorem page image rendered and agrees. The older 4-edge theorem is corroborated by the 2024 primary source and is not needed as a separate assumption. Scoped searches for the exact conjecture and additive-bound wording did not expose a subsequent resolution. This is not exhaustive novelty certification; independent A/B reviews and Director disposition are required, with no verified-count increment yet. The sharp value of C is not claimed. Related but distinct targets are 2019 Conjectures 4.1 (global irregularity) and 4.3 (planar bound eight).
