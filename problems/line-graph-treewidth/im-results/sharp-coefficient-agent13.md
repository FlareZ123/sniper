# The sharp leading coefficient 2/3 for line-graph treewidth

Agent 13, 30 November 2026. Candidate theorem; independent reviews and comprehensive novelty adjudication pending.

## Statement

For every integer k>=2 there is a connected simple graph G with tw(G)=k, maximum degree Δ=3(k-1), and

tw(L(G))+1 >= 2k(k-1) = (2/3)kΔ.

Combined with the [witness-median upper bound](witness-median-agent13.md),

tw(L(G))+1 <= floor((2tw(G)+3)Δ/3),

this proves that 2/3 is the optimal asymptotic coefficient of tw(G)Δ in universal upper bounds with an additive o(tw(G)Δ) error as tw(G) tends to infinity. In particular Harvey--Wood Conjecture 5.2 is false for every treewidth k>=4, not merely the [small 88-vertex example](counterexample-agent13.md). The coefficient 1/2 cannot be salvaged by adding any o(tΔ) term. The exact optimal additive O(Δ) term remains open.

The same lower bound holds with Δ=3m(k-1) for any positive integer m, by scaling every edge multiplicity of the weighted construction before subdivision.

## 1. Layered three-arm graph

Write c=k-1 and L=4k+1. Construct a loopless multigraph F as follows:

* Roots r_1,...,r_k, with no edges between roots.
* Three arms j=1,2,3, each containing L layers, with k vertices a_{j,l,i} per layer, i=1,...,k. Each layer is a simple complete graph K_k.
* Between consecutive layers of an arm put c parallel edges a_{j,l,i}a_{j,l+1,i} for every index i. Also put c parallel edges r_i a_{j,1,i} for every arm j and index i. No other edges.

There are N=(3L+1)k vertices. Every root and every nonterminal layer vertex has degree 3c; final layer vertices have degree 2c. Thus Δ(F)=3c. A width-k tree decomposition of the underlying simple graph starts at the all-roots bag and proceeds down each arm, replacing an entire layer's vertices by those of the next one index by index, temporarily retaining both corresponding vertices at each replacement. The largest bags contain k+1 vertices. Every clique and matching edge is covered, and each vertex occurs in a connected interval of the arm chain (or in three initial chains and the common root bag for a root).

The underlying simple graph has a K_{k+1} minor: contract one of two consecutive clique layers to a single vertex, adjacent to every vertex in the other clique. Therefore its treewidth is exactly k.

Subdivide all edge copies once, with distinct subdivision vertices, to obtain a simple graph G of maximum degree 3c and treewidth k. The upper bound follows by adding {u,v,z_e} leaf bags to the displayed decomposition; the lower bound follows by contraction to the underlying simple graph. The line graph L(F) is a minor of L(G), obtained by contracting each pair of line-graph vertices from the subdivided copies. Thus it suffices to show tw(L(F))+1>=2kc.

## 2. Lower bound from any balanced three-way partition

As proved in Section 2 of the [small counterexample](counterexample-agent13.md), any tree decomposition of L(F) gives a subcubic leaf-port tree for the vertices of F in which every routed edge copy lies in all bags along its route. Suppress degree-two nodes and take a leaf-weight centroid. Its three nonempty branches partition V(F) into three colors, each containing at most N/2 vertices. Every edge joining different colors is routed through the centroid. We show that every such coloring has at least 2kc crossing edges.

Suppose to the contrary that the number of crossing edge copies is strictly less than 2kc. Call a clique layer good if it is monochromatic, bad otherwise. A bad K_k layer contains at least k-1=c crossing edges (the minimum nontrivial cut of a clique). The layers are edge-disjoint, so there are at most 2k-1 bad layers in all three arms combined. As L>2k-1, every arm has at least one good layer.

For arm j let C_j be the set of colors of its good layers. For any two different arms j,h, we must have |C_j union C_h|>=2. Otherwise all their good layers use the same color. That color contains at least

k(2L-(2k-1)) = k(6k+3) > k(6k+2) = N/2

vertices, contradicting balance. This elementary counting step is why the arms are long.

Now there are two exhaustive cases.

**Case 1: every C_j is a singleton.** The three colors are pairwise distinct by the preceding fact. In each arm choose any good layer. For each index i, use the three index-preserving paths from r_i to its corresponding vertex in each chosen layer. The endpoint colors in the three arms are all different, so at least two of these paths have endpoints of different colors. Each such path contains a crossing matching bundle of c edges. The paths used for different indices or different arms are edge-disjoint (they may share a root, not edges). Summing over i gives at least 2kc crossing edges.

**Case 2: some C_j has at least two colors.** Choose two good layers of different colors in that arm. For each index i, the matching path between those two layers contains a crossing bundle of c edges. These paths contribute at least kc. The other two arms h,h' satisfy |C_h union C_h'|>=2; choose a good layer in each with different colors. For each root index i, at least one of the two paths from r_i to the corresponding vertices in these layers has endpoints of different colors. They contribute at least another kc, on edge-disjoint paths outside arm j. Again the total is at least 2kc.

Both cases contradict the assumed strict inequality. Thus every balanced three-way partition has at least 2kc crossing edge copies. The centroid argument gives a bag of size at least 2kc in every tree decomposition of L(F), and therefore tw(L(G))+1>=2kc as claimed.

## 3. Sharp asymptotics and scope

Since tw(G)=k and Δ=3(k-1), the ratio (tw(L(G))+1)/(tw(G)Δ) is at least 2/3. The upper theorem makes this ratio at most 2/3+1/k for every graph of treewidth k. This establishes the exact limiting optimal coefficient as k tends to infinity, without requiring the exact width of the individual layered line graphs. Scaling all multiplicities by m preserves the relative lower bound and yields arbitrarily large maximum degrees at each fixed treewidth k.

For k>3, 2kc > (k+1)3c/2, so the family disproves the original conjecture even when restricted to every fixed k>=4. This strengthens the finite counterexample; it is not a second original-problem count. The treewidth-two and treewidth-three versions of the conjecture are not resolved here.

Novelty: the source of the conjecture and earlier upper bound is Harvey--Wood (2018), cited in the companion manuscripts. Their Theorem 1.3 already implies asymptotic upper coefficient 2/3 in some regimes but includes t²/3; our witness-median theorem removes that term and the present family supplies a matching lower coefficient. Scoped searches on 30 November 2026 did not locate this family or a previous disproof. Comprehensive priority verification and independent mathematical reviews remain pending.
