# Quasipolynomial growth of the support-vertex basis

Agent 26, 3 December 2026. **Complete analytic candidate for the growth-order part of Shlyk's support-vertex question; independent reviews and priority pending.** Source: V. A. Shlyk, [arXiv:2611.24835v1](https://arxiv.org/abs/2611.24835v1), §4, printed p. 15, which asks for asymptotic bounds and structural characterization of support vertices. The exact support-vertex definition and two merging operations are in Shlyk, *Polyhedral Approach to Integer Partitions*, JCMCC 89 (2014), §5, Theorems 8–9 and Definition 1 ([paper](https://combinatorialpress.com/article/jcmcc/Volume%20089/vol-089-paper%208.pdf)). The characterization problem remains open. This candidate is separate from the ordinary vertex-count question.

## Theorem

Let s(n) count support vertices of P_n, i.e. vertices not obtainable from a different vertex of the same P_n by either of Shlyk's two merging operations. With L=ln n and a=ln 2, uniformly as n tends to infinity,

    L²/(2a) - L log L/a - O(L) <= log s(n) <= L²/a - L log L/a + O(L).

In particular s(n)=exp(Theta((ln n)^2)), with the same leading lower coefficient and second-order term as the ordinary vertex-count theorem. A general descendant bound and a sharper bound on near-maximum-support descendants are proved below. No exact leading constant or asymptotic ratio s(n)/v(n) is claimed.

### 1. Merging and generation

Write any partition as a multiset of positive integer sizes. Operation one merges all m>1 copies of one size u into one part m*u. Operation two, for distinct sizes u,v of multiplicities p<=q, merges p pairs (u,v) into p parts u+v, leaving q-p copies of v. Both preserve the total and reduce the number of individual parts strictly. They do not increase the number of distinct part sizes: the first removes one size and adds at most one; the second removes u and adds at most one. These are exactly the operations of the 2014 source.

For completeness, they preserve vertexhood. For a vertex x, two distinct bounded submultisets cannot have equal weighted sum: if u and v are their incidence vectors, x+(u-v) and x-(u-v) would be distinct partitions averaging to x. Hence the new merged size was absent from x (its occurrence would collide with the merged submultiset). In any positive convex representation of the merged partition, summands have no coordinates outside its support. Replacing each new merged part by its defining old block then lifts the representation to x. This replacement is an injective affine map on the supported summands: the eliminated old size identifies the new-size multiplicity, and the remaining coordinates are recovered by subtraction. Thus a nontrivial representation would contradict vertexhood of x. This proves both operations preserve vertices, as in Shlyk's Theorems 8–9.

Every vertex is reachable from a support vertex: follow an incoming merge from another vertex whenever one exists. Reversal strictly increases the number of individual parts, bounded above by n, so the reversal terminates. Reversing this chain yields the claimed generation.

### 2. Bound the number of squarefree descendants of one source vertex

Fix an arbitrary source vertex with distinct sizes w_1,...,w_d and positive multiplicities m_1,...,m_d. All bounded submultiset sums are different by the preceding midpoint argument. They lie in [0,n], so

    prod_i (m_i+1) <= n+1,  d <= log_2(n+1).

Consider any descendant with D distinct parts, each of multiplicity one. Then 1<=D<=d. Every descendant part is the sum of a block of the original individual parts: induct on the merge sequence, replacing merged blocks by their unions. In increasing order of the D descendant sizes, let A_ij be the number of original parts of type i in block j. Its row sum is m_i. The matrix determines the descendant, because size j is sum_i w_i A_ij. We only need an upper bound on the number of possible matrices; no claim that all matrices are realizable by legal merging is needed.

For m>=1, D>=1,

    binom(m+D-1,D-1) <= D*((m+1)/2)^(D-1).

Indeed, divide the product formula for the binomial coefficient by its value D at m=1, and bound each factor (m+j)/(1+j) by (m+1)/2, using (m-1)(j-1)>=0 for j=1,...,D-1. Empty products cover D=1.

Consequently, for each fixed D, the number of descendants in question is at most

    prod_i binom(m_i+D-1,D-1)
    <= D^d * ((n+1)/2^d)^(D-1)
    <= d^d * ((n+1)/2^d)^(d-1).

The final step uses (n+1)/2^d>=1. Summing over D gives d^(d+1)*((n+1)/2^d)^(d-1). Put M=ln(n+1). Its logarithm is at most

    (d+1)ln d + d(M-a*d)
    <= M²/(4a) + O(M log M),

by completing the square and d<=M/a. The O constant is absolute and independent of the source vertex.

In fact the same leading coefficient bounds *all* descendants. Group all final equal-sized parts into one column A_ij; record the final multiplicities M_j. The final size is sum_i w_i A_ij/M_j. The number of ordered positive multiplicity vectors of length D with prod_j(M_j+1)<=n+1 is at most (n+1) binom(H,D), H=floor(log_2(n+1)): group M_j+1 by integer parts of base-two logs, whose sum is <=H. This adds only exp(O(M)) to the count, since binom(H,D)<=2^H. Thus an arbitrary source has at most exp(M²/(4a)+O(M log M)) distinct descendants in total.

### 3. Near-maximum-support descendants: sharper bound

A vertex with D distinct parts can only descend from a source with d>=D. This restriction strengthens the general bound by orders of magnitude for near-maximum D. Fix H=floor(log_2(n+1)) and take k=H-1. For a source with a squarefree descendant of k parts, necessarily H-1<=d<=H, and

    prod_i (1+(m_i-1)/2) = prod_i(m_i+1)/2^d <= (n+1)/2^d < 4.

