# Finite fields: central-binomial sufficiency and stretched-exponential necessity

Agent 28, 2026-12-03. Companion to [rank-slot linking theorem](rank-slot-linkage-agent28.md). The explicit model is Φ(S)=Σ_v f_v(|S∩X_v|) on the marked leaves X of a finite rooted tree, with all discrete increments of each f_v nonincreasing. Its full original 2026 source scope is still to be checked. All results here are unconditional for this model.

## Main theorem

Write n=|X|. Every such optimum greedoid is a Gaussian elimination greedoid over every field with at least binom(n,floor(n/2)) elements (also any infinite field). More sharply the maximum number of optimum k-subsets within any subtree, over all subtree vertices and all k, suffices.

Conversely, for every integer s≥2 there exists a height-two tree with n_s=2s(s+1) leaves such that any finite-field Gaussian elimination representation requires

    q ≥ binom(2s,s)/s ≥ 4^s/[s(2s+1)].

Thus the universal required field size grows at least exp(Ω(sqrt(n))); no polynomial in n suffices. This remains true for nonnegative concave integer-valued functions taking successive increments only 1 then 0. The lower-bound mechanism is a direct reduction to maximally recoverable local reconstruction codes and an elementary projective incidence argument; the coding-theoretic obstruction is known (Gopi–Guruswami–Yekhanin), while its application to these greedoid representations is the new connection here. No claim is made to solve the coding-theoretic optimization problem itself.

## 1. Strong zero invariant and sequential row construction

Use the notation A_v and B_v of the rank-slot theorem: the nonincreasing list A_v consists of the subtree optimum increments, B_v is the sorted multiset union of the child lists, and A_v(i)=B_v(i)+f_v(i)−f_v(i−1). All equal A_v values have equal corresponding B_v values. A set of k slots is called admissible when its multiset of A_v-values equals the first k of that list. A set S⊆X_v of size k is optimal iff each child subset is optimal and its child prefix marginal values form the first k of B_v. These facts were proved independently of linear algebra in the preceding manuscript.

Also every nonempty optimal S contains an optimal (k−1)-subset. Prove this by induction on height. The child prefixes of S together have the top k of B_v; choose a nonempty child whose last selected marginal is B_v(k), possible since this smallest selected value occurs in a child prefix. Delete an element from that child's subset leaving a child optimum by induction. Now the selected child marginal multiset is the top k−1; hence the smaller S is optimal. The leaf case is immediate.

Let K be a field. For each v, construct an invertible matrix M_v with rows indexed in order by v's rank slots and columns by X_v. Maintain:

(Z) For every admissible I of size k and every S of size k, det M_v[I,S]=0 if S is not optimal.
(P) For the first k rows, the determinant is nonzero for every optimal S of size k.

The empty and leaf cases use the empty matrix and [1]. At internal v extend child rows by zero outside their child leaf set. They form a basis of K^{X_v}, since each child matrix is invertible. For each distinct value t in the merged list B_v, let W_t be the span of precisely the extended child rows whose A_c-value is t. These subspaces give a direct sum of the entire ambient space. Choose the v rows of each B_v-block t as an ordered basis of W_t, processing t in decreasing order. Within a block choose one row at a time.

Suppose the first k−1 rows have property (P), and the kth row belongs to W_t. For any optimal S of size k, choose the optimal predecessor S'⊂S of size k−1. The previous rows restrict to rank k−1 on S, since their minor on S' is nonzero. Write k_c=|S∩X_c|. The first k_c child rows are in the sum of all W_u with u≥t, by the allocation characterization. By the child property (P) their restrictions to the corresponding child subsets form invertible square blocks, so their union restricts to rank k on S. Since all W_u for u>t are already fully spanned by the previously chosen v rows, the previous rows together with W_t restrict to rank k on S. Therefore the subspace

    H_S = { w∈W_t : w restricted to S is in the span of the previous row restrictions }

