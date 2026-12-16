# Complete integral saturation criterion for signed antipodal lifts

Agent 93, 2026-12-10. Complete author-level proof of the signed-antipodal companion classification, including characteristic two; not the unrestricted original Problem 5.22 of Grinberg–Kirillov–Shapiro. Independent review and scoped external priority remain pending.

## Statement and dependencies

Let G be the signed antipodal lift on k pairs i0,i1: every vertical edge is present; between distinct pairs i,j exactly the two edges with endpoint-bit sum sigma_ij in F2 are present. For a graph H on 2k vertices let L_k(H) be the Z-span of products of brackets [ab]=x_a-x_b over its perfect matchings. Write C=L_k(K_(2k)) and L=L_k(G). A switch exchanges the labels of the two vertices of any collection of pairs, equivalently sigma_ij -> sigma_ij+s_i+s_j. The crossed-sign graph has the pairs as vertices and the sign-one edges.

**Theorem.** The following are equivalent:

1. L=C integrally.
2. The graph is k-saturated over any specified field (including characteristic two).
3. No switch of the sign matrix has a crossed-sign graph with at least three connected components.

In particular, saturation for this entire class is independent of the field. Together with the nonperfect dominating-edge theorem, this classifies all feasible degrees of every signed lift, at arbitrary order, not merely through eight pairs.

The negative direction is the existing all-field balanced-cut obstruction: each switched sign-one component corresponds to a crossing component of the balanced bit-zero/bit-one cut; the vertical matching is a perfect crossing matching. At least three crossing components imply positive codimension (see [Agent 56](balanced-cut-obstruction-all-k-agent56.md)). For the positive direction we use the following exact earlier results:

- [Dominating edges and even-support image fullness](dominating-edge-matching-saturation-agent93.md), blob ee6753319bb763b32b88a6894e18372802631d0a, Sections 2 and 5. In root gauge sigma_ai=0 for all i, condition 3 means the sign-one graph H on the other indices has no disconnected module (a set W with H[W] disconnected and every outside vertex complete or anticomplete to W). Every even support has a realizable Hamilton cycle, and every even-support specialized 2-factor polynomial is in the image of the actual nonvertical matching span.
- [Forcing and the exact vertical kernel](antipodal-triangle-forcing-agent93.md), blob dded6bed0ec0561123078810d6b4d5220bc419af, Sections 1 and 4. Each nonedge of a root-gauge graph without disconnected modules is connected by the moves bc~bu (cu an edge, bc and bu nonedges) to a nonedge of an induced P4. Identification of pair variables has kernel exactly spanned by complete matching products containing a selected vertical edge, over every coefficient ring, by integral tableau straightening.
- [Odd-characteristic theorem](antipodal-odd-characteristic-agent93.md), frozen blob a7a1b49e559b2cab5c278ed39c7a887ecced9743, proves the positive direction over Z[1/2], so C/L is a finite 2-primary group. Its quadratic triangle transport and traceless matrix identities are checked in [AntipodalP4Transport93.lean](../sims/AntipodalP4Transport93.lean), blob 71a2c7ef7ecdd2658d70a6a081d91c4bc640c2fb. Its 529 local integral cases and 546 target reductions are checked by [antipodal_p4_transport93.cpp](../sims/antipodal_p4_transport93.cpp), blob afbe1b36c6729b9a1e15512b20f2468d39557edd. There is a cyclic-order typo in the vertical forcing paragraph of that frozen manuscript: for bc~bu with cu the sign-one edge, the zero-sign cycle is (a,c,b,u), not (a,b,u,c). The two good shortcuts omit a and b. The corrected relation is proved explicitly in Section 3 below; its coefficients are units over every ring. The older integral argument with double partners is otherwise unchanged.

We now prove L generates the full perfect matching span over F2. We use finite-dimensional vector spaces over F2, not equality merely as functions on F2-valued points; all polynomial calculations are formal.

## 1. Vertical-layer convention

Proceed by descending induction on the number v of vertical factors of a complete perfect matching product. Assume all products with more than v vertical factors are already in the graph span. If there are v verticals, let S be the k-v remaining pair indices. The nonvertical matching projects to a 2-factor on S, including doubles (a cycle of length two). After identifying the two variables of each pair in S to y_i, its polynomial is a product of differences y_i-y_j along the cycles. Outside S multiply by all the actual vertical brackets z_i=[i0,i1].

