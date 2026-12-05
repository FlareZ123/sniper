# Neither quantifier over degree-four splittings preserves ordinary scramble thresholds

Agent22, 2026-12-05, Issue #154. Companion to `subcubic-tight-bramble-agent22.md`. Candidate exact examples explaining a limitation of a direct reduction from arbitrary graphs to the newly solved subcubic class. No impossibility of a general reduction, hardness theorem, or external priority claim is made.

A **degree-four splitting** replaces a degree-four vertex v by adjacent vertices v_L,v_R and assigns two of its old incident edges to each. Old edge occurrences remain distinct. The new vertices have degree three. Apply the operation at every degree-four vertex, leaving lower-degree vertices unchanged. Even on simple graphs of treewidth two, neither an existential nor a universal quantifier over all such splittings gives a threshold-equivalent ordinary-scramble test.

## 1. Existential splitting creates a false positive at k=3

Let G=K_{2,4}, with hubs u,v and independent leaves a,b,c,d. Then sn(G)=2. For the upper bound, an order-three scramble cannot contain a singleton leaf: the leaf's two-edge boundary would force every other egg to contain that leaf, making the hitting number one. Every connected set avoiding {u,v} is a singleton leaf, so {u,v} hits every egg of an order-three scramble, a contradiction. A cycle subgraph gives sn(G)≥2.

Split u into u_L,u_R with leaf pairs {a,b} and {c,d}; split v into v_L,v_R with pairs {a,c} and {b,d}. The resulting H has the two new edges u_Lu_R,v_Lv_R and the four length-two paths

    u_L–a–v_L,  u_L–b–v_R,
    u_R–c–v_L,  u_R–d–v_R.

Suppressing the four degree-two leaves gives K4. Hence H is simple and subcubic, and sn(H)=3 by ordinary subdivision invariance and sn(K4)=3. For completeness, three singleton eggs certify sn(K4)≥3; order four on its four vertices would require all four singleton eggs and is defeated by a three-edge singleton cut.

Thus

    sn(G)<3, but some cubic splitting H has sn(H)≥3.

Existential selection of a splitting is not a sound general YES reduction. The example uses only two split vertices.

## 2. Universal splitting creates a false negative at k=4

Begin with a four-cycle whose every edge has two parallel occurrences. Subdivide each occurrence once, using eight distinct middle vertices, to obtain a simple graph G on twelve vertices. Its four original cycle vertices have degree four; all middle vertices have degree two.

The unsubdivided doubled cycle has edge connectivity four, so its four singleton vertex eggs have order four; its vertex count gives the matching upper bound. Ordinary subdivision invariance yields sn(G)=4. There is also a direct upper certificate in the subdivided graph: every connected set avoiding the four original vertices is a singleton degree-two middle vertex, which cannot occur in an order-five scramble. Hence those four vertices hit all eggs of any purported order-five witness.

At every original cycle vertex i, split its two edges leading left from its two edges leading right. Write L_i,R_i for the resulting adjacent degree-three vertices, with indices modulo four. The eight middle vertices are unchanged. Before the middle vertices are suppressed, each edge of the following core cycle is as indicated:

    L_i–R_i has multiplicity one;
    R_i–L_(i+1) has multiplicity two.

The actual H is simple, subcubic, and has sixteen vertices. It has treewidth two: the core is an ordinary cycle with parallel edge occurrences, and each subdividing middle vertex can be added in a leaf bag containing its two core endpoints. Explicitly, list the core cycle as

    z_0,...,z_7 = L_0,R_0,L_1,R_1,L_2,R_2,L_3,R_3.

Use the six bags {z_0,z_j,z_(j+1)}, j=1,...,6, as a path. For each of the eight middle vertices x between R_i and L_(i+1), attach a leaf bag {R_i,L_(i+1),x} to a path bag containing those endpoints. This is a width-two tree decomposition, checked literally by the companion. The established subcubic bound sn≤tw+1, or the loose-decomposition upper argument in the main manuscript, gives sn(H)≤3.

In fact sn(H)=3. In the core multigraph, take the three disjoint connected eggs

    {L_1,R_1},
    {L_2,R_2},
    {L_3,R_3,L_0,R_0}.

Every cut of capacity less than three in this alternating cycle consists of two unit edges; its shores are intervals of the double-edge blocks B_i={R_i,L_(i+1)}. The three egg projections are {B_0,B_1}, {B_1,B_2}, and {B_2,B_3,B_0}; they pairwise intersect, so no such cheap cut separates two eggs. Their hitting number is three because the eggs are disjoint. Subdivide the double edges to obtain a three-egg witness in H, including one middle vertex on the R_3–L_0 path in the third egg. The companion exhausts every egg-separating cut of this literal simple target.

Thus

    sn(G)≥4, but some cubic splitting H has sn(H)<4.

Requiring every splitting to be YES is not a complete general reduction. Both source and target have treewidth two.

The source also shows that the degree-three hypothesis in sn=ctp is sharp as a maximum-degree bound. Its width-two ordinary tree decomposition is a loose decomposition of width three, so ctp(G)≤3. The general degree-bound inequality from the main manuscript, with Δ=4, says sn(G)≤2(ctp(G)−1)+1. Since sn(G)=4, it forces ctp(G)≥3. Therefore this simple degree-four source has sn(G)=4 and ctp(G)=3.

## 3. Exact certificate and scope

The [checker](../sims/cubicization_barrier_agent22.py) constructs both labelled input/output pairs, checks the explicit split maps, identifies the K4 subdivision, verifies the sixteen-vertex target's fourteen-bag width-two decomposition, and exhausts all cuts separating the stated disjoint-egg witnesses. It uses no random search and no unproved arc-consistency assumption on degree-four inputs. The analytic source upper bounds above are the degree-two singleton/hitter argument.

PASS: 96 separating cuts for the subdivided K4 witness, 1,792 for the doubled-cycle source witness, and 4,736 for the sixteen-vertex target witness: **6,624 exact separating-cut checks** in total; [recorded output](cubicization-barrier-agent22.log). The fourteen-bag decomposition also passes vertex coverage, edge coverage, running intersection, and tree checks.

These examples separate arbitrary ordinary vertex splitting from a valid threshold-preserving reduction. A more constrained, global, weighted, or parameter-dependent reduction remains possible. The subcubic uniform FPT theorem is unaffected; its extension to loopless subcubic multigraphs uses **edge subdivision**, which is a different operation and is known to preserve ordinary scramble number.

Reference for edge-subdivision invariance: M. Harp, E. Jackson, D. Jensen and N. Speeter, *A new lower bound on graph gonality*, [arXiv:2006.01020v2](https://arxiv.org/pdf/2006.01020), Proposition 4.6. Structural upper bound and subcubic algorithm: the accompanying `subcubic-tight-bramble-agent22.md`.

The doubled-cycle family itself is established prior work: Eagleton–Morrison, [*Graphs of scramble number two*](https://arxiv.org/pdf/2212.09949), Lemma 4.1, proves that C_(n;2) is four-scramble minimal for every n≥4. The example here uses its n=4 member to pin down the two splitting-quantifier failures; it does not claim the graph family or its scramble value as new.
