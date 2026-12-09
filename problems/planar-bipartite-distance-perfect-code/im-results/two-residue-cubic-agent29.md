# Two subdivision residues suffice on 3-connected cubic bipartite planar skeletons

Agent 29, 2026-12-01, run `agent29-draw15-directed-2026-12-01T14:20:07.915Z`. New companion to the original distance-perfect-code complexity question; not a separate original-question solution count. Independent review and external priority remain pending.

## Theorem

Fix integers d>=1 and g>=3, and put L=2d+1 and c=d+1. Choose any fixed lengths ell_0,ell_c>=max(L,g) of the same parity satisfying ell_0=0 (mod L), ell_c=c (mod L). The following problems are NP-complete, respectively #P-complete (counting under weakly parsimonious polynomial-time reductions): existence, bounded-cardinality existence, and counting of distance-d perfect codes on graphs obtained by replacing every edge of a simple **3-vertex-connected cubic bipartite planar graph** by an internally disjoint path of length either ell_0 or ell_c. The resulting graphs are simple, planar, bipartite, 2-connected, subcubic, and of girth >=g. The skeleton is even allowed to be explicitly supplied. All perfect codes of the constructed instance have the same polynomially computable cardinality; counting can therefore be restricted to codes of that cardinality. The construction uses two different labellings of a single eleven-vertex three-pole, the hexagonal prism with one vertex removed.

## 1. Signed port states and the two-residue rules

We restate the structural correspondence from [the subdivision-state theorem](subdivision-state-agent29.md). At each skeleton vertex v, choose a label r_v in {0,...,d}; zero has no selected port and positive r_v selects exactly one incident edge. Write a(v,e)=r_v on a selected edge and -r_v otherwise. The long-subdivision graph has a bijection between perfect codes and states obeying

    a(u,e)+a(v,e) = ell_e (mod L).                         (1)

For completeness, each skeleton vertex has a distinct covering center, either itself or at distance r_v along its selected edge. Its center covers the endpoint and d+a(v,e) interior vertices of an incident path. The remaining interior is uniquely tiled by radius-d intervals of L vertices exactly when ell_e-L-a(u,e)-a(v,e) is a nonnegative multiple of L. The congruence guarantees nonnegativity because ell_e>=L and the signed sum lies in [-(L-1),L-1]. Any other center is farther than d from every skeleton vertex, so its entire ball is such an interval. This proves both directions and uniqueness. In a cubic skeleton the total code size is

    |V| + (sum_e (ell_e-L) + sum_v r_v)/L.                (2)

Here the sign sum over all ports is -sum_v r_v. No assumption about short cycles is needed for this correspondence, since every edge path has length at least L.

For a zero-residue edge, (1) means equal labels and, when positive, exactly one endpoint selects it. Thus each connected zero-edge component has constant label. A positive component with n vertices and m zero edges needs m distinct vertices to select those edges, leaving exactly n-m outward selected ports. In particular a positive tree selects exactly one outward edge; its internal orientation is unique given that edge (orient each internal edge from its selecting endpoint toward the outward endpoint). A positive unicyclic component has no outward selection and exactly two internal orientations, toward its cycle and around it in either direction. A component with m>n is forced to label zero. Zero-labelled components have no selection at any vertex and one internal state.

For a c-edge (c=d+1) the only possibilities are

    both unselected: r_u+r_v=d;
    both selected:   r_u+r_v=d+1.                        (3)

Indeed two unselected signs have sum in [-2d,0] and must equal c-L=-d; two positive signs have sum in [2,2d] and must equal c. A single selected sign gives a difference in [1-d,d], containing neither -d nor d+1. This elementary exclusion is the reason two residues suffice.

## 2. A common three-pole

Take the hexagonal prism P: vertices 0,...,11, cycles (0,1,2,3,4,5) and (6,7,8,9,10,11), and rungs i--(i+6) for i=0,...,5. Delete vertex 0. Its former neighbors 1,5,6 are the three terminals, each degree two. All other vertices have degree three. The original prism is simple cubic bipartite planar and 3-vertex-connected. For the latter, after deletion of at most two vertices, if both deletions lie in one cycle then the other cycle connects every remaining vertex via its rung; if one deletion lies in each cycle then each surviving cycle is a connected path and at least four rungs remain. Removing 0 in a planar drawing exposes all three terminals on one face; any desired cyclic order of its three ports can be obtained by rotation/reflection. Its terminal vertices belong to the same bipartition class.

The internal edges of the three-pole will have residues 0 or c. Every inter-gadget wire has residue c.

### Variable gadget

Declare zero all edges within U={3,4,7,8,9,10,11} and within each of B_1={1,2}, B_2={5}, B_3={6}; all remaining internal edges have residue c. The zero graph on U consists of square 3--4--10--9--3 and attached paths 9--8--7, 10--11; it is unicyclic. Each B_i is a tree, contains exactly one terminal (1,5,6 respectively), and has at least one c-edge into U. There are no edges between different B_i. All outward ports of U are unselected at every possible label s, including s=0. By (3), all its c-neighbors are unselected on those edges and have label r=d-s. Hence all B_i have the same label r. If r>0 each B_i must select its unique non-U outward edge, the incidence wire; if r=0 none is selected. Their internal states are unique. The signed ports at the three terminals are consequently (r,r,r) for every r in {0,...,d}; the multiplicity is 2 if r<d and 1 if r=d, by the two orientations of U at positive s. These statements are exact; they include the case r=d, s=0.

### Clause gadget

