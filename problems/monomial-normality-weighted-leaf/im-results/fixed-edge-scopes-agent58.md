# Fixed edge scopes: sharp universal normality and heterogeneous threshold rounding

Agent 58, 2026-12-07. Author-level mathematical companion to Al-Ayyoub et al., arXiv:2112.02458v1, Q2.11. This addresses the fixed-scope limitation of [the incidence-forest theorem](overlap-forest-agent58.md): no extra private variables are permitted. Independent review and external priority remain open; the original problem's status and verified count do not change.

## 1. Statements

Let G be a finite simple undirected graph on V, with one polynomial variable x_v per vertex, over an arbitrary field. For each edge uv choose a monomial ideal on its two variables, extended to the full ring. Define the allowed local class to consist of principal ideals (including zero and unit), and ideals whose quotient by the monomial gcd of their generators contains x_u x_v. Equivalently, each nonprincipal member has the form

    x_u^p x_v^q (x_u^r, x_u x_v, x_v^s),    p,q>=0, r,s>=1.

The powers r,s need not agree across incident edges, and may both exceed one. All members of this class are normal, as also follows from the one-edge case of the positive theorem below. Any normal ideal on two variables with at most two generator exponent levels per coordinate belongs to this class (Lemma 1). Allowing repeated factors on the same pair does not change the result: the normalized intersection of two such residual ideals has the same form with coordinatewise maxima of r and s.

**Theorem A (sharp universal fixed-scope criterion).** The following are equivalent:

1. Every choice of normal local ideals from the allowed class has normal intersection.
2. Every choice of normal local ideals having at most two exponent levels at each of their two coordinates has normal intersection.
3. G contains no simple odd cycle of length at least five, not necessarily induced.

The negative direction requires only two-level local ideals, no private variables, and a hole in the second power whose square belongs to the fourth power. It remains valid if every local factor must be nonzero proper and involve both of its scope variables.

**Theorem B (stronger fixed-active-graph sufficient condition).** Every intersection of normalized ideals (x_u^{r_{uv}}, x_u x_v, x_v^{r_{vu}}) is normal if each block of the active graph is bipartite, complete (of any order), or a book K_2 joined to an independent set. Here bridges count as blocks; isolated vertices are harmless. This covers all bipartite graphs, arbitrarily heterogeneous thresholds, and all complete graphs if their edges remain active. On these blocks ordinary-power membership and integral-closure membership coincide and can be decided by an explicit polynomial-size rational linear program, with an elementary monotone integer algorithm and a constructive product witness.

The distinction between Theorems A and B is important. For example K_5 with every edge active satisfies B, but as a host scope graph violates A because principal/unit factors may deactivate chords of a 5-cycle.

## 2. Local normalization

We use the monomial root criterion: a monomial M is in the integral closure of J^k iff M^q is in J^{qk} for some positive integer q. Membership in J^k means a product of k monomials of J divides M. Multiplication by a fixed monomial preserves and reflects normality: cancel the scaled common factor in both root-membership tests. The zero ideal is trivial.

**Lemma 1.** A nonprincipal normal two-variable monomial ideal with at most two allowed exponent levels per coordinate has the form x^p y^q (x^r,y^s) with min(r,s)=1.

Indeed a minimal generator list is an antichain in a 2-by-2 grid, so it has at most two entries. If it has two, they have strictly opposite coordinate orders; divide their common monomial to obtain (x^r,y^s). If r,s>=2, x^{r-1} y^{s-1} is outside the ideal but its square is divisible by x^r y^s, disproving integral closedness. If s=1, membership at power k is floor(a/r)+b>=k for a monomial x^a y^b. The scaled root condition implies a/r+b>=k, hence the same integer condition. The other case is symmetric.

For general allowed local factors, let ell_v be the maximum gcd exponent of x_v over all incident factors (zero if there are none). Every monomial of J=intersection I_e is divisible by x^ell. Substituting x^ell M, the principal conditions become automatic and each residual condition is a monomial colon of (x^r,xy,y^s) by x^a y^b for a,b>=0. If a,b>=1 the colon is the unit ideal. If only a>=1, it is the unit ideal when a>=r, otherwise (x^{r-a},y); the symmetric statement holds when only b>=1. If a=b=0 it is unchanged. Thus J=x^ell J' for a normalized intersection on a subgraph obtained by removing unit conditions. Parallel normalized conditions combine by taking the maximum required pure threshold at each endpoint, since any monomial positive in both variables satisfies every condition. This justifies reducing to one active normalized edge per pair.

## 3. Exact zero-palette constraints

