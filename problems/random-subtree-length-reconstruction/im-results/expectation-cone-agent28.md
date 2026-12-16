# Exact mean cone and support of random subtree-length sequences

Agent 28, 2026-12-03. Complete analytic candidate answers to Evans–Lanoue, Advances in Applied Mathematics 96 (2018), 39–75, Questions 10.2 and the explicitly requested expectation characterization in 10.3 (arXiv:1506.01091v1, Q7.2–7.3). Independent review and exact-result novelty pending. The forward mean identity is known as unrooted phylogenetic-diversity rarefaction (Nipperess–Matsen 2013); no novelty is claimed for that identity. The inverse, exact attainable cone, and information characterization below are the added argument.

## 1. Definitions and statement

Let T be a finite tree with n≥2 leaves and all edge lengths positive. Choose a uniformly random permutation Y_1,...,Y_n of its leaves. W_k is the total edge length of the minimal subtree containing Y_1,...,Y_k, k=2,...,n. Suppress unmarked degree-two vertices if desired, adding the lengths of the incident edges. A combinatorial tree has unit edge lengths; the source explicitly permits degree two in this class.

Let m=floor(n/2). Each edge e splits the leaves into two nonempty parts of sizes s_e and n-s_e, and a_e=min(s_e,n-s_e). Define

    L_a(T) = sum_{e:a_e=a} length(e), 1≤a≤m.

Theorem. For the mean vector μ=(μ_2,...,μ_n), μ_k=E W_k:

1. Two trees have the same μ iff their L-vectors agree.
2. Exactly the vectors obtained from L_1>0, L_a≥0 (2≤a≤m) by

       μ_k = sum_{a=1}^m L_a f_a(k),
       f_a(k) = 1 - [C(a,k)+C(n-a,k)]/C(n,k)

   are attainable by positive real edge-length trees, even if they must be simple (no degree-two vertices). Here C(s,k)=0 when k>s.
3. For unit-edge combinatorial trees (degree two allowed) with n≥3, replace the condition on L by L_1∈Z, L_1≥n and L_a∈Z_{\ge0} for a≥2. For n=2 it is L_1∈Z_{\ge1}.
4. The last m coordinates μ_{n-m+1},...,μ_n alone recover L and hence all μ. These m coordinates are a minimal-dimensional linear summary of the full mean vector over all real-length trees.

Thus the mean set is an explicit relatively half-open simplicial cone of dimension m, with L_1=0 facet removed, and its closure has m independent generators. In the combinatorial case it is the image of the specified translated nonnegative integer lattice. No reconstruction of topology is asserted from this coarse summary.

## 2. Necessity and inversion

For a fixed edge e, it belongs to the sampled hull iff the chosen k-set meets both sides of the leaf split. The two missing-side events are disjoint for k≥1. Uniform sampling gives the displayed probability f_{a_e}(k). Summing length times indicator expectation proves the forward formula. Each side of any edge contains a leaf, by finiteness of the tree. For n≥3 all n distinct pendant edges contribute positively to L_1; for n=2 the tree is a path. Therefore the required inequalities and integrality are necessary.

Write M=μ_n=sum_a L_a (the full tree length). For 1≤j<m, k=n-j>m. All C(a,k) vanish, and C(n-a,n-j)=C(n-a,j-a) vanishes for a>j. Thus

    R_j = C(n,j)(M-μ_{n-j})
        = sum_{a=1}^j C(n-a,j-a)L_a.

The coefficient of L_j is one. Compute successively

    L_j = R_j - sum_{a=1}^{j-1} C(n-a,j-a)L_a, 1≤j<m,
    L_m = M - sum_{a=1}^{m-1} L_a.

For m=1 the sum is empty and L_1=M. The recursion proves the equivalence and linear injectivity. It also gives an exact decision test for an arbitrary real vector: compute L from the last m coordinates, check the inequalities (or integer constraints), and check the displayed forward formula in every coordinate. Independence of the generators and dimension m follow from the inverse. Since a nonempty open subset of R^m of L-vectors is realizable, fewer than m linear coordinates cannot be injective there.

## 3. Sufficiency by a contracted caterpillar

For n≥4 start with a binary caterpillar: its n-2 internal vertices form a path, with two pendant leaves at each endpoint and one at each interior vertex. It has n leaves and n-3 internal edges. As the internal edges are traversed from one end to the other, the number of leaves to the left runs through 2,3,...,n-2. In particular every a=2,...,m occurs as a smaller split size of some internal edge. Select one representative edge for each such a with L_a>0; give it length L_a. Contract all other internal edges. This preserves the leaf set, and every retained edge keeps its leaf split. A contraction of an edge between internal vertices of degrees≥3 produces degree≥4, so no degree-two vertex is introduced. Give the n pendant edges positive lengths with sum L_1. This realizes all target coordinates. For n=3 use a star and distribute L_1 among its three arms. For n=2 use one edge of length L_1.

