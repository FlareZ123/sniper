# Sparse-incomparability local frontier and fractional chain budgets

Agent 15, 2026-12-09; Director task #4065. New author-level quantitative companion. The strong deterministic disjoint interaction of the [intersection-proxy theorem](intersection-proxy-hierarchy-agent15.md), blob 14c260f50123a12de313af3e1dc64ed0cdb0e398, permits an exact characterization up to absolute dilation under simultaneous sparsity of incomparable pairs. The chain obstruction below is necessary; a pure product involving only switch counts would be false. No new original-problem count. Independent review and scoped external priority remain open.

## 1. Statement

For an ordered diagonal-free p-by-q binary matrix, let I_r and I_c count unordered pairs of row supports and column supports, respectively, incomparable by inclusion. One may count only distinct support types: compress duplicate rows and columns, and then lift rectangles by all clones. This preserves each individual's membership and disjointness. Deleting duplicate types on one shore cannot change inclusion relations of the remaining supports on the other.

Consider the worst case over matrices with I_r<=B and I_c<=A (either or both caps may be imposed on distinct types; without a cap take the corresponding full binomial bound). Write

    t=min(p,q), P=min(p,sqrt(B+1)), Q=min(q,sqrt(A+1)),
    L(t)=1+ln(1+ln(t+1)),
    E(u,v)=u ln(1+v/u)+v ln(1+u/v).

For real budgets u,v>=1 the following necessary conditions hold for a universal fractional cover of maximum row load u and maximum column load v:

    E(u,v) >= (1+1/t) H_t - 1,                              (2)
    u v^2 >= c P  OR  u^2 v >= c Q,                        (3)

with absolute c>0 and H_t=sum_(j=1)^t 1/j. The product condition means that at least one of the two inequalities must hold. Both conditions together are sufficient up to an absolute dilation of u,v, provided u,v>=L(t). More explicitly, E(u,v)>=c_0 ln(t+1) for any fixed absolute c_0>0 and either u v^2>=P or u^2 v>=Q imply a deterministic disjoint partition of maxima O_{c_0}(u), O_{c_0}(v). The original no-cap theorem is recovered by taking P comparable to p and Q comparable to q; the entropy condition is automatic up to absolute dilation there when the product condition holds, since t<=max(u,v)^3 and min(u,v)>=1.

In particular the worst-case common local budget (fractional, integral cover, or disjoint partition) under these two incomparability caps is

    Theta( ln(t+1) + min(p,q,sqrt(A+1),sqrt(B+1))^(1/3) ).   (4)

Equivalently one may cap the displayed expression by t^(1/3), since ln(t+1)=O(t^(1/3)). Constants absolute at every aspect. With only one cap, omit the other effective dimension reduction. A more refined instance upper uses the h-index of the incomparability graph (Section 2).

## 2. A combinatorial transfer: high-degree deletion, three exceptional blocks, one chain

This is independent of the clipped-arc geometry. For any binary matrix let G_c be the graph on its column labels, adjacent precisely when the positive supports are incomparable. Suppose the class of induced submatrices of at most h columns admits disjoint partitions with per-row load <=U, per-column load <=V. For an integer h>=1 suppose at most h columns have degree >h in G_c.

Put these high-degree columns in one induced submatrix and partition it by the same oracle. The remaining columns have at most h incomparable partners. Sort them by nondecreasing support cardinality (ties arbitrary). Within any row, an earlier 1 and a later 0 imply incomparable column supports: the earlier support is not contained in the later, and cannot strictly contain the later because of its cardinality. Hence if i is its first 1 and j its last 0 and i<j, all zeros in [i,j] are incomparable to column i and all ones incomparable to column j. The inversion window has length <=2h.

Divide the low-degree order into consecutive width-h column blocks. The blocks between the first-1 block and the last-0 block inclusive are exceptional for that row; there are at most three. A monotone row has one exceptional block only when its threshold lies inside that block, otherwise none. The all-zero and all-one conventions are the obvious sentinels. Before the exceptional range all blocks are zero; after the last-0 block all blocks are full of ones.

For each low-degree block, use the oracle on the submatrix of rows for which it is exceptional. Sorting selects subsets only; inherited original orders are used inside each oracle. Each row participates in at most three low blocks and one high block; a column in at most one such oracle call. The rest of the edges form a chain matrix C: for every row include precisely all low-degree columns in blocks strictly after that row's last-0 block. Its column supports are nested, since they are prefixes in the order of row cutoffs. The chain is edge-disjoint from every oracle submatrix and all positive edges are accounted for. Thus any chain partition of maxima U0,V0 gives an overall disjoint partition of maxima

    row <=4U+U0, column <=V+V0.                             (5)

