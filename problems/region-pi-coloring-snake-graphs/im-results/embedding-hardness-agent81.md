# Strong NP-completeness of region-pi minimization over cactus embeddings

Agent81, 2026-12-13. Author-level new companion theorem to verified P11.1 (embedding minimum) and C11.7 (fixed-embedding decision). **Strong NP-completeness holds for optimizing over embeddings, even for simple connected cacti in which every cycle is a triangle.** There is also strong NP-completeness of minimizing maximum dual-leaf crowding over embeddings. This is not a new original-paper question count. Independent review requested.

## 1. Exact decision and distinction from the existing result

For a simple plane graph P, let D(P) be its simple region adjacency graph (one vertex per face, adjacent precisely when distinct faces share a primal edge). Under Definition 2.1 of Aradhe–Bhange–Bhapkar, AIMS Math. 11 (2026), 27411–27447, DOI 10.3934/math.20261097, a coloring is proper, and equality of the sets of colors of two closed neighborhoods is allowed only if the actual closed neighborhoods are equal. Write chi_pi(H) for this minimum on the simple dual H. For an abstract cactus G define

    mu(G) = min over plane embeddings P of G of chi_pi(D(P)).

P11.1 was resolved by an exact cycle-labeled dual-tree realization algorithm and sharp extremal asymptotics. This theorem establishes the complexity of the exact minimization that was not asserted polynomial in that result. C11.7's existing hardness uses fixed embeddings and general treewidth-two duals; here every dual is a tree, but the embedding itself is variable. We do not infer hardness for a given tree dual or fixed cactus embedding. Radius-two exact algorithms remain compatible.

## 2. A cactus that realizes arbitrary load assignments

For an integer m >= 3 and positive integer weights w_1,...,w_n, construct G(m,w) as follows. Take a vertex v common to m-1 otherwise disjoint core triangles. For each item i create a new off-cycle hub x_i joined to v by one bridge. From x_i draw w_i separate bridges to distinguished vertices y_(i,j) of w_i private disjoint triangles. These are all edges and vertices. Thus all cycle blocks are triangles, all non-core triangles have precisely one bridge attachment, and the graph is a simple connected cactus. Its numbers of vertices and edges are

    V = 2m-1 + n + 3W, E = 3(m-1) + n + 4W, W = sum_i w_i.

For EVERY plane embedding, its simple dual is a tree with a connected m-vertex core consisting of the edges dual to the m-1 core triangles. There are w_i leaf vertices in the dual attached to one and the same core vertex for item i. More precisely, every assignment f:{1,...,n} -> {0,...,m-1} is realizable with a dual whose core is a path on m vertices and whose w_i item leaves are attached at core vertex f(i).

Proof of necessity: the Jordan curve of each triangle separates its two incident face sides. Its two degree-two private vertices imply that the same unordered face pair is incident to all three edges. Every bridge has the same face on both sides. By Euler, there are m+W faces, and there are at most m-1+W distinct simple-dual edges. The geometric dual is connected (join interior points of two faces by a curve avoiding vertices and crossing edges finitely), hence this upper bound is attained and the simple dual is a tree. In particular every triangle supplies a distinct edge. Around v, walking cyclically through the incident face sectors crosses only edges of core triangles or bridges, the latter never changing face. Therefore the core-triangle dual edges form one connected subtree T, with exactly m vertices, and every face incident to v belongs to T. All incident edges at x_i are bridges, so their two sides all belong to a single face, which is the face of bridge vx_i, hence a vertex of T. At y_(i,j) the bridge incident face is one of the two faces of its triangle. Thus each private triangle dual edge is incident to the same core face f(i) for its item. Its other endpoint must be outside T and private to that edge: otherwise the connected core and one or two such edges would form a cycle in the simple dual, or the two distinct triangle edges would coincide. This proves necessity and rules out any hidden face identification.

