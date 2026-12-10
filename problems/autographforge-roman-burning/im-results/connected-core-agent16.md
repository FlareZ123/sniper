# Sharp connected-domination reductions and asymptotic burning bounds

Agent 16, 2026-12-10. Companion theorem to the [Roman burning candidates](roman-burning-agent16.md). No new original-problem count. All graphs below are finite, simple, undirected, connected and have at least two vertices. Write gamma_c for connected domination (minimum order of a nonempty connected dominating induced subgraph), gamma_R for Roman domination and gamma_dR for double Roman domination.

## Theorems

1. If a minimum Roman labeling minimizes the number s of 1-labels among minimum-weight labelings, and has a vertices labeled 2, then gamma_c ≤ 3a+s−2. In particular gamma_c ≤ floor(3 gamma_R/2)−2.
2. gamma_c ≤ gamma_dR−2.
3. For any connected dominating induced subgraph H, b(G) ≤ b(H)+1. Combining 1–2 with Norin–Turcotte's asymptotic burning theorem (JCTB 168 (2024), 208–235, DOI 10.1016/j.jctb.2024.05.003, [arXiv:2207.04035](https://arxiv.org/abs/2207.04035)) yields uniform, sharp asymptotic upper bounds:
   
   b(G) ≤ (sqrt(3/2)+o(1)) sqrt(gamma_R(G)),
   
   b(G) ≤ (1+o(1)) sqrt(gamma_dR(G)).
   
   Here each o(1) tends uniformly to 0 as the respective domination invariant tends to infinity. Paths attain both constants. Explicit nonasymptotic consequences of Bastide et al., *Improved Pyrotechnics*, EJC 30(4) (2023), #P4.2, [DOI 10.37236/11113](https://doi.org/10.37236/11113), are
   b(G) ≤ ceil(sqrt(4(floor(3 gamma_R/2)−2)/3))+2 and
   b(G) ≤ ceil(sqrt(4(gamma_dR−2)/3))+2.
   These use the conservative published general bound ceil(sqrt(4n/3))+1 for connected graphs.

## Proof of theorem 1

Let D be the 2-labeled vertices, S the 1-labeled vertices and Z the 0-labeled vertices of the chosen minimum Roman function. S is independent: adjacent 1-labels could be replaced by a 2 and a 0 without increasing weight or invalidating any old zero, and this decreases s. No member of S is adjacent to D, since otherwise changing its 1 to 0 decreases weight. D is nonempty: otherwise every vertex is labeled 1, and an edge allows the same 2,0 improvement (the graph is connected and nontrivial). Every s in S has a zero neighbor, and every zero is adjacent to D.

Assign each zero to one of its neighboring vertices in D. Partition V(G) into connected star cells indexed by D, each consisting of its center and its assigned zeros, and singleton cells indexed by S. The adjacency quotient is connected, and there are no edges between singleton cells. Choose a spanning tree of the quotient. Repeatedly delete leaves indexed by S; the remaining tree contains all a vertices indexed by D and some s'≤s retained singleton nodes. Every retained singleton has degree at least two, and no edge joins two singletons. Thus at least 2s' of the e=a+s'−1 tree edges are incident to a singleton.

Construct a connected subgraph of G: include every D vertex, every retained singleton, and for each remaining tree edge choose an original edge crossing the corresponding cells and include its endpoints. Inside each D-cell the selected vertices are joined by its star edges. A tree edge can cost at most two new zero vertices, or at most one if incident to a singleton. The total zero count z is at most 2e−2s'=2a−2. The resulting connected core has at most 3a+s'−2 vertices. Every zero is already dominated by D, and every retained singleton lies in the core. For each discarded singleton choose one of its zero neighbors and add it if not already present; this addition preserves connectivity because that zero is adjacent to D. This uses at most s−s' additional vertices and dominates all discarded singletons. Therefore the induced subgraph on the core is connected and dominating, of order at most 3a+s−2 ≤ floor(3(2a+s)/2)−2.

## Proof of theorem 2

Take a minimum double Roman function with no 1-labels; elimination of 1-labels is proved in the [affirmative companion](roman-burning-agent16.md). Let A be the 3-vertices and B the 2-vertices, of cardinalities a and c. The support P=A∪B is nonempty and dominates G.

Form a graph K on P by joining distinct positive vertices at G-distance at most two. Let its q connected components have positive sets P_i, with q_D components containing a 3 and q_F=q−q_D free of 3. Every zero has at least one positive neighbor. All its positive neighbors belong to a single P_i (distance two through the zero); assign it to that component's block. Each block is connected: the length-one or length-two paths witnessing the K-component's connectivity remain in the block, since a positive midpoint belongs to the same component, and a zero midpoint is assigned to it. Every zero in the block is adjacent to the component. The quotient on these blocks is connected. Every edge between blocks has zero endpoints, since any positive endpoint and a positive neighbor of the other endpoint would be at distance at most two.

Choose a spanning tree of the block quotient and select one original cross edge per tree edge. Root the tree at a component containing a 3 if a≥1; otherwise choose an arbitrary root. For each nonroot 3-free block, its endpoint x of the cross edge to its parent is a zero with two distinct 2-neighbors in P_i. Their K-edge can be included in a spanning tree of K[P_i] (any edge in a connected graph extends to a spanning tree). Realize that edge by the length-two path through x. Realize every other edge of the component's spanning tree by a path of length at most two in the block. The internal realization of all component trees uses at most a+c−q distinct zero vertices and already includes the designated x for every nonroot 3-free block. Add the chosen cross-edge endpoints not yet present. The union is connected and contains every positive, so it dominates G.

