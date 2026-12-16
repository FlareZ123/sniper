# Three-palette frontier: unrestricted local parity, two exact regimes, and robust factors

Agent 16, 2026-12-08. Companion to [arbitrary-core rainbow pendants](rainbow-core-agent16.md) and [mixed-degree capacity](rainbow-mixed-capacity-agent16.md). This is a new proved partial resolution, not a counted original solution. For a finite simple core H attach k(v)>=1 edge-disjoint private triangles at each v. Each triangle must use all three colors. A parity-three solution requires adjacent incidence-count vectors to differ modulo 2; a robust solution requires gcd of their integer differences equal to 1. H_e,H_o denote the subgraphs induced by vertices of even, respectively odd, degree in H. Necessarily both are 4-colorable.

## Exact local table

Use projected parity in V=F_2^2={0,a,b,c}, c=a+b, where the edge colors (markers 0,1 and background 2) contribute a,b,0. Let s be the projected sum of core incidences, p the desired final projected parity, and t_i the nonzero projection of the two ports of private triangle i. Its two private vertices have the other two nonzero projected parities. Thus p=s+sum_i t_i. At an odd-degree hub the private vertices differ in total parity automatically. At an even-degree hub they differ precisely if p=0 or all t_i=p. Consequently the following conditions are necessary AND sufficient:

| Degree parity | Multiplicity | Admissibility of (s,p) |
|---|---|---|
| even | k=1 | p=0 and s!=0, or p!=0 and s=0 |
| even | k even positive | p=0 unrestricted; p!=0 requires s=p |
| even | k odd >=3 | p=0 unrestricted; p!=0 requires s=0 |
| odd | k=1 | p!=s |
| odd | k>=2 | unrestricted |

For p!=0 at an even hub, all ports are forced equal; sum_i t_i is 0 for even k and p for odd k. For all other unrestricted cases, the sum of any number >=2 of nonzero elements can be an arbitrary vector: the assertion for two is a four-element check, and adding a fixed nonzero vector preserves it inductively. After choosing each t_i, the two distinct triangle port colors and the remaining internal color are uniquely determined up to swapping the private vertices. Core edges between the degree layers always differ in total parity. Those within a layer require distinct p. Thus the local table plus a core edge-labeling by 0,a,b and a proper 4-coloring of each layer exactly represents the global parity problem. This does not silently allow c as an edge color.

## Theorem F: all multiplicities >=2 at even hubs

If k(v)>=2 for every even-degree core vertex (odd-degree multiplicities arbitrary positive), a parity-three solution exists iff both H_e,H_o are 4-colorable. Together with the earlier all-odd-multiplicity-at-even-hubs theorem, this leaves only components mixing single-triangle even hubs and positive even multiplicities potentially exceptional.

Proof. Choose a proper 4-coloring p of H_e with its 0-class Z maximum, then its c-class minimum among those. In fact simple local recolorings suffice: add a vertex to Z whenever permitted; then move a c-vertex to a or b whenever permitted. Every nonzero vertex has a Z-neighbor, and every c-vertex has both an a-neighbor and a b-neighbor. The second stage only grows the a,b classes and does not change Z.

For each c-vertex v with even k(v), select one edge to Z and color it b, and one edge to its a-neighbor and color it a. No edge is selected twice; no c-vertex with odd k gets any selected edge. Every a-vertex has received only a-edges and every b-vertex has received none. At each a-vertex or b-vertex whose current sum is wrong, select one edge to Z and give it its own marker, a or b respectively. These edges are still unused and selections at different nonzero vertices are disjoint. The result realizes s=p at all nonzero even-k hubs, s=0 at all nonzero odd-k hubs, with Z unconstrained by the local table (k>=2).

Now solve H_o independently. For each of its components J use nonzero p if it is 3-colorable; otherwise choose a proper 4-coloring. Let W be the zero-colored single-triangle vertices. If |W| is odd, the component uses all four colors, so add one vertex of p=b to W. Then use an ordinary T-join with boundary W, giving its edges marker a. Such a T-join always exists in a connected graph with even |W|: take a rooted spanning tree and include the parent edge precisely if the subtree has odd intersection with W. Each single-triangle vertex has s!=p: the zero vertices get a, the possible extra b-vertex gets a, and the remaining nonzero vertices get 0. Larger bouquets are unconstrained. Give all unselected edges, including edges between H_e and H_o, background. The local table completes the triangles. Necessity follows from the four available projected parities. QED.