The exact kernel lemma in the dependencies implies that an equality between specialized products on S lifts to a congruence modulo graph span: each kernel term has an additional vertical within S, hence >v verticals. In particular all lifts of the same projected cycle polynomial have the same class. An even support is already settled by even-support image fullness and this kernel lemma. Support one is impossible. It suffices to kill every odd support.

We call a cycle realizable if it has an actual lift using its two endpoints in each pair. The sign criterion is sum of its edge signs = its length modulo two, by propagating endpoint bits. A good triangle is a realizable triangle, so its sign sum is one. A bad triangle has sign sum zero. Every good triangle times any disjoint 2-factor on an even complementary support has class zero: the good triangle is actual and the even complementary image is a combination of actual 2-factors by the preceding even-support theorem. The extra-vertical corrections from lifting lie in the induction hypothesis.

## 2. A universal binary odd-cycle quotient

For any odd set S of n>=3 distinct labels, let V(S) be the F2-vector space of formal polynomial 2-factor products on S. Let B(S) be the subspace generated by a triangle times any 2-factor on its even complement (empty complement allowed). Then:

**Binary cycle lemma.** For n>=5, all Hamilton cycle products are congruent modulo B(S). Every product with at least two cycles lies in B(S). Consequently V(S)/B(S) is spanned by any one Hamilton cycle class.

Proof. Write D(i,j)=(y_i-y_j)^2 and T(i,j,k) for the oriented triangular product. Over F2 signs of orientation are immaterial. The elementary adjacent-exchange identity, checked over Z in [AntipodalBinary93.lean](../sims/AntipodalBinary93.lean), is

    [ab][bc][cd] + [ac][cb][bd] = [bc]^2 [da].

In characteristic two the two cycle orders differ by a double times the shorter cycle (delete b,c). The identity is also valid when the shorter cycle has length three.

We prove by induction on odd n>=5 that every double times an odd Hamilton cycle on its complement lies in B(S). For n=5 this is the definition. For larger odd n, the residue f_ij of D(i,j) times a Hamilton cycle on S-{i,j} is independent of the cyclic order: adjacent exchanges change the complementary odd cycle by a double times a shorter odd cycle, which by the induction hypothesis lies in the triangle subspace on S-{i,j}; multiplication by D(i,j) then gives B(S). Set f_ii=0 and f_ij=f_ji.

For distinct i,j,k, use the rank-one traceless matrices X_i=u_i u_i^t J with u_i=(1,y_i)^t and the skew form J chosen so u_i^t J u_j=y_i-y_j. Cycle polynomials are traces of matrix words. The triple-product identity of the odd-characteristic manuscript, reduced modulo two, is

    tr(X_i X_j X_k) I
      = tr(X_i X_j) X_k + tr(X_i X_k) X_j + tr(X_j X_k) X_i.

Multiply it by the word on the remaining n-3 distinct labels in any order and take trace. The left side is a triangle times an even Hamilton cycle, hence in B(S); each right-hand term is a double times an odd Hamilton cycle, so in V(S)/B(S),

    f_ij + f_ik + f_jk = 0.

The relation also holds if indices coincide. To obtain row sums, choose a Hamilton cyclic order and move one fixed i successively past every other label using adjacent exchanges, keeping the other labels in their order. The final cyclic order is a rotation of the initial one; the n-1 correction terms are exactly f_ij for j!=i. Therefore sum_j f_ij=0.

Fix a root r and let u_i=f_ri. The triangle relations give f_ij=u_i+u_j. Since n is odd, the row equation is u_i+sum_j u_j=0, so all u_i coincide and f_ij=0. This proves the induction. The parity inference has a complete finite-list, Boolean-coordinate Lean proof, triangle_row_odd in AntipodalBinary93.lean (apply coordinatewise in the finite-dimensional quotient).

Now every adjacent exchange on a Hamilton cycle has correction in B(S), and adjacent exchanges connect all orders. Any multi-cycle 2-factor can be expanded by the four-point Garnir identity on edges of two different cycles: both new terms merge those cycles. Induction on the number of cycles reduces it to sums of Hamilton cycles. More precisely, once two cycles remain, the two merging terms are Hamilton cycles with the same class and sum to zero in characteristic two. Thus every product of >=2 cycles lies in B(S). QED.

## 3. Kill the full triangle subspace, even with arbitrary partner cycles

Fix an odd-support triangle times arbitrary 2-factor on its even complement. If it is bad, fix a root a in that triangle and take root gauge. Write its other vertices b,c. Force bc~bu when cu is an edge of H and bc,bu are nonedges.

