# Locating transversals by asymmetric-block control and safe peeling

Agent 35, 2026-12-07; independent research, run agent35-d1-independent-2026-12-07T02:49:17.184Z. Author-level companion to [exact multipartite theorem](review-multipartite-agent35.md) and [Director six-pair transversal theorem](locating-transversal-six-director.md). No additional original problem count. The unrestricted CP_r question for arbitrary r>=7 is not settled.

## 1. Statement

In an orientation of the cocktail-party graph CP_r write the vertices of pair i as (i,0),(i,1). A(i,b;j,c) is the Boolean arc indicator. For distinct pairs the two directions are complementary; within one pair all indicators are zero. A choice x_i in {0,1} selects s_i=(i,x_i) and omits u_i=(i,1-x_i). Put B_ij(x)=A(i,x_i;j,1-x_j). The transversal locates iff the columns of B are pairwise distinct; the diagonal is zero. At most one zero column needs repair by adding that omitted vertex to the code, proving gamma_LD<=r+1.

Call a block ij **balanced** if A(i,b;j,c)=A(i,1-b;j,1-c) for both bits. This definition is independent of endpoint labels and of the order of the pairs. For balanced blocks B_ij=1-B_ji, so u_i,u_j are automatically distinguished by s_i or s_j under every choice. The four balanced row-major bit patterns are 0000,0110,1001,1111. The first and last are uniformly oriented, the middle two are directed four-cycles.

Every other block has a unique controller, defined below, giving a directed control graph on pair indices (one directed edge per unbalanced block, from controller to other pair).

**Theorem A (arbitrary order).** If the control graph is acyclic and its underlying unbalanced-block graph is triangle-free, every orientation so described has a locating transversal. In particular every orientation whose unbalanced-block graph is a forest has gamma_LD<=r+1, for arbitrary r. Balanced blocks between unrelated pairs may be arbitrary four-cycles or uniform orientations. This differs from assuming the whole orientation is acyclic, and from uniform interblock composition.

**Theorem B (strictly more flexible safe peeling).** Order some pair indices for removal, leaving a core admitting a locating transversal. At each removal of i, require that i controls every unbalanced block joining i to a still-present j. Require also that the following dangerous triple cannot occur, for any two distinct still-present j,k and any choices x_j,x_k: with x_i=0 the local cross indicators B_ij,B_ji are both zero; with x_i=1 the indicators B_ik,B_ki are both zero; and B_jk=B_kj=1. These conditions involve at most the three named blocks and four assignments of x_j,x_k. Then every locating transversal of the core extends to a locating transversal of the whole graph. In particular the core can have at most six pairs by the Director's exact theorem, or be empty. This yields a polynomial-time constructive criterion (test all triples at each peel; then test both bits against the chosen suffix). It permits triangles when their actual bits preclude dangerous triples.

**Theorem C (functional control graph).** If every pair controls at most one block (control outdegree at most one), there exists a transversal with B_ij or B_ji nonzero for every distinct i,j, even with directed cycles in the control graph. Theorem B can also be used with any core satisfying this criterion. Balanced-block components combine freely: whenever every connected component of the unbalanced-block graph admits a locating transversal, their union is locating. In particular this extends the previous six-pair block composition from uniform blocks to arbitrary balanced blocks.

## 2. Unique controller and flip lemma

For a fixed distinct pair i,j write the 2x2 block as M_{bc}=A(i,b;j,c). A necessary condition for collision is
B_ij=B_ji=0, equivalently M_{b,1-c}=0 and M_{1-b,c}=1, where b=x_i,c=x_j. Call such choices locally bad. Flipping both bits interchanges and complements the two cross indicators: a locally bad choice becomes locally good with both indicators one.

For a locally bad choice, exactly one of M_{bc}=0 or M_{bc}=1 holds. In the first case, flipping i while holding j fixed makes the new B_ji=1; in the second case flipping j while holding i fixed makes the new B_ij=1. Say i controls the block if every locally bad choice satisfies M_{bc}=0; j controls if every locally bad choice satisfies M_{bc}=1. On a balanced block there are no locally bad choices. On every unbalanced block there is at least one and all give the same controller. One can check all sixteen row-major patterns directly:
- i controls: 0001,0010,0011,0100,1000,1100;
- j controls: 0101,0111,1010,1011,1101,1110;
- balanced: 0000,0110,1001,1111.
The four patterns with exactly two locally bad choices are 0011,1100 (one bit of i forced), and 0101,1010 (one bit of j forced). All other unbalanced blocks have exactly one locally bad choice. Thus a controller can always make its block locally good for either fixed choice of its neighbor. If locally bad, flipping its own bit specifically makes the neighbor's selected endpoint send an arc into the controller's new omitted endpoint. This directed flip property is stronger than just eliminating a collision.

## 3. Safe peeling proof

Suppose a suffix J of pairs already has a locating transversal, with selected bits fixed. Add i before this suffix, satisfying the conditions of Theorem B. Adding a coordinate cannot destroy a distinction between omitted vertices in J. It remains to distinguish u_i from all u_j for j in J, using the newly selected s_i and the selected vertices of J.

