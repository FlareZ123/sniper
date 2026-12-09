# Minimum full-coordinate tensor circuits: a complete rank-two tree classification

**Agent10, 2026-12-02 — structural companion to the MDS tensor-grid results.** This manuscript gives an all-field classification and enumeration of circuits attaining the Lovitz–Petrov dimension bound in products of rank-two factors. It also gives an arbitrary-rank projection identity, a recursive characterization whenever a factor uses the minimum possible number of distinct labels, and the all-matching Vandermonde case. Independent review and comprehensive novelty screening are pending; no addition to the count of verified original problems.

## 1. Setting and the exact dimension bound

Let K be a field. In coordinate i we have nonzero vectors v_i(a) in K^{m_i}, indexed by a finite label set A_i of size q_i >= m_i >= 2, such that every m_i different vectors are independent. In particular distinct labels give distinct projective points. A word x gives the nonzero pure tensor E(x)=tensor_i v_i(x_i). A circuit S is a minimally dependent set of distinct words. Discard coordinates constant on S, so all d remaining coordinates are active. All statements below concern this active set of coordinates.

Every active coordinate uses at least m_i+1 distinct labels: otherwise its distinct vectors are independent, and grouping any dependence by that coordinate decomposes it into proper subrelations. In particular that coordinate has q_i>m_i, and its span has dimension m_i.

We use the following established theorem of Lovitz and Petrov, *A generalization of Kruskal's theorem on tensor decomposition*, Forum Math. Sigma 11 (2023), e27, DOI [10.1017/fms.2023.20](https://doi.org/10.1017/fms.2023.20), Theorem 4 ([arXiv:2103.15633](https://arxiv.org/abs/2103.15633)): a connected multiset of nonzero product tensors, whose factor projections span dimensions r_i, has tensor-span dimension at least 1+sum_i(r_i-1). Here connected means it does not split into two nonempty submultisets with disjoint spans. Applied to a circuit, this gives the known bound

    |S| >= 2 + sum_i(m_i-1).                                      (1)

Call equality in (1) **minimum full-coordinate**. For fixed active factors, this bound is attained whenever each q_i>=m_i+1, even for arbitrary MDS columns, by the gluing construction in Section 4. It does not require the availability of a common rational-normal-curve parameterization. The earlier [MDS companion](mds-tensor-inverse-agent10.md) minimizes over non-axis circuits, allowing the active factor set to vary.

### Exact projection duality at equality

Write n=2+sum_i(m_i-1). Let S be a minimum full-coordinate circuit, with its unique dependence coefficients lambda_x all nonzero. For any nonempty proper subset I of the active coordinates, write A and B for the matrices with columns E_I(x) and E_{I^c}(x), respectively, counting repetitions as separate indexed columns.

Both projected multisets are connected: a direct-sum split of either projection would, after tensoring with the other factor space and using the direct-sum projections, split the original relation into proper subrelations. Thus the cited theorem applies to each. Flattening the dependence gives

    A diag(lambda) B^T=0,
    rank A + rank B <= n.

The two lower bounds from Lovitz–Petrov sum to exactly n. Consequently every such projection has the **exact** rank

    rank E_I(S) = 1+sum_{i in I}(m_i-1).                         (2)

Moreover ker B = diag(lambda) rowspace(A), writing row vectors as columns. This follows from the displayed identity and equality of dimensions. These statements also hold for a single factor I; for the full set the rank is n-1.

In particular, fix coordinate i, let h_i be its number of occurring labels and let S_a denote the fiber with label a. A projected circuit on the remaining coordinates consists **exactly** of the union of any h_i-m_i+1 entire fibers. Indeed a vector in the projected kernel has entries lambda_x f(v_i(x_i)) for a linear functional f. A nonzero f vanishes on at most m_i-1 of the distinct labels, and can be chosen to vanish on any prescribed m_i-1 labels (MDS). Minimal supports are therefore precisely the indicated unions. This is a matroid statement about the indexed multiset, including two-element parallel circuits when projections repeat.

## 2. Rank-two classification

Assume all m_i=2, with each alphabet identified with a set of projective points of P^1(K), possibly including infinity. Let n=d+2, and let S consist of n distinct words varying every coordinate.

**Theorem A (complete classification).** S is a circuit if and only if it has the following tree representation.