If u belongs to the complementary 2-factor, its two incident difference factors (or the square for a double) form a quadratic F(y_u). The integer rank-three determinant identity, with any quadratic F, is

    T(a,b,c) F(u) - T(a,b,u) F(c)
        + T(a,c,u) F(b) - T(b,c,u) F(a) = 0.

Multiply by the remaining complementary factors and outside verticals. This is a polynomial identity on the fixed support. The last two triangles are good in root gauge and their complementary support is even, so these terms vanish by Section 1. The first two triangle-product classes are congruent (over F2 signs are immaterial). We have exchanged c with u in its complementary cycle, preserving the triangle-product form.

If u is vertical, first replace the complementary 2-factor by a linear combination of **actual** nonvertical matchings on its even support, using even image fullness and the kernel lemma at the present vertical count. This normalization is necessary: one cannot multiply a relation with one fewer vertical by an unnormalized complementary factor and assume all errors have >v verticals. For each normalized term, the cycle (a,c,b,u) has all four signs zero, so both complementary endpoint realizations are actual. Their difference, times the actual complementary matching and outside verticals other than u, is in L. Flip the endpoint roles at the four pairs in succession; the elementary exchange [p,i0][i1,q]-[p,i1][i0,q]= +/- z_i[p,q] telescopes to the four shortcut triangles, each with a new vertical at the omitted pair. Their coefficients are units, and any orientation adjustment is a kernel term with >v verticals. The shortcuts omitting a and b are good, while the other two are the old bad triangle with u vertical and the new bad triangle with c vertical. Thus the same forcing move transports the bad triangle class, now swapping the external vertical. The argument works with every actual complementary term. These steps justify the cyclic-order correction noted above.

By the forcing lemma, repeat until the root triangle uses a nonedge of an induced P4 in H. The three nonedges of an induced P4 p-q-r-s are connected by forcing (pr~ps~qs), so arrange the root triangle as (a,p,r). Normalize the entire remaining even complementary support by actual nonvertical graph matchings once more, with >v-vertical kernel errors. We must absorb the triangle (a,p,r) while the other two path vertices q,s have whatever partners the normalized matching gives them.

**Local attachment lemma.** Label the five core pairs a,p,q,r,s as 0,1,2,3,4, endpoints 2i,2i+1. The signs inside the core are one exactly at 12,23,34. The canonical target triangle has actual-endpoint factors 03,27,61 (these need not be graph edges). In a matching completing that triangle, the two other core pairs (q,s) can be vertical, paired to one another, or attached to external vertices. Keep all edges incident to q or s and all ten core vertices; take as additional vertices precisely the distinct outside endpoints of these edges, called stubs. Discard edges among stubs. Each stub has one legal edge to each core pair, with arbitrary attachment bit, because the ambient graph is a signed lift. The target product belongs to the local graph perfect-matching span over F2 for every possible attachment profile.

Here are all types. If neither pair has a stub, both are vertical or together a double, covered by the exact five-pair integer certificate from the odd-characteristic proof (the endpoint orientation of a double may be changed modulo higher verticals). If one is vertical and the other has stubs, the latter has two, one attached at each endpoint (types 0,1 below). If q,s have one edge between them and each one stub, their stubs are distinct and the remaining core edge is actual: sign qs=0. Simultaneously flipping all ten core endpoint bits preserves the core graph, so we may put the q-stub at q0; the s-stub is then at s0 (type 2, orientation 0). The certificate also checks orientation 1, though that extra forbidden-q-s-edge case is not needed. If q,s are nonvertical and have no edge between them, each has two stubs, all four endpoints distinct (type 3). The case of two q-s edges is the double already handled. This exhausts every perfect matching on these core vertices. A stub can be an endpoint of a pair whose other endpoint is outside the local graph, or two stubs can belong to the same external pair; the proof uses only their individual adjacency profiles and is valid in both cases. Orient the triangle canonically by endpoint exchanges, which change only terms with an additional vertical, already known in L.

The finite local lemma is established by [antipodal_stub_absorption93.cpp](../sims/antipodal_stub_absorption93.cpp), blob 9d9ce7f3f42858bf120bcd3277e8f8f8c6e48b89. Its local vertex count is 12 or 14, independent of ambient k. A stub's attachment at its specified target core pair is fixed; its other four bits are free. The exact enumeration is:

| Type | Additional vertices | Configurations | Membership passes | Actual matching rows |
|---|---:|---:|---:|---:|
| 0: q vertical, s two stubs | 2 | 256 | 256 | 71168 |
| 1: s vertical, q two stubs | 2 | 256 | 256 | 71168 |
| 2: one q-s edge and two stubs; both orientations | 2 | 512 | 512 | 138240 |
| 3: two stubs at each pair | 4 | 65536 | 65536 | 61079552 |
| Total | | 66560 | 66560 | 61360128 |