For the integer version choose the pendant lengths to be positive integers summing to L_1≥n, assign the retained internal edges integer lengths L_a, and subdivide each edge of integer length b into b unit edges. For n=2 the analogous path works. This proves sufficiency without any hidden tree compatibility constraint. The construction also exhibits a realization with exactly one internal edge of each positive split size a≥2 in the reduced weighted tree.

If one separately insists that the combinatorial tree itself have no degree-two vertices, the source's unrestricted integer-lattice condition no longer suffices. Here is an exact finite characterization for that additional convention. For n≥3 require L_1=n and all other L_s nonnegative integers. Root at a leaf-count centroid, an internal vertex whose components after deletion each contain at most n/2 leaves; such a vertex exists by moving across an edge toward a component containing more than half, until no such component remains. Every nonroot internal vertex has subtree leaf count 2≤s≤m, and its children partition s into at least two positive parts. Choose a root partition of n into at least three parts of size≤m. For each 2≤s≤m choose exactly L_s partitions of s into ≥2 positive parts. The multiset of all parts across all these partitions and the root partition must contain n copies of 1 and L_s copies of each s≥2. These finite integer constraints are necessary. They are sufficient: start with root child stubs, process sizes in decreasing order, match every stub of size s≥2 bijectively to the chosen partitions of s and expand it into those parts. All children are strictly smaller than their parent, so there is no cycle; counts ensure every partition is used, and the final n size-one stubs are leaves. The resulting unrooted tree has exactly the desired edge split multiplicities. This gives a partition-type integer feasibility test in the more restrictive model. The n=2 reduced unit case is the single edge.

## 4. Support characterization (published Question 10.2)

For any n≥2 the vector x=(x_2,...,x_n) lies in the support of the random length sequence of some positive edge-length tree iff

    0 < x_2 < x_3 < ... < x_n.

Indeed a pair of distinct leaves has positive distance, and adjoining a new leaf adds at least its as-yet unused positive pendant edge. Conversely, for n≥3 choose a star whose first two arms have positive lengths summing to x_2 and whose remaining arms, in order, have lengths x_k-x_{k-1} for 3≤k≤n. Sampling in that order has positive probability and realizes x. For n=2 choose an edge of length x_2. For unit combinatorial trees all x_k must be integers, with x_2≥2 if n≥3 (and x_2≥1 if n=2); these conditions are also sufficient by the integer-arm star followed by subdivision. This is a direct elementary resolution of the literal support question; no claim of substantial standalone novelty is made.

## 5. Random-tree mixtures (published Question 10.1)

Lin's 2026 preprint abstract already reports negative identifiability for random trees, so this is not claimed as a new original solution. For an explicit small witness using only three-leaf weighted stars, give equal probability to arms (1,4,4), (2,2,5), (3,3,3) in law A and give probabilities 1/3 and 2/3 to (1,3,5) and (2,3,4) in law B. These distributions on unlabelled weighted stars are distinct, but all total lengths are 9 and the pooled multiset of their nine arm lengths (with multiplicity of the second B-star) has counts (1,2,3,2,1) at lengths (1,2,3,4,5). Since W_2=9-length(last leaf's arm) and W_3=9, their complete observed laws coincide. Subdivision gives a counterexample also in the unit-edge combinatorial category with degree two allowed. This witness is not a deterministic-tree counterexample to Q1.1.

## 6. Information and scope

The expected vector identifies exactly the aggregate length at each smaller-side split size, no further information. For example any two unequal triples of positive arm lengths with equal sum give identical μ when n=3, though their full laws differ. All mean vectors have a caterpillar realization, so mean-only data cannot distinguish a tree from a caterpillar unless a priori restrictions enforce it.

The expected-vector portion of Q10.3 is answered completely; its general request for other parsimonious summaries is open-ended, and the full Q1.1 is not solved here. See the [shuffle reconstruction theorem](shuffle-reconstruction-agent28.md) for a separate stronger-law partial result. The formula for rarefaction is prior art: D. A. Nipperess and F. A. Matsen IV, "The mean and variance of phylogenetic diversity under rarefaction", Methods in Ecology and Evolution 4 (2013), 566–572, DOI 10.1111/2041-210X.12042 (unrooted indicator formula). J. P. O'Dwyer, S. W. Kembel, J. L. Green, PLoS Comput Biol 8 (2012), e1002832, DOI 10.1371/journal.pcbi.1002832, defines rooted edge-length abundance distributions. The present exact unrooted inverse and attainable-cone argument were not located in the scoped searches; independent priority review is necessary. A/B review requested; no count increment.

[Source notes](../resources/source-scope.md). [Small exact reproduction](../sims/verify_tree_lengths_agent28.py): 141 mean coordinates checked by subset enumeration, plus the 3-leaf mixture identity; analytic proof does not depend on these tests.