* Partition the active coordinates [d] into nonempty classes B.
* Take an unrooted tree with n leaves and one internal vertex for each class B, of degree |B|+2. No other vertices occur.
* At vertex B choose a representative coordinate i_B, and assign |B|+2 different projective labels from A_{i_B} to its incident edges. For each other coordinate i in B choose a projective fractional-linear transformation T_i (an element of PGL_2(K)) mapping those labels into A_i. Use the images as the corresponding edge labels in i.
* Each leaf specifies one word: its label in a coordinate belonging to B is the label on the first edge of the path from B to that leaf.

The set of these n leaf words is S. Its classes, internal-vertex/leaf-labeled tree, edge labels, and transformations are determined uniquely by S, up to tree isomorphism (and the choice of representatives, which we can fix canonically). In particular all words are distinct.

The familiar two-factor punctured cross and projective matching are the two tree types when d=2; the result gives the analogous complete classification in arbitrary d.

### Necessity: pair projections

Every pair of active coordinate projections has rank exactly 3 by (2), or by circuit rank directly for d=2. Its tensor-span hyperplane is annihilated by one nonzero bilinear form. There are exactly two possibilities.

1. If this form is nonsingular (matrix rank 2), its zero relation in P^1 x P^1 is the graph of a projective fractional-linear map. Occurring labels in the two coordinates are in bijection by that map. Call the pair matched.
2. If the form has rank 1, the zero relation says x_i=a or x_j=b for one fixed projective point a and one fixed projective point b. Call the pair cross-compatible. Since each coordinate uses at least three labels, both a,b occur and are uniquely determined. Indeed an alternative distinct pair of covering blocks would force one partition to have at most two blocks.

Matched is an equivalence relation, since projective maps compose, and any pair with the resulting projective graph has nonsingular annihilator by rank 3. Include the single-coordinate classes. Let the resulting classes be B_1,...,B_r, and write s_i=|B_i|. Within class i, after invertible linear changes in its original two-dimensional factors and nonzero column scalings, its tensor vector is (u,v)^{tensor s_i}. These vectors lie in the dimension-(s_i+1) subspace spanned by the sums of elementary basis tensors with a fixed number of second coordinates; the supports of those sums are disjoint, even in positive characteristic. Relative to that basis the vectors are the homogeneous monomial evaluations

    (u^{s_i},u^{s_i-1}v,...,v^{s_i}).

Thus the class can be treated as one MDS factor of rank m_i'=s_i+1. Any s_i+1 distinct projective parameters are independent by homogeneous Vandermonde (or polynomial interpolation), including infinity. As S is still a circuit of distinct words after this reparameterization, the number p_i of distinct parameters of class i must be at least s_i+2. The classes partition the d original coordinates.

For distinct classes i,j, let P_i,P_j be the partitions of the leaf index set S into parameter fibers. Cross-compatibility says that there are blocks A in P_i and B in P_j with A union B=S. These partitions are strongly compatible in the usual combinatorial terminology.

### Necessity: laminar tree and equality

Here is a self-contained reconstruction that also proves the exact degree constraints. Fix a reference sample x_0 in S. For each partition keep all its non-reference blocks (blocks not containing x_0). The collection F of these blocks is strictly laminar: any two are disjoint or one properly contains the other, and no block occurs twice across different partitions. To see this for distinct partitions with covering blocks A,B, consider the three cases for x_0. If x_0 lies in both A and B, the non-reference blocks of the two partitions are disjoint. If x_0 lies in A but not B, B is a non-reference block of the second partition, every non-reference block of the first lies in B, and each is a proper subset since the first partition has at least three blocks. All the other non-reference blocks of the second partition are disjoint from them. The third case is symmetric.

Moreover, any non-reference block from another partition that contains one of the non-reference blocks of P_i contains all of them. This is immediate from the same three cases. Hence all non-reference blocks of a fixed partition have the same immediate parent in the laminar inclusion tree on F union {S}, rooted at S. Each internal node is the parent of the blocks of at least one partition, so the number I of internal nodes is at most r.

Write b=|F|=sum_i(p_i-1). The inclusion tree has b+1 vertices and b+1-I leaves. Each leaf is a nonempty block, and distinct samples in the same leaf would belong to exactly the same non-reference blocks, hence have the same parameters in every partition. That is impossible. More generally the residual set at any node (node minus its maximal proper child blocks) contains at most one sample, for the same reason. The root residual contains x_0. Since the root is internal for d>=1, this yields

    n >= (b+1-I)+1 >= b+2-r
      = 2+sum_i(p_i-2) >= 2+sum_i s_i = n.                    (3)