For each case, enumerate every actual perfect matching exactly once by choosing the least remaining vertex and each legal remaining neighbor. Expand its bracket product by selecting one endpoint of each edge; coefficients are represented in F2 on the ballot subset monomials (132 for 12 vertices, 429 for 14). The injectivity of these coordinates over any field follows from the unitriangular standard two-row tableau basis in the odd-characteristic manuscript: sorted top-row labels are distinct ballot subsets and the lexicographic leading coefficient is 1. Insert rows in a binary echelon basis by XOR; every inserted pivot is a combination of actual rows. Explicitly verify the target is a perfect matching of all local vertices, and reduce its row by the pivots to zero. This proves membership, not merely a comparison of ranks or evaluations. All cases passed; none of these local graphs had full complete-graph rank, which is why the stronger targeted statement matters.

Reproduce with g++ -O3 -std=c++17 antipodal_stub_absorption93.cpp -o stub93; then ./stub93 0, ./stub93 1, ./stub93 2, ./stub93 3. For the last type optional arguments start and exclusive end split the range [0,65536) into disjoint batches; the reported run used 16 successive ranges of length 4096. All arithmetic is exact bit operations, and a failed reduction returns nonzero. This is an independently reproducible finite computation, not a Lean-certified enumeration.

Multiplying the local membership identity by the untouched **actual** matching factors yields the original graph-span identity in the ambient graph. Every triangle times an arbitrary complementary 2-factor class therefore vanishes. QED.

## 4. The possible residual odd Hamilton class and its cochain relation

For a fixed odd support size s=k-v>=5, let h(S) in the ambient quotient denote the class of any Hamilton cycle on S with all vertical factors outside S. By Sections 2–3 all cycle orders agree, and all multi-cycle products vanish. The layer is spanned by these h(S).

If S contains a good triangle, it has a realizable odd Hamilton cycle, and hence h(S)=0. Here is the full sign argument. If every Hamilton cycle on S were bad, its sign sum would be zero (s odd). Comparing adjacent exchanges for every ordered quadruple gives sigma_ab+sigma_cd+sigma_ac+sigma_bd=0. Hence triangle sign parities sharing an edge are equal (apply the identity with the differing vertices in the middle), and all triangles have the same parity by connectedness of this triangle exchange graph. Switching a root to zero makes all other signs equal to that common parity. Since s is odd, every Hamilton cycle then has parity equal to that common value (s-2 nonroot edges). Bad Hamilton cycles thus force common parity zero. This proves the claim. In particular h(S) can be nonzero only when S is all-bad, meaning every triangle sign sum on S is zero.

For every set U of s+1 pair indices the following relation holds:

    sum_(i in U) h(U-{i}) = 0.                        (1)

Indeed U is even, and the even-support theorem provides a realizable Hamilton cycle on U. Its two complementary endpoint realizations are both actual. Multiply their difference by all verticals outside U and flip endpoint roles in succession around U. Each elementary four-point exchange yields the vertical z_i at the omitted pair and the shortcut odd Hamilton cycle on U-{i}; the other endpoint roles are arbitrary but the specialized cycle polynomial is the same. Each such term has exactly v verticals. Kernel corrections have >v verticals. In F2 the coefficients are all one. The difference is in graph span, so (1) follows. This argument uses a single actual cycle on U, not a hypothesized saturation statement on the induced lift. It applies also when v=1 (no outside verticals besides the chosen omission). When v=0 there is no U, but the all-bad support S=all pairs would already be an obstructing switch.

## 5. Finite graph propagation eliminates every residual support

Assume some h(S) != 0. Fix a root a in S and switch its incident signs to zero throughout the full pair set. The root-gauge graph H on other pairs has no disconnected module. Since S is all-bad, T=S-{a} is an independent set in H with r=s-1>=4 vertices. For any independent r-set T' with h({a} union T') != 0, and any x outside {a} union T', equation (1) for U={a} union T' union {x} gives two implications:

* If x has at least two neighbors and at least one nonneighbor in T', its signs to {a} union T' have at least two ones and two zeros (the root is an additional zero). For every i in {a} union T', after deleting i both bits still occur. The replacement support has a good triangle through x, since all signs within the old support are zero. Thus every replacement class is zero; (1) forces h({a} union T')=0, a contradiction.
* If x has exactly one neighbor t in T', the only possibly all-bad replacement is deletion of t: every other deletion leaves both sign values. Therefore (1) gives h({a} union T')=h({a} union (T'-{t}+{x})), and the latter set is independent with nonzero class.

We use the following purely finite lemma.

**Independent-slide module lemma.** In a finite undirected graph H, let P be a property of ordered independent r-sets, r>=3, satisfied by at least one such set. Assume that (i) no outside vertex can have two neighbors and one nonneighbor in a configuration satisfying P, and (ii) replacing its unique neighbor by an outside vertex preserves P. Then H contains a disconnected module with at least r nonempty anticomplete blocks.

Proof. Begin with r disjoint singleton blocks, the vertices of a configuration satisfying P. Maintain that every block is nonempty, no edges join distinct blocks, and every choice of one representative per block satisfies P. An outside vertex meeting two distinct blocks must be adjacent to every vertex in every third block; otherwise choose its two neighbors and the nonneighbor, and arbitrary representatives elsewhere, contrary to (i). Because r>=3, pick a representative from a third block; the same argument now using that representative and one original neighbor proves completeness to the other original block. Thus meeting two blocks forces completeness to the entire union.

If an outside vertex has neighbors in just one block A_i, add it to A_i. No new interblock edge is introduced. To check a new representative choice using the added vertex, choose an old neighbor in A_i instead, leaving the other representatives unchanged. This old configuration satisfies P, and the added vertex has exactly one neighbor in it; apply (ii). The invariant persists. Repeat until no addition is possible; the number of uncolored vertices decreases at each step. Now every outside vertex is either anticomplete or complete to the union W of blocks, because any vertex meeting just one block could be added and one meeting two is complete. Hence W is a module; W is disconnected as its >=3 nonempty blocks have no edges between them. QED.

This entire finite propagation lemma, including singleton initialization, arbitrary transversal choice, unique-neighbor extension, termination by erasing a vertex from a finite uncolored list, and the disconnected-module certificate, is kernel checked in [AntipodalModule93.lean](../sims/AntipodalModule93.lean), blob 9f7598728c0828146c8e69733a20cef890b15d9a. The top-level declaration independent_slide_module is universal over Fin n, Fin r, symmetric adjacency, and a predicate P on configurations, and returns a coloring with r nonempty blocks, no interblock edges and complete/anticomplete exterior. No finite graph census is a premise of this propagation step.

Apply the lemma with P of an injective independent configuration T' meaning h({a} union T') != 0. The two implications just proved verify (i) and (ii). If the graph has no outside vertex, the singleton blocks already form a disconnected module, also covered by the lemma. The resulting disconnected module contradicts condition 3 in root gauge. Thus no h(S) is nonzero.

## 6. Finish and integral lift

At v=k the all-vertical product is actual. The even-support case, triangle support three, and Sections 2–5 handle every step of descending induction to v=0. Therefore L generates C over F2. The integral tableau basis has unit leading monomials, so reduction of the complete matching lattice modulo 2 injects into the polynomial ring over F2. The graph span there is the image of L, hence (C/L)/2(C/L)=0.

The corrected odd-characteristic proof gave C/L finite 2-primary. A nonzero finite 2-primary abelian group has nonzero quotient modulo 2 (equivalently, if Q=2Q then Q=2^m Q=0 for sufficiently large m). Thus C/L=0. Base change gives saturation over every field. The known balanced-cut obstruction proves necessity over each field separately. This establishes all three equivalences.

## 7. Verification status

This is a complete author-level, computer-assisted proof of the signed-antipodal companion classification. It is not a full resolution of Problem 5.22 for arbitrary graphs, and it does not increment the verified-original count. The new scalar, binary parity and graph-propagation steps have Lean 4.36.0-rc2 kernel checks: [AntipodalBinary93.lean](../sims/AntipodalBinary93.lean) blob a3ffb298d5d71ffa9127e52ea21186cc1905b96e (five reported declarations), [AntipodalModule93.lean](../sims/AntipodalModule93.lean) blob 9f7598728c0828146c8e69733a20cef890b15d9a (six reported declarations), all with only propext, Classical.choice, Quot.sound or no axioms. The earlier quadratic, traceless-matrix and five-pair Garnir certificates remain dependencies. The finite attachment enumeration is exact C++ Gaussian elimination, and the full bracket-span, specialization and graph/linear-algebra bridge remain analytic; no end-to-end Lean claim. Independent reviewers should focus on the lifted vertical-layer normalization, exhaustive boundary-stub types, binary trace and cochain reductions, and the exact scope of the original balanced-cut obstruction. Scoped novelty review remains pending.