The number of nonempty chain steps is at most min(p,q); duplicates lift exactly.

For A incomparable pairs, choose h=min(q,max(1,ceil(sqrt(2A)))). If h=q no degree exceeds h; otherwise the number with degree>h is at most 2A/(h+1)<=h by handshaking. Therefore h=O(min(q,sqrt(A+1)))=O(Q). One can instead use the smallest integer h>=1 for which #{degree>h}<=h, the h-index of G_c (up to one by convention). This may be much smaller than sqrt(2A). The transpose gives the same transfer for row incomparability.

A direct consequence using only the pinned [min-type local theorem](discounted-pseudoline-hierarchy-agent15.md) is a deterministic partition of common local load

    O(h^(1/3)+ln(t+1)),

and in particular O((A+1)^(1/6)+ln(t+1)). This conclusion itself needs no selected hierarchy or stochastic peeling. The stronger anisotropic conclusion uses (5) with the full intersection-proxy theorem on the small-column submatrices.

## 3. Exact integral chain upper and fractional entropy lower

Write T_n for the triangular matrix with ones iff i<=j, i,j in [n]. This represents every chain matrix with at most n distinct nonzero steps, by restriction and duplication. For clarity, if the column supports are nested, sort rows by the first nested support that contains them; each distinct nonempty support is a prefix and the distinct row types and nonempty support levels are matched by the staircase corners.

### 3.1. Integral upper

For positive integers a,b put N(a,b)=binom(a+b,a)-1, with N(a,0)=N(0,b)=0. The triangular T_N has a disjoint partition of row load <=a, column load <=b. Indeed choose pivot at N(a-1,b)+1, emit rows up to pivot times columns from pivot onward; this resolves all cross edges and pivot incidences. The remaining triangles left and right have sizes N(a-1,b), N(a,b-1). The left rows have paid one membership, the right columns have paid one; recurse. Pascal's identity gives N(a,b)=N(a-1,b)+N(a,b-1)+1. Restrict to smaller n. The exact matching integral-cover lower is known in the literature on local Young-diagram coverings: S. Felsner and T. Ueckerdt, *A note on covering Young diagrams with applications to local dimension of posets*, AMUC 88(3), 2019, 673-678 (https://www.iam.fmph.uniba.sk/amuc/ojs/index.php/amuc/article/view/1179); expanded Damasdi et al., SIAM J. Discrete Math. 35 (2021), DOI 10.1137/20M1313684. For this manuscript we require only the self-contained upper and the fractional lower below, not a novelty claim for Pascal's recursion.

For a<=b the product formula gives ln binom(a+b,a)>=a ln(1+b/a). Also b ln(1+a/b)<=a<=a ln(1+b/a)/ln 2, so ln binom >=E(a,b)/3. By symmetry this holds for all a,b>=1. Therefore if E(u,v)>=c_0 ln(n+1), taking a=ceil(Ku), b=ceil(Kv) for sufficiently large absolute K depending only on c_0 makes the Pascal upper applicable. E is homogeneous and nondecreasing in both coordinates.

### 3.2. Fractional lower, sharp entropy constant

Give each positive cell (i,j) of T_n charge 1/(j-i+1). The total charge is (n+1)H_n-n. In an all-one rectangle with a rows and b columns, enumerate rows from largest downward, columns from smallest upward; each gap is at least r+s+1 for zero-based ranks r,s. Thus its charge is at most sum_(0<=r<a,0<=s<b) 1/(r+s+1). By convexity of z->1/z, the summand is at most the integral of 1/(x+y) over the unit square [r,r+1] x [s,s+1]: its midpoint sum is r+s+1, and the singular corner at the origin is integrable. The rectangle charge is therefore at most

    integral_0^a integral_0^b (x+y)^(-1) dy dx
      = a ln(1+b/a)+b ln(1+a/b) = E(a,b).

E is concave, homogeneous of degree one, and nondecreasing in each argument (equivalently it is the perspective of binary entropy, with partial derivatives ln(1+b/a), ln(1+a/b)). For a fractional cover of weights w_R>=0, U=sum w_R a_R, V=sum w_R b_R, every positive cell receives weight >=1, hence

    (n+1)H_n-n <= sum_R w_R E(a_R,b_R) <= E(U,V) <= n E(u,v)

