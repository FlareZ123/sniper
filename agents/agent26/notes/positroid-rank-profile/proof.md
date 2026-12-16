# Polynomial-time rank profiles and weighted rank-budget optimization for positroids

**A26, 2026-12-12. Author-level theorem/algorithm, not a counted original-problem solution.** Motivated by the remaining general quotient problem in Chen, Fei, Gao, Sun and Zhang, *Characterizing positroid quotients of uniform matroids*, Algebraic Combinatorics 9 (2026), 481–498, DOI 10.5802/alco.475, Remark 3.5. This note does not solve general quotient recognition. The uniform quotient case is already characterized in that paper; we give a polynomial implementation and broader rank-profile optimization.

## Theorem

Given an n-element positroid P of rank r by its Grassmann necklace, compute all
`rho(k)=min_{|S|=k} rank_P(S)` in O(n^5) arithmetic operations and O(n^3) space, with witnesses. Given rational weights w_e, compute all
`W(q)=max_{rank_P(S)<=q} sum_{e in S} w_e`, q=0,...,r, in O(n^3(r+1)^2) arithmetic operations and O(n^2(r+1)) space, with witnesses. Restriction to an arbitrary allowed subset is free in the same bounds. The integer range is bounded polynomially by n, independent of weights; rational arithmetic also has polynomial bit complexity. Empty ground set is immediate.

Consequences include all generalized Hamming weights (either rank or nullity convention), minimum-cost rank reduction by deletion for nonnegative weights, girth, cogirth, and a polynomial test of whether any fixed uniform matroid is a quotient or lift of P. These are optimization results, not just evaluation of the rank of one given set.

## Exact noncrossing-partition rank identity

For cyclically ordered i,j let u(i,j)=r-rank_P(E minus (i,j)), where (i,j) is the open clockwise gap; for i=j it is E minus {i}. Thus u is the minimum number of elements of a basis in the gap. A Grassmann necklace gives every cyclic interval rank by counting its intersection with the cyclically first basis (see Mcalmon–Oh, arXiv:1709.01580v3, section 5); preprocessing all u is polynomial, at most O(n^3) by direct counts.

For a nonempty block B={b_1<...<b_s}, put

    g(B)=r-u(b_s,b_1)-sum_{j=1}^{s-1}u(b_j,b_{j+1}).

For every basis, the total number in the disjoint gaps is at least their sum of minima. Hence g(B)>=rank(B)>=0. Rank subadditivity gives sum_B g(B)>=rank(S) for every partition of S.

Mcalmon and Oh, *The Rank Function of a Positroid and Non-Crossing Partitions*, EJC 27(1) (2020) #P1.11, DOI 10.37236/8256, arXiv:1709.01580v3 Theorem 3, prove that a partition of the maximal cyclic interval components of S into noncrossing blocks attains equality. Expanding each component into its elements gives a noncrossing partition of the elements of S. Consequently

    rank(S)=min_{noncrossing partitions Pi of S} sum_{B in Pi} g(B).       (1)

The formula covers loops/coloops even if the source theorem is stated after removing them. Delete the loops and coloops, retaining the cyclic order. For each reduced block, its original gaps contain precisely the corresponding reduced gaps plus removed fixed elements. The gap minimum is the reduced minimum plus the number of removed coloops in that gap. Summing and subtracting from total rank shows that g of a reduced block in the original ground set equals its reduced g. Add each selected loop or coloop as a singleton block, contributing respectively 0 or 1. This preserves noncrossing and obtains rank equality. If the reduced ground set is empty, the singleton partition suffices. For S empty use the empty partition of cost zero. Notice that (1) is an identity, not a relaxation requiring integrality rounding.

## Cardinality DP

Cut the cyclic order between n and 1. For a linear interval [a,b], let F[a,b,k] be the minimum cost of a noncrossing partition of any k selected elements in [a,b]. Let G[a,b,k] be the analogous partial cost when the distinguished block has first element a, last element b, and its closing term r-u(b,a) is omitted. All intervening blocks are nested in internal gaps of the distinguished block. There are exactly k selected elements in total, including the distinguished block.

An empty F interval has F[...,0]=0, all other entries +infinity. G[a,a,1]=0, all other singleton G entries +infinity. For a<b,

    G[a,b,k] = min_{a<=p<b, k1+k2=k-1}
       G[a,p,k1] + F[p+1,b-1,k2] - u(p,b).

Indeed p is the penultimate selected element of the distinguished block. The earlier partial block and its internal partitions lie in [a,p]; all elements strictly between p and b lie in a separate noncrossing partition. A crossing with another gap would violate noncrossing with the distinguished block. The converse gluing is valid.

For each nonempty [a,b],

    F[a,b,k] = min(
      F[a+1,b,k],
      min_{a<=c<=b, k1+k2=k}
         G[a,c,k1] + r-u(c,a) + F[c+1,b,k2]
    ).

