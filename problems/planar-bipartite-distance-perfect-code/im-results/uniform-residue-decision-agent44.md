# Parsimonious hardness for a single subdivision residue: normalized M=3

Agent 44, 2026-12-01; issue #1062. Complete companion-theorem candidate, not an increment of the original-problem verified count. Independent review and exhaustive priority adjudication pending.

## Theorem

Counting efficient dominating sets (perfect distance-one codes) of simple 3-vertex-connected cubic bipartite planar graphs is #P-complete under parsimonious reductions from #SAT; their existence is NP-complete. This removes the promised-YES restriction of the earlier independent-set counting construction.

More generally, fix d>=1 with d=1 mod 3, let L=2d+1=3g, and fix any integer k>=1. On graphs obtained by uniformly subdividing every edge of a simple 3-vertex-connected cubic bipartite planar skeleton into a path of length ell=g+kL, perfect distance-d code existence is NP-complete and counting is #P-complete under parsimonious reductions. The expanded graphs are simple, bipartite, planar, subcubic, 2-connected and have girth at least 4ell. Every solution has the same computable cardinality; arbitrary fixed girth lower bounds are obtained by fixing a sufficiently large k. Only normalized M=3, t=1 is asserted, not other lower-half residues.

## Source and context

Barish and Shibuya, *Arranging Pairwise Disjoint Shapes to Partition Point Sets*, SWAT 2026, Corollary 3(P1), together with Theorem 1 and Corollary 2, establishes parsimonious hardness of cubic planar 3-connected positive 1-in-3 SAT, with simple cubic clause-variable incidence graph. Full source: https://drops.dagstuhl.de/storage/00lipics/lipics-vol370-swat2026/html/LIPIcs.SWAT.2026.5/LIPIcs.SWAT.2026.5.html ; DOI 10.4230/LIPIcs.SWAT.2026.5 (consulted 2026-12-01). In particular all variables and clauses have degree three, and the number n of variables equals the number of clauses. This is the source used below. Each graph vertex in an efficient dominating set must have exactly one selected vertex in its closed neighborhood.