## Theorem G: two edge-disjoint spanning trees

For arbitrary positive k(v), the same iff holds provided each nontrivial connected component of H has two edge-disjoint spanning trees. Singletons always work.

Proof. In a component choose proper p on each degree layer. At every even-degree nonzero vertex prescribe s=p for even k and s=0 for odd k. All other vertices have admissible s sets of size 3 or 4 by the local table. If there is any odd-degree vertex, there are at least two by the handshaking lemma, so at least two free s sets. Otherwise the component is Eulerian; a nontrivial simple Eulerian graph admitting two disjoint spanning trees has at least five vertices (for n<=3 insufficient edges; n=4 even degrees at most 2, at most four edges). Permute the most numerous color class to Z, which then has at least two vertices. Thus again there are at least two free sets. The sum of any two subsets of V of size >=3 is V: each translate of one intersects the other. Choose s in the free sets so that the total sum over the component is 0, using this two-set fact (or one unrestricted set). The supports of the two bits have even cardinalities. In the first spanning tree find a T-join for the a-bit, and in the second find a T-join for the b-bit. The two joins are edge-disjoint, hence their union is a valid labeling by 0,a,b. Their core sums are exactly the chosen s. Finish by the local table. QED.

## Exact small-core census

The file sims/parity_bouquet_frontier.py enumerates the connected nonisomorphic graphs in the NetworkX graph atlas through order seven. For each core, it first decides whether both parity-induced graphs are 4-colorable. If so, it enumerates all reachable core sums by starting with the zero word and for each edge adding its a-bit incidence word, its b-bit incidence word, or neither. This is exact by induction on the edges. For each sum word, a backtracking search enumerates the proper layer colorings and accumulates the set of locally feasible multiplicity patterns. The local table reduces all positive multiplicities to exactly three types (1, positive even, odd >=3). The bitmask pruning discards only patterns already found or impossible under a partial assignment.

| n | qualifying cores | qualifying multiplicity patterns | cores excluded by chromatic necessity |
|---|---:|---:|---:|
|1|1|3|0|
|2|1|9|0|
|3|2|54|0|
|4|6|486|0|
|5|20|4860|1|
|6|111|80919|1|
|7|837|1830519|16|

All 1,916,850 patterns on the 978 qualifying cores are feasible; zero counterexamples, 18 cores excluded. This is exact finite evidence, not proof of the unrestricted all-order parity conjecture. The mixed-multiplicity case outside Theorems F/G and the earlier theorem remains open.

## Robust three-color constructions with one pendant triangle per core vertex

Assume H has a proper four-coloring with classes Z,A,B,C (across *all* core edges). The following three sufficient conditions are polynomially recognizable for a fixed four-coloring. They genuinely address robust gcd 1, not only parity.

### Split factor

Suppose there is a subgraph F using only Z-A and Z-B edges, with each z in Z of degree 1 or 2, at most one edge to A and at most one to B. Every center in A or B has degree 0 or 2 in F if its core degree is even, and degree 0,1 or 2 otherwise.

Color the Z-A edges of F with marker 0, Z-B edges with marker 1, and all other core edges with background 2. A z with one selected marker gets that marker and background as ports, and a z with two gets both markers. Its marker counts are (2,0),(0,2), or (2,2). Each A-center with zero/two selected edges gets ports {1,2}, giving (0,1) or (2,1); a center with one gets {0,1}, giving (2,1). B uses the symmetric rule with profiles (1,0) or (1,2). C gets {0,1}, profile (1,1).

All cross-class marker differences have gcd 1 (indeed a unit coordinate). All private edges have a unit marker difference except a possible edge at a center with one selected edge, whose marker gcd can be 2; the total degree difference on that edge is its odd core degree, so the full gcd is 1. Private-private edges have unit differences since the two port colors differ. Therefore all edges are robust.

### Single-support alternating factor