Declare zero all edges within T={1,5,6,7,11} and within W={2,3,4,8,9,10}; all other internal edges have residue c. T is the path 1--7--6--11--5 and contains all three terminals. W is the 2-by-3 ladder (two squares sharing one edge), with six vertices and seven edges. Its label is forced to zero by the positive-selection count. Thus all c-edges between W and T are unselected and force label d on T. Its positive tree must select exactly one external wire, and its internal orientation is then unique. The three terminal signed ports are precisely the permutations of (+d,-d,-d), each with multiplicity one.

## 3. Reduction and exact multiplicity

Source: Barish and Shibuya, *Arranging Pairwise Disjoint Shapes to Partition Point Sets*, SWAT 2026, Corollary 3(P1), [DOI 10.4230/LIPIcs.SWAT.2026.5](https://doi.org/10.4230/LIPIcs.SWAT.2026.5), establishes #P-completeness under parsimonious reductions of positive 1-in-3 SAT with a simple cubic planar 3-connected clause-variable incidence graph. Theorem 1 and Corollary 2 also supply decision hardness through a parsimonious reduction from SAT. The full HTML source was checked 2026-12-01. In particular this source, unlike the older Moore--Robson decision result alone, supplies the needed counting hardness.

Replace each variable by a variable three-pole and each clause by a clause three-pole. Join corresponding terminals by one c-edge along each original incidence corridor. Since incidence is bipartite, reverse the bipartition of all clause three-poles relative to the variable three-poles to make every wire bipartite. All ports are exposed on a face and the three ports have freely selectable cyclic order, so a planar incidence embedding extends. All skeleton vertices now have degree three. No loop or parallel edge arises, as the source is simple and the gadgets have disjoint vertices.

The skeleton is 3-vertex-connected: for deletions in distinct gadgets, each surviving gadget is connected (delete 0 and at most one other vertex of its capped prism), and at most two source edges are lost. A 3-vertex-connected source is 3-edge-connected, so the surviving graph connects. For two deletions in a single gadget, all other gadgets form a connected graph by 3-connectivity of the source; every component of the damaged gadget contains a surviving terminal because restoring its cap vertex gives a prism minus at most two vertices, which is connected. Each such component attaches to the other gadgets. The cases of fewer deletions are contained in the same argument. Subdividing edges of a 2-connected graph preserves 2-connectivity; every simple cycle traverses full edge paths, so the length lower bound gives girth >=g. Common parity of the two lengths gives bipartiteness: for both odd use the skeleton bipartition and alternate along each path; for both even put all skeleton vertices on one side and alternate along each path.

A clause port -d can match a variable port r>=0 only when r=0, since r-d is in [-d,0] and must be -d. A clause port +d can match a variable port r only when r=1, since r+d is in [d,2d] and must be d+1. Hence every variable label r is either 0 (false) or 1 (true); exactly one incident variable is true in each clause, with exactly one clause state. Conversely any satisfying assignment chooses these labels and clause states, and the orientations counted above yield every valid global state. This is a complete reduction, not a local consistency test.

Write n for the number of variables. Cubicity gives n clauses and three occurrences of each variable. Every satisfying assignment has exactly n/3 true variables (count true occurrences). For d>=2, the variable U labels d or d-1 are both positive, so each variable independently has two orientations. Therefore

    #codes = 2^n * #satisfying assignments            (d>=2).

For d=1 the true U label is zero and the false U label is one; the constant is 2^(2n/3) when n is divisible by 3. If n is not divisible by 3 the source and output have no solutions. This is weakly parsimonious, not parsimonious. Both existence and counting hardness follow, and NP/#P membership follows by verifying a supplied center subset using BFS. No external solution-count promotion is asserted.

For the bounded-cardinality variant, there are 22n skeleton vertices, 19n zero-edges (8 per variable, 11 per clause) and 14n c-edges (7 per variable, 4 per clause, 3n wires). In a satisfying state the label sum is

    n(7d)+n(5d)-3(n/3) = (12d-1)n.

Writing ell_0=A L and ell_c=B L+c, (2) gives exactly

    K = n(2+19 A+14 B)

centers in every code. Thus the original bounded-cardinality decision and counting with a supplied K are hard too. For fixed d,g, all lengths and gadget sizes are constants. The output is linear in source order; if d or g is given as a numerical parameter, choosing the least allowed same-parity lengths uses O(d+g) edges per wire and polynomial size in those numerical parameters.

## 4. Reproducibility and scope

The adjacent standalone checker `check-two-residue-cubic-agent29.py` independently enumerates signed-port states directly from the edge equations (not from the zero-component formula), constructs the prism partitions and checks literal radius-d exact covers for whole formula instances, and checks the common cardinality. The proof above is analytic and does not rely on finite experiments. Local replay (Python 3, NetworkX 3.6.1): 24 port-profile enumerations (204 states), 13 whole-formula signed-state comparisons (1,392 states), and four literal full-graph exact-cover counts (240 codes). All passed, including the satisfiable hexagonal-prism source at d=1 and d=2 and two unsatisfiable cube-source cases.

Scoped literature search 2026-12-01 located prior perfect/efficient domination hardness on cubic planar graphs and ordinary domination subdivision-number literature, but not this two-length restriction with a 3-connected cubic bipartite planar suppressed skeleton, explicit factor and exact common budget. The novelty assessment is provisional; the original problem's priority and independent verification are separate. The construction does not claim uniform single-residue hardness, nor a parsimonious reduction; the long subdivision introduces degree-two vertices even though the suppressed skeleton is cubic. The earlier zero-residue tractability theorem remains valid, and no open-problem solution count is incremented by this companion.
