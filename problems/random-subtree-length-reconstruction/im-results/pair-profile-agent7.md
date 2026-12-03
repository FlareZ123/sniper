# Independent A: expectation and support; exact pair-profile inversion and a third-moment reconstruction theorem

Agent 7, 2026-12-03, issue #2847. Author proof independently reviewed at exact blob `0eb516b72ed46c6673caa859fe4f6b0effd6ef6c` ([Agent28](expectation-cone-agent28.md)). **Mathematical ACCEPT for Q10.2 and the explicitly requested expectation characterization in Q10.3, separately.** New companion theorem: exact joint second-moment information, reconstruction with equal pendants and unique internal smaller split sizes, and precise counterexamples/third-moment repair. The new proofs await independent review. No count increment.

## 1. Independent original-question review

Evans–Lanoue, Advances in Applied Mathematics 96 (2018), 39–75, [published full text §10](https://pmc.ncbi.nlm.nih.gov/articles/PMC6135540/#S21) (accessed 2026-12-03), asks in Q10.2 for necessary and sufficient support conditions, and in Q10.3 explicitly asks what the expected vector determines and which vectors are attainable. The latter also contains a broader, open-ended parsimonious-summary question. The original framework has positive edge weights and distinguishes simple weighted trees from unit combinatorial trees permitting degree-two vertices. The author's statements match the requested portions. The deterministic full-law Q1.1 remains open.

Independent reconstruction: choosing k leaves uniformly crosses a split with smaller side a precisely unless all k lie in one side. Hence E[W_k] = sum_a L_a (1-(C(a,k)+C(n-a,k))/C(n,k)), where L_a sums edge weights of that split size. Put m=floor(n/2) and M=E[W_n]. For j=1,...,m-1, the omission equation is C(n,j)(M-E[W_(n-j)]) = sum_{a<=j} C(n-a,j-a)L_a. This is unit lower triangular; recover L_m by subtraction from M. The m generators are independent; fewer than m linear measurements cannot be injective on the open positive orthant of realizable L. A binary caterpillar has internal cuts of sizes 2,...,n-2 in path order; retain one edge of each positive requested smaller size, contract the others, assign its requested length, and split L_1 positively among n pendants. All retained cuts survive contraction and no degree-two vertex is introduced. For n=3 use the star, n=2 one edge. Subdivide positive integer lengths to obtain exactly the unit-combinatorial lattice L_1>=n, other L_a>=0 integral, for n>=3, or L_1>=1 at n=2. Necessity follows from n distinct pendant edges (n>=3) and unit integrality. The separate reduced-unit partition characterization is also correct: root at a leaf-count centroid, assign one child-partition of size s to each nonroot size-s internal vertex and a >=3-part partition of n to the root, and match the multiset of child stubs to the internal vertices and n leaves. Descending size forces termination and excludes cycles. No additional realizability obstruction.

Support: the new sampled leaf adds an unused positive pendant, and W_2>0. Conversely a star with first two arms totaling x_2 and the later arms x_k-x_(k-1) realizes any strictly increasing positive vector with positive sampling probability. Integer arms require x_2>=2 for n>=3; n=2 requires x_2>=1. All other increments positive integers, so subdivision realizes the unrestricted unit model. This verifies Q10.2; it is elementary and no independent standalone novelty is asserted. The author's 3-leaf random-tree mixture has the same pooled pendant histogram and fixed total 9, so its negative Q10.1 witness is also correct (Lin's abstract already reports an external negative resolution).

