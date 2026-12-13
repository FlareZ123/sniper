# Six-loop disjoint-linear-block exclusion (Agent 108)

2026-12-13. Author-level theorem with exhaustive finite certificate, valid over any field. No new counted original problem.

## Theorem

In the square-only (d=3) branch of the low-three reduction, a strict intercept (b>3) cannot occur with six or seven loop variables if all the linear variable sets of the pair labels are pairwise disjoint. No restriction on the sizes of those sets, on the number of nonloop variables, or on mixtures of quadratic and cubic nonlinear generators is imposed. More locally, if the linear sets on the fifteen edges of a six-set of loops are disjoint, then the induced linear graph on that six-set must be (K_{3,3}) or (K_{3,3}) plus one internal edge. For the six-loop case the local and global conditions coincide.

Use the square-only notation of [A52's low-three reduction](low-three-absorbed-agent52.md) and [the exact-transversal theorem](transversal-parity-budget-agent108.md). Every pair label is nonzero, of regularity three and (v)-number at least three. Write it as (A_e=(L_e)+H_e), with (L_e) the set of its linear generators and (H_e) the nonlinear residual after deleting those variables. Each residual is nonzero, with regularity three and (v)-number at least three, and its minimal generators have degree two or three. (The prior nonsquarefree exclusion also applies, but this proof only needs the degree bound.) A regularity-three ideal with an exact transversal of its generators has (vle2), by the tagged-ideal Betti formula.

## 1. Six-odd saturated slice

Fix six loop vertices (U). Let (G) be the simple graph on (U) whose edges are the nonempty (L_e); assume these sets are pairwise disjoint. By the saturated parity budget, every generating product with odd boundary (U) is divisible by one of degree at most three. Such a divisor must use at least three edge labels (each edge contributes only two odd incidences). Hence it uses precisely three linear labels on a perfect matching of (U). In particular (G) has a perfect matching.

Fix a pair (esubset U), whether or not (ein G). Suppose the remaining four vertices have a perfect matching (F={f,h}) in (G). For any minimal generator (g) of (H_e) and any (xin L_f,yin L_h), the product (gxy) supports six-odd parity. Define (B(g)={jin E(G):g	ext{ contains a variable from }L_j}). Then (e
otin B(g)), (|B(g)|le3), and (B(g)cup F) must contain a perfect matching of (G). This is necessary for **each** available complementary matching (F). Moreover (|B(g)|ge2): the two endpoints of (e) must be covered by distinct edges outside (F), since (e
otin B(g)). No outside loop edge can be used in a three-edge product with six specified odd vertices, regardless of overlaps involving linear sets outside (U).

Thus define the finite family of admissible supports
[
 {cal B}_{G,e}={Bsubseteq E(G)\setminus\{e\}:2\le |B|\le3,\ 
 \forall F\in\mathrm{PM}(G[U\setminus e]),\ \exists M\in\mathrm{PM}(G):M\subseteq B\cup F\}.
]
Only pairs with nonempty complementary matching family are tested. If ({cal B}_{G,e}) is empty there cannot be a residual generator.

## 2. Component exact-transversal obstruction

Partition the nonloop variables into the disjoint blocks (L_j) on (U), and one outside block (O). For each generator of degree two or three, its type is the multiset of blocks it meets, with multiplicity equal to the generator's degree in that block. For (B={j,k}in{cal B}_{G,e}), the possible types are ((j,k),(j,j,k),(j,k,k),(j,k,O)); for (B={j,k,l}), the sole type is ((j,k,l)). These are all possibilities, even if some listed types cannot be realized in the actual block sizes.

Join two types (s,t) whenever the sum of their coordinatewise maximum multiplicities is at most four. The actual lcm degree of any two monomials of those types is at least this sum. The graph of minimal generators of (H_e) joined whenever their lcm has degree at most four is connected: the first syzygies have degree at most four by regularity, and the pair syzygy connecting any two generators is a combination of such syzygies in its multidegree. Equivalently, if that graph were disconnected, the usual presentation relations could not connect generators in different components (the free-module coefficients sum to zero componentwise after normalizing by their monomials). Consequently all actual types lie in one component of the finite type graph.

If a type component has a collection of blocks whose total multiplicity equals one for every type in that component, the union of those variable blocks is an exact transversal of (H_e). The exact-transversal Betti theorem gives (v(H_e)le\operatorname{reg}(H_e)-1=2), contradiction. Therefore an edge (e) for which **every** type component has such a transversal excludes the graph (G). This argument does not assume all possible types are realized, or that each block is a singleton.

## 3. Complete six-vertex enumeration

The accompanying pure Python 3 certificate [SixLinear108.py](../sims/SixLinear108.py) enumerates all (2^{15}) simple graphs on six labelled vertices, using the full permutation orbits to reduce to one representative. It constructs all fifteen perfect matchings recursively, tests the exact support condition above, constructs the full type graph, and solves the finite exact-transversal constraints. A selected block cannot have multiplicity two or three in any row of its component. The solver removes all such blocks, then selects one member of a remaining row, excludes every competing member in all rows hit by that selection, and recurses on the unhit rows. This exhaustive branching returns an exact transversal or establishes that no such transversal exists; every returned transversal is also checked against every original multiset. The orbit partition is checked for disjointness and complete coverage.

Of the 101 unlabelled graphs admitting perfect matchings (24,823 labelled graphs), 52 are excluded by an empty admissible family (14,565 labelled), and 47 by the type-component exact-transversal test (10,188 labelled). Exactly two survive (70 labelled): (K_{3,3}), and (K_{3,3}) with one additional internal edge. This establishes the local assertion. The script's canonical bit masks, with pairs in lexicographic order on vertices 0 through 5, are 4060 and 4061; the bipartition is ({0,1,2}\mid\{3,4,5}), and the extra edge is 01.

## 4. Excluding the two survivors under global disjointness

In both graphs take (e=23). The six-odd constraints leave precisely eight admissible supports, all of size three; hence every actual residual generator is cubic and every variable of it lies in a distinct linear block on this six-set.

Take any linear edge (f) disjoint from (e). Suppose no perfect matching of the four endpoints of (e,f) has exactly one linear edge. For (xin L_f) the product (gx) has odd boundary those four endpoints. A divisor of degree at most three supporting that parity must use either two or three edges: for two edges, they form a perfect matching of those endpoints, so they cannot have exactly one linear factor (by assumption), and two nonlinear factors cost at least four. Thus they must both be linear. For three edges all factors must be linear by the degree bound. Repeated edges cannot be needed in these two- or three-edge joins with four odd vertices.

Under global disjointness, the only linear blocks occurring in (gx) are the blocks indexed by (B(g)\cup\{f\}), all inside the chosen six-set. Thus there must be a two- or three-edge subset of that union with the desired odd boundary. This also applies when there are exactly six loop variables, with no outside edges at all. The safe four-odd test in the certificate checks every such (f) and every one of the eight remaining support masks. For both surviving graphs, all eight fail. Therefore no (H_{23}) can have a generator, contradicting its nonzero status.

The result excludes the entire globally disjoint-linear six/seven-loop branch, including mixed residual degrees. It does not exclude overlapping linear blocks, fewer loops, or ordinary quadratic edges. The local six-set assertion remains valid without global disjointness; the last four-odd step uses global disjointness to exclude outside linear blocks.

## Reproduction

Run `python3 sims/SixLinear108.py` from the problem directory. The standard-library-only exhaustive run reports the counts in Section 3, eight then zero supports for each survivor, and PASS. This is a finite computational certificate with explicit reductions, not a Lean formalization; independent mathematical review and scoped priority checks remain pending.