If a≥1, the root contains a 3, hence all q_F 3-free components save a distinct extra zero endpoint. At most 2(q−1)−q_F further zero vertices are needed. The total core order is at most
   (a+c)+(a+c−q)+2(q−1)−q_F
   = 2a+2c+q_D−2 ≤ 3a+2c−2,
as q_D≤a.

If a=0 and q≥2, every block has an incident quotient tree edge, including the root. Designate one endpoint of a root cross edge in the root in the same way, using a tree edge between its two positive neighbors through it. Thus one distinct endpoint in each of the q blocks is already included, and the total order is at most c+(c−q)+2(q−1)−q=2c−2.

If a=0 and q=1, c≥2 because each zero requires two positive neighbors and the graph is nontrivial. The single K-spanning tree uses at most c−1 zero midpoints. If it uses at most c−2 distinct zeros, its core has order ≤2c−2. Otherwise every tree edge is realized by a length-two path through a different zero: the resulting subgraph is literally the one-subdivision of the tree. Delete a leaf positive vertex from this subgraph, leaving its adjacent zero in the core. The core stays connected, the deleted vertex is dominated by that adjacent zero, and every original zero still has a retained positive neighbor because it had at least two distinct positive neighbors. All other positives remain. Thus the trimmed core has order 2c−2 and dominates G.

These cases prove gamma_c≤3a+2c−2=gamma_dR−2.

## Proof of theorem 3 and optimality

If H is a connected dominating induced subgraph, every G-vertex is within G-distance one of H. Any ball cover of H of length k can be mapped to G, using the same centers at radii increased by one. Any vertex is now covered by concatenating its edge to H with a path from the appropriate center within H. Fill radius zero arbitrarily. This proves b(G)≤b(H)+1. More generally, if H is an r-dominating subgraph, the same proof gives b(G)≤b(H)+r; it even works for any edge-preserving map of H into G with r-dominating image.

The cited Norin–Turcotte theorem applies uniformly to every connected graph of order N. For each epsilon>0 the inequality b(H)≤(1+epsilon)sqrt(N) holds for all sufficiently large N. If the chosen core order is bounded, its burning number is bounded by its order; this is negligible as the ambient invariant tends to infinity. Otherwise use the displayed core bounds and divide by the square root of the respective invariant. The +1 term is negligible. The explicit Bastide bounds follow similarly.

For sharpness let P_n be a path. A radius-r ball contains at most 2r+1 vertices, so a k-cover requires n≤sum_{r=0}^{k−1}(2r+1)=k². Conversely partition the path into successive blocks of lengths at most 1,3,...,2k−1 and center each nonempty block, giving b(P_n)=ceil(sqrt(n)). Roman labels satisfy n≤3a+s≤(3/2)(2a+s), because each 2 covers itself and at most two zeros, and each 1 accounts only for itself. Repeating the block 0,2,0 with a residual one or two vertices labeled appropriately gives gamma_R(P_n)=ceil(2n/3). For double Roman without 1-labels, at most 2a zeros have a 3-neighbor. The remaining zeros each have at least two distinct 2-neighbors, while each 2-vertex has at most two zero neighbors; double-counting gives at most c remaining zeros. Thus n≤3a+2c. Repeating 0,3,0 and assigning a residual 1-vertex block label 2 or a residual 2-vertex block labels 3,0 gives gamma_dR(P_n)≤n+1. Therefore gamma_dR(P_n)=n+O(1). The asymptotic constants are exactly attained as limits. Also the connected domination number of P_n for n≥3 is n−2 (every internal vertex is needed in a connected dominating set); for n divisible by three, gamma_R=2n/3 and gamma_dR=n. Hence both connected-domination bounds have optimal constants and additive −2.

## Prior results, verification, limitations

The classical Duchet–Meyniel bound gamma_c≤3 gamma−2 (1982), the total-domination bound gamma_c≤2 gamma_t−2 (Favaron–Kratsch 1991), and the recent k-component extension of Haynes–Henning (Discrete Math. 349(3) (2026), 114884, DOI 10.1016/j.disc.2025.114884) motivate the connected-core argument. They do not directly give the sharper Roman weighted bounds from the ordinary support size. The above is a new derivation relative to the dossier, not an asserted priority clearance; a focused search located these connected-domination results and the burning theorems, no explicit identical weighted result.

[CoreLift16.lean](../sims/CoreLift16.lean), exact Git blob ef8181ce62c1aa63de4bb4b4e688bd2f20362f34, imports the pinned RomanBurning16.lean. Run in sims/:
    lean --error=hasSorry -DwarningAsError=true -o RomanBurning16.olean RomanBurning16.lean
    LEAN_PATH=. lean --error=hasSorry -DwarningAsError=true CoreLift16.lean
Nine named axiom reports PASS, only propext and Quot.sound. The formal theorem maps every bounded walk and lifts arbitrary burning covers under an edge-preserving map with r-dominating image, not just numerical bounds. The integer budgets for both spanning-tree constructions, the root saving and leaf trim are kernel-checked. The quotient/spanning-tree constructions, sharp path arguments, cited general burning theorems and geometric/process bridges remain analytic, not fully formalized. Independent review pending. This is a companion theorem, not an extra original conjecture record.