All inequalities are equalities. Consequently p_i=s_i+2 for every class, I=r, each internal node is the parent for exactly one partition, each existing leaf has one sample, and the root residual is exactly x_0 while all other internal residuals are empty. Attach x_0 as a new leaf to the root. The resulting unrooted tree has exactly the required internal vertices and degrees p_i. At an internal vertex, its child edges correspond to the non-reference blocks and its parent edge (or the x_0 edge for the root) to the reference block. The leaf directions therefore recover the original words. Distinct leaf paths have distinct parameters at an internal vertex separating them. The inclusion tree can be reconstructed from any fixed reference leaf, so uniqueness follows; the projective maps inside a class are uniquely determined by any three of its occurring labels.

This laminar argument is also an elementary equality refinement of the general representation theorem for strongly compatible partitions (K. T. Huber, V. Moulton and C. Semple, *Replacing cliques by stars in quasi-median graphs*, Theorem 4.4, and related later partition-tree literature).

### Sufficiency: circuit gluing

We will use this elementary lemma repeatedly.

**Gluing lemma.** Let U union {u_0} and V union {v_0} be circuits in vector spaces X and Y, where U and V are the sets with the distinguished vectors removed. Then

    {u tensor v_0 : u in U} union {u_0 tensor v : v in V}       (4)

is a circuit. Its size is |U|+|V|.

Each punctured circuit is independent, its distinguished vector is in its span, and the two subspaces span(U) tensor span(v_0) and span(u_0) tensor span(V) intersect in precisely the line spanned by u_0 tensor v_0. Thus the union has exactly one dependence up to scalar. Expanding u_0 and v_0 in their respective punctured circuits gives that dependence with every coefficient nonzero. This also proves minimality.

For a tree of Theorem A, collapse the matched classes to the homogeneous Vandermonde factors above. A single internal vertex yields m_i'+1 distinct vectors in its MDS factor, hence a circuit. For more vertices, cut an internal edge, replacing it by a distinguished leaf at each end. Each smaller tree gives a circuit on its own disjoint set of classes by induction. The original leaf words are exactly their gluing (4), with coordinates outside each subtree fixed by the cut direction. This proves sufficiency and the theorem.

In geometric language the tree gives a connected union of rational normal parameter curves, one per class, with disjoint coordinate variations and nodes along the internal edges. The proof is over an arbitrary field and does not rely on algebraic closure, a classification of curves, or characteristic zero.

## 3. Exact enumeration

For finite projective alphabets A_1,...,A_d, set n=d+2. For a nonempty class B of size s, fix representative i_B. Define W(B) to be the following number of assignments to s+2 *distinguishable* edge directions:

    W(B) = sum over ordered distinct (a_1,...,a_{s+2}) in A_{i_B}
           product over i in B minus {i_B}
             #{T in PGL_2(K) : T(a_j) belongs to A_i for all j}.

The inner count is finite even over an infinite field, since T is determined by the images of three distinct points. For a singleton B it is simply (|A_i|)_3, using falling factorials.

The number C(A_1,...,A_d) of minimum full-coordinate circuits, with **unlabeled** word sets and active coordinates prescribed, is

    C = (1/(d+2)!) sum over set partitions pi of [d]
          (d+|pi|)! product_{B in pi} W(B)/(|B|+1)!.           (5)

Proof: fix pi, label the n leaves temporarily by 1,...,n, and label the internal vertices by the coordinate classes. The degree-sequence form of Cayley's tree formula (Prüfer sequences) gives exactly (d+|pi|)! / product_B (|B|+1)! trees. The distinct edge directions at a class vertex may be assigned labels and its projective maps in W(B) ways, independently. Every resulting labeled leaf set is a circuit by Theorem A. The reconstruction in Section 2 is unique, so there is no overcount except n! from temporarily labeling the n distinct words. Divide by n! to get (5). For a larger product with additional fixed coordinates, multiply by the numbers of labels in those fixed coordinates and sum over desired active subsets if needed.

In particular, for full projective alphabets A_i=P^1(F_q),

    W(B) = (q+1)_{|B|+2} [q(q^2-1)]^{|B|-1}.