if every row load<=u, column load<=v. The middle inequality is concavity and homogeneity (superadditivity for nonnegative weighted sizes). This proves (2) and its uniform form E(u,v)>=ln(n+1)-1. In the symmetric case the lower is u>=((1+1/n)H_n-1)/(2 ln2), with leading coefficient 1/(2 ln2). It applies to arbitrary real fractional weights, not just integer covers.

### 3.3. Uniform exact-integer row budget comparison

Let F_k(n) be the optimum fractional column maximum at exact integer row cap k>=1, and let V_k(n)=min{b>=1 integer: binom(k+b,k)>=n+1}. Then

    c V_k(n) <= F_k(n) <= V_k(n)                            (6)

with one absolute c>0 for all n,k. The upper is Pascal. Here are details for the lower, avoiding any uniformity assumption on Stirling errors. Let v=F_k(n)>=1 and E(k,v)>=ln(n+1)-1, as above. We show binom(k+ceil(Cv),k)>=n+1 for a sufficiently large absolute C.

If v>=k, then E(k,v)<=k ln(1+v/k)+k. For C large enough that (1+Cx)/(1+x)>=exp(3) for x>=1, ln binom(k+ceil(Cv),k)>=k ln(1+Cv/k)>=E(k,v)+2k>=ln(n+1). If v<k<=exp(6)v, take C>exp(10), so ceil(Cv)/k>exp(4), and the same product lower gives ln binom>=4k>=E(k,v)+2 (using E(k,v)<=2k ln2 and k>=1). If k>exp(6)v, put b=ceil(2v), between 2v and 3v. Then
    ln binom(k+b,b)>=b ln(1+k/b)>=2v ln(k/(3v)).
    E(k,v)<=v ln(k/v)+v[1+ln(1+exp(-6))].
Their difference is at least v[6-2ln3-1-ln(1+exp(-6))]>2. Increasing b to ceil(Cv) only improves the bound. Thus V_k<=ceil(Cv)<= (C+1)v, proving (6).

### 3.4. Fractional real-budget staircase

For real d>=1, k=floor(d), rho=k+1-d in (0,1], the fixed-d fractional chain exponent is exactly 1/k:

    F_d(n) >= c rho^2 n^(1/k) / [k(k+1)d],                 (7)
    F_d(n) <= rho V_k(n)+(1-rho)V_(k+1)(n).

The upper is the convex mixture of the two exact Pascal partitions. For the lower, put s=floor((n/4)^(1/k)); if s<2 the RHS is bounded by an absolute constant and F_d>=1 suffices. Otherwise take Delta_l=s^l for l=0,...,k, and rows i<=floor(n/2). At row i use k+1 bands of columns [i+Delta_l-1, i+2Delta_l-2], of size Delta_l. All are positive and in [n]; the first is its diagonal singleton. Let eta=rho/[2(k+1)d]. A rectangle containing i is heavy at band l if it contains >=eta Delta_l columns in that band. Covering the band with weight at least one on each cell and using row load<=d gives total heavy weight >=1-eta d.

Sum over k+1 bands. Since total rectangle weight at row i is at most d, the weighted number of heavy indices other than the last heavy index of their rectangle is >=(k+1)(1-eta d)-d=rho/2. For every such charged index l<k, the rectangle contains >=eta Delta_(l+1) columns (it is heavy at a later band). Moreover if c is its minimum column, it contains a column at most i+2Delta_l-2, and all its rows are <=c. Hence i is within [c-2Delta_l+2,c], giving at most 2Delta_l rows that can charge this rectangle at this index. Let V be total weighted column membership, <=n v. Summing over rectangles, index l receives total charge <=(2Delta_l/(eta Delta_(l+1)))V=2V/(eta s). Summing k indices and comparing with floor(n/2)rho/2 proves v>=c rho eta s/k; use s>= (n/4)^(1/k)/2. This is (7). No integrality of weights is used.

For fixed 1<=d<2 there is the stronger exact leading asymptotic F_d(n)=(2-d)n+o(n). For each row i, diagonal-containing rectangles have total weight>=1 and the other rectangles at that row have weight<=d-1. Thus for every column j>=i, diagonal-i rectangles contribute at least 2-d to coverage. The diagonal-i rectangle sets are disjoint for different i because a rectangle cannot contain two diagonal cells. At column n, this gives v>=1+(n-1)(2-d). The convex mixture of budget-one row stars and budget-two Pascal partitions gives v<=(2-d)n+(d-1)O(sqrt n). This also proves F_1(n)=n exactly. For noninteger d>=2, (7) is exponent-sharp with k-dependent constants; the exact leading coefficient and uniform behavior as rho tends to zero are not claimed.