Suppose instead F uses only Z-B edges, every z has degree 1 or 2, and each B-center has degree 0 or 2 if its core degree is even, or 0,1,2 otherwise. The factor components are alternating paths, cycles, and isolated centers. In every cycle delete the two edges at one center; all Z-vertices still have degree >=1. At each degree-one center with a degree-two Z-neighbor, delete that edge. The resulting nontrivial components are either single edges with an odd-degree center, or paths with both endpoints in Z and all centers degree two. In a long path alternately assign its centers marker 0 and marker 1, using that marker on both incident selected edges. Then any internal z sees both markers. Use marker 1 on each singleton selected edge. Everything else is background. Choose ports at Z as above; B uses {0,2} except singleton centers with {0,1}. Their profiles are (1,0),(1,2),(3,0). A and C have profiles (0,1),(1,1).

All cross-class marker gcds are 1: the only new profile (3,0) is at gcd 1 from (0,2) (gcd(3,2)), has a unit difference from all other Z profiles, and a unit second-coordinate difference from A,C. Its private vertices both have marker 1 once. All other checks are as before. This strictly extends the disjoint two-edge pair-cover construction for fixed classes: in K_{3,3,3,3} remove the perfect matching (0,3),(1,4),(2,5),(6,9),(7,10),(8,11), numbering the four parts consecutively. Every core degree is eight, and the displayed four classes all have odd cardinality, so a disjoint pair cover is impossible with these classes. Use Z=first part, B=second; the alternating path 1-3-2-4-0 covers all Z. The graph remains 4-chromatic (e.g. 0,4,6,10 form K4). This gives a robust three-color solution.

### Long-path factor

Allow F on any edges within H[Z union A union B]. Require each z degree 1, A-centers degree 0 or 2, B-centers degree 0 or 2 if their core degree is even or 0,1,2 otherwise. Use marker 1 on all its edges, background elsewhere. Z receives ports {1,2}, profile (0,2). A also gets {1,2}, profile (0,1) or (0,3). B has {0,2} for degree 0/2 in F, {0,1} for degree 1, giving (1,0) or (1,2). C gets {0,1}. Cross-class marker differences again have gcd 1 and private comparisons have unit marker differences except the odd-degree singleton B case already handled. This is a separate condition, allowing arbitrarily long selected paths through both center classes.

### Polynomial recognition for a fixed proper four-coloring

Here are explicit reductions of all three factor conditions to ordinary maximum-weight matching. For each allowed original edge uv make two half-nodes e_u,e_v joined by an edge. Both must be saturated. Connect e_u to the allowed slots at u and e_v to those at v. If the halves are matched together the original edge is absent; otherwise both are externally matched and the original edge is selected exactly once. At a 0/2 center put two required slots joined by an edge. At a 0/1/2 center put two optional slots. At a degree-one Z vertex put one required slot; for degree 1/2 in the single-support architecture put one required and one optional slot with no edge between them. For a split-factor Z vertex put two required slots, one for each center class, and one optional dummy adjacent to both slots. Both slots can be saturated iff at least one original edge is selected and at most one from each center class. There are no other slot edges. This exhausts the degree cases. Give each matching edge weight equal to its number of required endpoints. Existence of a matching of weight equal to the total number of required vertices is exactly factor feasibility. The construction is polynomial in |V|+|E|, and maximum-weight matching is polynomial. It does not claim polynomial recognition when the four-coloring is unknown.

## Reproducibility and boundary

Lean file sims/RainbowThree16.lean: ten named kernel checks pass, using only propext, Quot.sound or no axioms. The list-XOR local table for arbitrary k, the two free sets lemma, and the finite core/private profile gcd checks are formalized. The graph-theoretic constructions and matching reduction are analytic. No claim of end-to-end formalization of graph assembly.

Python file sims/rainbow_three_agent16.py: randomized constructive diagnostics with seed 161603. 1500 instances of Theorem F (297875 literal expanded edges), 1176 instances of Theorem G (249396 edges), 925 split, 556 single-support, 867 long-path factor successes (124674 edges); 1623 independent brute-force factor-versus-matching comparisons; explicit odd-class witness (84 edges). Total 672029 literal comparisons. NetworkX graph atlas and matching are external dependencies for diagnostics, not hypotheses of the proofs.

These extend the three-palette frontier; unrestricted parity for all multiplicities and unrestricted robust three-colorability are still not settled here. No sourced original problem count increase. Independent review and priority check pending.