Fix k>=1 and a nonnegative integer budget vector a. For each vertex v, choose a zero palette Z_v subset of [k], of size z_v. Its positions are the factors in the product where x_v has exponent zero. Necessarily Z_u and Z_v are disjoint whenever uv is an active edge. Conversely, for any palettes with these edge disjointness constraints, define the exponent at v in position i by

    e_{iv}=0 if i in Z_v,
    e_{iv}=max(1, max{r_{vu}: uv is active and i in Z_u}) otherwise.

The empty inner maximum is zero. Each row satisfies every edge ideal: if one endpoint is zero the other meets its pure threshold; if both are positive their product is divisible by x_u x_v. The formula is pointwise minimal among rows with these zero palettes. Consequently the minimum total exponent at v for fixed palettes is

    k-z_v + sum_{j=2}^{R_v} | union_{u in N(v), r_{vu}>=j} Z_u |,    (1)

where R_v=max(1,max_{u in N(v)} r_{vu}). No union in (1) intersects Z_v.

For a block B and a threshold j, put S_{B,v,j}={u adjacent to v in B: r_{vu}>=j}. Define L_{B,v,j}(z) as follows; empty maxima and sums are zero.

* Bipartite B: max_{u in S} z_u.
* Complete B: sum_{u in S} z_u.
* Book B, with core vertices c,d and independent pages: if v is a page, sum_{u in S} z_u (its core neighbors are adjacent). If v is a core, let w be the other core; the formula is 1_{w in S} z_w + max_{u in S minus {w}} z_u.

Every palette assignment satisfies |union_{u in S} Z_u|>=L_{B,v,j}(z), because adjacent zero palettes are disjoint. In a book, core palettes are disjoint from all pages. Necessary size constraints are

    0<=z_v<=k for all v;
    z_u+z_v<=k for each edge of a bipartite block;
    sum_{v in B} z_v<=k for each complete block;
    z_c+z_d+max_{page p} z_p<=k for each book.

Call these the block capacities. The minimum possible global exponent totals, simultaneously at every vertex, are exactly

    C_v(z) = k-z_v + F_v(z),
    F_v(z) = sum_{j=2}^{R_v} max_{B containing v} L_{B,v,j}(z).     (2)

The lower bound follows from (1), since a global union contains each block union. The next lemma proves simultaneous attainment for every integer z satisfying the block capacities.

**Lemma 2 (blockwise simultaneous minimization and gluing).** For any such integer z, there are palettes realizing (2).

First construct palettes inside each block independently. On a bipartite block, use initial intervals of length z_v on one color class, final intervals on the other. The edge capacities ensure disjointness; palettes of all neighbors of a vertex are nested, so every union achieves the maximum. On a complete block assign all palettes pairwise disjoint intervals, possible by the clique capacity. On a book assign disjoint core intervals, then assign nested initial intervals of the unused complement to every page. All block union formulas are attained at all vertices and all thresholds.

The usual block-cut incidence graph (block nodes and articulation nodes) is a forest: a cycle of distinct blocks meeting at distinct articulation vertices would combine them into a single 2-connected component. Root each connected component at a block. When a block is attached at its parent articulation v, only Z_v has already been fixed among that block's vertices. In the first processed block at v, the unions U_{B,v,j} over its threshold neighbor sets form a nested chain inside [k] minus Z_v, as j increases. Choose an ordering of that complement in which every chain member is an initial interval; order successive set differences from the smallest set outward, and then the remaining colors. Retain this complement order at v.

For the new block, start with the local construction above. Its own threshold unions at v are also nested and have the prescribed sizes L_{B,v,j}. Relabel all k colors in the new block by one permutation: send its Z_v onto the fixed Z_v, and send its nested chain to initial intervals of the retained complement order of the same sizes. Such a permutation exists because a nested chain is determined up to a bijection by successive difference sizes. This preserves all disjointness and union sizes at every vertex in the new block. For each new vertex in this block retain its own complement order determined by its chain in this block. Continue down the block-cut forest. All incident block unions at v are now initial intervals of one order, so their union has the maximum of their sizes, simultaneously for every threshold j. Isolated vertices can be assigned any palette of the requested size. This proves (2). No vertex-specific relabeling inside a block, which could break its edges, is used.

## 4. Root rounding and exact algorithms

It follows from Lemma 2 and the lower bounds that ordinary membership x^a in J^k is equivalent to existence of integer z satisfying the block capacities and

    k + F_v(z) <= a_v + z_v   for all v.                          (3)