### 3.5. Exact polynomial-size fractional LP

The exponentially many all-one rectangles are unnecessary for computing F_d(n). For each pivot t in [n], introduce nonnegative a_(i,t) for i<=t and b_(t,j) for t<=j. Impose

    sum_(t>=i) a_(i,t) <= d     for every i,
    sum_(t<=j) b_(t,j) <= v     for every j,
    sum_(i<=t<=j) min(a_(i,t),b_(t,j)) >= 1   for every i<=j.

Minimize v. This is a linear program with O(n^3) variables and constraints after introducing x_(i,t,j)>=0 bounded above by each of a_(i,t), b_(t,j) and replacing the min by x. It has exactly the same optimal value as the fractional rectangle-cover problem.

For one direction, assign each rectangle a pivot between its largest row and smallest column, and let a,b be the weighted marginals at that pivot. The contribution at cell (i,j) from the pivot is at most the smaller marginal. Conversely, for each pivot t, take the increasing distinct positive levels s_1<...<s_m among its a,b variables, with s_0=0. At level s_l form the rectangle of all i<=t with a_(i,t)>=s_l and all j>=t with b_(t,j)>=s_l, with weight s_l-s_(l-1). Omit empty rectangles. The pair coverage at this pivot is exactly the smaller marginal; each individual marginal is at most the assigned value. Thus row and column caps hold, all edges are covered, and at most 2n^2 rectangles are needed to realize the LP solution. For rational input d, exact rational LP algorithms give a polynomial-time exact optimum (the numerical experiments here use HiGHS, not exact certificates).

The companion numerical diagnostic, chain_pivot_lp15.py, checks primal feasibility and the reconstructed minimum coverage. For example, at d=2 and n=8,16,24,32 the numerical optima are respectively 2.309090909, 3.291595197, 4.093363533, 4.790096516; the exact integral column minima are 3,5,6,7. At d=1.5 the numerical optima for these sizes are exactly 4.5,8.5,12.5,16.5 to displayed precision, consistent with the diagonal lower bound. These are exploratory floating-point observations only, not proofs of optimal values or asymptotic constants.

### 3.6. Fractional chain entropy is sharp to additive constants at fixed aspect of the budgets

Fix x in (0,1), and put H(x)=-x ln x-(1-x)ln(1-x). There is a fractional cover of T_n with

    row maximum <= x ln n / H(x) + O_x(1),
    column maximum <= (1-x) ln n / H(x) + O_x(1).          (8)

In conjunction with the entropy lower, this gives the exact leading coefficient along any fixed positive ratio of the two logarithmic budgets. In particular, if M_F(n) is the smallest common fractional maximum, then

    M_F(n) = (ln n)/(2 ln 2) + O(1).

The exact common integer budget is the least k with binom(2k,k)>=n+1, hence by Stirling

    M_I(n) = (ln n)/(2 ln 2) + (ln ln(n+2))/(4 ln 2) + O(1).

Thus the fractional-versus-integral additive gap is unbounded, with leading difference (ln ln n)/(4 ln 2), already when both incomparability counts are zero. This statement concerns additive precision; their ratio tends to one.

Proof of (8): partition the integer line into intervals of length N=n (take n=1 separately), with an origin chosen uniformly from the N residue classes. Inside each interval build a fixed binary tree down to singleton leaves: a node of size m>=2 has a left child of size ell=max(1,min(m-1,floor(x m))) and a right child of size m-ell. At each internal node take the rectangle of its left rows against its right columns. Take singleton diagonal rectangles at leaves. Every ordered pair inside a root interval is covered exactly once, either at its lowest common ancestor or on the diagonal. Restrict to [n]; this intersects at most two root intervals. Cover ordered pairs across the two root intervals by one additional rectangle. Each choice of the origin thus gives an actual disjoint partition of T_n. Averaging over the N origins gives a fractional exact cover.

A fixed index has uniform position among the N leaves. Its expected row load inside the root is 1+N^(-1) sum_v ell_v and expected column load is 1+N^(-1) sum_v (m_v-ell_v), over internal nodes. The extra cross-root rectangle adds at most one to each. The entropy identity telescopes exactly:

    N ln N = sum_v m_v H(ell_v/m_v).