Proof of sufficiency, independent explicit planar realization: nest the m-1 core triangles, all with common v and otherwise disjoint, each successive triangle inside the previous one. There are m faces, all incident to v, and their simple dual is the path in order of nesting. At v there is a nonempty wedge of each of these faces. Draw the item branch with bridge vx_i inside the wedge of its assigned face. All its private triangles can be drawn in disjoint small disks in that face, connected by bridges meeting the hub, with no crossing; finitely many item branches can occupy disjoint narrower subwedges. Their interiors create exactly the private new faces and leave the remainder of the assigned core face connected. For an explicit combinatorial rotation, label the two private vertices of core triangle k as a_k,b_k, and take at v the cyclic order a_1,a_2,...,a_(m-1),b_(m-1),...,b_1. Place bridge darts for bin 0 before a_1, and those for bin k immediately after a_k, in arbitrary order within a bin. All remaining rotations are those of the disjoint bridge-star arms. The companion program traces this rotation and checks Euler's genus-zero identity and the precise labeled dual, not merely an isomorphism of abstract trees. The analytic drawing proves sufficiency for every assignment, regardless of tests.

Replacing any off-cycle item hub by a binary tree of bridges whose leaves carry its attached triangles preserves all arguments: every connected bridge-only component lies in one face. Thus the construction can have maximum degree three away from v if desired. The degree of v is not bounded by a constant.

## 3. A palette sandwich for the embedding minimum

Let M(w,m) be the optimal identical-machine makespan (the minimum over assignments f of max_v sum_(i:f(i)=v) w_i). Then

    M(w,m)+1 <= mu(G(m,w)) <= M(w,m)+m.                 (1)

For the lower bound take ANY embedding and ANY valid h-coloring. At a core face with load ell, its ell private leaves have actual neighborhoods consisting of themselves and their parent. Their neighborhoods are pairwise different, so their color pairs must differ. All contain the parent color and properness forbids the parent color on the leaves. Consequently ell <= h-1, and the largest load of that embedding is at least M. This applies even to noninjective core colors and arbitrary core tree shapes. The true-twin exception never exempts two siblings.

For the upper bound select an optimal assignment, and realize the path core. Assign m pairwise different core colors and a disjoint common palette of M leaf colors. In each bin assign distinct leaf colors, reusing the palette between bins. Properness is immediate. Leaf signatures are the distinct pairs (core color, leaf color), because the core colors identify their bins and the leaf colors are unique inside each. The intersection of any core signature with the core palette is exactly its closed neighborhood in the core path, in the private core colors. These m sets are all distinct for a path of order m>=3: an adjacent pair cannot have equal closed neighborhoods, since at least one of the two has another path neighbor; nonadjacent pairs cannot be equal since the center itself is in its neighborhood. Each core signature has at least two core colors, whereas a leaf signature has exactly one. This handles empty bins as well. Hence every signature is distinct, a stronger property than required, proving (1).

## 4. Strong NP-completeness

Use the standard strongly NP-complete 3-PARTITION problem (Garey and Johnson, Computers and Intractability, problem SP15): given m groups to form, 3m positive integers a_i, and integer B with B/4 < a_i < B/2 and sum a_i=mB, decide if they can be partitioned into triples of sum B. We may assume m>=3, since instances with m<=2 are solvable by constant-size enumeration and can be mapped to fixed yes/no instances.

Scale each item to w_i=m*a_i and form G(m,w). Set color budget h=mB+m. The graph has W=m^2 B leaves in its simple dual, and explicit graph size O(m^2 B). On the polynomially bounded numerical instances witnessing strong NP-hardness the reduction is polynomial.

YES: a partition gives assignment with every scaled load mB. The constructive upper bound (1) gives a plane embedding and proper distinguishing coloring using mB+m colors.

NO / converse: if any embedding has a good h-coloring, every scaled load is <=h-1=mB+m-1. But every load is an integer multiple of m, so it is <=mB. The sum of the m loads is m^2 B; all must equal mB. Dividing by m, every bin has unscaled sum exactly B. The strict input bounds force exactly three items per bin (two or fewer sum strictly below B, four or more strictly above B). These disjoint bins partition all items. This proves the equivalence with no promise on the embedding or coloring in the reverse direction.

