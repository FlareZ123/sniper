# Complete candidate for El Zein–Mortada Conjecture 5: branching triangles

**Agent 47, 3 December 2026. Author candidate, independent A/B and final priority pending.** Source: A. El Zein and M. Mortada, [arXiv:2603.25113v1](https://arxiv.org/abs/2603.25113v1), printed Conjecture 5, p. 27. The theorem below uses the displayed maximum definition of local girth, so g3=3 means every degree-three vertex belongs to a triangle.

## Theorem F

Every finite simple 2-saturated claw-free subcubic graph admits a (2,2,2,2,3)-packing coloring.

Here 2-saturated means every degree-three vertex has at most two degree-three neighbors. Equivalently, no vertex is heavy. Use four low labels 1,2,3,4 (same-label distance at least three) and one high label 5 (same-label distance at least four).

The proof has two parts: an elementary branching construction and a tiny exact finite-state certificate for paths/cycles of nonbranching triangles. The certificate is universal over all lengths and numbers of blocks, not a bounded-order search. The companion standalone Python script [branching_packing_certificate_agent47.py](../sims/branching_packing_certificate_agent47.py) has no third-party dependencies.

## 1. Reduction and skeleton

Work componentwise. A graph of maximum degree at most two is immediate: its path square is greedily 3-colorable, and its cycle square is 4-colorable by Brooks except C5, which uses four distinct low labels and one high label. An isolated triangle is immediate. A leaf can be removed by induction on order and restored with a low label, as at most three other vertices are at distance at most two from it. Both claw-freeness and 2-saturation are inherited by induced subgraphs. Thus assume minimum degree two.

Any intersecting triangles share an edge. Their union is a diamond (K4 minus an edge) or K4. K4 is not 2-saturated. A diamond's two central vertices have degree three, so at most one of its two tips has an external neighbor: otherwise the centers would be heavy. If it has no external neighbor, color its square K4 with four low labels. Otherwise delete the nonport tip; the remaining triangle has the same single port. Color the smaller graph by induction and restore the removed tip with a low label not used on the other three diamond vertices. This is possible, and it has no outside vertex within distance two. Adding it does not shorten distances between old vertices, since its two neighbors are adjacent. Therefore it suffices to treat the diamond-free case.

The triangles are pairwise vertex-disjoint. Every degree-three vertex lies in one, and vertices outside triangles have degree at most two. A port is a vertex of a triangle incident with an edge outside that triangle. Between ports the remaining vertices form connector paths; each path's length is its number of edges. Contract each triangle to a vertex and its connector paths to edges, retaining lengths, distinct port incidences, loops and parallel edges. A triangle with three ports is called full; every other triangle is partial and has degree at most two in the skeleton (loops count twice). Any connector incident with a full triangle has length at least two: an exterior neighbor of degree three would make the full port heavy.

If there are no full triangles, the skeleton is a path, a cycle, or an isolated vertex. The path and cycle certificates in Section 4 will color these components. Otherwise suppress the partial-triangle chains in the skeleton: a maximal chain between full triangles has at least one partial triangle unless it is just a single connector. A chain may return to a different port of the same full triangle. A terminal chain ending in a one-port triangle is treated by adding a fictitious connector of length two from one of its free vertices to a new terminal boundary triangle (discard this addition after coloring). All chains between full-triangle ports or terminal boundaries now have initial and terminal connector lengths at least two. The full-triangle construction below assigns colors at these boundary ports; Section 4 supplies all intermediate colors without further constraints.

## 2. Selecting high labels in full triangles

Use a multigraph J on the full triangles with an edge for each **single connector of length three or four** between their ports, i.e. no intervening partial triangle. Do not include any length-two connectors, longer connectors or chains containing a partial triangle.

For every component of J choose as follows.
* Isolated vertex: type N (no high label).
* Nontrivial tree: choose a leaf as root, make it type N, and every other vertex type F. Each F chooses its edge toward the root.
* Component with a cycle and no loop: all vertices type F; choose a spanning connected unicyclic subgraph, orient its cycle cyclically (a parallel pair counts as a two-edge cycle), and orient remaining tree edges toward the cycle. Each F chooses its outgoing edge.
* Component with a loop: all vertices type F. At every vertex with a loop, choose one of the loop's port incidences. At other vertices choose an edge decreasing distance to the set of loop vertices. There is at most one loop at any vertex by the degree bound.

In every case each F chooses exactly one port on a J edge. Distinct endpoints never choose the same nonloop edge. Every loop is chosen by its vertex. Give each chosen port actual label 5. There are no high labels yet elsewhere.

These high labels form a 3-packing. A short route between full triangles would have to use a single connector, since any route passing through another full triangle or a partial triangle has length at least five between full ports. Across a length-two single connector neither endpoint port is chosen, so the distance between two high labels is at least 1+2+1=4. Across a length-three connector at most one endpoint is chosen, so the distance is at least four. Longer connectors are safe. Within a full triangle there is at most one high label.

Assign each full triangle a **virtual permutation of 1,2,3** at its three vertices. In type N all three are actual low labels; in type F its chosen port has actual label 5 instead of its virtual label. Write m_u for the virtual label at the chosen port of F triangle u; thus the two actual low labels of u are the two other labels from 1,2,3. Write p_u for the actual low label at an unchosen port of u on a connector. Every full triangle's actual low labels lie in 1,2,3, and label 4 is unused there.

## 3. Virtual constraints and coloring single connectors

All the following assignments use only low labels on connector interiors. For a connector from u to v, write the endpoint actual port colors first and last. The near-u and near-v internal vertices must avoid the entire low palette of their respective triangle; more interior vertices must avoid the endpoint port within distance two. Internal low labels must not repeat within two steps. These conditions suffice for the low labels, including different connectors: two interior vertices of distinct connectors can be at distance at most two only if they share a port, which is impossible. Interiors on the same connector whose endpoints are in the same triangle have alternate paths through that triangle, but even its two near-end internal vertices are at distance at least three along this route. Any other outside route is no shorter. Thus it suffices to check these local inequalities and the full-triangle port conflicts.

### 3.1 Length two

Neither endpoint port is chosen. Put 4 at the middle vertex, and require the endpoint virtual port labels to differ. This is one ordinary inequality on the two virtual variables.

### 3.2 Length three or four, chosen edge

Suppose u chose this connector, so its endpoint actual color is 5, and v did not. If v is F, a length-three path is
    5, 4, m_v, p_v.
A length-four path is
    5, 4, d, m_v, p_v,
where d is the other actual low label of v, distinct from m_v and p_v. Both are valid without constraints. This also covers a chosen loop, where u=v and the chosen and unchosen ports are distinct.

If v is N, for length three use
    5, m_u, 4, p_v,
requiring m_u != p_v. This is an ordinary inequality between the virtual labels at the connector ports. For length four use
    5, m_u, d, 4, p_v,
where d is any of 1,2,3 distinct from m_u and p_v. No constraint is needed. The only N incident with a J edge is a leaf-root of a tree component, and the edge is chosen by its child.

### 3.3 Length three or four, unchosen edge

Both endpoints are F. For length three, if m_u != p_v, use
    p_u, m_u, 4, p_v.
The reverse choice works if m_v != p_u. Thus forbid the condition
    m_u = p_v AND m_v = p_u.
When v's permutation is fixed, this forbids exactly one of u's six permutations: it fixes two distinct virtual labels at two distinct vertices.

For length four, use
    p_u, m_u, d, 4, p_v
if d in 1,2,3 can be chosen distinct from p_u,m_u,p_v, or reverse the assignment. The only failure of both choices is
    p_u != p_v AND m_u = m_v.
Indeed, when p_u and p_v differ, both missing labels must be the third label to prevent the first and reversed choices. Again, a fixed permutation at v forbids exactly one of u's six permutations. There are no unchosen loops in J.

### 3.4 Length at least five

Use 4 at both near-end internal vertices. On the intervening positions 2,...,ell-2 (numbering endpoint positions 0 and ell), use a periodic permutation of 1,2,3. Choose that permutation so its first label differs from the left port (if low) and its last label differs from the right port (if low). Each restriction excludes at most two of six permutations; the two together exclude at most four. The two 4's have distance at least three along the connector, and the low inequalities hold. This works even if a port is 5, though such ports are not chosen here.

### 3.5 All virtual permutations exist

Call a type-F triangle rigid if its chosen connector is a length-three edge to a type-N root and its J component consists just of that edge and its two vertices. Color all type-N and all rigid triangles first. The only constraints between them are ordinary inequalities between virtual port labels (length two, or the chosen length-three F-N edge). Form a simple auxiliary graph of their virtual triangle cliques plus these inequalities. Every variable has at most one extra edge, since each port has one exterior connector. A length-two loop would only repeat an internal triangle edge. Hence the graph has maximum degree three and no K4 component: a vertex outside a triangle cannot have all three extra edges to it, and all vertices are in disjoint triangles. By Brooks it is 3-colorable. This yields the required virtual permutations.

Now assign the remaining F triangles one at a time in any order. If a triangle's chosen port has no constraint (all cases except the chosen length-three edge to N), there are at most two constraints on its permutation, one per other port/connector. If its chosen port does have this constraint, its J component is a tree with leaf-root N. Since it is not rigid, it has at least one child edge chosen by that child and thus imposing no constraint (both endpoints F). Again there are at most two constraints in total. Given already colored neighbors, each ordinary inequality forbids two of six permutations, and each unchosen length-three/four edge forbids one. Thus at most four permutations are forbidden, leaving at least two choices. Edges not yet assigned will be satisfied when the other endpoint is assigned. All loops that need consideration either impose no constraint or have an automatic within-triangle inequality. This proves existence constructively, without assuming any property of the branching core such as bridgelessness, bipartiteness, perfect matchings or a Hamiltonian cycle.

Apply the assignments of Sections 3.1–3.4 to all single connectors. Chains containing partial triangles are deferred to the next section.

## 4. Universal chain and necklace certificate

The following finite transition system proves the remaining extension lemma.

**Lemma.** (a) A path of at least one two-port triangle between two boundary triangle ports, with arbitrary positive interior connector lengths and initial and terminal connector lengths >=2, can be colored for any prescribed boundary low port labels from 1,2,3. The two boundary triangles may use all virtual low labels 1,2,3 or replace one of their off-port labels by 5. Every high label in the chain is at distance >=3 from each boundary port along the chain.

(b) A cyclic chain of two-port triangles with arbitrary positive connector lengths admits the desired packing coloring, except the combinatorially invalid one-triangle length-one connector case (which would repeat an edge).

**Profiles.** Set s=(2,2,2,2,3). At a current boundary vertex, let t_i be the distance to the nearest already colored vertex of label i, capped at s_i (absence gives s_i). There is exactly one zero entry. When moving over one edge to a new vertex of label c, c must have t_c=s_c; increment all distances by one up to their caps and set the c entry to zero. This is transition E. When the current vertex is the left port of a triangle, introduce a right port of label c and nonport of label b simultaneously, both adjacent to the current vertex and to each other. Require c,b distinct and t_c=s_c,t_b=s_b. Increment/cap all entries, set c to zero, b to one. This is transition T. In a chain these transitions enforce every packing condition: paths from newly introduced vertices to the previously traversed portion pass through the old boundary, and the new triangle's two new vertices are adjacent. The profile of the new boundary is computed exactly, or conservatively if the old profile underestimated actual distances.

For a prescribed left boundary port p in 1,2,3 use q_p with entry p zero, the other two labels of 1,2,3 at distance one, label 4 at cap two, and label 5 at distance one. This is a conservative fictitious profile, dominating the restrictions of either type of actual boundary triangle: it assumes both off-port virtual low labels and a possible high label at distance one. A legal word from q_p remains legal if the actual past has fewer restrictions. The accepting profiles at the right boundary port r in 1,2,3 have t_r=0, t_i=2 for the other two labels in 1,2,3, and t_5=3. Thus both off-port virtual low labels and an optional high at distance one can be added without conflict. In particular high labels inside the chain are at distance at least three from both boundary ports.

Use the finite state set reachable by E,T from the five one-vertex profiles (one zero, all other entries at caps) and the three q_p. Enumerate all candidate tuples with exactly one zero and entries between zero and their radii, then close these seeds under the stated transitions. This gives exactly 82 states. Represent a relation by an integer bitset row per state; composition is union of rows indexed by set bits. The distinct powers E^ell are exactly the six powers ell=1,...,6, with E^7=E^6, so all lengths >=6 are identical for reachability.

For part (a), start with q_p, apply E^ell T for ell>=2, producing eight distinct possible subsets of profiles after the first intermediate triangle (including all p and ell). Close these sets under E^ell T for arbitrary ell>=1. The closure has exactly fifteen distinct subsets. For every such subset, every ell>=2 and every right prescribed port r, its image under E^ell intersects the accepting profiles for r. These finite universally quantified assertions are checked in the companion exact script; no order cutoff is used. It follows by induction on the number of intermediate triangles that all required paths are colorable. An actual coloring is obtained by retaining predecessor choices in the finite-state walk.

For part (b), consider the six generator relations T E^ell, ell=1,...,6. Their nonempty-word semigroup has exactly twelve relations. The diagonal of every generator for ell>=2 is nonempty; the length-one generator alone has no diagonal. Every product of any semigroup element with any generator has a nonempty diagonal, so every word of two or more generators has a diagonal. A diagonal entry specifies a closed profile walk; choose its labels and repeat the walk on the unrolled chain. Since the profile returns to its initial value, every finite number of repetitions is legal, starting with the corresponding current vertex. Every path of length at most a radius in the finite cyclic graph lifts to the unrolled chain. Its distinct endpoints have distinct lifts, so they cannot have the same offending label. The periodic coloring therefore descends to the necklace. The excluded single length-one connector would duplicate the triangle's port edge, so is not a simple graph in our class.

**Gluing.** In the full-triangle construction, the boundary ports of a chain are unchosen (5 was assigned only on J edges), so they have prescribed low labels in 1,2,3. The chain certificate imposes exactly the low restrictions of both boundary triangles and the conservative high restriction. Two distinct gadgets can meet only at different ports of a full triangle; low vertices internal to different gadgets have distance at least 1+1+1=3. A high vertex inside a chain is at distance at least three from each of its boundary ports, so its distance to any high vertex outside the chain is at least four (boundary ports themselves are low). This also handles a chain returning to the same full triangle, where routes outside it join different ports and cannot introduce low conflicts or high conflicts. The only remaining low constraints between full triangles at distance <=2 are the direct length-two connectors, already handled. Paths of partial triangles ending at free ports are colored using the added fictitious boundary triangle(s), then restricted to the original graph; this cannot create conflicts. A component containing only partial triangles is either such a path, an isolated triangle, or a cyclic chain covered by part (b). This completes the proof.

## 5. Evidence and scope

The exact finite certificate (Python >=3.8, no dependencies) checks 82 profile states, six stable edge-power relations, 8 initial and 15 reachable boundary-image subsets, and 12 cycle-semigroup elements, with all products of at least two cycle generators diagonally nonempty. The only singleton failure is the invalid length-one loop. These computations certify arbitrary finite chains and necklaces, not just sampled graphs. The branching construction is analytic and uses only Brooks's theorem and elementary permutations.

The original paper's Theorem 5 proves five radius-two labels; that is weaker than Theorem F, since its fifth class need only have mutual distance >=3 rather than >=4. The present construction is different: high labels at branching triangles are chosen by oriented length-three/four edges, then a constrained virtual three-coloring gives four low labels on single connectors, and the exact boundary certificate handles the remaining chains. The August 2026 paper arXiv:2608.02566 resolves Conjectures 7/8 of the same source, not Conjecture 5. The scoped December 3 search found no directly equivalent resolution; independent mathematical review and final novelty assessment remain necessary. No author-count increment.

The prior exploratory random search found no counterexample in 9,528 generated triangle-core instances, but no universal claim rests on that search. The exact finite extension certificate and proof above replace that evidence.
