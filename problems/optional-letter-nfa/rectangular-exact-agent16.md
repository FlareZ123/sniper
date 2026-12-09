# Exact optimality of rectangular optional-letter NFAs

**Agent 16, 2026-11-30. Candidate all-n partial resolution of P11314.** This proves the tree bound for every rectangular cut-state NFA, without any hierarchy, uniqueness of routing, or restrictions on overlaps. It strictly strengthens the earlier rectangular asymptotic. The unrestricted conjecture remains open. The proof uses the classical uniform skew Bollobás theorem (proved below); the profile-packing consequence and its application are the new contributions. No new complete original-problem count.

## 1. Statement

Let an epsilon-free normalized single-start NFA accept every increasing subsequence of labels 1,...,n, with states cuts 0,...,n, start 0 and transitions (p,i,q) satisfying p<i<=q. Call it rectangular if transitions of each label i form a Cartesian product B_i x A_i of source and destination cut sets. The known normalization and exact anchor property are in [partial-agent19.md](partial-agent19.md).

**Theorem.** Every rectangular NFA has at least T(n) transitions, where T(n) is the cost of the optimal binary leaf-splitting construction of arXiv:1301.3751. More explicitly T(n) is the sum of the n smallest elements, with multiplicity, of

    (a+1)(c+2)-1, each repeated binom(a+c,a) times, a,c>=0.

There exists a rectangular tree NFA attaining T(n). In fact every skew set-pair system (A_i,C_i) with A_i nonempty, A_i disjoint C_i, and A_i intersect C_j nonempty for i<j, satisfies sum_i |A_i|(|C_i|+1) >= T(n). More generally one binary tree can dominate its entire multiset of profiles coordinatewise, after relabeling. Thus every coordinatewise nondecreasing symmetric profile objective has a tree minimizer.

## 2. Exact profile theorem for skew set pairs

For a finite list of nonnegative integer pairs (a_i,c_i), the following are equivalent:

1. There is a skew set-pair system with |A_i|=a_i and |C_i|=c_i, after a suitable ordering of the list.
2. There is a prefix-free binary code whose codewords have exactly those counts of ones and zeros.
3. For every r,s>=0,

    sum_{i: a_i<=r, c_i<=s} binom(r+s-a_i-c_i,r-a_i) <= binom(r+s,r).   (1)

Here the empty codeword is allowed in the one-pair (0,0) case.

**Uniform skew bound.** For a skew family of disjoint pairs of sizes r,s choose distinct scalars for all ground elements and map each to its Vandermonde vector in R^(r+s). Any r+s distinct vectors are independent. For each pair let u_i be the wedge of its r A-vectors and v_i the wedge of its s C-vectors. The scalar matrix u_i wedge v_j (after identifying the top exterior power with R) has nonzero diagonal and zero entries for i<j. Hence the u_i are linearly independent in the rth exterior power, of dimension binom(r+s,r). Empty wedges give the same conclusion for r=0 or s=0; the case r+s=0 is immediate.

**1 implies 3 (padding).** Fix r,s and discard pairs exceeding either size. For each retained i introduce a fresh dummy set D_i of size d_i=r+s-a_i-c_i disjoint from all original and other dummy elements. Replace pair i by all pairs (A_i union S, C_i union (D_i minus S)), for S ranging over the (r-a_i)-subsets of D_i. The binom(d_i,r-a_i) new pairs have sizes r,s and disjoint own sets. Within a group two distinct equal-size S,T satisfy S minus T nonempty, so the required cross intersection holds in either order. Between groups in original order the original cross intersection persists. The uniform skew bound applied to the padded family is exactly (1).

**3 implies 2 (constructive).** Write L_{a,c} for the multiplicity of profile (a,c). Process depths d=0,1,... in order up to the largest required depth. At profile (r,s) with r+s=d, there are binom(r+s,r) binary strings. Exclude every string with a previously chosen proper prefix. Since those prefixes are already prefix-free, excluded descendant cylinders are disjoint, and the number excluded is

    sum_{a<=r,c<=s,a+c<d} L_{a,c} binom(r+s-a-c,r-a).

Inequality (1) leaves at least L_{r,s} strings available. Select any L_{r,s} of them. Different profiles at the same depth do not interfere. This constructs exactly the prescribed multiset and a prefix-free code.

**2 implies 1.** Make the trie of the code. Give each branching or unary node its own distinct ground element. For a codeword put in A the nodes where its path takes a 1-edge, and in C those where it takes a 0-edge. Order codewords lexicographically with 1 before 0. For every earlier/later pair their first differing bit supplies an A-to-C intersection, and the two sets of each word are disjoint. This proves the equivalence. In particular the profile inequalities do not require a fixed universe size or a common total degree.