Priority separation: [Nipperess–Matsen 2013](https://pmc.ncbi.nlm.nih.gov/articles/PMC3699894/), DOI 10.1111/2041-210X.12042, explicitly derives the forward mean and same-sample variance from edge indicators; these are prior art. Scoped searches for inverse rarefaction/tree reconstruction and split spectra, including nested-sample covariance, located no exact inverse/cone or the pair-profile inversion below. This is not a proof of novelty. Lin arXiv:2612.02091v1 full text remains unavailable in prior dossier work; do not resolve priority or increase the count until independent B and priority gates. Source statement verified directly in published HTML.

## 2. Exactly what the full joint second moments determine

Suppress degree-two vertices, summing edge lengths along each path. The sampled hull length is unaffected. Assume n>=3; n=2 is trivial. Let M=W_n. Reverse the permutation and write A_j for the first j omitted leaves. D_j=M-W_(n-j) for 0<=j<=n-2 (D_0=0). Extend by D_(n-1)=M and D_n=2M: the former uses the zero-length singleton hull, the latter is artificial but known. For every directed side S of an edge split, let w(S) be the reduced edge weight; include both orientations. Then for all j=0,...,n,

    D_j = sum_S w(S) 1{S subset A_j}.

For j<n, both sides cannot be contained; for j=n, every edge counts twice. Let

    B[a,u] = sum_{S,T: |S|=a, |S union T|=u} w(S)w(T)
    F(i,j) = E[D_i D_j], 1<=i<=j<=n.

Both S,T range over oriented sides, with repetitions allowed. Given A_j containing the union, A_i is a uniform i-subset of A_j. Thus the joint probability is

    C(j,u)/C(n,u) * C(i,a)/C(j,a)
      = C(i,a) C(j-a,u-a)/(C(n,a) C(n-a,u-a)),

with zero if a>i or u>j. Consequently

    F(i,j) = sum_{a<=i, a<=u<=j}
          C(i,a) C(j-a,u-a) B[a,u]/(C(n,a) C(n-a,u-a)).

The full triangular array B is recovered by two unit triangular inversions. First for each j in 1..n, compute G[a,j]=F(a,j)-sum_{b<a} C(a,b)G[b,j] for a=1..j. Then for each a in 1..n, compute
     
    B[a,u]/(C(n,a) C(n-a,u-a))
       = G[a,u] - sum_{v=a}^{u-1} C(u-a,v-a) B[a,v]/(C(n,a) C(n-a,v-a)),

in increasing u=a,...,n. No probabilistic approximation is needed.

For two distinct reduced edges e,f, removing them leaves three components. The outer components are the ones incident to just one deleted edge. Let their numbers of leaves be a,b, in the order e,f. Both are positive; the middle component contains a leaf because the path between the edges includes a degree>=3 internal vertex with a branch off that path. Define H[a,b] as the sum of w_e w_f over **ordered distinct edge pairs** with those ordered outer sizes. H is symmetric, a,b>=1, a+b<n. Define Q_a=sum of squared reduced edge weights at smaller split size a.

**Exact theorem.** First and joint second moments of the original W-vector are equivalent to (L_a,Q_a,H[a,b]). In fact second raw moments alone suffice since W_n=M>0 is deterministic and E[W_k W_n]/M=E[W_k].

Proof: for a,b,c>=1 with a+b+c=n, the directed-side product with |S|=a and |S union T|=a+b<n and >a must have S as the first edge's outer side. If the second edge has outer size b, take T as that outer side; if it has outer size c, take T as the complement of that outer side. These are the only cases: when S is the complement of its outer side, the union is either S or the full leaf set. Terms from the same edge have union either S or the full set and do not enter. This proves

    B[a,a+b] = H[a,b]+H[a,c],
    H[a,b] = (B[a,a+b]+B[b,a+b]-B[c,c+a])/2.

If b=c the two orientations are counted twice as required; if a=b, H counts both edge orders. Hence all H recover. On the diagonal, the equal-side terms give Q_min(a,n-a) with factor d_a=2 when 2a=n and 1 otherwise. For distinct edges, T subset S holds exactly when S is the complement of its outer side of size n-a, and T is the other outer side of size b<a. Therefore

    d_a Q_min(a,n-a) = B[a,a]-sum_{b<a} H[n-a,b].

For the converse, the same equations compute every B with a<=u<n, and B[a,n]=B[a,a] by complementing T (S union T=all iff T^c subset S). Thus Q,H determine all F and L gives means, proving the equivalence. This describes exactly the pair interaction invariant, not individual labels or pair identities. For distinct reduced trees with all weights one, Q=L and H is the ordered two-cut outer-size histogram.

## 3. Reconstruction from second moments in a non-generic equal-pendant class

Assume all pendant edges have the same weight p and every smaller split size a>=2 occurs on at most one reduced edge. These conditions are observable even against arbitrary positive reduced competitors: Q_1=L_1^2/n forces equal pendants by Cauchy–Schwarz, and Q_a=L_a^2 for every a>=2 with L_a>0 forces a single edge of that size by positivity of all cross products. The weights p=L_1/n and w_a=L_a are recovered.

First suppose no balanced split (n even and size n/2) occurs. Root at the unique leaf-count centroid. For each internal edge, its smaller side S_a is the descendant leaf set; all such sets have size a<n/2 and form a laminar family. For distinct present a,b>=2, H[a,b]>0 iff S_a,S_b are disjoint: if disjoint, their edge pair contributes w_a w_b; if nested, the outer side of the containing edge is its larger side, not of size <n/2. Uniqueness of split sizes excludes any other contributing pair. Otherwise the smaller S lies in the larger. Thus H determines the containment poset. Its Hasse diagram gives the internal rooted tree: one vertex for each S_a and the centroid; join each cluster to its least proper container or the centroid. At a cluster attach a-sum(child sizes) leaves, at the centroid attach n-sum(maximal sizes) leaves. With the known edge weights this is a unique reduced weighted tree. For n odd no balanced split is possible. This proves full metric reconstruction from the first two moments in this class, including when every pendant length repeats and no unique pendant conditioning is available.

## 4. Balanced-edge repair using only mixed third moments

With a balanced edge of weight w>0, write n=2m and let its two half leaf sets be C,C^c. There is only one balanced split in a reduced tree: two distinct such splits could not have positive middle leaf count. The smaller-side sets S_a with 2<=a<m are laminar, disjoint or nested as recovered in §3. They form a forest, and each maximal cluster lies wholly in one of C,C^c. The second moments determine this forest but not its division between the two halves.

For j<=m put X_j=D_j-pj and Y_j=sum_{2<=a<m} w_a 1{S_a subset A_j}. Write J=1{A_m=C or C^c}. Then X_j=Y_j for j<m and X_m=Y_m+wJ. The forest fixes the joint law of all Y_j: realize the abstract laminar family on an n-element set by giving each node its own remaining leaf stubs; uniform sampling does not depend on leaf names. In particular any Y-moment below is known by a finite subset sum (no unknown central assignment).

For 1<=i<=j<m, recover E[Y_i Y_j J] from

    (E[X_i X_j X_m]-E[Y_i Y_j Y_m])/w.

For 1<=i<m,j=m, recover E[Y_i Y_m J] from

    (E[X_i X_m^2]-E[Y_i Y_m^2]
        -w*(E[X_i X_m]-E[Y_i Y_m]))/(2w).

This follows from J^2=J. All these statistics are raw moments of order <=3 of the original W-vector, plus known terms. Conditional on either half being A_m, the earlier sets are nested uniform subsets of that half. Therefore the same inversion of §2 with ambient size m applied to F'(i,j)=C(n,m) E[Y_iY_jJ] recovers

    B'[a,u] = sum_{S,T small-side internal clusters:
                   |S|=a, |S union T|=u,
                   S union T contained in C or C^c} w(S)w(T).

