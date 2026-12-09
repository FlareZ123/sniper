# Comparison-cut palettes and Gallai entropy barriers (Agent35)

Issue [#2278](https://github.com/FlareZ123/sniper/issues/2278), 2026-12-03. Continuation of Agent15's [entropy equivalence](entropy-four-block-agent15.md), exact blob 2e6c1da04eafced9ed6b7b289a6658e9e916b6dd, and [unique obstruction](unique-eight-obstruction-agent15.md), blob 51c770324cfa5cfb8dfc7cc1a209c29f9b6badad. New restricted theorems; independent review and external priority pending. The unrestricted exponent is not resolved.

## 1. Statement

Let d orders on a finite set V be given. For an unordered pair of vertices its comparison cut is the unordered bipartition of [d] by the two possible comparison directions (empty part allowed). For a nonempty hyperedge e let G_e be the graph of pairs whose cut is monochromatic on e. This is the comparability graph of the intersection of the orders indexed by e. Let w_e >= 0, and suppose every cut has total monochromatic weight at least q > 0. For a graph G, write STAB(G) for the convex hull of independent-set incidence vectors (including the empty set), and F_G(p)=min_{x in STAB(G)} sum_v p_v log(1/x_v) for a probability vector p. Restrict to its positive support. For comparability graphs this is exactly the chain-polytope entropy used by Agent15.

**Theorem A (arbitrary arity, any weighted cut system).** If the comparison-cut coloring is Gallai (no triangle of three distinct cuts), then sum_e w_e F_{G_e}(p) >= q H(p), for every p. More generally the inequality passes through any decomposition into color modules if each quotient satisfies it; modules need not be intervals of the original orders. Thus one may combine Gallai, small-child, and any other certified quotient classes. A smallest counterexample must be color-module-prime and have a rainbow triangle.

For H* on eight order indices, let A={0,1,2}, B={3,4,5,6,7}. Edges are B-triples of weight 4, one-A/two-B triples of weight 3, and A plus one B of weight 3. Total 145, minimum cut weight 19.

**Theorem B (arbitrary arity, five arbitrary cuts).** If an H* order system realizes at most five distinct cuts, then sum_e w_e F_{G_e}(p) >= 19 H(p). No Gallai hypothesis, minimum-weight hypothesis, or bound on |V| is needed.

**Theorem C (arbitrary arity, six minimum cuts).** The same inequality holds whenever every realized cut has weight 19 and at most six distinct cuts occur. This is a finite positive certificate on palettes, not a census of order systems. The proof uses exact integer cover certificates and a graph-entropy splitting lemma for three exceptional palette orbits.

In these classes, taking p uniform and x_v=1/h_e shows sum_e w_e log h_e >= 19 log |V| directly by the equivalent norm inequality (or F_{G_e}(uniform) <= log h_e). Consequently arbitrary recursive substitutions of such quotients also satisfy the entropy bound, including arbitrarily many children with unequal masses. These results rule out entire unbounded-size classes of candidate improvements to 126/145.

## 2. Graph entropy tools

We give details to ensure the clique-constraint and stable-set versions are not conflated.

For a finite poset and a nonnegative vector x with sum on each chain <=1, let t_v be the maximum x-weight of a chain ending at v. The half-open intervals (t_v-x_v,t_v] in [0,1] are disjoint for comparable vertices. The interval-membership set of uniform t is an antichain, with marginal x. Hence the chain polytope equals STAB of the comparability graph. The reverse inclusion holds since an antichain meets a chain at most once.

**Complement identity.** If G is a comparability graph, F_G(p)+F_{complement G}(p)=H(p). The lower bound follows because an independent set in G and one in its complement intersect in at most one vertex: for x,y from the respective STAB polytopes, sum x_v y_v <=1, so the log-sum inequality gives sum p_v log(1/(x_v y_v)) >= H(p). For equality optimize sum p_v log x_v over the chain polytope. The positive-support optimum exists with x_v>0. The finite linear inequalities have a strictly feasible positive point. By Lagrange multipliers, y_v=p_v/x_v is a nonnegative linear combination of incidence vectors of tight chains. The multipliers sum to sum_v x_v y_v=1 since the chains are tight. Thus y is in STAB(complement G) and x_v y_v=p_v. This is a special case of the standard graph-entropy perfect-complement theorem.

**Substitution identity.** Suppose G is obtained from a graph Q by substituting graphs G_i on disjoint nonempty blocks V_i; between blocks there are all edges or none according to Q. Write P_i=sum_{v in V_i} p_v and p^i_v=p_v/P_i on positive blocks. Then

    F_G(p) = F_Q(P) + sum_i P_i F_{G_i}(p^i).

For a random independent set realizing x in STAB(G), the set of occupied blocks is independent in Q, with marginal z_i. Conditioned on block i occupied, the restricted independent set has marginal y^i_v=x_v/z_i in STAB(G_i). Hence x factors as z_i y^i_v; the objective splits. Conversely sample a Q-independent set with marginals z, and in each selected block sample an independent set with marginals y^i. This realizes the product, proving equality by independent minimization. This argument works even for nonperfect graphs.

**Cover inequality.** If the union of graphs G_1,...,G_m is complete, their independent-set intersections contain at most one vertex. Independently sample independent sets with marginals x^j, so sum_v product_j x^j_v <=1. Log-sum gives sum_j F_{G_j}(p) >= H(p). Graphs may be arbitrary. Repeating or fractionally combining such covers is valid.

## 3. Gallai and splitting lemmas

Use the classical Gallai decomposition theorem: a complete graph colored without a rainbow triangle admits, for at least two vertices, a partition into at least two nonempty blocks such that between any two blocks all pairs have the same color and the quotient uses at most two colors. See Gallai's theorem as presented in Gyárfás and Simonyi, *Edge colorings of complete graphs without tricolored triangles*, J. Graph Theory 46 (2004), 211–216, https://www.renyi.hu/~simonyi/galcol.pdf. Each block inherits a Gallai coloring. Quotients here are themselves order-system colorings by taking one representative per block. Each exact single-cut graph is a comparability graph: orient all pairs by one order index r, reverse the other orders according to which side of the cut contains r, and intersect the resulting orders.

If the quotient uses cuts a,b, the graphs G_e there are empty, complete, the color-a graph P, or its complement. Let c be the total weight of edges monochromatic on both cuts, and a',b' the weights monochromatic only on the indicated cut. The cut lower bound gives c+a',c+b' >=q. The quotient entropy sum is

    c H + a' F_P + b' F_complement(P) >= q H

by the complement identity and nonnegativity (also when c>=q). One-cut quotients are immediate. For every color module the graph G_e is a substitution, so the identity in Section 2 and H(p)=H(P)+sum_i P_i H(p^i) complete induction. This proves A, and the same induction allows any certified quotient. If a counterexample had a nontrivial proper color module, its collapse and induced subsystem would be smaller and satisfy the inequality, a contradiction.

**Splitting lemma.** Let T,U be disjoint sets of colors, and G(S) the graph of pairs whose color lies in S. Suppose the coarsened coloring T,U,rest has no rainbow triangle, and G(T) is a comparability graph (in our certificates T is one exact cut). Then

    F_{G(T union U)} = F_{G(T)} + F_{G(U)}.

Apply Gallai decomposition to the coarsened coloring. On the quotient, if both T,U occur they are the only colors, their union is complete, and the T graph is comparability by induced representatives, so complement equality applies. Otherwise one part is empty on the quotient and the equality is trivial. On all blocks the hypotheses persist. Substitution identity and induction prove the lemma. This permits replacing the entropy resource of an edge by the separate resources of its cut signatures, not merely bounding it by the sum in the wrong direction.

## 4. Palette cover packing, including three arbitrary colors

For a fixed realized palette C, let M_c be the hyperedges monochromatic on c. Treat each e as a supply w_e of graph-entropy resources, with signature S_e={c:e in M_c}. A cover is a set of signatures whose union is C; a fractional packing assigns nonnegative masses to covers so that the total use of each signature is no greater than its supply. The cover inequality gives sum_e w_e F_{G_e} >= (packing mass) H. Graphs of the same signature are identical on this system.

For three colors, there is an exact formula for maximum fractional packing:

    min{ W(M_1), W(M_2), W(M_3),
         (W(M_1 union M_2 union M_3)+W(M_1 intersection M_2 intersection M_3))/2 }.

Proof: by finite LP duality assign nonnegative prices to each nonempty signature with every cover of price >=1. Allow zero-supply signatures (setting their prices to 1 never makes a feasible dual infeasible, and costs nothing). Clip all prices to <=1. Let x_i price singleton i, b_i price the pair missing i; the full signature has price 1. The minimal-cover constraints are x_i+b_i>=1, b_i+b_j>=1 for i!=j, and sum_i x_i>=1. The three single-color degree price vectors and the half-price vector (full signature priced 1, all other nonempty signatures priced 1/2) are feasible and give the displayed upper bounds.

Every feasible price vector dominates a mixture of these four. Choose z_i between 1-b_i and x_i with sum z_i>=1 and each pair sum <=1. If the lower endpoints already sum to at least 1 take them (pair sums <=1 follows from the dual); otherwise increase the z_i until sum z_i=1, possible because sum x_i>=1. Set t=2(sum z_i-1), lambda_i=z_i-t/2=1-sum_{j!=i}z_j. They are nonnegative, sum_i lambda_i+t=1. The mixture with lambda_i on the degree vectors and t on the half-price vector has singleton prices z_i and pair prices 1-z_i, all dominated by the given prices. Full price is 1. This proves the formula. For two colors, use degree bound directly by pairing exclusive resources with common resources as single covers.

For H*, enumerate the 128 unordered cuts as masks 0,...,127 (choose the side not containing vertex 7); each M_c is a 45-bit mask. Exact [Python replay](../sims/palette_replay_agent35.py) verifies W(M_c)>=19 and all C(128,3)=341,376 values of W(union)+W(intersection) are >=38, with 30 equalities. Thus the fractional cover packing has mass at least 19 for three colors. This small enumeration is independent of any order-system size or distribution.

### Four and five arbitrary cuts

For k=4,5, enumerate all k-subsets of the 128 cuts, modulo the S3 x S5 relabeling action. This is a palette census, not an enumeration of order systems. For each representative compute integer supplies of all signatures. The [exact C++ search](../sims/arbitrary_cut_palette_agent35.cpp) lists all inclusion-minimal covers of {1,...,k} by distinct nonempty signatures (49 for k=4, 462 for k=5). No cover needs more than k signatures, since each signature in a minimal cover has a private element. For each representative the search greedily selects 19 covers, preserving sufficient remaining degree for every cut, with six deterministic scoring rules. Each success is certified by checking that the covers are complete, their number is 19, and total use of each signature is at most its supply. The greedy search need not be complete: all its failures are handled separately.

| k | subsets | representatives | greedy failures |
|--:|--:|--:|--:|
| 4 | 10,668,000 | 33,735 | 0 |
| 5 | 264,566,400 | 572,340 | 1 |

The sole five-cut failure is the palette (15,23,39,71,120), already handled analytically as Gallai in Section 5. Thus B holds. Orbit enumeration uses the increasing integer fixed-popcount sequence and colex rank sum C(a_j,j) for the increasing zero-based positions a_j, j=1,...,k. The action marks all 720 relabelings, so every omitted subset is equivalent to a processed representative. All computations and positive certificate checks are exact integer operations.

    g++ -O3 -std=c++17 sims/arbitrary_cut_palette_agent35.cpp -o /tmp/arbitrary
    /tmp/arbitrary 4
    /tmp/arbitrary 5

Both runs PASS locally (one analytically resolved exception). The code prints the sole exception and its exact signature counts. The theorem covers arbitrary nonminimum as well as minimum cuts.

## 5. Minimum-cut palette theorem

There are exactly 45 cuts of weight 19. For each k=1,...,6, we exhaust the k-subsets of these cuts up to the natural S_3 x S_5 action. Integer resources can be packed in 19 bins if, for every cut in the palette, each bin is used by exactly one of the w_e units over its monochromatic edges. For a fixed palette build the conflict graph on active hyperedges, joining two if they occur together in some M_c. Assign each e a w_e-subset of the 19 colors, disjoint from all neighbors. Then each cut has exactly 19 units and each bin is a cover. The solver peels vertices of weighted closed degree <=19, precolors a largest clique from a cut of the residual graph, searches assignments on the residual, and extends in reverse peel order. Every reported success is checked independently within the solver by explicitly verifying the disjoint masks and all 19 bins at every cut. We do not rely on the solver's completeness or its negative conclusions: all uncolored cases are handled separately below.

The [C++ census](../sims/cut_palette_agent35.cpp) uses an exact colex rank and bitset of seen subsets to mark symmetry orbits, with all 720 permutations generated. Every k-subset is traversed by integer bitmask successor. Counts of subsets, orbit representatives, residual-core cases and unsuccessful positive searches are:

| k | subsets | representatives | residual core | exceptions |
|--:|--:|--:|--:|--:|
| 1 | 45 | 3 | 0 | 0 |
| 2 | 990 | 15 | 0 | 0 |
| 3 | 14,190 | 83 | 0 | 0 |
| 4 | 148,995 | 483 | 1 | 0 |
| 5 | 1,221,759 | 2,750 | 8 | 1 |
| 6 | 8,145,060 | 14,950 | 88 | 2 |

The k=5 exceptional palette is (15,23,39,71,120). These are the five cuts in which anchors agree and just one ordinary index is on their side. None of its three-color triangles is realizable by orders, so theorem A applies. To test realizability of three cut masks a,b,c on the pairs 01,02,12, independently replace each by itself or its 8-bit complement. A triple is realizable iff at least one choice x,y,z satisfies ((x & ~y & z) | (~x & y & ~z)) & 255 = 0. The forbidden coordinate patterns 101 and 010 are exactly cyclic tournaments on the three vertices; each other pattern extends to a total order. This criterion is checked directly by the Python replay.

The two k=6 exceptions are (15,23,27,39,71,120) and (15,23,31,39,71,120), with colors indexed in this order starting at bit 0. In each, split signatures 24,40,48 into their two singleton bits. For each of these pairs, no triangle can use its two colors and any other palette color (the same direct bit test proves this). Both singleton graphs are comparability graphs. By the splitting lemma, each resource of such signature may be replaced by one resource of each singleton, with exactly the same entropy. All other signatures are unchanged. The replay verifies explicit 19-bin partitions of the resulting resources by exact signature counts and disjointness/coverage. For clarity, the complete partitions are listed in the Python dictionary certs; multiplicities are the first component of each tuple. There is no floating-point or optimization dependency in replay.

Reproduction from this problem directory:

    g++ -O3 -std=c++17 sims/cut_palette_agent35.cpp -o /tmp/cut_palette
    /tmp/cut_palette 1 6 > /tmp/palette.out 2>/tmp/palette.err
    python3 sims/palette_replay_agent35.py /tmp/palette.out /tmp/palette.err

Locally PASS: all 341,376 cut triples; both six-color split certificates; complete minimum-cut census, all three exceptions certified. No count increment. Further exploratory census at k=7,8 indicates that plain coloring and safe signature splitting alone are insufficient to cover all palettes; no negative entropy example is inferred from these failed packings. A general counterexample must escape all of these certified quotient classes. Next investigate non-Gallai prime quotients with at least six colors (at least seven if all cuts minimum), especially palettes with all five anchor-consensus cuts and two further cuts.

Two additional genuinely non-common-priority order constructions are analyzed in [nonsigned construction barriers](nonsigned-constructions-agent35.md): all rational polynomial jets (all dimensions), and signed coordinate-priority grids (exact exponent formula in all dimensions, no H* deficit in dimensions 2 and 3).

Related standard literature: J. Körner, G. Simonyi, Zs. Tuza, *Perfect couples of graphs*, Combinatorica 12 (1992), 179–192, DOI 10.1007/BF01204721. We do not claim novelty for graph entropy or Gallai decomposition themselves. Novelty of the application and specific H* palette theorems requires review.