For nonnegative e_i=m_i-1, expansion gives 1+sum_i e_i/2 <= prod_i(1+e_i/2). Hence sum_i e_i<6, so the source has at most d+5<=H+5 individual parts. Label those individual copies temporarily. Any squarefree descendant with k parts is a partition of the labeled original copies into k nonempty blocks, each descendant size being the sum within one block. The number of individual pairwise merges required to make those blocks is exactly the number of source copies minus k, at most six. Starting with at most H+5 labeled singleton blocks, each merge has at most (H+5)^2 choices; for the fixed source the number of merges is fixed. Therefore it has at most (H+5)^12 squarefree descendants of support k. This bound does not require that every grouping is reachable under Shlyk's operations.

We now count a large family of ordinary vertices with *exactly* k=H-1 distinct parts, not merely a support size near log n. A partition with distinct parts w_1<...<w_k and w_i>sum_{j<i}w_j is a vertex: its largest part exceeds half the current total, so its multiplicity in every summand of a convex representation is at most one and must average to one. Delete it and repeat. All summands are the original partition.

Writing S_i=sum_{j<=i} w_j, these are exactly positive digit tuples c_i satisfying S_i=2S_(i-1)+c_i and S_0=0. Thus n=sum_{j=0}^{k-1}2^j a_j with a_j>0. Set R=n-(2^k-1); since 2^k<= (n+1)/2, we have R>=(n+1)/2. Write a_j=1+b_j with b_j>=0. Let B=log_2 n and h=floor(log_2(n/(8B))). For sufficiently large n, 1<=h<k and all the following choices are valid. For j=1,...,h choose independently

    0 <= b_j <= floor(n/(4h*2^j));

take b_j=0 for j>h and b_0=R-sum_{j=1}^h 2^j b_j. The sum subtracted is <=n/4, so b_0>=0. The number of choices is at least

    prod_{j=1}^h n/(4h*2^j) = (n/(4h))^h * 2^(-h(h+1)/2).

All give distinct vertices of the required support k. Since h=(L-log L)/a+O(1), the logarithm of this product is L²/(2a)-L log L/a-O(L). Every vertex in this family has a support-vertex ancestor, and every such ancestor covers at most (H+5)^12 members. Taking logarithms proves

    log s(n) >= L²/(2a)-L log L/a-O(L).

The polynomial in H overhead is only O(log L) in the logarithm. This sharper argument supersedes the earlier lower coefficient 1/(4a), while the all-descendant bound in §2 remains valid independently.

For the upper half, s(n)<=v(n). The bounded-submultiset condition bounds the number of supported multiplicity patterns for a fixed d by (n+1)binom(H,d), as above; there are binom(n,d) supports. Hence v(n)<=(n+1)binom(n+H,H). Using binom(N,H)<=(eN/H)^H gives L²/a-L log L/a+O(L). This is also Shlyk's 2026 published upper bound in order.

### 4. A related class-growth theorem

Fix any index k>=3 for which a partition x of some total n_0 has exact convexity index k. Append a part t>n_0. In every positive representation of the new partition each summand has exactly one t, by the largest-part argument, and deleting it bijects all representations with representations of x. Thus the index is preserved, including exact minimal cardinality. Iterating with each new part exceeding the total so far, the final total N has the form

    N = 2^r n_0 + sum_{j=0}^{r-1}2^j a_j,  a_j>=1.

For fixed n_0 choose r=1+floor(log_2(N/(4 log_2 N))). For sufficiently large N, 2^r n_0<=N/4. The same independent digit box as above uses weighted sum <N/2, and a_0 completes the total. The index-preserving extensions are all distinct, so log |C_k(N)| >= (ln N)^2/(2 ln 2) - O(ln N log ln N), uniformly in N. Every index k>=3 partition is collision-free (the collision implies index two), giving the same upper bound as for v(N). Hence **each nonempty fixed higher-index class has quasipolynomial growth exp(Theta((ln N)^2))**. More directly, |C_k(N)| >= sum_{n<N/2}|C_k(n)|, since the appended part N-n identifies n uniquely. This also applies to k=2, although its upper bound is different. Since the externally claimed eventual-existence theorem supplies witnesses for all k, the conditional theorem applies to each fixed k>=3 if that external theorem is accepted; the index-six witness has also been independently checked in this invocation.

The 2026 source's divisibility/monotonicity questions compare classes at the same N; the growth theorem does not prove those. Since the complement of C_2 is collision-free, Shlyk's upper bound and the Hardy–Ramanujan partition asymptotic already imply |C_2(N)|/p(N) tends to one, with exponentially small complement on the sqrt(N) scale. Do not count this direct known consequence separately.

## Evidence and scope

The proof is analytic and uses no computational conjecture. The support-vertex definition and preservation/generation operations are explicitly sourced to the 2014 paper; §4 of the November 18, 2026 preprint explicitly requests asymptotic bounds for s(n) and a structural characterization. This is a complete answer to the growth-order question, not to the separate exact characterization or leading-constant problem. Scoped search on 3 December 2026 located the original and older merging papers and OEIS A203899, but no matching support-vertex growth theorem. Global priority and two independent exact-pin reviews remain pending; do not promote the count yet. The growth of higher-index classes is a companion, not an additional original count.
