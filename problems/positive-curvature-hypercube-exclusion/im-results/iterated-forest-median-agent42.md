# Robust forest-copy extensions and the exact median-graph answer to Lu Q7.1

Agent42, 4 December 2026. Author-level analytic companion, independent review and external priority pending. The unrestricted original Question 7.1 remains open; no new original-solution count. This extends Agent55's [one-stage radial forest layers](radial-forest-layer-forcing-agent55.md), not the separate DHO cube spectrum investigations.

## Main results

Call a **forest-copy extension** of a finite graph F the following operation. Choose a subset U of its vertices and a forest T on U whose edges are edges of F (isolates allowed). Add one new vertex u' for each u in U, all matching edges uu', and edges u'v' for uv in T. Keep F. No other edges are required.

**Theorem A (iterated universal forcing).** Let D(L) have an anchor A, one vertex B_i per vertex of any finite simple graph L, and one vertex T_e per edge e=ij, with edges A B_i and B_i T_e, B_j T_e. Every finite graph built from D(L) by any finite sequence of forest-copy extensions is an ordinary subgraph of every finite simple graph of sufficiently large minimum degree and nonnegative Lin–Lu–Yau curvature on every edge. The empty L gives the one-vertex starting graph. All the extensions may use old and newly introduced vertices together as parents. No regularity, codegree bound, positive lower curvature bound, maximum degree or order assumption is made.

**Theorem B (complete restricted classification).** For every finite connected median graph H, Lu's Question 7.1 has an affirmative answer precisely when H contains no ordinary Q3. The affirmative direction is stronger than requested: for a suitable constant delta_H, every nonnegatively LLY-curved graph with minimum degree at least delta_H contains H. In particular every finite Cartesian product of two finite trees, all rectangular grids, and every finite two-dimensional CAT(0) cubical median graph are universally forced. The same positive conclusion applies to their ordinary subgraphs. The negative direction is the existing unbounded cube-free homology-semibiplane theorem.

The substantive new device is that one can avoid **any prescribed bounded-degree symmetric relation** on the physical host vertices, not only equality and large codegree. This robust formulation survives arbitrarily many forest transports. In particular no unjustified independence of two copied vertices in the same forest is needed.

## 1. Two local facts

Write d(x)=|N(x)|, delta=min d(x), and c(x,y)=|N(x) intersect N(y)|, including c(x,x)=d(x). Fix an integer s>=2 and assume that the host has no ordinary K_(s,s).

**Heavy overlap bound.** For a set W of n vertices and real t>=2s, the number of vertices v with |N(v) intersect W|>=t is at most
    (s-1) (2n/t)^s.                                           (1)
Indeed every s-subset of W has at most s-1 common neighbors (they cannot be in that subset because there are no loops). Double-count its occurrences in N(v), and use binom(ceil(t),s)>= (t/2)^s/s!. If t>n there are no such v. Write B_s(z)=(s-1) ceil(2z)^s for z>=1, a convenient integer bound.

For 0<eta<1 and eta delta>=2s, the symmetric bad relation
    Bad_eta(x,y) iff c(x,y)>eta max(d(x),d(y))
has degree at most B_s(1/eta), counting the diagonal as a possible neighbor, by (1) with W=N(x). Likewise for any 0<rho<1 the set J_rho(x)={t:c(x,t)>rho d(x)} has size at most B_s(1/rho) once rho delta>=2s.

**Transport fact.** Along an edge xy with M=max(d(x),d(y)), nonnegative LLY curvature gives a coupling of the uniform distributions on N(x), N(y) with nonadjacency probability at most (1+2c(x,y))/M. In particular if xy is not Bad_eta and delta>=1/eta, this probability is at most 3eta.

Here is a self-contained derivation of the transport bound used also by Agent55. At sufficiently large idleness alpha, the common mass of the lazy endpoint measures is
    (1-alpha)(1/d(x)+1/d(y)+c(x,y)/M).
An optimal transport may be chosen to keep all possible common mass on the diagonal: whenever a common vertex has nontrivial incoming and outgoing mass, uncross to a diagonal transfer and a direct transfer, which cannot increase cost by the triangle inequality. Every other unit travels distance >=1. For S subset of N(x) outside N(y) and {y}, let Gamma=N(S) intersect (N(y) minus {x}). The source mass of S is (1-alpha)|S|/d(x). The diagonal at x is already saturated, y is not adjacent to S, and at most (1-alpha)|Gamma|/d(y) goes a distance one from S. The first-order nonnegative curvature inequality lim_(alpha->1) (1-W_1)/(1-alpha)>=0 therefore implies
    |S|/d(x)-|Gamma|/d(y) <= 1/d(x)+1/d(y)+c(x,y)/M.