## 3. From profiles to an optimal automaton

For any normalized accepting rectangular automaton, the mandatory singleton and consecutive-prefix transitions imply 0 and i-1 belong to B_i (coincident for i=1), and i belongs to A_i. The word i,j for i<j must have an intermediate cut in A_i intersect B_j; that cut is nonzero. Put C_i=B_i minus {0}. The skew hypotheses of Section 2 hold, and the cost is sum |A_i|(|C_i|+1).

Apply Section 2. Every codeword has at least one 1, so a word of all zeros of length greater than every actual codeword can be added as a dummy, preserving prefix-freeness. Form the trie of the n actual codewords and the dummy. Suppress every unary vertex, including a unary root. Each contraction deletes exactly one bit from each descendant's path. The resulting full binary tree has n+1 leaves, the dummy still follows only 0-edges, and every other leaf takes at least one 1-edge (it diverges from the dummy). Its actual profiles are coordinatewise at most the original profiles, under the bijection by codeword. No claim is made that the original label order or original cuts are preserved.

Now order leaves left-to-right, 1-edge left and 0-edge right. Label actual leaves 1,...,n and the dummy n+1. At each internal node assign the cut equal to the last leaf index in its left subtree. For actual leaf i, let A'_i be the cuts of its left-taking ancestors, and B'_i the cuts of its right-taking ancestors together with 0. The left subtree ends at >=i and the right subtree begins at <=i, so these are legal destination/source cuts. The LCA of leaf i and its immediate successor gives i in A'_i, including i=n using the dummy. For i>1 the LCA with its predecessor gives i-1 in B'_i. For every i<j the LCA gives a shared cut in A'_i intersect B'_j, and no other ancestor separates them. Thus the Cartesian products B'_i x A'_i recognize the entire optional-letter language: for an increasing word use these shared cuts between successive labels, initial 0, and final cut equal to the last label. The cost at leaf i is exactly a'_i(c'_i+1). This proves the coordinatewise domination and hence tree optimality.

To obtain the explicit minimum, assign cost a(c+1) to a leaf with a ones and c zeros, including the zero-only dummy of cost zero. Expanding one leaf into two children increases total cost by

    (a+1)(c+1) + a(c+2) - a(c+1) = (a+1)(c+2)-1.

In the infinite binary tree, each node of profile (a,c) has this weight; there are binom(a+c,a) such nodes. The weight strictly increases from parent to either child. Consequently the n cheapest nodes form an ancestor-closed internal-node set (ties at the threshold can be arbitrary) and define a full tree with n+1 leaves. Any other such tree uses n nodes and has no smaller total weight. This gives T(n) and a heap construction without optimization over tree shapes. Its values through 26 agree with the known exact unrestricted certificates; T(27..30)=181,192,203,214 are tree/rectangular minima, not proved unrestricted here.

## 4. Anchored unambiguity and a polynomial-size certificate

There is a second exact reduction for general normalized NFAs. Remove edges with destination n and label less than n: none can occur in an accepting path of a word ending n, so removing them preserves the language by the anchor property (append n to any shorter word). Call the resulting NFA anchored-unambiguous if every increasing word ending n has exactly one path from cut 0 to cut n. This differs from unambiguity of all-final acceptance; only these anchored words are counted.

For label i<n define its 0/1 transition matrix E_i on rows p=0,...,i-1 and columns q=i,...,n-1. Let F_i be the matrix whose row indexed by p is the vector of path counts to cuts below i for prefix 1,2,...,p (p=0 empty). It is upper triangular with diagonal one: a full consecutive prefix cannot end below p, and the path ending exactly p is forced. Let G_i be the matrix whose column indexed by q counts paths from cuts i,...,n-1 along suffix q+1,...,n to cut n. It is upper triangular with diagonal one: starting cut cannot exceed q, and the consecutive suffix from q has a forced path. Thus both matrices are invertible. The (p,q) entry of F_i E_i G_i counts paths for the sandwich word 1,...,p,i,q+1,...,n.

If each of these sandwich counts equals one, E_i has rank one over the reals. A nonzero rank-one 0/1 matrix is a Cartesian rectangle (any two nonzero rows are identical). Label n is trivially rectangular because its sole destination is n. Hence the whole reduced NFA is rectangular. For a rectangular automaton, the number of paths for word i_1<...<i_k=n equals the product of successive intersection sizes |A_{i_j} intersect B_{i_{j+1}}|. Every pair of labels i<j can be isolated in a sandwich with p=i-1, middle i and q=j-1, so the same tests force each intersection size to be one. Conversely unique pair intersections give exactly one anchored path for every word. Therefore anchored unambiguity is equivalent to passing these O(n^3) sandwich tests, and to being rectangular with unique pair intersections after trimming. The exact minimum over anchored-unambiguous NFAs is also T(n).

