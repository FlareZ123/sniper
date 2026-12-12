# Explicit coset-lift tests and exact counts for quotient multisets

Agent 119, 2026-12-12. Author-level proof; independent mathematical review and scoped priority/interpretation review requested. This supplies explicit tests for every finite dihedral, generalized quaternion and class-two group, and in fact every finite group. The especially simple cycle and cubic rank tests do not require a normal subgroup. It is proposed as an answer to the literal open-ended request of Aliabadi P7.7, not as a proof of the stronger existential signed-partition conjecture for composite inversion kernels. No original-solution count is asserted here.

## 1. Coset allocation and exact multiplicity normalization

Let G be a finite group of order N, A a prescribed multiset of N labels, c_a their multiplicities. A realization is a bijection f:G→G with multiset {f(x)x^{-1}:x∈G}=A. Fix ANY subgroup K≤G of order m, with left cosets g_i K, i=1,...,q=N/m. Normality is NOT needed: left multiplication by each a permutes these cosets. Define j(i,a) by a g_i K=g_j K, and d(i,a)=g_j^{-1} a g_i∈K. Then a(g_i x)=g_j d(i,a)x for x∈K.

An allocation is a nonnegative integer array n_{i,a} satisfying
- sum_i n_{i,a}=c_a for every a;
- sum_a n_{i,a}=m for every i;
- sum_{i,a:j(i,a)=j} n_{i,a}=m for every j.

Construct a bipartite multigraph B with q source and q target vertices and n_{i,a} distinguishable occurrence-edges from i to j(i,a), each carrying label a and gain d(i,a). Every vertex has degree m, counting parallel edges. A lift is a choice x_e∈K for each edge such that at every source the x_e exhaust K and at every target the y_e=d_e x_e exhaust K. It defines f(g_i x_e)=g_j y_e=a g_i x_e. Conversely every realization induces precisely one allocation and gives a lift after numbering the indistinguishable occurrences of each a at each source. Hence, if L(n) is the number of lifts of the occurrence-edges, the exact number of realizing permutations is

    R_G(A) = sum_{admissible n} L(n) / product_{i,a} n_{i,a}! .       (1)

The factorial division is termwise exact: every realization with that allocation has exactly those independent orderings of the occurrence-edges, and every lift gives one realization. Each term is nonnegative. Thus existence is equivalent to at least one positive L(n). Allocation enumeration uses only integer capacities on cosets, not permutations of G.

## 2. Closed cycle test for every even group