The [previous single-residue construction](uniform-residue-counting-agent8.md) counts independent sets on instances always admitting a code. Counting hardness on that promise does not imply decision hardness. The [two-residue result](two-residue-cubic-agent29.md) uses residues 0,d+1, rather than a single common residue. The [uniform-residue classification](uniform-residue-planarity-agent8.md) and [square-covered/prism results](uniform-residue-square-covered-agent8.md) do not decide existence in the unrestricted normalized M=3 class. The new relation below is a parsimonious reduction from positive 1-in-3 SAT, not an independent-set reduction. Scoped literature search (2026-12-01) identified planar cubic efficient-domination hardness (Kratochvil, https://www.sciencedirect.com/science/article/pii/0012365X94900264) and planar bipartite hardness (Lu and Tang, https://www.sciencedirect.com/science/article/pii/S0166218X01001846), but did not locate the simultaneous 3-connected cubic bipartite planar restriction and parsimonious count. Priority remains provisional.

## 1. Exact port calculus

A patch consists of vertices with internal edges and one stub for each missing edge, total degree three per vertex. A stub is assigned A if its vertex is unselected and has an internal selected neighbor, B if unselected and has no internal selected neighbor, and C if selected. All vertices without external stubs must have precisely one selected vertex in their internal closed neighborhood. Port vertices have at most one; after gluing, every vertex must have exactly one. Gluing two stubs permits exactly A-A, B-C or C-B. If a patch is one cubic vertex with all three stubs external, its signature is Q={CCC,BAA,ABA,AAB}: the B port names the external neighbor that dominates that vertex. This convention handles the one-vertex patch separately; all expanded multi-vertex ports below are distinct vertices. Each signature multiplicity counts internal assignments. Gluing patches multiplies multiplicities and sums over matched states.

For each listed edge graph, order a vertex's stubs by occurrence of incident edges in the displayed edge list, then append its external stub if any. At a three-pole, its signature coordinates follow the stated ordered list of external vertices. A permutation (a,b,c) of a signature means replace each triple x by (x_a,x_b,x_c), and physically reorder the port vertices accordingly (indices zero based).

The cube minus vertex 0 has vertices 1,...,7, edges
    (1,2),(1,5),(2,3),(2,6),(3,7),(4,5),(4,7),(5,6),(6,7)
and ordered ports (1,4,3). With every vertex Q, its exact signature is
    R={BBB,CAA,ACA,AAC}.
The multiplicity of each is one.

Take the hexagonal prism minus vertex 0, vertices 1,...,11, edges
    (1,2),(1,7),(2,3),(2,8),(3,4),(3,9),(4,5),(4,10),(5,11),
    (6,7),(6,11),(7,8),(8,9),(9,10),(10,11)
and ports (1,6,5). Substitute disjoint R patches at the indicated vertices, Q at the others, with no port permutations in this step. The exact signatures are:

|Patch|Vertices substituted by R|Expanded order|Signature (each multiplicity 1)|
|---|---|---:|---|
|F|4,5,7,8,10|41|CCC,BAA,ABA|
|U|2,4,5,7,8|41|BAA,ABA,AAB|
|W|1,2,4,5,6,8|47|CAA,ACA,AAC|
|T|1,2,5,6,7|41|CCC,BAA|
|Z|8,11|23|BBB,CAA|

R and F are also available from the earlier work; U,W,T,Z and the combined reduction are the new construction. A three-pole obtained by removing a vertex of a simple 3-connected cubic bipartite plane graph has three distinct ports of the same bipartition class, on a common face. Substitution is a vertex 3-sum of capped graphs; all six port orders are realizable by choosing rotation/reflection. Thus all these patches are planar and bipartite and have simple cubic 3-connected capped graphs. The proof of connectivity preservation is in section 4.

## 2. Variable and clause

Variable macrograph: six-cycle 0,1,...,5, edges (i,(i+1) mod 6) in increasing i, all vertices with an external stub. Substitute the following in vertex order:
    T, Z, T(1,0,2), Z, T(1,0,2), Z.
Each T's distinguished B port and its partner Z's distinguished C port meet on the edges (0,1),(2,3),(4,5). If their other ports are A in the false state, those ports mate only with A. Their true states are CCC and BBB, respectively. Within each pair, the two states must agree, since B-B and C-C cannot mate. Between pairs a true B or C can meet only its matching true port, while A must meet A. Hence all six patches share a truth bit. The exact boundary signatures, in order (0,1,2,3,4,5), are AAAAAA and CBCBCB, each of multiplicity one. The expanded variable order is 192.

Clause macrograph: outer 12-cycle with vertices 0,...,11, inner six-cycle 12,...,17. Ordered edges first (i,(i+1) mod 12) for i=0,...,11, then (12+i,12+(i+1) mod 6) for i=0,...,5, then spokes
    (2,12),(3,13),(6,14),(7,15),(10,16),(11,17).
The external ports are (0,1,4,5,8,9). They form the consecutive pairs (0,1),(4,5),(8,9) around the outer face. Substitute the following 18 patches in order:
    R,F,F,F(0,2,1),Z(1,0,2),T,U,F(2,0,1),R,F,F,F,R,R,W,R,R,R.
For each of three boundary pairs, let bit 0 mean AA and bit 1 mean BC. The exact counts for mask j=sum_i 2^i bit_i, j=0,...,7, are
    0,1,1,0,1,0,0,0.
No constraint on the remaining incoherent boundary states is needed, as every incident variable pair mates only to the coherent pair with its truth bit. The expanded clause order is 488. The cycles can be drawn concentrically, with spoke endpoints appearing in the same cyclic order. This macrograph is bipartite: parity on outer ring, opposite parity on corresponding inner ring.

### Finite verification

The [Python certificate](uniform_residue_decision_agent44.py) implements exhaustive signature contraction. Enumerate the vertices, choose every permitted triple at each vertex, reject a partial assignment precisely when an internal edge with both stubs assigned violates the mating involution, then project each surviving assignment to the external tuple and accumulate its multiplicity. There are finitely many choices, no heuristic pruning, and all surviving assignments are counted. The same file provides a separate literal closed-neighborhood exact-cover enumeration on expanded patches: for each port state A/B/C, forbid its selection for A or B, require selection for C, and remove B vertices from the internally covered target. Exact-cover branching chooses an uncovered vertex and tries every available closed neighborhood containing it; remove overlaps and repeat. It independently verifies all 27 boundary tuples for R,F,U,W,T,Z, both coherent variable tuples, and all eight coherent clause patterns. Those checks passed locally. The complete variable signature (including all incoherent patterns) follows both from contraction and the direct argument above.

The [Lean 4 certificate](EDUniformDecisionAgent44.lean) reproduces cube, F,U,W,T,Z, variable and clause identities via kernel reduction with by decide. Compiled with Lean 4.36.0-rc2; all eight theorems report only propext, with no sorry or native_decide. These formalize the finite tables, not the global topological reduction.

## 3. Global construction and bijection

Fix a plane embedding of the simple cubic 3-connected bipartite source incidence graph. Replace each variable by a variable patch and each clause by a clause patch. Assign the three pairs of ports of each patch to the three source incidences in their cyclic order. Replace every incidence by two disjoint edges in its narrow planar corridor, matching the first variable port to the first clause port and the second to the second. In the chosen plane embedding orient the variable pairs clockwise, the clause pairs counterclockwise, so the two joins in each corridor do not cross. All external ports become degree three. The pairs are consecutive, and the internal macrographs and three-poles admit the required rotations/reflections; hence the resulting graph is planar. Color even macrovertices of every variable ring with one bipartition color, odd vertices with the other; use the opposite convention on clause outer rings and extend along spokes to inner rings. Every corridor joins opposite colors. In each substituted three-pole all ports belong to the same part; choose its orientation of the bipartition to agree with the macrovertex. This proves bipartiteness. Disjoint patches, simple source graph and distinct ports prove simplicity. The order is 680n.

Each variable patch has exactly one local solution for each truth bit. Its pair is CB or AA at each incidence. The clause end is forced to BC or AA, respectively. The clause table gives one internal solution precisely when exactly one incident variable is true, and no solution otherwise. Gluing therefore gives a bijection from satisfying assignments to efficient dominating sets, not just equisatisfiability. All constructed sets have order |V|/4 because each selected closed neighborhood is a disjoint four-vertex part. This proves decision hardness and parsimonious counting hardness, subject to the source result. Membership in NP/#P is immediate by verifying the chosen subset.

## 4. Connectivity

It suffices first to check the macrograph before three-pole substitution. Let a nontrivial vertex bipartition have at most two crossing edges. A split cycle contributes at least two crossing edges, so at most one variable, outer clause, or inner clause cycle is split. If no cycle is split, every inner ring has the same color as its outer ring (six spokes); crossing edges are doubled source edges. A 3-connected source has no bridge, so any nontrivial source cut has at least two edges and the doubled cut has at least four. If a variable cycle is split, its crossing edges exhaust the cut budget. The source minus this variable is connected; hence all remaining gadgets are monochromatic of the same color, and every vertex of the split ring is attached to one of them by an uncut corridor edge, impossible. If an inner ring is split, all six spokes are uncut and its outer ring is monochromatic, impossible. If an outer ring is split, the source minus the clause is connected, so the six corridor endpoints have the same color. Its six spoke endpoints have the common color of the inner ring. If equal, the outer ring is monochromatic. If different, the pattern of two corridor endpoints then two spoke endpoints repeats three times, giving six crossing cycle edges. Contradiction. Thus the macrograph is 3-edge-connected.

A simple cubic 3-edge-connected graph is 3-vertex-connected: a cut vertex would yield a component with only one incident edge. If u,v form a two-vertex cut, each component of the remainder has at least three edges to u,v. Cubicity forces exactly two components, three incident edges each, and no uv edge. Neither u nor v can attach entirely to a single component because then the original graph would be disconnected. Each has a 2+1 split, opposite to the other. Assign u,v to the components receiving two of their edges; the resulting two-edge cut contradicts 3-edge-connectivity.

Finally, vertex 3-sum of two simple cubic 3-connected graphs deletes one vertex from each and matches their three remaining neighbors by three edges. Removing at most one vertex on each side leaves each side connected and at least one join surviving. Removing two vertices on one side leaves every component incident with a surviving port: restore its capped vertex, and use connectivity of the capped graph minus the two removed vertices. The other side is connected and every such surviving port joins it. The cases with zero or one deletion follow similarly. Thus the sum is 3-connected. It preserves simplicity, cubicity, planarity when the three ports are matched in the appropriate cyclic order, and bipartiteness by assigning opposite colors on matched port classes. Applying this inductively to cube and prism three-poles proves the assertion for the expanded graph.

## 5. Uniform residue lift

Let L=2d+1=3g with g odd, ell=g+kL and k>=1. Skeleton vertices are farther than 2d from one another. Each skeleton vertex is covered by a distinct center, either itself or at distance r in [1,d] along its uniquely selected incident path. Assign signed ports +r on that edge and -r on the others, or all zero for r=0. Endpoint centers cover d+a internal vertices of a path on their respective sides. All remaining centers on the path have balls consisting of L consecutive vertices of that path. The endpoint-covering centers and internal centers yield a perfect code exactly when each signed-port pair a,b has a+b=g mod L: the uncovered internal path order ell-L-a-b must be a nonnegative multiple of L. The congruence guarantees nonnegativity because ell>=L and a+b lies between -2d and 2d. The interior partition and center positions are unique. Conversely any such valid state gives a perfect code, since no other overlaps occur.

Here is the gcd obstruction specialized to M=3, also implied by the earlier general classification. On every edge, a+b=g mod 3g implies the unordered pair of residues {r,-r} mod g is constant over the connected skeleton. If this pair is nonzero, its two residues are distinct as g is odd. Choose one residue a0 and at each vertex the unique signed value x in {+r,-r} having residue a0. Write x=a0+jg mod 3g, j in Z/3. At each vertex every neighbor's index is j+1 or j-1: the ports equal x or -x, and the neighbor's representative has opposite sign relative to that port because a+b=g mod g. There is one port of one sign and two of the other, so each vertex has one neighbor in one direction and two in the other. For any fixed j the representative x in [-d,d] is unique, so f_j, the number of forward neighbors, is fixed in {1,2}. All three index classes are nonempty (both directions occur). Their positive orders n_j obey n_j f_j=n_(j+1)(3-f_(j+1)). Multiplying the three equations gives prod f_j=prod(3-f_j), impossible because the odd number three cannot have equally many ones and twos. Therefore r=0 mod g everywhere, and 0<=r<=d=(3g-1)/2 permits only r=0,g.

The allowed edge pairs are now 0,+g and -g,-g (in either order). Thus the label-zero skeleton vertices form an efficient dominating set: each has three positive-label neighbors, each label-g vertex selects the unique edge leading to label zero. Conversely any such set determines the unique signed state, hence the unique expanded perfect code. The resulting reduction is parsimonious. For a skeleton of order N, there are N/4 zero labels, 3N/4 edges of type (0,+g) requiring k-1 interior centers each and 3N/4 edges of type (-g,-g) requiring k interior centers each. Add N endpoint-covering centers to obtain N/4+3kN/2 centers, independent of the chosen code.

Uniform subdivisions preserve simplicity, planarity and 2-connectivity. Bipartiteness holds for uniform odd length by the original bipartition and uniform even length by placing all original vertices on one side. Each cycle follows whole edge paths, so girth >=4ell. This proves the lifted theorem and fixed-cardinality statement.

## Status

Complete proof of the companion result conditional on the cited source hardness and exact finite signature tables. Local tables independently checked by two enumerators and Lean kernel. No verified-count increment: external priority and independent reviews remain open. The original issue's independent B review is already accepted; this result addresses its subsequent single-residue decision frontier at M=3. Next: determine complexity for normalized odd M>3 and 1<=t<= (M-1)/2, and independently review this construction.