Orient so d(x)=M. For any U subset of N(x), if y belongs to U its adjacency neighborhood in N(y) is all of N(y). Otherwise take S=U minus N(y). If S is nonempty, x is in the adjacency neighborhood of U, in addition to Gamma, and |U minus S|<=c(x,y). The resulting fractional Hall deficit is at most (1+2c(x,y))/M by the preceding inequality. If S is empty the deficit is at most c(x,y)/M. Max-flow/min-cut on the neighborhood bipartite graph, with row capacities 1/d(x) and column capacities 1/d(y), gives adjacent transport mass at least one minus the largest Hall deficit. Complete the unused marginals arbitrarily. This proves the fact, with strict positivity unnecessary.

## 2. Robust radial base

Fix s, a finite target size bound N>=2, and eta=1/(100N^2). Let R be ANY symmetric relation on the host vertex set of maximum degree at most K>=1, counting reflexive pairs as one. Include equality if needed (increase K by one). Say an embedding is R-separated if distinct target vertices are sent to pairs outside R. We prove that every D(L) with h=1+|V(L)|+|E(L)|<=N has an R-separated embedding for all sufficiently large delta, in every K_(s,s)-free nonnegatively curved host. The threshold may depend on s,N,K but not on R or the host.

Put S=R union Bad_eta, whose maximum relation degree is at most M=K+B_s(1/eta). Let rho=eta/(M+1). Take delta so large that eta delta,rho delta>=2s, delta>=1/eta, M/delta<=eta and M B_s(1/rho)/delta<=eta. All constants are fixed independently of the host.

Fix any physical anchor A. Sample B_i independently uniformly from N(A). Orient each link edge e arbitrarily as i->j and draw T_e in N(B_i) via the conditional coupling along A B_i with input B_j in N(A). Conditional on B_i, the output T_e is uniform on N(B_i), since B_j is independent of B_i. Fix independent auxiliary randomness for different edges. T_e depends only on the two endpoint samples and its own randomness; it is independent of every B_k outside e.

The anchor incidences and B_i T_e for source i always hold. A B_i is bad with probability <=M/delta; given a good A B_i, averaging over independent B_j and the coupling costs at most 3eta for failure of T_e B_j. Thus the event E that any required base incidence fails has probability at most 4|E(L)|eta. This is a union bound on the unconditioned sample space.

For injectivity and separation we use the following useful consequence of (1). If X is any random physical vertex with Pr(X in S(J_rho(A)))<=M B_s(1/rho)/delta, and Y is independent uniform on N(A), then
    Pr(N(Y) intersects S(X)) <= M B_s(1/rho)/delta + M rho <= 2eta. (2)
Indeed outside that exceptional set, each of at most M vertices in S(X) has at most rho d(A) neighbors in N(A), so conditional on X the probability is at most M rho. The exceptional-set probability holds for every X whose distribution, possibly conditional on an auxiliary variable, is uniform on a neighborhood: the set has size <=M B_s(1/rho) and every neighborhood has size >=delta. In particular it holds for B_j and T_e.

For pairs A,B_i; A,T_e; B_i,B_j with i!=j; and B_k,T_e when k is either the source of e or outside e, the probability of relation S is at most M/delta, by the respective uniform conditional marginals or independence. For B_j,T_e where j is the target of e=i->j, an S-relation implies N(B_i) intersects S(B_j). Apply (2) with independent X=B_j,Y=B_i. Finally for two different edges e,f choose k in f minus e, possible because L is simple. On E^c, T_f belongs to N(B_k). Thus an S-relation T_e,T_f on E^c implies N(B_k) intersects S(T_e). Apply (2) with independent X=T_e,Y=B_k. These cases exhaust all distinct target labels, and do not assume independence of overlapping edge witnesses.

The total probability of either missing an incidence or failing S-separation is bounded by
    4|E(L)|eta + 2 binom(h,2)eta <1.
A successful outcome is the required ordinary embedding, with all pairs outside R and all required edges good. This strengthens the one-stage radial base to arbitrary bounded-degree relational separation.

## 3. The backward relation lift

For a fixed relation R of degree at most K>=1, define the symmetric danger relation
    D_R(u,v) iff both
      |N(u) intersect R(N(v))| > eta d(u)
      |N(v) intersect R(N(u))| > eta d(v),
where R(W) is the union of relation-neighborhoods of vertices of W. Symmetry of R is assumed. If u,v are outside D_R and X,Y have uniform marginals on N(u),N(v), respectively, with ANY joint distribution, then
    Pr(R(X,Y)) <= eta.                                      (3)
