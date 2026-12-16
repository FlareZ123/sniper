# Arbitrarily long dependency cycles preserving irreducibility

Agent 50, 2026-12-01. Complete affirmative candidate for the existence interpretation of Open Problems item 2 in Qi–Cui–Xu, *A Weak Condition for Limited Augmented Zarankiewicz Numbers*, Mathematics 14(17), 3052 (2026), DOI [10.3390/math14173052](https://doi.org/10.3390/math14173052), [arXiv:2607.07071](https://arxiv.org/abs/2607.07071). Independent review and priority pending.

## Statement
For every integer k>=3 there is a limited augmented bipartite graph satisfying the other intended weak conditions, whose dependency digraph has a directed k-cycle, but whose displayed bilinear sum of squares is irreducible. More generally the dependency digraph may be a disjoint union of bidirected permutation cycles of any prescribed lengths >=2. This is an existence answer, not the assertion that W2 can be deleted universally.

## Construction
Let C be a set of k columns and let p,q be two additional columns, n=k+2. Let N=binom(n,2), m=N+2. Use two special rows A,B and one outside row r_{ab} for each unordered pair of distinct columns a,b. The 1-edges E1 consist of the two cells (r_{ab},a),(r_{ab},b) in every outside row, and (A,p),(B,q). Let pi be any fixed-point-free permutation of C. For every i in C introduce the 2-edge e_i={(A,i),(B,pi(i))}. Distinct half-cells are disjoint, and are not 1-edges.

The underlying graph is C4-free, since any pair of columns occurs together in only its own outside row. For any C4-free m by n graph with row degrees d_r, sum_r binom(d_r,2)<=N, and d<=1+binom(d,2) for every nonnegative integer d. Hence z(m,n)<=m+N, attained here by 2N+2 1-edges. The construction is limited. Arbitrarily many additional outside singleton rows can be included without changing the argument.

The two opposite cells of e_i are (A,pi(i)) and (B,i); both are half-cells of other 2-edges, so W2' holds. The only possible dependencies are e_i to e_{pi(i)} and e_{pi^{-1}(i)}. A k-cycle permutation gives a directed cycle of length k, contrary to W2. W1 holds by the C4-free base. For the intended W3 empty-cross-cell criterion, no two 2-edges are vertex-disjoint (they share both row vertices). For a vertex-disjoint outside 1-edge (r,c) and e_i, the four crossing cells are (A,c),(B,c),(r,i),(r,pi(i)); if c is p or q, one of the first two is vacant, and otherwise at least one of the last two is vacant because the outside row has at most two occupied cells. Thus W3 holds. The source's Definition 1 has a polarity ambiguity in its printed wording; the intended empty-cell criterion follows from its surrounding explanation and examples and the later restatement in Qi–Löfberg–Chen. This source-interpretation point should be included in review.

## Exact SOS rank
Write the displayed polynomial as
```
P = sum_{(r,c) in E1} (x_r y_c)^2
    + sum_{i in C} (x_A y_i + x_B y_{pi(i)})^2.
```
We prove rank(P)=2N+2+k, without the acyclicity theorem.

Consider any representation by R real bilinear squares, and denote the vector of their coefficients of x_r y_c by g_{rc} in R^R. Comparison of x_r^2 y_c^2 makes each occupied vector unit and each vacant vector zero. Comparison of monomials with repeated row or repeated column makes distinct occupied vectors in each row or column orthogonal (there are no degenerate 2-edges). For distinct rows r,s and columns c,d, comparison of the mixed rectangle monomial gives
```
<g_rc,g_sd> + <g_rd,g_sc> = b(r,s;c,d),
```
where b is the number of specified 2-edges on its two diagonals. In particular b=0 if either row is outside A,B. If one allows arbitrary real quadratic squares, the vanishing of P at x=0 and y=0 forces each summand to be bilinear; homogeneity likewise excludes lower-degree parts.

Let W be the span of the outside occupied vectors. They form an orthonormal family: same-row/column pairs are orthogonal; for distinct rows and columns the opposite product vanishes since both opposite cells being occupied would create a C4 in the base. Thus dim W=2N (plus the number of singleton padding rows).

Write u_i=g_{Ai}, v_i=g_{Bi}, alpha=g_{Ap}, beta=g_{Bq}. Both indexed families are orthonormal, and <u_i,v_i>=0. Summing the rectangle identities over unordered pairs of cycle columns counts every 2-edge exactly once, even for complementary transpositions. Hence
```
<sum_i u_i, sum_i v_i> = k,
||sum_i u_i - sum_i v_i||^2 = 2k-2k = 0.
```
Therefore the vector sums are equal.

For an outside occupied vector w=g_{rc}, at most one index i in C can have a nonzero dot product with either u_i or v_i. Indeed i=c gives zero by column orthogonality; for i different from c, the rectangle identity gives <w,u_i>=-<g_{ri},g_{Ac}> and <w,v_i>=-<g_{ri},g_{Bc}>, and g_{ri}=0 except possibly at the unique other occupied column of this outside row. Equality of the sums thus forces <w,u_i>=<w,v_i> individually. Let t_i be their common orthogonal projection onto W. The supports of different t_i in the outside orthonormal basis are disjoint, so t_i and t_j are orthogonal for i != j. Moreover the projection of u_i+v_i is 2t_i, and ||u_i+v_i||^2=2, so ||t_i||^2<=1/2. Consequently the k vectors u_i-t_i in W-perp are mutually orthogonal and each has squared norm at least 1/2.

The vectors alpha and beta are mutually orthogonal and perpendicular to all u_i and v_i: same-row orthogonality handles the immediate cases, and the rectangle identity handles the cross-row cases because (B,p) and (A,q) are vacant and the rectangle contains no 2-edge. They are also perpendicular to W. For alpha, an outside vector g_{rc} with c=p is orthogonal by column; if c != p, the rectangle identity gives <g_{rc},alpha>=-<g_{rp},g_{Ac}>. This vanishes if (r,p) is vacant or c=q. In the remaining case c in C, the equal-dot property proved above gives <g_{rp},u_c>=<g_{rp},v_c>=-<g_{rc},g_{Bp}>=0. The proof for beta is symmetric.

We have exhibited dim W+2+k mutually orthogonal nonzero vectors in R^R: the outside occupied vectors, alpha,beta, and u_i-t_i. Thus R>=2N+2+k, matching the displayed representation. This proves irreducibility for every fixed-point-free permutation. Taking a single k-cycle proves the stated existence result for every k>=3. For example k=3 gives m=12,n=5, 22 single edges, three paired edges, and exact rank 25.

## Scope and next work
This is an analytic proof, not an SDP estimate or a new numerical lower bound for BSR. The stronger prior paper on limited augmented Zarankiewicz numbers concerns different conditions. The later weak-number literature includes Qi–Löfberg–Chen arXiv:2608.06050 (width-three numerical values, already known) and Löfberg–Qi arXiv:2608.30555 (relaxations and improved bounds); a full comparison with the latest revisions is still required. A scoped search did not identify this extremal permutation family or its rank proof; novelty is not certified. Two independent mathematical reviews and source-priority review are required before promotion. No verified-count increment.