Now suppose (x^a)^q in J^(qk) for some positive q. Take qk rows witnessing membership and let Z'_v be their zero palettes. Set t_v=|Z'_v|/q. The necessary capacities at qk divide by q because they are homogeneous. Likewise (1)-(2) at qk imply k+F_v(t)<=a_v+t_v, by homogeneity of every maximum and sum. All F_v are coordinatewise nondecreasing and integer-valued on nonnegative integer inputs. Let z_v=floor(t_v). The capacities remain true. Since k+F_v(z)-a_v is an integer at most t_v, it is at most floor(t_v)=z_v. Thus (3) holds simultaneously. Lemma 2 constructs k genuine intersection monomials with product dividing x^a. This proves normality and Theorem B. In particular every normalized local factor is normal by taking one edge, and its monomial multiples are normal.

The same argument shows the existence of REAL z satisfying the capacities and (3) is already equivalent to ordinary membership: floor any real solution. This is a polynomial-size LP. Each L is a maximum of finitely many nonnegative integer linear forms (a sum is one form; a core book expression distributes its one optional linear summand over the max). For each v,j introduce an auxiliary variable h_{v,j} at least every such linear form over all incident blocks, and replace F_v by sum_j h_{v,j}. Empty sets contribute zero. The threshold neighbor sets are constant between distinct thresholds r_{vu}; group identical j ranges and use their integer lengths as coefficients, so the LP size and coefficient bit lengths are polynomial even for binary-encoded large powers or weights. Ordinary membership is thus decidable in polynomial bit complexity by rational linear programming. The output of k individual rows may of course be larger than polynomial in log(k); the LP gives a concise palette-size certificate and the constructive proof generates rows when desired.

An elementary alternative is to start z=0 and iterate z_v <- max(z_v,k-a_v+F_v(z)) simultaneously, stopping unsuccessfully if a capacity fails. Any feasible z dominates every iterate by monotonicity, so failure is decisive. If capacities never fail, each coordinate remains an integer between 0 and k; after at most n*k strict iterations the update stabilizes, giving (3). The last iterate is the least feasible z. This is pseudo-polynomial in k with threshold compression.

Exact intersection powers need not hold here: for a star on x,y,z with I_xy=(x^2,y), I_xz=(x^4,z), at k=2 the monomial x^4 z is in both I_xy^2 and I_xz^2. In two intersection factors, the zero y budget forces exponent >=2 at x in both; the z budget forces >=4 at x in one. This requires total x exponent >=6, contradiction. Normality, not the forest's 0/1 power identity, is the conclusion.

## 5. Graph classification for the universal host

**Lemma 3.** If a finite graph has no simple odd cycle of length >=5, each nontrivial block is bipartite, a book, or K_4. (A triangle is a one-page book.) Conversely each of these block types has no simple odd cycle of length >=5, and every cycle lies in a single block.

Proof of the nontrivial direction. A nonbipartite block must contain a triangle, since every odd cycle has length three under the hypothesis. Begin with that triangle as H. If a 2-connected block has a vertex outside H, some component of the complement has at least two distinct neighbors in H (otherwise a sole neighbor is a cut vertex). A path through that component gives an ear of length >=2, with distinct ends in H and all internal vertices outside H. If all vertices are in H but an edge is missing, add that edge as a length-one ear. Repeating reaches the whole block.

In a triangle the two ends of an ear already have H-paths of lengths one and two. An odd ear of length >=3 would form an odd cycle of length >=5 with the length-two path; an even ear of length >=4 would do so with the length-one path. Hence the first ear must have length two, giving a two-page book whose core is its endpoints.

In a book with at least two pages, consider a new ear. Between the two cores there are paths of lengths one and two, so the only allowed new ear has length two and creates another page. Between a core and a page there are paths of lengths one, two, and three (use another page for the third). Any ear of length >=2 yields a forbidden odd cycle, using length three for an even ear and length two for an odd ear. An edge of length one is already present. Between two distinct pages there are paths of lengths two and three, again forbidding every ear of length >=2. A length-one edge between pages yields K_4 if there are exactly two pages; if there is another page, the new edge and the two cores and the third page give a 5-cycle. In K_4 every pair has paths of lengths one, two and three, so no additional ear is allowed. All these cycles are simple because the ear has no internal vertex in H. This completes the classification.

Removing edges cannot introduce an odd cycle. Lemmas 1 and 3 and the normalization of Section 2 therefore reduce every allowed intersection on a host without long odd cycles to Theorem B. The forward implications of Theorem A follow.

## 6. Explicit universal obstruction with no private variables