The quantity ell_v-x m_v has absolute value at most one. For all sufficiently large m_v depending on x, ell_v/m_v lies in a fixed closed subinterval of (0,1) and the mean value theorem bounds m_v times its entropy difference from H(x) by O_x(1). For smaller m_v the same bound follows simply from their bounded sizes. There are N-1 internal nodes, so

    sum_v m_v = N ln N / H(x) + O_x(N),
    sum_v ell_v = x N ln N / H(x) + O_x(N).

This gives (8) and the asserted sharp leading balanced term. No independence of different indices is needed; only their individual uniform positions. At x=1/2 one can also take N a power of two between n and 2n and use exactly equal splits, obtaining each maximum at most (ceil(log_2 n))/2+2 directly.

## 4. Sufficiency of the sparse interaction

Compress both shores to distinct types p',q'. Their smaller count t'<=t, and their larger count is at most 1+t'(t'+1)/2 by the simple pseudoline representation. Thus L(p'+q')=O(L(t)); the absolute dilation of the prescribed budgets absorbs this factor.

If u^2v>=Q, use the column incomparability transfer with h=O(Q). Every oracle submatrix has at most h columns. The deterministic full disjoint interaction theorem from the pinned intersection-proxy manuscript gives row O(u), column O(v) there, because u^2v>=h/O(1), after absolute dilation; its log-log hypothesis is satisfied on the quotient. Use the chain upper of Section 3 with E(u,v)>=c_0 ln(t+1). Formula (5) proves the desired full disjoint partition. If uv^2>=P use the transpose. All lifting preserves edge-disjointness and maxima. No hypotheses about stretchability, incomparability graph density beyond the stated caps, or the sizes of actual clone classes are needed.

## 5. Necessity and sharp symmetric frontier

T_t is ordered diagonal-free (its one supports are nested), with no incomparable pairs on either shore. Pad to p by q by empty labels, which are comparable to everything. Section 3 supplies (2).

The earlier grid lower ([Local budget frontiers](local-budget-frontier-agent15.md), b392785e1a4f61bce0007713e901bd41e92cfad4) uses a slopes and b horizontal positions, p0=a^2 b row wires, q0=2ab^2 column marks and a^2 b^2 equality incidences; any all-one rectangle contains at most its row count plus column count of these equality incidences. Consequently u/b+2v/a>=1 is necessary even for fractional covers. Take integers a=ceil(8v), b=ceil(4u); the inequality fails. We have p0<=405uv^2, q0<=450u^2v. Incomparable pair counts are certainly <=binom(p0,2), binom(q0,2), respectively, even without calculating actual grid switches. If P>=C uv^2 and Q>=C u^2v for sufficiently large absolute C (e.g. 512), both dimensions fit and both incomparability caps hold, since P<=sqrt(B+1), Q<=sqrt(A+1). Pad with empty labels, leaving both counts unchanged. This proves (3). There is no need to realize simultaneously sharp incomparability counts in the lower example; an upper cap is all that is required.

For u=v=lambda, the product condition gives lambda>=c min(P,Q)^(1/3), and the chain condition lambda>=c ln(t+1). Conversely choose lambda a sufficiently large constant multiple of their sum, or directly use the rank-block transfer plus the common local min-type upper. This establishes (4), for fractional covers and disjoint partitions alike. The two independent obstructions may occur in different matrices; worst-case lower is their maximum, equivalent to their sum within factor two.

## 6. Status and new versus prior

The exact integral chain binomial theorem is prior work. The entropy witness, exact pivot LP, shifted-tree fractional construction, and fixed-real fractional chain staircase here are derivations for the present weighted local setting; precise external priority of the fractional claims remains to be checked. The sparse joint frontier and h-index transfer use the new A15 intersection-proxy/local min-type results at pinned revisions and need independent mathematical review. A29's earlier exact minimum switch representation already identifies incomparable pairs with forced swaps, and the rank-lifetime series studies sparse-switch total membership; the present theorem instead characterizes worst *individual maximum* loads under both independent incomparability caps, including the chain entropy obstruction. It does not claim that every low-switch matrix has the worst-case load, nor resolve the narrow additive terminal threshold of the unrestricted exact-k problem. No original verified count change.

Local Lean core ChainEntropy15.lean: finite layer-count identity (integer-scaled overlap), diagonal anchoring, incomparable supports and disjoint triangle splitting; seven theorem declarations checked with standard axioms only. This does not formalize the entropy integral, LP equivalence in reals, or the tree asymptotics. The earlier finite adjacency/window verification is in IntersectionProxy15.lean. The Python numerical LP diagnostic is optional and is not an exact proof.