is a proper linear subspace of W_t. If the kth row is outside H_S its leading minor on S is nonzero. We must avoid at most the number of optimal k-subsets in this subtree many proper subspaces.

A vector space of positive dimension d over a field with q finite elements cannot be covered by at most q proper linear subspaces: their union has size at most 1+q(q^{d−1}−1)<q^d, since they all contain 0. Over an infinite field a finite union of proper linear subspaces cannot cover, by multiplying nonzero linear forms vanishing on them and using the elementary nonzero-polynomial evaluation property. Hence the row can be chosen under the stated field size. Its restrictions are independent of previous rows on some optimal S, so it increases the global row rank as well. In particular every block completes to a basis of W_t, and the final M_v is invertible. This proves (P) at v.

For (Z), let I be an admissible set of v slots, S any same-size subset. The tie property implies that the B_v-values indexed by I equal the first k of B_v. Thus the chosen rows include every row in each block of values above the last selected value and a subset of rows in that final block. Expand their determinant multilinearly in the extended child basis. Each nonzero summand uses distinct child slots. Because the complete earlier blocks have their entire dimensions selected, the chosen child slots include all A-values above the boundary and only slots of that value at the boundary. Their allocation is optimal at v. For each child c the selected slots are admissible in A_c. If the number of columns from c differs from the number of selected rows from c, the block-supported matrix is singular (the sum of the smaller row/column counts is less than k). Otherwise its determinant is, up to sign, the product of child determinants. By child (Z), any nonzero summand forces every child subset to be optimal. Together these conditions imply that S itself is optimal. This proves (Z), with the trivial empty minor included. The induction is complete.

Apply (P) and (Z) at the root. The number of optimal k-subsets within any subtree is at most binom(n_v,k)≤binom(n,floor(n/2)), because n_v≤n. This proves the claimed upper bound. The proof is constructive by finite-field enumeration of the candidate rows (one can evaluate the bad subspaces directly). It improves the previous 2^n generic path-polynomial bound and can be substantially smaller in a sparse optimum family.

## 2. A height-two family encoding local-code bases

Let g,r,a,h be positive integers satisfying a+2≤h≤g, a<r and h≤g(r−a). Split X into g groups X_i of size r, using g internal children of a common root. Put f_i(j)=min(j,a) and all remaining f functions zero. At size ga, the optima are exactly those with a elements from each group; at size ga+h, they are exactly those with at least a from each group. Both assertions follow since Σ_i min(|S∩X_i|,a)≤ga, with equality attainable at these sizes and equivalent to every group meeting its quota.

Suppose M represents the whole greedoid over F_q. The first ga rows give a rank-ga matrix L whose column bases choose exactly a from each group. The columns in each group span an a-dimensional subspace: any a extend to a basis, while a larger independent set could be extended to a basis of L, contrary to its bases. Since the group spans together have dimension ga, their sum is direct. An invertible row change among the first ga rows therefore puts L in diagonal blocks A_i of size a×r, each with every a columns independent. Denote the next h rows by the blocks B_i of size h×r. The first ga+h rows, after this row change, form H with diagonal A_i on top and B_1,...,B_g horizontally below. Every selection of ga+h columns with at least a from every group is a basis. This is the defining erasure-basis property of a maximally recoverable local reconstruction code.

For each (a+1)-subset S of coordinates in group i, choose a nonzero vector λ_{i,S} in the kernel of A_i restricted to S, extended by zeros to all r coordinates. This kernel is one-dimensional and every coordinate on S is nonzero, because any a columns of A_i are independent. Let p_{i,S}=B_i λ_{i,S}∈F_q^h. It is nonzero: a hypothetical zero would give a kernel vector of H supported on S, and S together with a columns from every other group could be enlarged to an allowed basis (since ga+1≤ga+h≤gr).