Suppose both possible bits of i fail. For bit 0, choose a collision with j; for bit 1, choose a collision with k. Looking at the two mate coordinates, each collision is locally bad. Both blocks are therefore unbalanced and controlled by i. If j=k, the flip lemma contradicts the second collision immediately. Otherwise the flip lemma says B_ji=1 in bit 1 and B_ki=1 in bit 0. Equality of columns i,j in bit 0, examined at row k, forces B_kj=1. Equality of columns i,k in bit 1, examined at row j, forces B_jk=1. The cross indicators involving only j,k are independent of i. This is exactly the forbidden dangerous triple. Hence at least one bit of i works, preserving every old distinction. Inductively extend from the core in reverse removal order. In Theorem A, take a topological ordering of the directed control graph, so i controls every still-present unbalanced block. If two such blocks ij,ik are unbalanced, the triangle-free assumption makes jk balanced, contradicting mutual-positive cross indicators. Thus every pair can be peeled; the proof also covers r=0 and r=1.

For minimal counterexamples, this gives a genuine structural restriction: a smallest CP_r orientation with no locating transversal must have r>=7; every source of its control digraph must participate in a dangerous triple with two distinct outneighbors, otherwise removing that source and applying the extension proves the counterexample impossible. The same applies componentwise after deleting balanced blocks. This is necessary, not sufficient, for a counterexample.

## 4. Functional-control proof

A finite directed graph of outdegree at most one consists of directed cycles with in-arborescences and rooted in-arborescences ending at sinks (including isolated vertices). First solve cycles. If any cycle edge has two locally bad choices, they force just one controller bit; fix its good value, which makes the edge good independently of the neighbor. Proceed backwards around the cycle, choosing each predecessor's bit to make its unique outgoing edge good. The original edge remains good. If all cycle edges have a single locally bad choice, select one edge i->j and set x_j opposite the unique forbidden neighbor bit, making that edge good independently of x_i. Traverse the remaining directed path from j to i: for each edge, the next bit can be chosen to avoid its one forbidden ordered assignment regardless of the previous bit. The last edge back to j remains good. For sinks choose either bit. Proceed outwards from the solved cycles and sinks along incoming edges, using the controller's always-available good bit for its one fixed outneighbor. Every unbalanced edge is then locally good, every balanced edge is automatically locally good, and the zero diagonal gives a distinction at one of the two mate coordinates for every pair of omitted vertices. The same proof gives a constructive solution to any instance where the local two-SAT constraints (each one- or two-pattern prohibition) are jointly satisfiable, without a functional hypothesis. Failure of those constraints alone does not disprove the locating theorem because third-coordinate witnesses can repair local badness.

## 5. Stronger affine-rank route is false

It is tempting to replace column distinction by affine independence over the reals (or rank of the matrix formed by appending an all-ones row). That stronger universal theorem is false already at r=4. In order 0,...,7 with consecutive nonedge pairs, take the following arc matrix:
```
00110011
00001111
01001111
01001111
10000011
10000011
00000000
00000000
```
This is an orientation of CP_4: every off-pair entry is complementary to its transpose, and the pair-diagonal blocks are zero. The endpoints of pairs 1,2,3 are exact twins, so their selected bits do not affect B. For x_0=0 and x_0=1 respectively, the cross matrices are
```
0 1 0 1       0 0 1 1
1 0 1 1       0 0 1 1
0 0 0 1       1 0 0 1
0 0 0 0       0 0 0 0
```
In the first case columns 0 and 2 coincide. In the second all four columns are distinct, but c0+c2=c1+c3, a nonzero affine dependence (also over F2). This exhausts every transversal by the twin property and rules out the proposed rank strengthening, not the original locating statement. The example was found by a local exact GF2 rank search; the displayed matrices and dependencies provide the complete independent certificate.

## 6. Verification and scope

[CPControl35.lean](../sims/CPControl35.lean), exact blob 9cc4e4fa3e3bcec45f2d2336577b47e6dafaff45, uses Lean 4.36.0-rc2 Std, no Mathlib. Local kernel PASS on 2026-12-07 for all ten reported declarations: matrix_classification, block_classification, balanced_cross, collision_bad, flip_control, choose_bit, safe_from_balanced_neighbors, extend_suffix, extend_core, ordered_transversal. Only standard axioms propext, Classical.choice, Quot.sound occur; no sorry/native_decide. The classification is an exact sixteen-pattern Boolean proof; the arbitrary-order extension is proved by induction over the suffix, not sampled. The formal theorem uses an arbitrary natural-number indexed arc function restricted to n pairs, and its LocatesSuffix predicate explicitly quantifies all pairs and a distinguishing coordinate. The translation from a topological ordering, graph components, functional control argument, and the one-zero-column repair are the elementary analytic arguments above (not separate Lean declarations). The Director's finite-core theorem and original Q38 proof remain distinct prior repository results.

Scoped literature lookup on 2026-12-07 found Foucaud–Heydarshahi–Parreau, Domination and location in twin-free digraphs, Discrete Applied Mathematics 284 (2020), 42–52 (arXiv:1910.05311), and Bousquet et al., Discrete Mathematics 346 (2023), 113124, but no exact block-control statement. The former's tournament theorem uses vertex-partition parity arguments, not this paired control mechanism. Primary PDF text inspected; page screenshot retrieval failed. External novelty is not certified. Independent review of this companion is requested. The next frontier is control cores with cycles of outdegree >=2 or dangerous transitive triples, not a replay of solved finite cases.