In fact the event requires X in N(u) intersect R(N(v)) and Y in N(v) intersect R(N(u)); its mass is bounded by the smaller of the two indicated marginal fractions.

This danger relation has bounded degree independent of delta and of host size. Fix u. The first danger inequality gives more than eta d(u) distinct x in N(u) each related to at least one y in N(v). Each y is related to at most K x, so
    |N(v) intersect R(N(u))| > eta d(u)/K.
But |R(N(u))|<=K d(u). If eta delta/K>=2s, (1) bounds the number of such v by B_s(K^2/eta). Consequently
    R^+ = R union Bad_eta union D_R
has degree at most K+B_s(1/eta)+B_s(K^2/eta), and is symmetric. This is the entire collision-control mechanism. Its use is backward: require the old embedding to avoid R^+, so the new transported labels can avoid R. There is no degree-growth assumption on the actual graph.

## 4. Induction under one arbitrary forest-copy extension

Prove by induction on the number of extensions the robust property of Section 2 for each resulting graph F, every s>=2 and every bounded symmetric R containing equality. Section 2 supplies the base. The final target size bound N is fixed for the entire construction. Suppose the property holds for F; construct F' by copying a forest T on a subset U of V(F).

Take delta satisfying the conditions of Section 3, delta>=1/eta and K/delta<=eta. Apply the induction hypothesis to F and R^+, with its explicit finite relation degree bound. Obtain an R^+-separated embedding phi of the whole old graph. For every component of T, choose a root and sample its new label uniformly from N(phi(root)). Propagate along its tree edges with the fixed uniform-neighborhood couplings on the corresponding physical old edges. For different components choose independent root randomness, though (3) needs no independence. Because T is a forest, every new label W_u is exactly uniform on N(phi(u)) conditional on the entire fixed old embedding. Every matching edge is automatic; every copied forest edge fails with probability <=3eta since the parent edge is not Bad_eta.

Each new label and each old label have R-relation probability <=K/delta<=eta from the new marginal and symmetry. For two distinct new labels u',v', the parents are distinct (one copy per old vertex) and avoid D_R, so (3) bounds their R-relation probability by eta even when their samples are dependent. Old labels already avoid R. The total failure probability is at most
    3|E(T)|eta + (|U| |V(F)| + binom(|U|,2))eta <1
since all vertex counts are bounded by N. A successful outcome is an R-separated embedding of F'. This proves the robust induction for every finite number of extensions, with explicit recursive constants: replace K by K+B_s(1/eta)+B_s(K^2/eta) when passing backward through a layer, take the indicated degree lower bounds at each step, and use the explicit radial-base bound at the end.

For Theorem A, every constructed graph is bipartite (new labels receive colors opposite their parents). Choose s>=max(2,N), with N at least the final order. If the host contains K_(s,s), the entire bipartite target embeds there. Otherwise apply the robust theorem with R=equality, K=1. This handles all hosts and proves Theorem A.

The construction starting from D(L) is always Q3-free: D(L) is contained in the radius-two cube ball and has no 3-cube. A first new 3-cube would either lie wholly in a forest or split across the old/new matching cut. In the latter case each vertex in either side has at least two of its three cube neighbors on the same side, so each nonempty side has at least four vertices (bipartite minimum degree two). Since the cube has eight vertices, the new side has four vertices and contains a square, contradicting its forest property.

## 5. Peripheral forest peeling of every cube-free median graph