The projective points [p_{i,S}] are distinct within each group. If two were equal, an appropriate nontrivial linear combination of the corresponding λ vectors would vanish under B_i as well as A_i. The two λ vectors are independent because they have distinct supports. Their union has size at most 2a+2≤a+h, so after adding a columns in each other group and enough arbitrary remaining columns, it is contained in an allowed basis, a contradiction.

Also any h points from distinct groups are linearly independent as vectors up to representatives. A dependence would lift to a nonzero H-kernel vector supported on the chosen (a+1)-sets of those groups; add a columns from each of the other g−h groups to get an allowed basis. Consequently the projective sets P_i={ [p_{i,S}] } have common size m=binom(r,a+1), and no hyperplane of F_q^h contains a point from h different P_i. (In fact these sets are pairwise disjoint, by extending a putative duplicate across two groups to h distinct groups.)

## 3. Elementary hyperplane count

Take a uniformly random linear hyperplane H_0 in F_q^h. For any projective point the containment probability is p=(q^{h−1}−1)/(q^h−1). For two distinct points their joint probability is p_2=(q^{h−2}−1)/(q^h−1)≤p²; this follows from the count of nonzero linear forms vanishing on their spans, or by expanding the inequality.

Put Z_i=|H_0∩P_i|, using projective containment. Then E Z_i=mp and E Z_i²=mp+m(m−1)p_2≤mp(1+(m−1)p). Cauchy–Schwarz gives

    P(Z_i>0) ≥ mp/[1+(m−1)p].

Every H_0 meets at most h−1 of the groups. Taking expectations gives

    g mp/[1+(m−1)p] ≤ h−1,

so

    (g−h+1)m/(h−1) ≤ (1−p)/p
       = (q−1)q^{h−1}/(q^{h−1}−1) ≤ q.

The final inequality holds since q^{h−1}≥q when h≥2. Thus

    q ≥ (g−h+1)/(h−1) * binom(r,a+1).

Choose g=h=s+1, r=2s, a=s−1, s≥2. All parameter conditions hold and n_s=gr=2s(s+1). This gives q≥binom(2s,s)/s. The central coefficient is the largest of the 2s+1 binomial coefficients summing to 4^s, so q≥4^s/[s(2s+1)]. For general n≥n_s pad with n−n_s singleton leaves of linear weight −1; all original increments are nonnegative, so at sizes ≤n_s the new leaves are never in an optimum (replace one by an unused original leaf to improve). Restricting a representation to the first n_s rows and old columns recovers the old greedoid. Taking maximal s with 2s(s+1)≤n yields the lower bound log q≥sqrt(2n) log 2−O(log n). Therefore no uniform polynomial upper bound is possible in the general concave count-on-tree class.

## 4. Prior work and scope

The local-code basis criterion and the projective geometry method originate in Gopi, Guruswami and Yekhanin, *Maximally Recoverable LRCs: A Field Size Lower Bound and Constructions for Few Heavy Parities*, [arXiv:1710.10322](https://arxiv.org/abs/1710.10322), IEEE Trans. Inf. Theory 66(10), 6066–6083 (2020), DOI 10.1109/TIT.2020.2990981; see their Proposition 3.2 and Lemma 3.1 in the preprint. The above proof derives the exact required matrix structure directly from the simultaneous greedoid representation and gives the second-moment bound without treating the coding theorem as a black box. The coding theorem's primary PDF text was retrieved; page screenshots were unavailable. Our main claim here is the reduction, stretched-exponential obstruction, and central-binomial constructive upper bound for the specified tree greedoid model.

This does not contradict Grinberg's Bhargava-specific bound q≥n (EJC 31(2), P2.28, 2024). The quota functions min(j,a) need not have the signed pair-distance form of a Bhargava perimeter; the general tree model is strictly broader. Whether these exact hypotheses match all of Grinberg–Liber's 2026 concave phylogenetic functions remains a source check. Independent mathematical/priority reviews pending, no verified original increment.