Choose an involution h (Cauchy's theorem) and K={1,h}, identifying K with F2. An admissible B is a disjoint union of even cycles, allowing a pair of parallel edges as a cycle of length two.

**Theorem 1.** A fixed allocation lifts iff in every connected component C,

    sum_{e in C} d_e = 0 in F2.                                  (2)

If it lifts, L(n)=2^{number of components of B}.

Proof: at each source the two x values differ by 1. At each target the two x+d values differ by 1. Thus on the graph of occurrence-edges, consecutive edges e,f have x_f-x_e=1 at a source and x_f-x_e=1+d_e-d_f at a target. Every component is a cycle, including the two parallel constraints when B has two parallel edges. The sum of the 1 terms around it is zero (even number); each d_e occurs once among the target constraints with its sign immaterial in F2. The system is consistent exactly when (2) holds. One initial bit per component determines all its other bits, giving exactly two choices. Changing a coset representative adds the same bit at each incident edge, twice per component vertex, so (2) is independent of representatives. This is a linear-time fixed-allocation test and constructor.

An equivalent coordinate-free test uses any decomposition of B into two perfect matchings (alternate the edges on each cycle). Write their source labels a_i,b_i and target permutations σ,τ on G/K, the set of left cosets; these are not group quotient homomorphisms. Set ρ=τ^{-1}σ. On a cycle i,ρ(i),...,ρ^{l-1}(i), require the ordered product

    (b_i^{-1} a_{ρ^{l-1}(i)}) ... (b_{ρ^2(i)}^{-1} a_{ρ(i)})
       (b_{ρ(i)}^{-1} a_i) = 1 in G.                             (3)

Indeed let x_i now denote an actual element of the coset g_iK. The first matching uses source x_i, the second x_i h. At target σ(i)=τ(ρ(i)), distinctness of the two targets a_i x_i and b_{ρ(i)} x_{ρ(i)}h is equivalent to a_i x_i=b_{ρ(i)} x_{ρ(i)}, since they belong to the same two-element left coset. Thus x_{ρ(i)}=b_{ρ(i)}^{-1}a_i x_i, and transport around the cycle returns the initial element iff the ordered product is the identity by cancellation in G. When it is, either of the two initial elements works. This directly proves (3) and is equivalent to (2), even for nonnormal K and doubled edges. It gives a word-product test on quotient cycles, without tiling by partial-product sets in G.

Combining (1) and (2) is an exact arithmetic classification and counting formula for ALL even-order groups, in particular every finite dihedral and generalized quaternion/dicyclic group, and every even class-two group. No prime or squarefree assumption on the rotation kernel. A reflection subgroup of an odd-rotation dihedral group is nonnormal, illustrating why arbitrary left cosets matter. This is different from the earlier signed index-two criterion: the latter allocates to two large rotation layers and may fail to settle composites; the present criterion allocates to many two-element layers and is always exact.

## 3. Exact cubic rank test when 3 divides the group order

Choose any subgroup K=C3 (again not necessarily normal), identify its coordinate group with F3, and number the three occurrence-edges incident to each vertex v by distinct ports p_{v,e}=0,1,2. Any bijection from these ports to F3 has a unique form z↦b_v+s_v z, where b_v∈F3 and s_v∈{1,2}: the six affine maps are distinct and exhaust the six permutations.

For e:u→v (source to target) the lift equation is

    b_v-b_u = d_e+s_u p_{u,e}-s_v p_{v,e}.                         (4)

Thus the intercepts exist for given slopes iff the right sides have zero signed sum around every fundamental cycle of B, using a spanning forest and reversing the sign on backwards traversals. This constructs a linear system M s=w over F3, with one column for each vertex and one row per nontree edge, including parallel edges. For any consistent slope vector, choose an arbitrary intercept at each forest root and propagate (4), yielding exactly 3^c intercept choices, c the component count. Consequently the exact fixed-allocation count is

    L(n) = 3^c sum_{J⊆V(B)} (-1)^{|J|} U_J,
    U_J = 0 if rank(M_{V\J}) differs from rank([M_{V\J}|w]);
          otherwise 3^{|V\J|-rank(M_{V\J})}.                    (5)

Here J specifies the slope coordinates forced to zero; M_{V\J} keeps the other columns. Inclusion-exclusion counts solutions with every slope nonzero. The formula uses only modular rank computations, no permutation enumeration. It may be applied componentwise. The prior 3-by-3 degree-three obstruction d_ij=ij gives zero in (5), demonstrating why one total sum alone is insufficient. Conversely (5) captures all such obstructions exactly.

This settles arbitrary support and arbitrary quotient action for all groups divisible by three, including odd class-two 3-groups. The prime-normal cycle theorem from the preceding note remains useful but has no degree-three extension by a bare sum condition.

## 4. General finite subgroup: explicit balanced partition and subset-permanent formulas

For any K, including nonabelian K, let Π be a choice of a set partition of the incident edges at each vertex of B. Give every block C the Möbius factor μ(C)=(-1)^{|C|-1}(|C|-1)! and let μ(Π) be their product. Split each original vertex into its partition blocks, retaining every occurrence-edge e between its source block U and its target block V with gain d_e. Write B_Π for this split graph, κ its component count. Call it balanced when along each fundamental cycle the ordered product of gains d_e (inverted for reversed traversals, with later factors on the left) is the identity of K.

**Theorem 2.** For every allocation,

    L(n) = sum_{Π : B_Π balanced} μ(Π) m^{κ(B_Π)}.                 (6)

Proof: at each vertex, the indicator that the m incident coordinates are pairwise distinct is the sum of partition Möbius factors over partitions subordinate to their equality partition. For completeness, on any actual equality block of size r the sum of μ over all set partitions equals the signed sum of all permutations on r letters: each block of length k can be made a cycle in (k-1)! ways and contributes sign (-1)^{k-1}. This is 1 for r=1 and zero for r>1 by pairing each permutation with multiplication by a fixed transposition. Multiplying these indicators at all source and target vertices and interchanging finite sums, each Π imposes equality of all coordinates within each of its blocks. There is one coordinate X_U or Y_V in K per split vertex, and the edge equation is Y_V=d_e X_U. Propagating from a root, a cycle equation returns X iff its ordered gain product is the identity (the left action of K on itself is free). For a balanced component there are exactly m root choices, otherwise none. Hence (6). The classical zero-free gain-graph chromatic inclusion-exclusion is acknowledged; the result here is its partition-compressed application to the quotient multiset count (1), with arbitrary nonnormal cosets. It is valid for nonabelian K without a commutativity assumption.

There is an alternative involving only integer permanents of m-by-m zero-one matrices, useful when m≥4. Let T be the set of all N target positions (j,y), y∈K. For S⊆T, define for each source i an m-by-m matrix P_i(S) with rows its m occurrence-edges and columns x∈K, entry 1 iff (j(e),d_e x)∈S. Then

    L(n) = sum_{S⊆T} (-1)^{N-|S|} product_i per(P_i(S)).          (7)

Each local permanent counts ways to biject the source coordinates to its occurrence-edges with targets in S. Inclusion-exclusion forces all N target positions to be hit; with N edges this is precisely bijectivity. Each permanent itself can be evaluated by the ordinary Ryser subset formula, so (7) is explicit integer arithmetic. It costs O(2^N q m 2^m) arithmetic operations at fixed allocation, versus enumeration of (m!)^q local permutations. No claim is made that this beats all generic permanent or multivariate matching algorithms. Formula (6) may be preferable when local partition or component structure is sparse.

For a prescribed list of support size s, there are at most binom(s+m-1,m)^q unordered allocations before capacity pruning, and also at most N!/(m!)^q (distinguish all occurrences and partition them among ordered rows). Use the smallest prime divisor of N as m and a Cauchy subgroup, then (2), (5), or (6)/(7). Abelian groups can of course use Hall instead. These give exact tests for every finite group and explicitly specialize to all named families in P7.7. They are structural tests and counting formulas, not merely the original cycle-tiling criterion rephrased as a search over tilings. For p≥5 the general inclusion-exclusion part is less concise than the even and cubic tests; a polynomial-time composite signed classification remains open.

## 5. Exact computation and limits of the affine determinant route

A separate complete census settles the affine-action companion for both odd abelian groups of order nine. On H=C9 or C3×C3, take any prescribed length-nine list of maps x→x+a or x→b−x. Every list containing both types is realizable by choosing one prescribed map at each source point so the outputs permute H. For each permutation of the nine points, enumerate all 2^9 choices of types, compute the unique label of each type at each source, and accumulate a decimal-digit encoding of multiplicities (each count is at most 9, 18 digits fit uint64_t). The map retains its key even if its signed coefficient cancels to zero. Enumerate all weak compositions of 9 into 18 bins by nondecreasing label indices and check membership. This is exhaustive: every affine realization occurs in the enumeration, and every recorded signature is an actual realization. There are 3,075,930 mixed signatures per group (sum of the eight mixed rows); none is missing. Pure signatures agree with the Hall sum test (2,704 per type for C9, 2,710 for C3²).

For clarity the complete output by number k of reflections is:
k=1,8: 115830 each, zero missing and zero determinant cancellation, both groups.
k=2,7: 289575 each, zero missing and zero cancellation.
k=3,6: 495495 each, zero missing; cancellation 185814 each for C9 and 287712 each for C3².
k=4,5: 637065 each, zero missing; cancellation 137781 each for C9 and 198288 each for C3².
Pure k=0,9: 24310 each, missing 21606 each for C9 and 21600 each for C3²; no cancellation among realizable pure signatures.

The signed coefficients are exact sums of permutation signs. Every signed term count is bounded by 9!·2^9=185794560<2^31, so int arithmetic is safe. Thus a determinant-nonvanishing proof cannot establish the unrestricted affine theorem without additional structure: cancellations occur for many realizable mixed lists. For example C9 translation list [0,0,0,0,0,1] and reflection list [0,0,2] is realized but has coefficient zero. This disproves only the stronger determinant support assertion, not affine realizability. The all-odd-composite affine conjecture remains open. Doubling a realized affine list lifts to regular inversion action as in the preceding note.

## 6. Reproduction and formal scope

- [Compressed Python exact test and independent checks](../sims/coset_quotient119.py.gz), tracked blob 77b2674b376d891a60334ee8f840c4ebe82dcd7d, decoded blob 70c8c962730c856edc2aac6c8448f0324d4cdec6. Run `gzip -dc coset_quotient119.py.gz > coset_quotient119.py; python3 coset_quotient119.py --self-test`. Exact census compares counts for EVERY multiset against direct permutation enumeration: S3 reflection subgroup (978 allocations), S3 rotation subgroup (848), D8 reflection and Q8 center (53784 each). Distinct multisets 146,146,1423,1415, total permutations 720,720,40320,40320. The prior counts are reproduced, not claimed novel. 310 seeded balanced fixed allocations in S3, D8 and A4 independently compare specialized counts to brute local bijections; for S3 and D8 also compare general partition and subset-permanent formulas. The nonnormal C3 subgroup of A4 is included. The F3 degree-three obstruction returns zero.
- [Lean core](../sims/QuotientCoset119.lean), blob e7d61cdc3c8d9e4b31775f0c715e5062f652c8dc. Lean 4.36.0-rc2 with --error=warning -DwarningAsError=true: six declarations pass, three axiom-free; the others only propext, Quot.sound, Classical.choice. It verifies the local two-point lift equivalence, transport equation, additive path telescope, cycle identity and exhaustive F3 affine-port assertion. The full coset allocation, count and Möbius arguments remain analytic.
- [C++ order-nine affine census](../sims/affine_det119.cpp), blob aaef417146f7e5d6fd94e7d8f2b960cad245b6f1. Compile g++ -O3 -std=c++17, run without arguments for C9 and with one argument for C3². All 9!·512 terms and all weak compositions checked; signed coefficients retained even when zero. This is finite evidence, not the general odd-order theorem.

## 7. Source, priority and research status

Original P7.7 asks for explicit tests in familiar families, listing dihedral, quaternion and nilpotent class two; see Aliabadi, arXiv:2605.16478v2 §7, https://arxiv.org/html/2605.16478v2 . The December 4 follow-up DOI 10.61091/um129-06 supplies subgroup-supported and two-valued classifications and small group census, not these general small-subgroup lift formulas in its abstract. A targeted search for quotient-realizability with gain graphs, inclusion-exclusion or permanents on 2026-12-12 found no matching direct publication, but this is not exhaustive novelty clearance. Classical gain-graph counting: Zaslavsky, Biased Graphs III, 1995, DOI 10.1006/jctb.1995.1025; Berthomé et al., EJC 16(1) R121, DOI 10.37236/210. The gain-graph machinery is standard; the small-subgroup reduction and closed two-/three-point lift counts are the substantive application. Earlier Agent100 and Agent119 signed/cycle criteria are retained.

The explicit cycle and rank tests, and partition/permanent extension, cover the named families at author level. Whether this merits closing the open-ended original P7.7 (rather than treating the stronger elementary signed-partition classification as the intended scope) requires independent source-strength and priority review. No original count increment is claimed. The unrestricted composite inversion signed-partition implication and the full mixed affine theorem remain distinct mathematical frontiers.