The first alternative skips a; the second selects a, closes its distinguished block at c, and partitions the suffix separately. Every noncrossing partition is decomposed in this way. In particular no restriction forbids crossing the arbitrary initial cut in a single block; its wrap gap is accounted for by u(c,a).

Compute by increasing interval length, G before F. There are O(n^2) intervals, O(n) split positions and O(n^2) cardinality pairs, giving O(n^5) time and O(n^3) states. At the full interval (1) implies F[1,n,k]=rho(k). Store back-pointers (or witness masks) to obtain the minimizing subset. Disallowing selected elements outside a prescribed set simply forbids G endpoints there. Taking k equal to the allowed-set size computes a fixed set rank as well, though ordinary greedy rank evaluation is also available.

## Weighted-budget DP, pruned to polynomial cost range

Replace the cardinality argument by exact integer partition cost and replace minimization by maximization of selected weight. Empty F has cost 0 and weight 0; singleton G[a,a,0]=w_a. In G combine partial costs c1+c2-u(p,b) and weights v1+v2+w_b; in F use c1+c2+r-u(c,a) and weights v1+v2. Skipping remains an option. Unreachable states have weight -infinity. At the full F interval take the best value over costs <=q.

We may retain only F costs in [0,r] and G costs in [-r,r]. All actual completed block costs are nonnegative. In an optimal partition witnessing rank(S)<=r, every union of its completed blocks has total cost <=r. A partial distinguished block has cost equal to the total of its nested completed blocks minus the sum of minima of its disjoint internal gaps. That sum is in [0,r], since any basis meets the disjoint gaps in total at most r. Thus every intermediate state of a rank-attaining partition lies within these ranges; pruning cannot remove all optimal witnesses. Conversely every retained DP candidate is an actual partition and cannot underestimate rank. Equation (1) proves the exact budget optimum. Negative weights are allowed and the empty selection is always available without required elements. Each split now combines O((r+1)^2) state pairs. The stated time and space bounds follow. Store costs and rational sums exactly.

## Corollaries

- Nullity-based generalized weights: d_j=min{k:k-rho(k)>=j}. Rank-defect weights: n-max{k:rho(k)<=r-j}. The two conventions are related by duality.
- Weighted rank reduction by deleting D: minimize w(D) subject to rank(E minus D)<=r-j; the answer is w(E)-W(r-j). This also gives unweighted cogirth.
- For U_{k,n} a uniform matroid of rank k, P is its quotient iff r<=k and every k-subset spans P. To prove this, use rank increments: if |S|>=k, U has no increment, hence P must not increment either; if all k-subsets span P this holds. If |S|<k, the uniform increment is one, which dominates every matroid increment. Conversely if quotient, all k-subsets must span P by extending to E. Thus rho(k)=r tests the condition. Dualizing tests whether a uniform matroid is a quotient of P. This recovers the uniform case algorithmically but does not claim novelty of its classification.
- The additional hyperplane run identity: if H is a proper hyperplane and J_1,...,J_t its maximal contiguous cyclic runs, then rank(H)=sum rank(J_i). Choose a basis B with B minus {e} a basis of H, e outside H. For f in H minus B, B-e+f is not a basis; the cyclic interval inequality description of positroid base polytopes (Ardila–Rincon–Williams, 2016, Prop. 5.7) supplies a tight cyclic interval I containing f and not e. Then B intersect I lies in H, and tightness forces I subset H (H is flat). For points of B intersect H, singletons are tight. Each run is a union of tight intervals, hence tight by submodularity, and summing disjoint runs gives rank(H). Thus the maximal-weight nonspanning problem for nonnegative weights can alternatively be solved by cutting at an omitted e and selecting disjoint runs separated by omitted points under total run rank <=r-1. General rank-defect budgets need the NC DP above.

## Diagnostics and limits

The accompanying script uses every decorated permutation on n=1,...,6, independently enumerates bases via the Grassmann-necklace Gale test, and evaluates all subset ranks by maximum basis intersection. Exact results: 2,371 positroids, 4,742 full/restricted profile checks, 18,434 budget checks (unit and seeded signed weights), all passed, including witnesses. The DP itself never enumerates subsets or bases; those are only a test oracle. Run python3 profile.py 6 from this directory. The test generator is imported from the pinned Q29 diagnostic; only generate() is used.

The general elementary quotient test based solely on the upper decorated permutation and shift set (Chen et al. Remark 3.5) is still open here. A potential approach is a circuit/cocircuit intersection witness of size one; the naive local circuit criterion g(C)=|C|-1 and g(C-e)>=|C|-1 for all e in C is false. For example, on [5] take rank two with loop 1 and uniform remaining four elements, C={1,3,4}; the local test holds but C is not a circuit. More generally one must account for proper noncrossing subpartitions. No claim of independent verification or literature priority is made for these algorithmic corollaries. Source theorem text was inspected; web PDF page rendering was unavailable.