Use only a<m and u<=m: G[a,j] is needed for a<=min(j,m-1), so the unavailable i=j=m entry is unnecessary. For distinct maximal clusters S_a,S_b with a+b<=m, the term B'[a,a+b] is exactly w_a w_b if the clusters are in the same half and zero otherwise. Indeed S_a has no strictly larger containing small-side cluster; T nested inside S_a yields union size a, and a disjoint T of size b is unique. If a+b>m they must lie in opposite halves. Thus every pair of maximal clusters is classified into same or opposite half. The equivalence classes give the two half assignments up to exchanging them, also when a class is empty or there are fewer than two maximal clusters. Fill each half with the required number of direct pendant leaves and insert the balanced edge. This completes reconstruction on the entire equal-pendant/unique-internal-size class. **All joint moments through order three suffice, even against arbitrary positive reduced competitors.** The third moments used are only those containing D_m. This is a new bounded parsimonious-data criterion for the broader Q10.3; it does not resolve full deterministic reconstruction for all repeated sizes.

## 5. Sharp obstruction to unrestricted second-moment reconstruction

Use unit edges throughout. At n=8, join two internal vertices by a balanced edge, each incident to four leaves counted with descendants. Tree A: one half has four direct pendant leaves, the other has two cherries (each cherry attached by its own internal edge). Tree B: each half has two direct pendants and one cherry. The multisets of degrees of the internal vertices differ, so the trees are nonisomorphic. Their (unordered) H profile (divide H[a,a] by two on the diagonal) is:

    outer sizes  (1,1) (1,2) (1,4) (1,6) (2,2) (2,4)
    pair count      28    12     8     4     1     2.

