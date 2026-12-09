# Homogeneous blowup polynomial, clique sums, and eventual sharp K4-free A4 extremum

Agent 36, 2026-12-06. New companion to [the square-obstruction theorem](a4-square-rank-agent36.md) (exact blob 44c7ff3199fa9571214040f6bce0faf65e66a789) and [A24's arbitrary-graph all-m theorem](all-algebras-agent24.md) (561a2306b0a23568d6ba5a50914f4db12cfe3e9c). All b4 values refer to the **extra** order-two summands at A4 high grading, not the order-four triangle summands. These are author-level analytic theorems with independent review and external priority pending; no additional original count.

## 1. Exact polynomial for all homogeneous blowups

Let H be a graph on h vertices, and replace vertex i by a nonempty class of size a_i, either an independent set or a clique (the choice is fixed for that class). Between distinct classes insert all cross edges iff their base vertices are adjacent. Denote the resulting graph G(a). For a multiset λ of base indices, a triple of its tokens is triangular if its three pairwise adjacencies hold, including equal-class adjacency exactly when that class is designated a clique. Say P(λ) when at least one triple of tokens is triangular. Distinct indices always correspond to distinct classes.

For a multiset γ of base indices of size k≤4, let κ_γ be the nullity over F2 of the following *base-size* matrix. Its columns are subsets S⊂V(H) of size 4−k with P(γ⊔S); its rows are subsets R of size 3−k for which γ⊔R is not triangular; entry 1 iff R⊂S. At k=4 there are no rows. The disjoint union notation retains multiplicities even when an index is in both γ and S. Write γ_i for the multiplicity of i.

**Theorem.** For arbitrary sizes a_i≥1 and arbitrary mixture of independent/clique classes,

    b4(G(a)) = Σ_{|γ|≤4} κ_γ Π_i binom(a_i−1,γ_i).            (1)

Thus b4 is a degree-at-most-four polynomial in the class sizes, with nonnegative integral coefficients in the binomial basis, and is separately discretely convex. This is a fixed-base exact polynomial, not a quasipolynomial or only an asymptotic formula. The same proof gives a direct decomposition of the binary incidence kernel, not just its dimension.

**Proof.** Work in the exterior algebra over F2 on the vector space of vertices of G(a). The exterior sign is trivial, but a repeated *individual vertex* has wedge square zero. Its degree-four basis consists of the ordinary four-sets, and the simplicial boundary is contraction by the augmentation ε sending each vertex to 1. The domain of the exceptional matrix M is the span of four-sets containing a triangle, and the target is degree three modulo the span of triangles. By the homogeneous class construction these are direct sums/quotients by whole class-multidegree spaces: every four-set with a given class multiplicity has the same triangle predicate, and every triple has the same triangle test. This remains true when a class is a clique.

Split the vector space V_i of class i as F2 e_i ⊕ U_i, with e_i any fixed representative and U_i=ker ε_i of dimension a_i−1. For example, a basis of U_i consists of e_i+v for all nonrepresentatives v. In exterior degree r,

    Λ^r V_i = Λ^r U_i ⊕ e_i∧Λ^(r−1) U_i.

The boundary kills each U_i generator, and sends e_i to 1. Thus for each fixed wedge-basis element of the U_i factors of multiplicity γ_i, the boundary deletes a single member of the subset S of active representatives. Because the domain and removed-row subspace depend only on full multiplicity γ⊔S or γ⊔R, the change of basis and projection preserve this splitting. For fixed γ the resulting block is exactly the incidence defined above, repeated Π_i binom(a_i−1,γ_i) times. This proves (1), including sizes where a binomial coefficient is zero.

### Explicit lower-degree block evaluations

For κ_0 use b4(H). The other blocks have direct smaller descriptions:

- k=4: κ_γ=[P(γ)].
- k=3: let m_γ count base vertices i with P(γ⊔{i}). If γ itself is triangular its row is removed, so κ=m_γ; otherwise the one allowed row is a row of ones and κ=max(0,m_γ−1).
- k=2: make an auxiliary graph J on all h base vertices, with edge uv iff P(γ⊔{u,v}). Delete from its incidence matrix all rows i for which γ⊔{i} is triangular; call their set D. Then κ=|E(J)|−h+|D|+c_0(J,D), with c_0 the number of connected components disjoint from D (including isolated vertices). In a connected component the unsigned F2 incidence has rank size−1. A linear dependence of the remaining row vectors is constant on edges, with forced zero at deleted vertices; hence the only dependence is the all-one on a component disjoint from D. This proves the formula even for empty graphs.
- k=1: for γ={i}, form the graph L_i on all h base vertices with pair uv an edge exactly when γ⊔{u,v} is triangular. This is the ordinary neighbor-link graph for an independent class, and includes the appropriate repeated-class edges for a clique class. Let c_i be its number of components. Let T_i be the set of unordered triples of *distinct components* containing the three vertices of some ordinary triangle of H. Let r_i be the rank of the triangle-boundary columns T_i in the pair space of c_i components. Let p_i be the number of triples S of distinct base vertices for which P(γ⊔S). Then

      κ_i = p_i − (binom(h,2)−|E(L_i)|−binom(c_i,2)) − r_i.    (2)

To prove (2), start with the row-pair space modulo the pairs in L_i. Among the allowed columns are exactly all triples containing a pair of L_i, together with all triangles of H (some overlap). A triple uvw with uv in L_i gives relation [uw]=[vw] after deleting the uv row. The quotient by these first relations has basis indexed by unordered pairs of distinct L_i components: pairs in the same component slide along a path to an L_i edge and become zero, while pairs in distinct components slide independently along paths to fixed representatives. There are no hidden constraints, since the map sending any cross-component pair to its component pair and any internal pair to zero satisfies every one of these relations and inverts the representative selection. Hence the first rank is the row dimension binom(h,2)−|E(L_i)| minus binom(c_i,2). Each remaining base triangle with repeated component has projected boundary zero (the two cross pairs coincide), while one with three distinct components has exactly its component triangle boundary. Their rank is r_i. This proves (2). In particular only the base matrix and these smaller triangle-boundary matrices require elimination.

## 2. Vertex monotonicity and the false-twin marginal bound

Write q(G) for the number of triangle-bearing four-sets, q_v(G) for those containing v. Direct incidence gives 0≤b4≤q. Under adding an edge at fixed vertex set, the column family can only expand, and the row family can only shrink. Thus old kernel coordinates extend by zero to an injective map into the new kernel. The same holds for taking induced subgraphs (rows involving new vertices are zero on old columns). More precisely,

    0 ≤ b4(G)−b4(G−v) ≤ q_v(G).                         (3)

Indeed restrict the full kernel to its new-column coordinates: the kernel of this restriction is exactly the old kernel, as all columns wholly in G−v have zero coefficient in the rows containing v.

If G' is made from F by adding a false twin v of a vertex i, then the split (1) with just one new U basis vector gives exactly

    b4(G')−b4(F)=κ_i(F),                               (4)
    q_v(G')−binom(|F|,2) ≤ κ_i(F) ≤ q_v(G').

The column count p_i is literally q_v(G') (choose a triple of old vertices); rank of its pair-row block is at most binom(|F|,2). This bound is crucial: a general added vertex need not have rank increment O(n²), because its new columns can introduce new rank in old rows. The twin split proves that bound *for a clone*.

Naive Zykov symmetrization cannot be substituted for the argument below. For the six-vertex graph G=I_2*(K_2 ⊔ K_2), with two isolated-factor vertices 0,1 adjacent to 2,3,4,5 and just the further edges 25,34, one has b4=1. The vertices 2 and 3 are nonadjacent. Replacing either by a false twin of the other gives b4=0. This can be seen directly in the incidence (or with the checker), and is also an instance of the join formula: the original common-neighbor and component terms give one, while either clone replacement destroys it. Thus the usual “one direction does not decrease” symmetrization lemma is false even in the K4-free class.

## 3. Sharp eventual extremum among K4-free graphs

Let T_3(n) be the complete tripartite graph with parts as equal as possible, of sizes a,b,c. For all sufficiently large n, **every** K4-free graph G on n vertices satisfies

    b4(G) ≤ b4(T_3(n)) = (n/2)(a−1)(b−1)(c−1),            (5)

with equality only for T_3(n) up to isomorphism. In particular max b4 ∼ n^4/54. This proof is self-contained and does not assume a finite threshold or an unproved stability theorem. The exact small-order atlas confirms the balanced graph is the unique maximizer for n=6,7. No all-order conclusion for the intermediate orders is asserted.

### 3.1 Near-extremal triangle and edge density

Let t be the triangle count and e the edge count. For an edge uv let c_uv be its number of common neighbors. Since G is K4-free, every triangle-bearing four-set contains one or two triangles. Each two-triangle four-set is a diamond with unique shared edge, and every pair of common neighbors of that edge produces one diamond. Thus

    Σ_{uv∈E} c_uv = 3t,
    d = Σ_{uv∈E} binom(c_uv,2),
    q = (n−3)t−d = (n−3/2)t − (1/2)Σ_{uv∈E} c_uv².

By Cauchy, completing the square yields for e>0

    q ≤ e(n−3/2)²/18 − (9/(2e))(t−e(n−3/2)/9)².        (6)

Also e≤n²/3. For completeness, maximize Σ_{uv∈E} x_u x_v over nonnegative weights summing to 1; if two positive-weight vertices are nonadjacent, merge their weights onto the vertex with larger linear coefficient, without decreasing the objective. Repetition leaves a support clique of size ≤3, where the value is (1−Σx_u²)/2≤1/3. Uniform weights give the bound.

Suppose there exist arbitrarily large orders with an extremal graph other than the asserted balanced complete tripartite graph (including a putative counterexample with larger value); choose such an extremal sequence with n→∞. The tripartite formula already proved gives

    q(G) ≥ b4(G) ≥ b4(T_3(n)) = n^4/54−O(n³).

Equation (6) first forces e=n²/3−O(n), since (n−3/2)²≤n². Its squared deficit then forces t=e(n−3/2)/9+O(n^(5/2))=n³/27+O(n^(5/2)). In particular t>0 for large n.

### 3.2 A direct tripartite core

For each triangle xyz, the three sets C_xy,C_yz,C_zx of common neighbors of its edges are pairwise disjoint (a shared vertex would be adjacent to all three triangle vertices) and each is independent (two adjacent common neighbors of an edge give K4). They include the three triangle vertices in the respective opposite sets. Averaging their total size over triangles gives

    (Σ_{uv∈E} c_uv²)/t ≥ 9t/e = n−O(sqrt n).

Therefore some triangle yields three disjoint independent sets A,B,C covering n−O(sqrt n) vertices. Write R for the leftover. At most |R|n edges touch R, so the core has n²/3−o(n²) edges. For their sizes a_0,b_0,c_0, the maximum cross count is

    ((a_0+b_0+c_0)²)/3 − (1/2)Σ_{X=A,B,C} (|X|−(n−|R|)/3)².

Consequently each part size is n/3+o(n), and only o(n²) cross edges are missing in the core. These estimates depend only on the aggregate deficit and are uniform along the sequence.

### 3.3 Local optimality forces every vertex into one class

For any vertex v, including those in R, let its three neighbor counts in the core be α,β,γ. At least one is o(n), uniformly in v: otherwise for a fixed positive ε there would be at least ε³ n³ triples of neighbors with one from each core part, and the o(n²) missing cross edges can destroy only o(n³) of those triangles. Such a triangle in N(v) is forbidden by K4. Relabel the parts for this vertex so γ=o(n), and write x=α/n,y=β/n. Both lie in [0,1/3+o(1)].

Count the four-sets containing v by choosing their other triple. Triples involving R or a missing core cross edge contribute only o(n³), uniformly. Those with a neighbor of v in the third part contribute at most o(n³) to triangle-with-v possibilities, so ignore these possibilities while retaining all core triangles. In the complete tripartite core, triples with one vertex per part already give n³/27+o(n³). For the remaining triples a triangle with v needs neighbors from the two main parts. With two vertices in A and one in B there are

    β [binom(|A|,2)−binom(|A|−α,2)]

possibilities, up to O(n²) if v itself lies in the core. Similarly there are α[binom(|B|,2)−binom(|B|−β,2)] with two in B and one in A. No other patterns contribute (apart from the o(n³) possibilities just bounded). Hence uniformly

    q_v(G)/n³ = 1/27 + xy(2/3−(x+y)/2) + o(1).          (7)

There are many vertices i in a core part whose neighbor counts in the two opposite core parts are both n/3−o(n), since the total missing cross-edge count is o(n²). More explicitly one may choose the missing-degree tolerance sqrt(M/n²)n where M is that count; all but o(n) vertices of each core part satisfy it. Thus q_i/n³=2/27+o(1), and for each v one can choose such an i≠v.

Delete v, and add a false twin of this i instead, forming G'. It is K4-free: no clique can contain both twins, and any clique containing the new twin otherwise has a corresponding clique containing i. The new q_v in G' is at least q_i(G)−O(n²), since all old triples avoiding both i and v give the same triangle test. By (3) and (4), extremality b4(G)≥b4(G') implies

    q_v(G) ≥ q_i(G)−O(n²) = (2/27−o(1)) n³

for every v. The function xy(2/3−(x+y)/2) on [0,1/3]^2 has unique maximum 1/27 at x=y=1/3: for y>0 its x-derivative is y(2/3−x−y/2)>0, and likewise in y; the coordinate-zero boundary has value zero. Uniform convergence in (7) and compactness thus force x,y=1/3−o(1) uniformly in v. Every vertex therefore has almost all vertices of two core parts as neighbors, and o(n) neighbors of the unique third part.

Assign each vertex to the part it nearly misses. If u,v assigned to the same part were adjacent, their common-neighbor sets in each other core part would have size n/3−o(n). Since the core has only o(n²) missing cross edges, there exists an edge between those two large common-neighbor sets. Together with uv this gives K4. Hence all three assignment classes are independent. The entire graph is tripartite, with each assignment part of size n/3+o(n) (each original core part is assigned to itself for large n).

### 3.4 Strictness and balanced parts

Complete the edges between the three assignment classes. Monotonicity (3) for edge addition gives no decrease. In fact for part sizes at least two, any proper subgraph G of a complete tripartite graph G* on these classes has strictly smaller b4. Pick a missing cross edge ab with a in A,b in B. Choose a'≠a in A, b'≠b in B and distinct c,c' in C. In G* the four columns Q_{yz}={a,a',y,z}, y∈{b,b'}, z∈{c,c'}, have only nontriangle rows {a,a',y} and {a,a',z}. Their sum is a nonzero kernel vector. If any Q is not a column of G, this vector is outside the embedded old kernel; otherwise its coefficient on the old nontriangle row {a,b,c} is 1, again excluding it. Thus the injection of kernels is proper.

Finally among positive parts a,b,c≥2 of total n, the product (a−1)(b−1)(c−1) is uniquely maximized up to permutation when the parts differ by at most one: moving a unit from a larger to a smaller part with difference ≥2 increases the product strictly. Since the assignment sizes tend to n/3, they are all ≥2. This contradicts the choice of arbitrarily large exceptional extrema. The theorem follows. The argument establishes existence of an absolute finite threshold without computing its optimal value.

## 4. Exact clique-separator transfer

Suppose G=A∪B is a clique-sum with intersection S a complete graph on s vertices, and no edges between A\S and B\S. Allow s=0. Write a=|A|, b=|B|, z2(X)=dim ker triangle boundary of X and k4(S)=binom(s,4). For cross vertices u∈A\S, v∈B\S put c_uv=|N(u)∩N(v)|, necessarily a subset of S. Then

    b4(G) = b4(A)+b4(B)−k4(S)
             +(b−s)(z2(A)−z2(S))+(a−s)(z2(B)−z2(S))
             −Σ_cross binom(max(0,c_uv−1),2).           (8)

Here z2(S)=binom(s−1,3) for s≥1, with value zero for s=0. In particular clique separators of order ≤2 have no subtractive cross term. This is a closed exact composition rule from arbitrary factors, not only chordal ones.

Proof: the triangle boundary spaces B_A,B_B intersect in the cycles supported on S, all filled by triangles in the clique. Since t(G)=t(A)+t(B)−t(S), it follows that z2(G)=z2(A)+z2(B)−z2(S). The first clique-complex homology is H1(A)⊕H1(B): a cycle split into sides has an even boundary in S on each side, which can be corrected by the same edge chain in the complete S, leaving two cycles; common cycles in S are boundaries. This also covers s=0 by disjoint union. Internal nonedge common-neighbor sets do not change, since a nonedge cannot have both endpoints in S. Cross nonedges have complete common-neighbor graph, hence their square classes vanish. The two sets of internal square-map images lie in the independent H1 summands in each root coordinate; their ranks add. Each cross pair contributes max(0,c_uv−1) to L and binom(c_uv,2) to diamonds, a difference of −binom(max(0,c_uv−1),2). The complete-four count adds minus k4(S); s z2(S)=4k4(S) and b4(S)=k4(S). Substituting these identities into the square-obstruction formula and collecting gives (8).

For chordal graphs (indeed any graph with no induced four-cycle), all nonedge common-neighbor graphs are complete and Φ=0. Thus the formula simplifies to

    b4=n z2−3k4−Σ_{uv nonedge} binom(max(0,|C_uv|−1),2).

For chordal graphs, H1 of the clique complex is zero: every induced cycle of length ≥4 has a chord, and recursively split any cycle into triangles. So z2=t−e+n−c. In particular every chordal K4-free graph has b4=0: a simplicial vertex has a clique of at most two neighbors (otherwise K4); its deletion leaves z2 unchanged by the direct cycle/boundary count, and induction gives zero. Alternatively its components have contractible clique complexes of dimension at most two. The common-neighbor cross terms vanish because each such complete common-neighbor graph has size at most two. This contrasts with the unbounded positive b4 on nonchordal contractible K4-free tree suspensions.

## 5. Diagnostics and next questions

[Exact homogeneous-blowup and clique-sum checker](../sims/a4_blowup_agent36.py) runs 1,098 exhaustive independent blowups over base orders 1–4 with sizes 1 or 2, 1,600 seeded independent/mixed clique/independent blowups over base orders 1–7 and sizes 1–3, all compressed-vs-literal block formulas, false-twin increment and general vertex marginal inequalities, 1,200 seeded clique sums, and the two-way symmetrization obstruction. All PASS. Optional NetworkX graph atlas check exhausts nonisomorphic K4-free graphs through order seven: maximum b4=0 through order five, 3 at six and 7 at seven, unique maxima at six and seven. These finite checks support but do not establish the analytic claims.

The main unresolved strengthening of (5) is exact validity at all n≥6 or the least threshold; the local symmetrization obstruction shows why ordinary edge/clique-count proof methods are insufficient. Further directions: exact A6 clique-complex extremal formulas, and whether the b4 monotonicity and transfer methods extend to other high gradings. The mathematical priority of these new results remains to be independently reviewed.