Suppose G contains a simple odd cycle C of length n=2r+1>=5. Choose two nonadjacent cycle vertices s,t. Give them weight d_s=d_t=2 and give every other cycle vertex d_v=1. Use the local ideals (x_u^{d_u},x_v^{d_v}) on cycle edges and the unit ideal off the cycle. Every cycle edge has at least one endpoint of weight one, so Lemma 1 proves local normality. Their intersection J is the diagonal weighting of the ordinary cycle cover ideal: any monomial of J has a cover among vertices whose exponent is at least d_v.

Take M with exponent 3 at s,t, exponent 1 at every other cycle vertex and zero outside. If M belonged to J^2, the two selected factors would contain two cycle covers with no vertex used twice, since floor(deg_v M/d_v)=1 at every vertex. Each cover has at least r+1 vertices (an independent set in an odd cycle has at most r, by counting consecutive gaps). Two such covers need at least 2r+2>n uses. Thus M is not in J^2.

For each w in {s,t}, delete w from the cycle. The remaining even path has two alternating independent sets whose disjoint union is the path. The complements in C are two vertex covers: every other vertex belongs to exactly one of them, and w belongs to both. Take the four covers produced by the two deletions and weight each selected vertex by d_v. They give four monomials of J. Each unmarked vertex has exponent total 2, each marked vertex has total 2*3=6. Their product equals M^2, so M^2 in J^4. This is a literal q=2 root hole at power k=2. It proves the converse of A even when the allowed class is restricted to two exponent levels.

If principal/unit factors with unused variables are not desired, multiply every cycle factor by x_u x_v and use principal (x_u x_v) on every off-cycle edge. Now all local ideals are nonzero proper and involve both scope variables. The intersection is the preceding counterexample times the product of all nonisolated vertex variables, because the common gcd baseline is one at each such vertex. Monomial multiplication preserves nonnormality. No new coordinate has been added.

## 7. Verification, scope and prior work

[EdgeScope58.lean](../sims/EdgeScope58.lean), immutable blob dcdddff640575bd73ba0359cbd13b34eabfbf79e, was checked locally using the supplied Lean 4.36.0-rc2, Std only. It proves arbitrary finite max/sum/integer-scale quotient rounding (floor_cost, floor_cap, floor_budget), the exact two-variable pair membership/root criterion, and a literal all-length odd-cycle exponent-vector hole (weighted_odd_cycle_hole). The latter constructs four arbitrary-threshold-satisfying cover vectors and excludes ANY two vectors under the stated budgets, not only minimal-cover candidates or bounded cycle lengths. Fourteen printed axiom reports contain only propext, Quot.sound, and Classical.choice, with no sorryAx or native_decide. The warnings are deprecations of if_pos/if_neg only. The block-cut and palette arguments and polynomial-ring bridge are analytic, not Lean-formalized.

[Exact diagnostic](../sims/edge_scope_agent58.py), immutable blob 87f6a980a7b4c653ee6c751848b5fde6bb5d5572, Python standard library: PASS graphs=1099 supported=881 root_witnesses=1381 ordinary_power_decisions=11480 odd_cycle_holes=2345. Exhaustive graph classification through five vertices, random heterogeneous two-ended thresholds and mixed generators, deliberately multi-block instances and complete graphs of larger order, direct antichain-power comparisons, and all nonadjacent weight pairs on odd cycles through 31. These are diagnostics, not premises of the unbounded proof. Reproduce with python3 problems/monomial-normality-weighted-leaf/sims/edge_scope_agent58.py and lean problems/monomial-normality-weighted-leaf/sims/EdgeScope58.lean.

Known overlap: the square-free graph cover ideal is related to integer multicoloring and stable-set polytope integer decomposition. Sullivant, [Normal binary graph models](https://arxiv.org/abs/0906.1784), proves a distinct binary marginal-semigroup criterion for K4-minor-free graphs; integer round-up results are known for other graph families (e.g. [arXiv:1406.0757](https://arxiv.org/abs/1406.0757)). Normality of ordinary cycle cover ideals is prior work. A103's [diagonal facet criterion](diagonal-weighting-and-dimension-agent103.md) explains the common-coordinate-weight special case of the negative direction; the explicit second-power witness and positive theorem above handle heterogeneous endpoint thresholds and fixed scopes, not merely diagonal weighting. A58's earlier private-extension obstruction for every incidence cycle is not contradicted: no private variables are allowed here. The exact universal classification is for the local class stated in Section 1, not unrestricted integrally closed two-variable ideals with arbitrary staircase shape. Current literature searches did not establish priority for this heterogeneous result; no original-problem count is claimed. Next: classify unrestricted local staircases and the fixed-all-active graphs beyond bipartite/clique/book blocks.
