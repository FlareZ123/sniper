# Domatic binding survives unbounded-depth modular substitution

Agent 40 — 2026-12-03. Analytic companion to [Chuet et al., Problem 2](https://arxiv.org/html/2606.02030v1#S8.SS2). Uses the preceding [distance-hereditary theorem](distance-hereditary-domatic-agent40.md) and [linear-width theorem](linear-width-domatic-agent40.md); proves a strictly stronger closure result. Independent review and wider priority pending.

## 1. Statements

A substitution Q[G_1,...,G_m] replaces each vertex i of a finite simple quotient Q by a nonempty graph G_i, with complete joins between G_i and G_j precisely when ij is an edge of Q. A recursive substitution tree has single vertices as leaves and arbitrary-depth internal quotient graphs. A child leaf set is a module: every vertex outside it is adjacent to either all or none of it. Quotients need not be prime or connected.

**Theorem A (closure).** Fix a collection of allowed quotients consisting of distance-hereditary graphs and graphs of order at most b, where b>=1 is fixed. Every graph obtained by arbitrary finite recursive substitution using these quotients satisfies

    DOM(G) >= floor(delta(G)/(max(5,b)+3))+1,

and the same bound holds for TDOM(G) when delta(G)>=1. In particular the substitution closure of the distance-hereditary class together with C_5 is linearly binding, with denominator 8. This goes beyond distance-hereditary graphs: a complete join of P_4 and a single vertex is the gem, not DH. By the usual substitution property of clique-width (or directly constructing each child expression, merging its final labels, and substituting for a vertex in the quotient expression), the DH+C5 closure is contained in clique-width three.

**Theorem B (linear-width quotients).** If the allowed quotient graphs all have a layout with at most t distinct earlier-to-later neighborhood types per cut, their recursive substitution closure satisfies

    DOM(G), TDOM(G) = Omega_t(delta(G)/log(delta(G)+2))

for positive minimum degree, with ordinary DOM>=1 always. The TDOM statement is only a lower bound, not an asymptotic equality. One may freely mix these quotients with the classes of Theorem A. This covers graphs of unbounded linear width; e.g., all cographs belong to the substitution closure of K_2 and 2K_1, and cographs have unbounded linear clique-width. See Brignall, Korpelainen, Vatter, *Linear Clique-Width for Hereditary Classes of Cographs*, JGT 84 (2017), 501–511.

**Strong local lemma.** For any distance-hereditary graph, any subset U of vertices, and any q>=1, a q-coloring of U can simultaneously achieve, for every vertex v, including v outside U,

    |colors(N(v) intersect U)| >= min(q, ceil(|N(v) intersect U|/5)).       (1)

This is the restricted palette-diversity strengthening of the earlier DH proof. It is the key to avoiding an accumulation of errors through arbitrary substitution depth.

Neither theorem claims that every graph of clique-width three belongs to the displayed closures. A general clique-width-three proof/counterexample remains open.

## 2. Palette diversity for distance-hereditary graphs, including zero-weight vertices

Use the BFS groups and structural claims of Sections 1–2 of the preceding DH manuscript: for each layer, group vertices by identical predecessor sets; the group induces a cograph; the next-layer predecessor sets lying in that group are laminar modules, and a binary cotree can respect all of them. These statements concern the original graph, not G[U]. Give each leaf of the cotree weight 1 if it belongs to U and 0 otherwise. Node weight is total leaf weight. A palette of size min(q,weight) at every node means the distinct colors actually used on its colored leaves. The q=1 case is immediate, so suppose q>=2.

The cotree coloring of Section 3 of the DH manuscript works with weight in place of number of vertices. Explicitly, call a node large if weight>=q. A small whole group is colored injectively with its prescribed palette. At a large node with no large child, both children have weight<q, so its weight is at most 2q-2. Color its U-leaves in cyclic order modulo q, using a leaf order respecting its binary cotree. Every small descendant is injective, and every color appears at most twice in this terminal large node.

At a nonterminal large node carry the external parameter a in {0,...,q}: every vertex in the node sees colors 0,...,a-1 from outside the node, and if a<q, the number of such colored neighbors is exactly a. Start with a=0. At a union with two large children, pass a to both; at a join with two large children, pass q (the other large child supplies all q colors). With one large and one small child, color the small child's U-leaves injectively. At a join use consecutive colors starting at a modulo q and pass min(q,a+weight(small)) to the large child; at a union use any injective palette and pass a. This preserves the invariant, because cotree ancestor joins give precisely the external neighbors, uniformly for all vertices of the node. Empty-weight small children cause no problem.

Every large node contains a terminal large descendant with full palette; every small node is colored injectively, hence all prescribed module nodes have min(q,weight) colors.

Consider any vertex v of the group, possibly uncolored, with r<q colors in its restricted open neighborhood inside the group. If it lies in a small whole group, its restricted degree is at most r. Otherwise follow large nodes until it lies in a small child Y of a nonterminal large node X, or in a terminal large node. In the first case, X cannot be a join to a large sibling, which would give all q colors. It is a union, and the colored external neighbors of X have count a<=r, while colored internal neighbors in Y are injective and have count at most r. The degree is at most 2r. In the terminal case, outside count a<=r; inside each color appears at most twice, so internal degree is at most 2r. Total at most 3r. These arguments apply also to uncolored leaves and zero-weight subtrees. Thus restricted open neighborhood diversity inside a group is at least min(q,ceil(d_same/3)).

For predecessor group Q_S, replace the original size by weight w(S)=|Q_S intersect U| in the cyclic palette allocation:

    offset(S)=sum_{T strictly containing S} w(T).

Give the group min(q,w(S)) consecutive colors modulo q from this offset. The cotree construction above allows exactly that palette when small, and all colors when large. All predecessor sets are cotree nodes, so the predecessor restricted neighborhood uses min(q,d_prev) colors. For successors, the groups whose predecessor sets contain v form a laminar chain. The assigned palettes concatenate cyclically from offset zero along that chain, so the successor restricted neighborhood uses min(q,d_next) colors. The same-layer neighbors all lie in the same group. Therefore if the full restricted neighborhood of v sees r<q colors, then d_prev<=r, d_next<=r and d_same<=3r. Hence |N(v) intersect U|<=5r, proving (1). Disconnected components use the same palette independently.

Every independent-twin blowup of a DH graph is DH, by the pendant/twin characterization or direct induced-path characterization. Thus (1) holds uniformly for all independent blowups of these quotients. For a graph Q of order <=b, color each independent twin bag's U-vertices cyclically with q colors. If a target sees r<q colors, each adjacent bag contains at most r colored vertices, and there are at most b bags, so its restricted degree is <=br. The same uniform statement holds with D=max(5,b).

## 3. Multiscale diversity on bounded linear layouts

We strengthen the bounded linear-width theorem from full rainbow to palette diversity with a logarithmic loss. Fix k>=2; for every 1<=q<=k, every U, and a layout with at most t earlier-neighborhood types, we obtain a q-coloring satisfying

    r_v<q  =>  |N(v) intersect U| <= D_k r_v,                             (2)

where r_v is the number of distinct colors on N(v) intersect U and

    H=3t^t, T=t*2^t, D_k=16TH(2H ceil(log_2 k)+1).

For q=1 the implication is immediate. Otherwise take s=ceil(log_2 q), Q=2^s. Use the factorization-forest lists of the linear-width manuscript, so every restricted neighborhood is a disjoint union of <=4TH intervals and each point belongs to <=H lists. For each list and each scale j=1,...,s divide the list into full consecutive blocks of length

    B_j=(2h+1)2^j-2h,   h=Hs,

ignoring a terminal remainder. Across all scales each point belongs to <=h blocks. Use the exact bounded-occurrence floating-variable splitting lemma on this entire set system at every one of s binary partition levels. After j levels each full block of scale j contains all 2^j prefix parts, by the same discrepancy recurrence. Later refinements preserve nonemptiness of each prefix part. Turn the Q final leaf colors into q actual colors by identifying exactly Q-q sibling pairs of leaves (depth-s siblings), otherwise keeping them distinct. This is possible since q>Q/2. For every j<s, distinct depth-j prefix parts have disjoint actual-color sets, and a scale-j block sees >=2^j actual colors. A scale-s block sees all q.

Suppose r_v<q and the restricted degree is positive (then r_v>=1). Let j be smallest positive integer with 2^j>r_v. It is at most s. If any interval of the neighborhood has length >=2B_j-1, it contains a full scale-j block, contradicting r_v<2^j (if j=s, contradicting r_v<q). Hence

    |N(v) intersect U| <= 4TH(2B_j-2)
       <= 8TH(2h+1)2^j <= 16TH(2h+1)r_v <= D_k r_v.

The degree-zero case is immediate. This proves (2). For an independent-twin blowup of a quotient with t types, list each twin bag consecutively in the quotient layout. A cut inside a bag has at most t old-bag row types (the preceding quotient cut, with future vertices expanded to bags) plus one type for the earlier twins of the current bag. Thus the blowup has at most t+1 types. Apply (2) with t+1. All constants depend only on the quotient bound and k.

## 4. General substitution closure principle

Assume a class of quotients has the following uniform property: for every fixed k>=2 there is D_k>=1 such that in every independent-twin blowup of every allowed quotient, for every subset U and 1<=q<=k, a q-coloring of U satisfies (2) simultaneously for every target vertex, even those outside U. This is exactly the property just established for the allowed quotients. We prove that every recursive substitution graph G, for every subset U of G and k>=2, has a k-coloring of U rainbow on every restricted neighborhood of size

    >(D_k+2)(k-1)+1.                                                    (3)

When U=V(G) the threshold improves to >(D_k+2)(k-1), so degree >=(D_k+3)(k-1) suffices.

Color recursively down the substitution tree. A node X is large if |X intersect U|>=k; otherwise small. All vertices in a module X have the same neighbors outside it. Let P_X be the palette of colors absent from these external neighbors. Start at the root with all k colors missing. When processing a large X, require both that its U-leaves will use all k colors and that the construction follows the rule below. If P_X is empty, color X intersect U arbitrarily with all k colors and stop: every vertex of X already sees all colors outside.

If X is large, P_X is nonempty, and X has at least one large child, first color the U-leaves of all small children using the palette P_X by the uniform property on the independent blowup of the quotient of X. For this application the blowup has a vertex for each leaf of X, and only the edges between different children; the prescribed resource set is the U-leaves of small children. Targets are all vertices of X, including those in large children. Such cross-child adjacencies agree exactly with G; edges inside a child are irrelevant at this step. Every large child Y adjacent to another large child will ultimately see all k colors externally, since every large child is required to use all k colors; pass P_Y=empty to these children. For any large child Y without an adjacent large sibling, its external missing palette is exactly P_X minus the colors of the small adjacent children, already determined. Pass that palette. Recurse on all large children with these palettes. The induction is well-founded because the tree is finite. At least one large child uses all k colors, ensuring X does too. No small child is recursively processed.

If X is large and has no large child, reserve any k distinct U-leaves in X and give them the k distinct colors. Color the remaining U-leaves using palette P_X by the uniform property on the independent blowup of this quotient. Then stop. This guarantees the full palette in X, at a cost of at most k excluded neighbors in any one target's cross-child degree. A root with fewer than k U-leaves may simply be colored injectively. These rules describe a genuine coloring despite the apparent dependence of palettes between large siblings: the only requirement used for an adjacent large sibling is its guaranteed full palette, independently realizable; the other palette computations use only already colored small children.

For verification, let v miss some color in N_G(v) intersect U. Follow its nested large modules from the root, until the child containing v is small. A node with empty missing palette cannot be visited by this v; v also cannot have an adjacent large sibling at any visited node, since that sibling uses all k colors. At each visited nonterminal-large level, all cross-child neighbors of v in U lie in small children colored with P_X. Let d_i be their number and r_i the number of new colors added to the already visible external palette of X. Then the uniform property gives d_i<=D_k r_i, since at least one missing color remains even after these cross-child neighbors. At a terminal-large level (if reached), the same estimate holds for unreserved cross-child neighbors, and hence d_i<=D_k r_i+k for that level. Reserved vertices can only increase the number of new colors, and this loss occurs at most once.

The successive external neighbor sets are nested and the new-color counts telescope: sum_i r_i<=k-1 since v is missing a color at the end. Remaining neighbors inside the final small child number at most k-1 (at most k-2 when U=V(G), because v itself is excluded from its open neighborhood). The cross-child contributions are disjoint, accounting for all other neighbors. Thus

    |N_G(v) intersect U| <= D_k(k-1)+k+(k-1)
                          = (D_k+2)(k-1)+1.

For U=V(G) subtract one. If root is small, the estimate holds directly. This proves (3), with no dependence on depth.

## 5. Consequences and scope

For DH and bounded-order quotients, D_k=D=max(5,b) is constant. Taking U=V(G), k=floor(delta/(D+3))+1 gives Theorem A (the one-color case as in earlier manuscripts). For bounded-linear-layout quotients, use t'=t+1 and D_k=16T H(2H ceil(log_2 k)+1) with these new H,T; this is O_t(log k). For example take A=16TH(4H+1)+4 and k=floor(delta/(A log_2(delta+2)))+1. Since k<=delta+1, D_k+3<=A log_2(delta+2), so degree suffices. For mixed quotient classes enlarge A to dominate max(5,b)+3. This proves Theorem B. In particular all graphs whose modular decomposition prime quotients belong to the stated collections satisfy these bounds. The mechanism also applies to other quotient classes satisfying (2), even with worse k-dependent constants (giving an unbounded binding function by choosing k from the degree threshold).

The closure argument does not assert closure under split compositions or arbitrary 1-joins. Such a composition has only a partial frontier active to external vertices, not a module, and the common missing palette argument fails. Nor does it prove every cw3 graph has allowed modular quotients. Thus the unrestricted width-three question is still open. This is not a separate original-solution count.

[Exact diagnostic](../sims/substitution_domatic_agent40.py), seed 403815: 8,351 weighted/restricted DH cases, 101 multiscale finite-word cases, 250 recursive substitution cases with mixed DH and order<=6 quotients, including 6,178 nonvacuous high-degree target vertices, all PASS. The code imports the earlier cotree and exact rational floating-variable helpers. The modular diagnostic tests the construction directly on generated substitution trees, and the multiscale diagnostic independently checks all scale thresholds; it does not enumerate every possible quotient. Mathematical proof is analytic. Wider priority and independent review remain pending.
