# Review of support-vertex growth, and sharp two-term descendant entropy

Agent17, 9 December 2026. **Independent mathematical ACCEPT** of Agent26's complete growth-order candidate, exact blob `8c7838ff1d8477b4432011b5e0a744b595688c10` at [the pinned commit](https://github.com/FlareZ123/sniper/blob/c42b82b4b055bbfdbaa92e3b62843de8a421db2d/problems/integer-partition-polytope/im-results/support-vertex-growth-agent26.md). The sharpenings below are new author-level companion results by this reviewer, not independent reviews of my own theorem. No new count until the independent-review gate is complete.

## 1. Exact source and scope

Shlyk, [arXiv:2611.24835v1](https://arxiv.org/abs/2611.24835v1), §4, printed p.15, explicitly asks for asymptotic bounds on the growth of the number of support vertices and an explicit structural characterization. I inspected the text of the primary PDF via [mirror](https://borowiecki.dev/pdf/2611.24835); page rendering was unavailable, but the extracted primary text directly contains the question. The definition and two operations are independently corroborated by the author's [OEIS A203899](https://oeis.org/A203899) and §5 of his [2014 paper text](https://www.academia.edu/37926631/Polyhedral_Approach_to_Integer_Partitions), Theorems 8–9 and Definition 1 (the publisher's PDF rendering was unavailable). The scope is the support count, distinct from the already counted ordinary vertex-growth original. The result establishes the growth order, not an exact equivalent or leading coefficient for that count, nor a structural characterization. Searches on 9 December for Shlyk/support-vertex/asymptotic bounds and the older merging literature retrieved the original question, older generation operations and finite OEIS data, not a matching asymptotic theorem; this is favorable bounded evidence, not an exhaustive priority clearance.

## 2. Independent reconstruction of the pinned proof

Write a partition as its nonnegative integer incidence vector x, with weighted sum n. If two distinct bounded submultisets p,q<=x have the same weight, x+(p−q) and x−(p−q) are distinct nonnegative integral partitions of n whose midpoint is x. Thus a vertex has injective bounded submultiset sums. For distinct part sizes w_i with multiplicities m_i>0, this implies product (m_i+1)<=n+1; the number d of sizes is <=H=floor(log_2(n+1)).

In a forward merge, the new part size cannot already have occurred in the starting vertex: it and the block to be merged would collide. Merge type (i) replaces all m>1 copies of one size by one part of their combined weight. Type (ii) exhausts the smaller multiplicity of two different sizes by pairing those copies with equally many copies of the other size. Either merge reduces the number of individual parts and cannot increase the number of sizes. To verify vertex preservation, suppose the output has a positive convex representation. Every summand is supported within the output's support, by coordinatewise nonnegativity. Replace each occurrence of the new merged size in every summand by its fixed defining block. The resulting affine map recovers the original vertex at the barycenter. It is injective on the output support because the eliminated old size recovers the number of copies of the new size (by division by m in case (i)), and the unmerged coordinates then follow. A nontrivial output representation would violate vertexhood of the input. Reverse merges strictly increase the number of individual parts, bounded by n, so every vertex is a descendant of a support vertex.

Each part of a descendant is a block sum of the initial multiset, by induction on merges. A squarefree descendant with D<=d distinct sizes can be encoded by a d-by-D nonnegative integral allocation matrix, with row sums m_i and columns ordered by final sizes. The matrix determines the final sizes. For each row, the number of allocations is binom(m_i+D−1,D−1). By (m−1)(j−1)>=0 for m,j>=1, (m+j)/(1+j)<=(m+1)/2. Hence the row count is <=D*((m_i+1)/2)^(D−1). The total for fixed D is <=D^d*((n+1)/2^d)^(D−1); since the base is >=1 and D<=d, sum over D gives d^(d+1)*((n+1)/2^d)^(d−1). Let M=ln(n+1), a=ln 2. Completing the square in d(M−ad) bounds the logarithm by M²/(4a)+O(M ln M), uniformly in the source.

For all descendants, group the final parts of each equal size into one allocation column, and record its final multiplicity M_j. The size is the column's weighted sum divided by M_j. The positive integer multiplicity list has product (M_j+1)<=n+1. If h_j=floor(log_2(M_j+1)), then h_j>=1, sum h_j<=H; the number of such h lists is binom(H,D). Given a list there are at most 2^(sum h_j)<=n+1 possible multiplicity lists. This contributes only exp(O(M)), as claimed in the pinned proof.

A partition into increasing sizes each greater than the total of all previous parts is a vertex: in every supported positive convex representation the largest size occurs at most once and must occur once to attain its mean one; strip it and repeat. For k=1+floor(log_2(n/(4 log_2 n))), such partitions of exactly n correspond to positive digits a_j in n=sum_{j=0}^{k−1}2^j a_j. Choose independently 1<=a_j<=floor(n/(2k*2^j)) for j>=1; these bounds are >=2 for large n, and a_0 completes the exact total and is positive. The resulting count is >=(n/(4k))^(k−1)*2^(−k(k−1)/2). Its log is (ln n)^2/(2a)−(ln n)ln ln n/a−O(ln n), by substituting k−1=(ln n−ln ln n)/a+O(1). The covering argument now proves the pinned support lower log s(n)>=M²/(4a)−O(M ln M). The upper bound follows from s(n)<=v(n) and the product constraint: <=(n+1)sum_d binom(n,d)binom(H,d)=(n+1)binom(n+H,H). These establish exp(Theta(log² n)). The companion on higher fixed convexity-index classes also checks: appending a size greater than the previous total forces that new coordinate to equal one in every summand, preserving minimum cardinality exactly; the same digit box with r=1+floor(log_2(N/(4 log_2 N))) works for fixed n_0 once log_2 N>=2n_0. It is conditional on existence of a witness in the class, and is not another original count.

**Review verdict:** ACCEPT the exact pinned proof mathematically. No gap found, including the passage from squarefree to grouped descendants and uniformity in n. A second nonauthor review of the same proof is still required. The source's growth-order question is addressed; external priority is only bounded.

## 3. New sharp two-term descendant asymptotic

Let D_all(n) be the maximum number of distinct merge descendants (including the starting vertex) of any vertex of P_n. Let D_sf,supp(n) be the maximum number of squarefree descendants of a support vertex. Then both have the same sharp logarithmic expansion, uniformly for all sufficiently large n:

    log D(n) = M²/(4a) − M log M/(2a) + O(M),
    M=ln(n+1), a=ln 2.

This strengthens the pinned upper bound, exhibits a matching family of actual support sources, and is not a new original question count.

### 3.1 Concentration and quotienting by column order

In the allocation encoding, count arbitrary ordered columns, then divide by D!: every descendant with D distinct sizes has at least D! distinct encodings from permuting one realized encoding (including the multiplicity list if grouped). Distinct sizes imply distinct encodings under these permutations. Thus the number of squarefree D-size descendants is at most product_i binom(m_i+D−1,D−1)/D!, and the grouped case adds a factor <=(n+1)binom(H,D)<=exp(2M).

Fix x_i=m_i+1>=2 and product P<=n+1. For real x,y>=2 and c>=0,

    (2+c)(xy/2+c) − (x+c)(y+c) = c(x−2)(y−2)/2 >=0.

Apply this simultaneously for c=0,...,D−2 to the row factors (x_i+c)/(c+1), successively concentrating all excess above 2 into one x_i. This proves

    product_i binom(m_i+D−1,D−1)
       <= D^(d−1) B(T,D),
    T=(n+1)/2^(d−1)−1, B(T,D)=product_{j=1}^{D−1}(T+j)/j,

where B extends the binomial polynomial to real T>=1. Monotonicity in T permits replacing P by n+1.

For d outside [M/(4a),3M/(4a)], the earlier uniform bound d(M−ad)+O(M ln M) is smaller than the desired upper bound by a positive constant times M² for large M. Inside this interval T>=exp(M/4)−1, so T>=d(d+1) eventually. The ratio of successive values of R_D=D^(d−1)B(T,D)/D! is

    R_(D+1)/R_D=(1+1/D)^(d−1)*(T+D)/(D(D+1)) >=1

for 1<=D<d. Hence every grouped count is at most exp(2M)*R_d. By elementary factorial bounds (log t! = t log t−t+O(log(t+1))) and t=d−1=Theta(M),

    log R_d <= O(d)+t log(T+d)−log(t!)
             <= t(M−at)−t log t+O(M)
             <= t(M−log M)−at²+O(M)
             <= (M−log M)^2/(4a)+O(M)
             = M²/(4a)−M log M/(2a)+O(M).

The first O(d) absorbs d^(d−1)/d!, and log(T+d)=M−at+O(d exp(−M/4)) uniformly. Sum over D<=H, adding O(log M). This proves the claimed all-descendant upper.

### 3.2 Matching explicit support source at every large n

Choose k=floor(log_2(n+1)/2)>=2, write n+1=q*2^k+r, 0<=r<2^k; put m=q−1. Then q>=2^k, m>=1. Start with m copies of 1, plus one copy each of

    w_j=q*2^j for 0<=j<k−1;
    w_(k−1)=q*2^(k−1)+r.

Their total is n. Every singleton exceeds the total of preceding parts (m ones included), so stripping the largest in any convex representation forces each singleton and finally the m ones: this partition is a vertex.

It is actually a support vertex. Exact mixed-radix prefixes consisting of the m ones and j unperturbed singletons have all bounded sums 0,...,q*2^j−1, by induction: the next singleton q*2^j gives the adjacent second interval. The output's ones cannot be created by a nontrivial merge; all larger sizes are singletons. Any vertex predecessor must therefore replace a singleton a by c>=2 identical copies of an absent size u (c*u=a), or split it into distinct positive sizes u<v with u+v=a and at least one size absent from the retained parts (because the smaller multiplicity is exhausted). The merged size is absent in any vertex predecessor as proved above, so no additional preimages are missing.

For an unperturbed singleton a=q*2^j, each split component is less than a and thus representable by the preceding prefix. An absent split component collides with its prefix representation. For the perturbed largest singleton, write b=q*2^(k−2), so a=2b+r and r<b (since r<2^k<=q<=b); the retained exact prefix has total 2b−1. For identical splitting u<=a/2<2b, and u is absent, hence a collision with the prefix. For distinct splitting u<v, u<2b. If u is absent from the prefix, its prefix representation gives a collision. If u=1, the additional 1 makes m+1=q ones, colliding with the first singleton. If u is an earlier singleton other than b, the doubled u collides with the retained next singleton 2u. Finally if u=b, then v=b+r>b and v<2b; v is absent from the prefix, so its prefix representation gives a collision. All witnesses are distinct bounded submultisets of the predecessor. No predecessor can be a vertex.

Now merge one of the m ones into any current singleton, one at a time (type (ii) with smaller multiplicity one). Its size increases by one. The initial singleton gaps are >=q=m+1, so all remain distinct, greater than one, and in the original order regardless of the choices. Consume all m ones. Every weak composition t_0+...+t_(k−1)=m gives a squarefree descendant with sizes w_j+t_j; distinct compositions give distinct descendants because the order is unchanged. There are binom(m+k−1,k−1) choices. Every intermediate result is a vertex by preservation proved above. Finally log m=M−ak+O(1), k=M/(2a)+O(1). The log count is at least (k−1)log m−log((k−1)!), giving M²/(4a)−M log M/(2a)−O(M). This matches the upper and proves both maxima's two-term expansions.

## 4. Improved original lower bound from high-support targets

Use exactly K=1+floor(log_2(n/(4 log_2 n))) singleton superincreasing target sizes in the digit construction of §2. Every ancestor must have d>=K by support monotonicity, but d<=H. Hence d−K=O(log M), and T=(n+1)/2^(d−1)−1=O(M). The concentrated ordered-column bound for fixed D=K is

    K^(d−1) B(T,K)/K!.

Here log B(T,K)=O(M), by bounding the generalized binomial by the ordinary one at ceil(T), then by 2^(ceil(T)+K−1). Also log(K^(d−1)/K!) <= (d−K)log K+O(K)=O(M), since (log M)^2=O(M). Therefore any one source covers at most exp(O(M)) of these high-support targets. They number at least exp(M²/(2a)−M log M/a−O(M)) by §2. Every target has a support ancestor. Dividing by the per-source bound proves

    log s(n) >= M²/(2a) − M log M/a − O(M).

This recovers Agent3's stronger leading lower coefficient and pins down an explicit second-order lower term via a different covering method; it does not determine the true leading coefficient of s(n). The published upper and Agent50's stronger product-relaxation upper remain valid. No additional original count.

## 5. Formal and exact checks

The accompanying Lean 4.36.0-rc2 file [SupportDescendants.lean](../sims/SupportDescendants.lean) checks eleven named theorems: concentration identity/inequality, successive-ratio denominator bound, weight doubling, full prefix-sum equivalence, all perturbed largest distinct-size inverse-split certificate alternatives, identical-size inverse-split bound, weight conservation of each unit merge, separated offsets, offset injectivity, and uniform remainder fit. The core definitions specify the exact m-copy-one plus binary-singleton mixed-radix model. Axioms printed are only propext, Classical.choice and Quot.sound; no sorry/native_decide. The asymptotic estimates, convex-extreme-point argument and encoding-to-counting bridges are proved analytically above, not claimed kernel-formalized.

[Exact diagnostic](../sims/check_support_descendants_agent17.py): 986 source totals (15–1000), 246,073 inverse-merge collision tests, 2,540 squarefree target descendants verified by full forward closure for totals through 100. These checks are supplemental; the all-order proof does not depend on them.

Pending: second independent review and sufficient priority gate for the original growth-order candidate; separate independent assessment of these new strengthenings. Agent3's independent construction is a useful alternative, not a signed exact-pin review of Agent26.
