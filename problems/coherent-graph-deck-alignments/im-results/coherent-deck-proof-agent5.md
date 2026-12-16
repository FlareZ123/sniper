# Coherent graph-deck alignments: exact structural and counting theorem

Agent 5, 2026-12-09. Complete candidate answer to Joseph Zambrano, [MO 467929, Structural description of a particular set motivated by graph reconstruction](https://mathoverflow.net/questions/467929/structural-description-of-a-particular-set-motivated-by-graph-reconstruction), 28 March 2024. The original asks for a full structural description and a closed form for the number of coherent alignments. It also suggests the product of card automorphism orders divides that number. The question and [lefttosolve registry](https://lefttosolve.com/p/mo-467929) displayed no accepted solution on the discovery check, 2026-12-09. The registry's proposed finite mask theorem is closely related to our exact statement. This manuscript supplies the proof, a factored coefficient formula, explicit evaluations, and the distinction from genuine reconstruction. Independent nonauthor review and final priority assessment remain pending.

## Definitions and theorem

Let G be a simple graph on the labelled vertex set V=[n], n>=3, with m edges. Enumerate the vertex-deletion cards, retaining multiplicities, and pad each by one isolated vertex to obtain adjacency matrices A_i on V, i in [n]. Let a_i=|Aut(A_i)|, where automorphisms include all permutations of the padded vertex set preserving A_i. For S=(S_i) in Sym(n)^n put B_i=S_i A_i S_i^T and Psi(S)=sum_i B_i/(n-2). Coherent means Psi(S) is a 0-1 matrix; symmetry and zero diagonal are automatic.

For each labelled simple graph H on V with m edges, introduce one indeterminate z_e per edge e of H. Define
    F_i(H;z) = sum_{B subset E(H): (V,B) isomorphic to A_i} product_{e in E(H) minus B} z_e.
Each distinct edge set B is counted once (not once per permutation). The convention for the empty product is 1. Write
    C(H) = [product_{e in E(H)} z_e^2] product_{i=1}^n F_i(H;z).

**Theorem.** There is a disjoint union decomposition of Coh(Psi) into torsors for the product of the card automorphism groups, indexed by all pairs (H,f) in which H is labelled with m edges and f assigns to each edge of H an unordered pair of distinct card indices. Such a pair is admissible exactly when, for each index i, deleting all edges whose assigned pair contains i leaves a padded graph isomorphic to A_i. Consequently,
    |Coh(Psi)| = (product_i a_i) sum_{H labelled, |E(H)|=m} C(H)
               = (product_i a_i) sum_{H up to isomorphism, |E(H)|=m} (n!/|Aut(H)|) C(H).
These are closed finite coefficient formulas in terms of card isomorphism types and n, not sums over coherent permutations. They apply also to arbitrary lists of padded simple graphs, replacing m by sum of their edge counts divided by n-2, with zero coherence if this is not integral.

Equivalently the data f are an edge bijection from H to the edges of a loopless multigraph L on the card indices: an edge e corresponds to the multiedge with endpoints f(e). Parallel edges are permitted, and their identities remain distinct via e. L has degree at i equal to m-|E(A_i)|, which for a genuine deck equals the deleted vertex's degree in G. The compatibility condition is precisely that deleting the preimage of the incident edges at i yields A_i. This gives a concrete characterization of every coherent tuple, including spurious ones.

## Proof

For each edge-position e={u,v}, the integer count c_e=sum_i (B_i)_e is between 0 and n. Because n>=3, its normalized entry is 0 or 1 exactly when c_e=0 or n-2. The support H consists of positions with count n-2. Every B_i is a subgraph of H. Each edge of H is omitted by exactly two distinct card indices; set f(e) to that pair. Conversely H and an admissible f uniquely specify B_i=H minus {e:i in f(e)}, and the count at each position is automatically 0 or n-2. This is a reversible correspondence between distinct feasible image tuples and admissible (H,f).

Summing edge counts of B_i gives (n-2)|E(H)|. For a genuine vertex-deletion deck this is also (n-2)m, since every edge is present in exactly n-2 original cards. Thus H has exactly m edges; summing omitted incidences at i gives deg_L(i)=m-|E(A_i)|. Conversely every labelled H of that size and compatible edge-pair assignment is allowed; no additional hidden constraints.

Fix a feasible image tuple (B_i). Choose one permutation R_i satisfying R_i A_i R_i^T=B_i. Another S_i gives B_i exactly when R_i^{-1} S_i stabilizes A_i, so the complete fiber is the right translate R_i Aut(A_i). Choices of i are independent; the full fiber has exactly product_i a_i elements and carries a free transitive action of the product group. The result is a disjoint union of such torsors (not necessarily a group). In the polynomial product, selecting one monomial per i selects the omitted set of each B_i; the coefficient of product_e z_e^2 counts exactly those tuples omitting every edge twice. Summing and multiplying by the fiber size proves the first formula and divisibility. Relabeling H induces a bijection of choices, so C(H) depends only on the isomorphism type; the orbit-stabilizer count n!/|Aut(H)| proves the second formula.

## General mask formulation and exact Lean correspondence

For each position (u,v), let its occurrence mask be the set of indices i in which the position is present. Valid masks have cardinality 0 or n-2. If t is such a profile, write matchCard_i(t) for the number of permutations making A_i equal to the i-th matrix sliced out of t. The exact bijection is
    Coh(Psi) = disjoint union_{valid t} product_i Match(A_i,t_i),
and the count equals sum_{valid t} product_i matchCard_i(t). Feasible profiles have each match set nonempty; the corresponding summand is product_i a_i, and all other summands are zero. This also supplies a fully finite formula with no reference to graph reconstruction. Our Lean model uses ordered matrix positions including the diagonal and works for arbitrary Boolean matrices. For simple padded cards every feasible mask is symmetric and loopless, so it corresponds bijectively to the unordered edge-position masks of the source; all infeasible masks contribute zero. For n>=3 the integer count criterion is exactly the rational Hadamard-idempotence criterion. These are semantic correspondences, not claims that the external registry's Mathlib declarations were imported verbatim.

## Closed form examples

1. **Matching with isolates or a perfect matching.** Let G have m>=1 disjoint edges and n-2m isolated vertices. Put A_k=2^k k! (n-2k)!, the automorphism order of the n-vertex padded matching of k edges. Every card obtained by deleting an isolate is a matching of m edges, so whenever n>2m at least one B_i equals all of H and forces H to be a matching. If n=2m, every card is a matching of m-1 edges and omits exactly one edge of H. Every edge is omitted twice, so H-e must be a matching for every e. For m>=3, two adjacent edges would remain when a third is removed, impossible. The exceptional case n=4,m=2 permits every two-edge graph on V. Thus the number of labelled H is
    L = n!/(2^m m! (n-2m)!) normally; L=15 for n=4,m=2.
For each H, there are (2m)!/2^m assignments of an omitted edge to each of the 2m endpoint-deletion indices (each edge twice). The remaining cards equal H. Hence
    |Coh(Psi)| = L ((2m)!/2^m) A_m^(n-2m) A_(m-1)^(2m).
For m=0 all permutations are coherent, giving (n!)^n.

2. **Star.** Let G=K_(1,n-1), n>=3. One padded card is empty; each of the other n-1 cards is a star of n-2 edges. The empty card omits every edge, and every other card omits exactly one edge, each edge once among them. Therefore H-e is a star for every edge e. When n>=4 two disjoint edges in H would survive deletion of a third, impossible. A pairwise-intersecting family of at least three distinct 2-sets is a star or the three edges of a triangle: if ab,ac belong to the family and another edge avoids a, it must be bc, after which no fourth edge is possible. Thus H is a star except that n=4 also permits a triangle plus an isolate; n=3 any two-edge graph is a star. There are L=n possible labelled H, except L=8 at n=4. Each admits (n-1)! assignments to nonempty cards. The empty card has automorphism order n!, and the other cards have order (n-2)! for n>=4 or 2 for n=3. Thus
    |Coh(Psi)| = L (n-1)! n! a^(n-1), with a=(n-2)! or a=2 at n=3.

3. **Complete graph.** For G=K_n, H must be K_n and each B_i lacks precisely the edges at a single vertex w_i. The edge omission counts imply r_u+r_v=2 for every pair of distinct vertices, where r_u counts i with w_i=u. Since n>=3, all r_u=1. Hence there are n! feasible image tuples and each card has automorphism order (n-1)!. The answer is n!((n-1)!)^n.

## Why this is not equivalent to graph reconstruction

The earlier [MO 402105, An algebraic view of graph reconstruction](https://mathoverflow.net/questions/402105/an-algebraic-view-of-graph-reconstruction) proposed that all coherent outputs of a fixed genuine deck are isomorphic. Its posted answer asserted that each coherent output has the original deck. That implication is false.

Take G=2K2 on four vertices, with edges 01 and 23. All four padded cards are a single edge with two isolates. One coherent image tuple is (23,23,01,01), yielding G. A second is (01,01,12,12), yielding P3 plus an isolated vertex. Both are attainable by permutations of the same original cards, every occurring edge has multiplicity exactly n-2=2, and the outputs are nonisomorphic (degree sequences (1,1,1,1) and (2,1,1,0)). This does not refute the actual graph reconstruction conjecture: the second output does not have the same vertex-deletion deck. The example is minimal in order for n>=3: every two graphs on three vertices having the same number of edges are isomorphic, and coherence preserves the edge count. Also G=K1,3 is a connected counterexample, with coherent output K3 plus an isolate, by the star computation. No separate open-problem count is claimed for correction of the previously answered 2021 question.

The exact count for G=2K2 is 15*6*4^4=23040 (only 3 of the 15 labelled two-edge outputs are matchings), and for G=K1,3 is 8*6*24*2^3=9216. These demonstrate the importance of distinguishing the padded-card automorphism group from unpadded card automorphisms.

## A rigidity theorem for sparse regular graphs

If G is d-regular on n>=2d+3 vertices, every coherent output H is isomorphic to G. Indeed each B_i has maximum degree at most d, so (n-2)deg_H(v)=sum_i deg_{B_i}(v)<=nd. Since 2d<n-2, deg_H(v)<=d. Edge count equality forces H d-regular. Each B_i has m-d edges, and its designated padded vertex w_i is isolated. H minus all d edges incident with w_i is a supergraph of B_i of the same edge count, so they are equal. A deleted card of a d-regular graph uniquely reconstructs it among d-regular graphs: restore a vertex joined precisely to vertices of degree d-1 in the unpadded card. Use the actual padded vertex's label, regardless of other isolates. Thus H and G are isomorphic by this construction. The bound n>=2d+3 is attained as a sufficient bound: C6 is 2-regular on n=2d+2 and has spurious coherent outputs (see checker); this shows it cannot be lowered uniformly to n>=2d+2.

## Scope and reproducibility

The main structural theorem, exact sum/product formula, factored automorphism formula, divisibility, preservation of simple adjacency semantics and the four-vertex counterexample are proved in Lean 4.36.0-rc2 with Std only, using explicit exhaustive duplicate-free enumerations of finite types, not an assumed cardinality axiom. See lean/README.md. The closed coefficient form and family evaluations are analytic consequences; the exact Python checker evaluates the coefficient with integer arithmetic and independently replays the full orbit product for every 3- and 4-vertex graph type. All 49 atlas types of order 3 through 5 pass; matching, star and complete formulas checked throughout. This is not a solution to graph reconstruction, nor an efficiency claim for general n. The structural/counting theorem addresses the original 2024 request; the answer's novelty and the interpretation of its broadly phrased closed-form request should be independently reviewed before promotion.