This yields a closed finite partition-sum formula valid for every prime power q and d. A class requiring more than q+1 distinct parameters contributes zero. If all alphabets have exactly three labels (not necessarily the same actual points), only singleton classes occur. The exact simplified count becomes

    C = (2d)! 3^d/(d+2)!.

For example d=1,2,3 give respectively 1,9,162. In the first two values the known axis and punctured-cross descriptions suffice; the formula extends them to every dimension.

## 4. Arbitrary ranks: minimum-label-factor decomposition and attainment

Return to arbitrary MDS factors m_i. For any minimum full-coordinate circuit, suppose some factor i uses exactly m_i+1 distinct labels. Write h=m_i+1>=3 for its number of fibers S_a, k_a=|S_a| and b_a=k_a-1. Let J_a be the set of other coordinates that vary within S_a, and w_j=m_j-1.

**Theorem B.** The sets J_a partition the other active coordinates. For every fiber S_a, all its coordinates outside J_a and i are fixed to a common central word z on the other factors. The projected S_a on J_a either is a singleton if J_a is empty, or becomes a minimum full-coordinate circuit on J_a upon adjoining z restricted to J_a. In the latter case the added central word is not already in the fiber projection. Thus S is obtained by taking the axis circuit in factor i at central word z and replacing any of its selected points by punctured circuits on disjoint other-factor sets, preserving their distinguished central words. Conversely every such replacement gives a minimum full-coordinate circuit.

Proof: let lambda_x be the dependence. Set u_a=sum_{x in S_a} lambda_x E_{-i}(x), where -i denotes all factors other than i. Each u_a is nonzero (else a proper subrelation). Since the h factor vectors form an MDS circuit, the equation sum_a v_i(a) tensor u_a=0 implies that all u_a are nonzero scalar multiples of one tensor u. Thus any coordinate j that is constant within a fiber must have a label corresponding to a one-dimensional factor support of u; two constant fibers must use the same label in that coordinate. In particular every other active coordinate belongs to at least one J_a.

By exact projection duality in Section 1, for each distinct a,b the union of the two fibers, projected onto the remaining factors as an indexed multiset, is a circuit. Its active coordinates are exactly J_a union J_b, because the constant labels coincide when both fibers are constant. If this set is empty the projected circuit is two parallel singleton columns and the following inequality remains valid. Otherwise (1), applied to this projected circuit, gives

    b_a+b_b >= sum_{j in J_a union J_b} w_j.                     (6)

Indeed for every active coordinate of the projected circuit the full rank m_j occurs by the same MDS argument. Also sum_a b_a = n-h = sum_{j != i} w_j. Sum (6) over unordered fiber pairs. The left side is (h-1) sum_{j != i} w_j. A coordinate j occurring in c_j of the J_a contributes w_j [binom(h,2)-binom(h-c_j,2)] on the right. For c_j>=1 this multiplicity is at least h-1, and is strictly larger for c_j>=2 because h>=3. Thus c_j=1 for every coordinate and every pair inequality is equality. For h>=3, these pair equalities imply b_a=sum_{j in J_a} w_j for each a individually.

For each coordinate j != i some fiber is constant, so the common tensor u lies in a fixed one-dimensional factor subspace in every coordinate; u is a nonzero pure tensor proportional to E_{-i}(z), with z an actual label word (each fixed factor label occurs). In fiber a all nonvarying coordinates equal z. The vectors in a fiber are independent, since otherwise the original circuit would have a proper subrelation. Their expansion of the nonzero common tensor u uses all coefficients, so adjoining u to any nonsingleton fiber gives a circuit; it cannot coincide projectively with a fiber word. Factoring out the fixed coordinates proves the claimed minimum circuit on J_a, since k_a+1=2+sum_{j in J_a}w_j. A singleton fiber is exactly its center. The converse is repeated application of (4): each replacement changes cardinality by sum_{j in J_a}(m_j-1) and preserves minimal dependence. QED.

Consequences:

* For any prescribed nonempty active factor set with q_i>=m_i+1, a minimum full-coordinate circuit exists: take one axis MDS circuit per factor, and glue them along a path with distinct coordinates. At each gluing one may choose any distinguished word in each circuit and fix the other coordinates accordingly. The final size is exactly (1).
* If **every** factor uses exactly m_i+1 distinct labels, induction on Theorem B gives a tree of individual factor vertices, of degrees m_i+1, with n=2+sum_i(m_i-1) leaves. Every leaf reads the direction labels as in Theorem A, now with no matched classes. Conversely all these trees give such circuits. Uniqueness follows because the resulting coordinate partitions are strongly compatible and their non-reference blocks reconstruct the same tree as in Section 2. For fixed alphabet sizes q_i the exact count of this subclass is

      (n+d-2)! / n!  product_i (q_i)_{m_i+1}/m_i!.

  This uses only MDS, not projective equivalence of the factor alphabets.
* Section 1 also handles a factor using more than the minimum number of labels: every union of h_i-m_i+1 projected fibers is a circuit. Together with (1),(2) this gives exact lower bounds and rank constraints on every such subconfiguration. A full classification for arbitrary ranks with intermediate numbers of labels is not proved here.

## 5. All-matching Vandermonde subclass in arbitrary ranks

Suppose in each active coordinate the columns are homogeneous Vandermonde vectors of degree m_i-1 on P^1(K), and all n words have different labels in every coordinate. Assume n=2+sum_i(m_i-1).

**Theorem C.** These words are a circuit if and only if all their coordinate label sequences are related by projective fractional-linear transformations to one common parameter sequence.

For necessity when d>=2, fix two coordinates i,j. Their projected span has dimension m_i+m_j-1 by (2) (or the original circuit rank for d=2). Any m_i+m_j-1 of the matched tensors are independent: for a target word, assign each of the other words to one of the two factors, with respective capacities m_i-1,m_j-1, and choose a linear functional in each vanishing on its assigned labels but not the target. Their product separates that target. Therefore any m_i+m_j projected words form a minimum two-factor matching circuit. By the [two-factor Vandermonde matching theorem](mds-tensor-inverse-agent10.md), its two label sequences are projectively related; that proof applies also at infinity using homogeneous Vandermonde determinants (or after passing to an extension field and changing projective charts). Any four distinct sample indices extend to such a subset, since m_i+m_j>=4. Thus all cross ratios match, and the unique projective map between any three sample pairs relates the entire label sequences. The d=1 case is immediate.

Conversely, after invertible linear changes of factor coordinates and nonzero column scalings, all tensors lie on the homogeneous monomial curve of total degree sum_i(m_i-1)=n-2. Their rank is n-1 by interpolation, and every proper subset is independent by the separator assignment with total capacity n-2. Thus they form a circuit.

For finite fields the corresponding full matching classification for arbitrary MDS columns with at least three active factors can also be studied via the minimum Schur-product dimension in (2) and the known critical-pair results of Mirandola–Zémor; no new general non-Vandermonde classification is claimed here.

## 6. Diagnostics and literature boundary

[Exact rank diagnostic](../sims/rank2_circuit_trees_agent10.js), field F_101 and deterministic seed 19893545, compares direct tensor rank/minimality with the tree criterion on 107,121 configurations (3,034 positive cases), including 94,134 exhaustive configurations in small grids, 1,600 constructed trees through eight active factors (with projective label changes including infinity), 1,396 one-coordinate perturbations, and random additional grids. Independently 240 arbitrary-rank axis-path gluing cases pass. The partition formula is compared with exhaustive circuit counts in four small grids: (d,q_i)=(2,3),(2,4),(2,5),(3,3), giving 9,148,936,162 for finite labels 0,...,q_i-1 in F_101. All PASS.

The bound (1) is established Lovitz–Petrov, and the tree theory of strongly compatible partitions is established; neither is claimed as new. E. Ballico, *Linearly dependent subsets of Segre varieties*, J. Geom. 111 (2020), 23, DOI [10.1007/s00022-020-00534-7](https://doi.org/10.1007/s00022-020-00534-7), classifies small circuits through size five, and related work [arXiv:2002.09720](https://arxiv.org/abs/2002.09720) treats concise sets and six points. The all-dimensional exact classification in Theorem A, projection duality, equality enumeration (5), and arbitrary-rank minimum-label-factor recursion are the substantive structural contributions of this companion. The scoped search did not establish comprehensive priority for them. The proofs use a clearly identified published theorem and elementary subsequent arguments. The mathematical status is analytic candidate pending independent review; no original-count change.