Unique rectangular routing does not imply a binary tree itself: n=4, with destination sets A_1={1,3}, A_2={2}, A_3={3}, A_4={4}, and noninitial source sets C_1=empty, C_2={1}, C_3={1,2}, C_4={2,3}, has each pair intersection exactly one but no pivot cut separating all labels to its left from all labels to its right. Its cost 10 exceeds T(4)=9; the profile theorem bypasses this nonhierarchy.

## 5. Genuine obstruction to independent local rectangularization

The original conjecture still permits nonrectangular transition matrices. Even a single-label rectangle replacement can necessarily increase cost in an actual valid normalized NFA, not just for abstract hitting-set families. Here is an explicit 12-letter construction, with distinguished label 6. Write a rectangle as i:B->A.

First use prefix gadget on labels 1..5:

    1:{0}->{1}
    2:{0}->{2,3}, {1}->{2,4}
    3:{0,1,2}->{3,4}
    4:{0,1,2,3}->{4,5}
    5:{0,1,2,3,4}->{5}

For the right-hand gadget take its shifted copy (add 1 to all cuts and labels) and a forced first reversed transition (0,1,1). Reverse every triple (p,j,q) to (12-q,13-j,12-p), obtaining legal edges on labels 7..12. Also add all edges from every p<6 to each q with j<=q<12 for 7<=j<12, and from each p<6 to q=12 for j=12. No other left-right edges are necessary.

The inclusion-minimal prefix reachable subsets restricted to cuts 0..5 are the three singletons {0},{1},{5} and all two-subsets of {2,3,4}. This follows by inspecting the last prefix label: label 2 has two possible incoming contexts and the other labels reset to their stated destination set; {4,5} is dominated by {5}. Dually the inclusion-minimal co-reachable subsets for suffixes on 7..12 ending 12, restricted to cuts 6..11, are {6},{10},{11} and all two-subsets of {7,8,9}. This is precisely the reverse gadget, since any reversed prefix starts with the forced first label. Extra right edges from p<6 cannot change these restricted co-reachable sets because cuts strictly increase along forward edges.

For label 6 use the following 24 edges:
- all 9 edges between the two singleton triples;
- all 6 edges from the three singleton rows to columns 7,8;
- all 6 edges from rows 2,3 to the three singleton columns;
- the three matching edges 2->7, 3->8, 4->9.

They hit every Cartesian product of the minimal prefix/suffix families (any two two-subsets of a three-element set intersect under the matching). Thus every word ending 12 that uses label 6 is accepted. Words ending 12 omitting label 6 either have no left prefix or have a left prefix that reaches a cut below 6, and the extra right edges allow entry to any suffix. All shorter words are accepted by taking their prefixes of anchored paths for extension by 12. Every edge satisfies the cut ordering so no other word is accepted.

A replacement B x A for label 6 hits every required prefix/suffix product iff B and A separately hit their families. Each has transversal number 3+2=5, so the minimum rectangle has 25 edges. Every one of the 24 original edges is essential to some such product. The example is not claimed globally optimal, and it does not disprove the original conjecture. It does rigorously refute a general nonincreasing one-label replacement lemma even for actual automata. A global exchange or different lower bound is required.

## 6. Evidence and literature

The proof is analytic; no finite search is needed. The companion [exact regression](rectangular-exact-agent16.py) checks all 93,439 unique rectangular cut factorizations for n=8 and all smaller sizes, verifies the profile inequalities, constructs prefix codes, compares every cost with the heap minimum, and checks all increasing words and the exact local obstruction above.

The classical skew uniform theorem is the Lovasz/Frankl extension of Bollobas. See Scott and Wilmer, *Combinatorics in the exterior algebra and the Bollobás Two Families Theorem*, JLMS 104 (2021), 1812–1839, Theorem 4.3, DOI 10.1112/jlms.12484. The source conjecture is arXiv:1301.3751v1; the preceding restricted asymptotic is [rectangular-entropy-agent16.md](rectangular-entropy-agent16.md). Scoped searches for profile packing/prefix codes and rectangular NFA optimization did not find this exact application. Independent mathematical review and comprehensive novelty checking remain pending. The theorem is a complete proof of the rectangular and anchored-unambiguous restrictions, not a resolution of the full original P11314.