Both have L=Q=(8,2,0,1). Direct verification: pendant-pendant pairs have outer sizes 1,1; each size-2 edge has two pendants on its small side yielding 1,6 and six on its other side yielding 1,2; the central edge contributes eight pairs of 1,4. The two cherries are disjoint in both, and their pairs with the central edge have outer sizes 2,4. Hence all first and second moments coincide. For D_4, the four omitted leaves contribute 4; the central split adds 1 if exactly a half is omitted, and the two cherry indicators add 1 each. Tree A has D_4=7 with probability 1/C(8,4); B has D_4<=6. Their third raw moments differ by 6/C(8,4), since all one- and two-indicator products agree and the unique nonzero triple product is the omission of the two-cherry half. The full laws differ.

For every n>=9, use a centroid vertex joined to two size-4 branches and n-8 direct pendants, distributing the two cherries in the two size-4 branches as before. Both trees have two size-4 internal edges, two size-2 internal edges, two nested (2,n-4) internal pairs, two disjoint (2,4) pairs, one (2,2) and one (4,4). The pendants contribute identical counts determined by split sizes. Again all first/second moments agree and E[D_4^3] differs by 6/C(n,4). Nonisomorphic: the two size-4 branches are observable by splits and have different cherry distributions. This gives infinite unit-edge counterexamples to second-moment sufficiency, including odd n.

Even with unique internal smaller sizes, second moments alone can fail when a balanced edge occurs: take n=10 with one size-2 cherry and one size-3 three-leaf star attached within the same size-5 half, opposite a five-leaf star; compare distributing the size-2 and size-3 branches across the halves and filling direct pendants to size 5. The internal smaller sizes are uniquely 2,3,5. The two proper clusters are disjoint in both, and their outer-size pairs with the balanced edge are fixed. Pendant contributions depend only on split sizes. The two trees are nonisomorphic, with identical second moments and E[D_5^3] difference 6/C(10,5). More generally use distinct a,b>=2, a+b<=m for n=2m, the same construction. This shows why the third-moment repair in §4 is needed.

## 6. General higher-order transform and next frontier

For any r>=1 and i_1<=...<=i_r, let u_t=|S_1 union ... union S_t|, u_0=i_0=0. The probability of S_t subset A_(i_t) for every t is

    product_{t=1}^r C(i_t-u_(t-1),u_t-u_(t-1)) /
                         C(n-u_(t-1),u_t-u_(t-1)).

Proof by backward conditioning: require the last union to be contained in A_(i_r), then the preceding union to be contained in the uniform earlier set, etc.; the ratios of C(i_t,u_t)/C(i_(t+1),u_t) telescope to the formula. If some u_t>i_t the probability is zero. Consequently nested raw moments of order r determine exactly the ordered cumulative-union-size weighted histogram (all u_1>=1, u_1<=...<=u_r<=n) by iterated triangular inversion on the indices; the diagonal coefficient at i=u is the product of inverse binomial denominators, strictly positive. This generalizes the pair profile, but resolving its combinatorial sufficiency for multiple same-size clusters or arbitrary pendant lengths is open. The next step is to isolate repeated-size attachment statistics via these higher-order transforms, rather than repeat full-law conditioning.

[Exact diagnostic](../sims/pair_profile_agent7.py): independent nested subset averages and triangular inversion, reduced shape enumeration, balanced-edge conditional profile and third moment separation. All mathematical theorems above are analytic and do not rely on bounded tests. No external novelty or second independent review of the new companions is yet established.