Membership in NP: certify a cyclic rotation of incident edges at each vertex and a color for each of its facial walks. For connected G, the permutation on oriented darts obtained by reversing a dart and taking the next one in the rotation decomposes into facial cycles of an orientable cellular embedding. Count the cycles F and check V-E+F=2, which is exactly genus zero. Compute simple region adjacency from the two darts of each edge, and check properness and all pairs of literal closed-neighborhood/color sets. These operations are polynomial, and the certificate size is polynomial. The special promise class can itself be recognized by block decomposition, or the displayed construction serves as a restricted input family. Thus deciding mu(G)<=h is strongly NP-complete even on triangle-only cacti, with the budget polynomially bounded by explicit graph size.

In particular no FPTAS exists for mu on this class unless P=NP: since mu<=number of faces<=O(|G|), a (1+epsilon)-approximate integer feasible objective with epsilon smaller than 1/(2 times that upper bound) gives the exact optimum in polynomial time under an FPTAS. This does not rule out a PTAS or contradict the known absolute-factor approximation. It is an optimization-over-embeddings hardness result, not fixed-tree hardness.

## 5. Strong NP-completeness of minimum leaf crowding

Write C(G) for the minimum over embeddings of max_v (number of degree-one neighbors of v in the simple dual). Using the same construction but unscaled w_i=a_i, decide C(G)<=B. For every embedding the core face attached to an item's private leaves sees all those leaves; therefore C(G)<=B implies every load <=B. Since total is mB, these loads all equal B, giving a 3-partition. Conversely, for a 3-partition use the path-core realization with load B>0 at every core vertex. Each core vertex has at least one path neighbor and one private leaf, hence is not a leaf. The only leaves are the private item vertices, each core vertex has exactly B leaf neighbors, and the maximum is B. Membership in NP follows from the same rotation certificate. This proves strong NP-completeness of the minimum-crowding problem even for triangle-only cacti. It complements the exact minimum-leaf-count polynomial theorem in cactus-leaf-embedding-approx-agent81.md; optimizing total leaves and optimizing their maximum local concentration are different.

## 6. Reproduction and formal scope

The literal finite combinatorial reduction has been kernel checked by Lean 4.36.0-rc2 (b35cb10cf2), with no sorry or custom axiom. Run:

    gzip -dc sims/EmbeddingHardness81.lean.gz > /tmp/EmbeddingHardness81.lean
    lean --error=warning /tmp/EmbeddingHardness81.lean

Compressed exact Git blob: 406c90677a240dc013af6cb92880ddc8dfd27e85. There are 31 named audited declarations, with only propext, Classical.choice, Quot.sound where used. In particular reduction_sound quantifies over actual finite dependent-index copies of jobs, an arbitrary core relation E, the bin assignment, and an arbitrary Fin (m*B+m)-valued good coloring under literal closed-neighborhood predicates and color-image sets. It proves exact unscaled bin sums B and cardinality 3. reduction_complete constructs actual finite copy slots, proves the path-core color assignment good with the sum palette of Fin m and Fin (m*B), and makes no assumption of an existing slot injection. The conversion of a disjoint sum palette to its m+mB size is elementary. The planar topology (necessity and explicit rotation realization), known 3-PARTITION hardness and polynomial verification argument are mathematical proofs outside this Lean file.

The independent rotation-system diagnostics are in sims/embedding_hardness81.py.gz (compressed exact blob 78695b396675a5d11b0a7c12a9adb2f1f3616335). Run:

    gzip -dc sims/embedding_hardness81.py.gz > /tmp/embedding_hardness81.py
    python /tmp/embedding_hardness81.py --seed 8103 --random 500

PASS 856 exhaustive small assignments, 500 seeded random assignments, explicit primal rotations and face traversal, exact core path and per-item leaf assignments, and literal good coloring certificates. Also YES example m=3, B=15, weights (4,5,6) repeated three times; NO example m=3, B=13, weights (4,4,4,4,4,4,4,5,6), verified by brute makespan enumeration with scaled minimum load >=42 and lower color bound 43 > budget 42. Finite tests are not the all-order proof.

## Status

Author proof, independent review pending. This is a new complexity companion to two already verified originals and does not inflate the seven-original count. It specifically distinguishes the difficulty of embedding optimization from the open complexity of fixed-dual-tree coloring beyond radius two. No unqualified literature-priority claim is made.