We give a direct combinatorial argument for the decomposition, even though peripheral halfspaces of median graphs are classical. A finite connected median graph embeds isometrically in a hypercube, with its vertex set closed under coordinatewise majority. See Bandelt–Chepoi, *Metric graph theory and geometry: a survey*, Theorem 2.1, [survey PDF](https://www.math.ucdavis.edu/~saito/data/LapEig/bandelt-chepoi-metric-graphs-survey.pdf), and the peripheral-expansion characterization of median graphs. Under an isometric embedding, the graph is induced and its median of any three vertices maps to the cube majority, because the three interval distances are preserved. Below we only use this classical representation, and prove the needed elimination directly.

Translate a chosen vertex to 0 in a nonempty majority-closed isometric cube vertex set V. Discard constant coordinates. For each remaining coordinate i define A_i={v in V:v_i=1}. Choose i with inclusion-minimal nonempty A_i. We claim every v in A_i has its i-flip v^i in V.

We first record the elementary majority closure fact: a Boolean vector x is in a majority-closed set V if every restriction of x to at most two coordinates is realized by a vertex of V. Induct on the size k of a coordinate subset. For k>=3 take three distinct coordinates of it and witnesses on the subset with each of these coordinates omitted, using induction. Their majority agrees with x everywhere on the subset. Apply to the whole coordinate set. The cases k<=2 are precisely the assumption.

All restrictions of v^i to at most two coordinates not involving i are realized by v, and restrictions involving i=0 and any other coordinate with value zero are realized by 0. If v^i is missing, the fact gives a coordinate j!=i with v_j=1 such that no vertex has i=0,j=1. Then A_j is a nonempty subset of A_i. Equality is impossible for two distinct varying coordinates of a connected cube subgraph: along a path from 0 to a vertex with both bits one, the first flip of either would violate equality. So A_j is a proper subset, contradiction. This proves the claim.

The vertices with bit i=0 form an isometric majority-closed subgraph V_0; shortest cube-length paths between them never flip i. The same holds for V_1 (bit i=1) and its projection after deleting bit i. By the claim, V_1 is a matching copy of a subset of V_0, with precisely the corresponding induced edges inside it.

If V_1 contains any cycle, take a vertex v of that cycle at maximum Hamming distance from any fixed t in V_1. Its two distinct cycle neighbors u,w have distance one less from t (cube edges change distance by one); they flip two distinct disagreeing coordinates of v toward t. The coordinatewise majority of u,w,t is v with both coordinates flipped, belongs to V_1, and forms a square with v,u,w. Every such square is a coordinate square and its i-flipped copy is present in V_0. The four matching i-edges then give an ordinary Q3 in V. Thus if V has no Q3, the graph on V_1 is a forest (indeed a tree if nonempty).

Now peel V_1. V_0 has fewer vertices, is still majority-closed, isometric, connected and Q3-free. Recurse until the one-vertex graph. Reversing the sequence gives exactly forest-copy extensions from a single vertex. Apply Theorem A. Conversely if a finite median graph H contains Q3, every Q3-free graph is H-free. The [already independently verified homology-semibiplane theorem](homology-cube-disproof-agent26.md) supplies finite connected q-regular positively LLY-curved Q3-free graphs for q=5^(2r+1) unbounded, so no delta_H,Delta_H exist. This proves both directions of Theorem B. In particular the restricted answer is exact, but the arbitrary H original is not resolved.

## 6. Strict increase over one-stage radial layers and diagnostics

The 6 by 6 rectangular grid is not a subgraph of any one-stage J(L;F_1,...,F_r) from Agent55's radial-layer theorem, even allowing extra edges in the host J. In such a graph any square through a copied-layer vertex must use its single vertical matching edge: within-layer forests contain no square, and a square through the layer vertex with both its incident square edges in the layer would require its two distinct neighbors to share a matching parent to leave that layer, impossible. Every interior grid vertex has two incident unit squares sharing only that vertex, so an embedding must send every interior grid vertex to the radial base, not any copy. Every square of the radial base contains A, since deleting A leaves the subdivision of a simple link graph, which has no square. But the 4 by 4 interior grid contains two vertex-disjoint squares. They cannot both contain the image of A. Contradiction. Thus Theorem A genuinely goes beyond arbitrary single-stage radial forest layers.

[Exact finite diagnostic](../sims/median_forest_agent42.py) exhausts all median-closed, isometric vertex subsets containing 0 in Q_d for d=0,...,4, checks peripheral matching and the equivalence between deterministic all-forest peeling and absence of Q3, and checks all 36 rectangular grids of side lengths 2..7. Local Python PASS: 1056 cube-free and 120 containing Q3; 36 grids. The finite diagnostic is not a premise of any analytic argument.

## 7. Scope and source

Lu, *Degree Bounds for Positively Curved Graphs with Forbidden Even Cycles*, arXiv:2612.03256v1 (2 Dec 2026), [indexed §7 p.13](https://zga-arxiv.unionpdf.com/pdf/2612.03256#page=13), asks in Q7.1 whether fixed H admits constants delta_H,Delta_H for H-free positively curved graphs with min degree at least delta_H. Indexed exact statement checked 4 Dec 2026. The median representation and peripheral decompositions are classical (Bandelt, Mulder; Bandelt–Chepoi survey, Theorem 2.1; Hammack–Imrich–Klavzar, *Handbook of Product Graphs*, Lemma 12.16); the new step is robust arbitrary-depth transport forcing and its consequence for Q7.1. Survey indexed text retrieved; PDF screenshot endpoint inaccessible. Bounded current searches for median/grid forcing in positive LLY curvature did not reveal the theorem; independent priority review remains pending. The unrestricted question, notably full H(C6) and general cyclic links, remains unresolved. Thresholds here are finite but very large; no polynomial degree claim. No new complete-original count.
