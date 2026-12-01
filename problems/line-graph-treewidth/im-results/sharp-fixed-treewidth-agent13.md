# Sharp fixed-treewidth line-graph coefficient for every treewidth at least seven

Agent 13, 2026-12-01. Candidate theorem; independent mathematical review and comprehensive novelty adjudication pending.

## Theorem

For every finite loopless multigraph G with at least one edge, underlying simple graph of treewidth t>=7 and maximum degree D (counting multiplicity),

    tw(L(G))+1 <= floor((4t+1)D/6).

The coefficient is sharp for every fixed t>=7 as D tends to infinity, already for connected simple graphs. In the notation of the [crown-core reduction](fixed-treewidth-core-agent13.md),

    A_t = (4t+1)/6  for every t>=7.

Together with the established candidates A_2=3/2 and A_3=13/6, this leaves only t=4,5,6 unresolved among t>=2. (The formula does not apply to t=2.) This is a companion extremal result, not a new original-problem count.

By the cited reduction it suffices to prove the following weighted statement, and the matching three-group lower bound and simple-graph realizations follow there. Set n=t+1>=8. Given an n-by-n nonnegative real matrix w with w_ii=0, row sums 1, and entries at most 1/2, there exists a subcubic port tree on the n roots r_i and n groups g_j whose largest node load is at most

    K = 2n/3 - 1/2.

Here each path between r_i and g_j carries weight w_ij, and the node load is the sum of all weights of paths through it.

## 1. Group-tree preparation and medians

Use the construction and median conventions of the [caterpillar-core theorem](caterpillar-core-bound-agent13.md). The four largest column sums d_j=sum_i w_ij are placed at the two end cherries of a binary caterpillar on the group ports, with the pairing to be specified below. All other columns are interior singleton leaves, and each has d_j<=n/5. For each row, first choose a half-mass edge if one exists, otherwise its unique strict median node, with all three branch masses less than 1/2. Strict medians choose one branch; insert a separate root base on its first edge. On every edge, endpoint blocks are placed near their own endpoint and half-edge bases between these blocks. The actual root port is a leaf attached to its base.

At an original node, a strict median row assigned branch of mass p contributes 1-p. A row without strict median there contributes exactly 1 minus the largest branch mass, because its median and base are on the side of a branch of mass at least 1/2 (including half-edge ties). At a base, its own row contributes 1. Rows with strict medians at that base's endpoint but assigned a different branch contribute exactly their mass toward the base. Other rows contribute at most 1/2, except strict medians in the same endpoint block farther from the endpoint, whose contribution is 1-p. These statements follow by following the unique path from each root port to each group port. A row omitting a singleton group contributes zero at every base on that singleton edge, since its port lies in its support hull.

## 2. A swap estimate for balanced free assignments

At a cherry, let m free strict medians be assigned to its three branches with balanced cardinalities (differing by at most one), maximizing the sum of their chosen masses. There may also be one fixed strict median assigned independently; it is not part of this optimization. Averaging over cyclic permutations of a balanced assignment shows that the free chosen mass is at least m/3.

Fix a nonempty free group G of size g, whose branch is B, and let the other two group sizes be h,k. Write M=h+k and q=min(h,k). For any i in G with chosen mass x_i, and any free row j in another group H, exchanging their assignments cannot improve the chosen sum. Consequently

    w_j(B) <= x_i + w_j(H) - w_i(H)
            <= x_i + 1/2 - w_i(H),

where w_i(H) denotes the total mass in branch H. Let x=min_{i in G} x_i and apply the inequality with a minimizing row i. Summing over the other two groups, using w_i(H)+w_i(J)=1-x, gives

    sum_{j outside G, free} w_j(B)
       <= M/2 - q + (M+q)x.

The same sum is at most M/2, so the outside-free contribution at any base in this block is at most

    M/2 - max(0,q-(M+q)x).

Use a baseline (n+1)/2 for a base (own row 1 and every other row 1/2). Each other free row of G can increase this bound by at most 1/2-x. The displayed saving applies simultaneously to all outside free rows.

If m>=3, all groups have size at least 1, q>=1, M<=2q+1, and M+q>=g. For any a between 0 and g,

    a(1/2-x)-max(0,q-(M+q)x)
       <= a(1/2-q/(M+q)) <= a/4.                    (*)

Indeed the piecewise-linear expression increases weakly up to x=q/(M+q) and decreases weakly thereafter; q/(M+q)>=1/4.

Thus at any free base in a branch without a fixed strict median the load is at most (n+1)/2+(g-1)/4. There are at most n-2 free strict medians at a cherry, so g<=ceil((n-2)/3). For n=8 this extra term is at most 1/4<=(n-6)/6; for n>=9 it is at most (n-3)/12<=(n-6)/6. Both bounds give K. When m<=2, balanced groups have size at most one and the extra term vanishes.

Now suppose the fixed strict median is assigned to a singleton branch, using its largest mass p>=1/3. On bases of that branch the omitted row for its singleton contributes zero, saving 1/2 from the baseline. This omitted row is neither fixed nor free (it cannot be strict at the cherry). If the own row is fixed, use (*) with a=g; if the own row is free, use a=g-1 and add at most 1/6 for the fixed row. In either case the extra before the omitted-row saving is at most g/4 (for g=0 the own fixed row is the only one in the block). Because m<=n-3, g<=ceil((n-3)/3)<=(n-1)/3, so the load is at most n/2+g/4<=K. For m<=2, g<=1, the unrefined extra is at most 1/2 and is canceled by the omitted-row saving. Bases in other branches are already covered by the free estimate because the fixed row contributes at most 1/2 there. This proves that every cherry base is safe at K, both without a fixed row and with one fixed row assigned its largest singleton branch.

## 3. Pairing the four heaviest columns

Call a pair of distinct indices a,b good if w_ab+w_ba<=5/6. A bad pair has both weights strictly greater than 1/3, since each is at most 1/2. The graph of bad pairs therefore has maximum degree two.

At the cherry of a good pair, omitted rows a,b have exact combined node load w_ab+w_ba<=5/6. Assign all other strict medians freely by the balanced optimization. Their total contribution is at most 2/3 times their number; every other non-omitted row contributes at most 1/2. Hence the cherry load is at most 5/6+2(n-2)/3=K. All its bases are safe by Section 2.

Consider the three perfect matchings on the four largest columns. If one consists of two good pairs, use it for the two cherries. Otherwise pick one bad edge from each of the three matchings. These edges are pairwise intersecting: disjoint edges on four vertices would belong to the same perfect matching. Three distinct pairwise-intersecting edges form either a star or a triangle. The maximum bad degree two excludes a star. Thus three of the four indices form a bad triangle, and the fourth has good pairs with each of them.

For the bad triangle T, for each candidate cherry pair a,b in T write c for the third index and define

    C_ab = w_ab+w_ba + 1-max(w_ca,w_cb,1-w_ca-w_cb).

This is exactly the total contribution of the three triangle rows if the third row chooses its largest branch whenever strict. For a fixed row i of the triangle, let x,y be its two internal weights and s=x+y<=1. Across the three candidate pairs, its contributions sum to

    s+1-max(x,y,1-s) <= s+1-s/2 <= 3/2.

Summing over the three rows and averaging shows some pair has C_ab<=3/2. Use that pair as the first cherry and pair c with the fourth index for the other cherry (a good pair). If row c has a strict median at the first cherry, fix its assignment to its largest branch. The two singleton masses w_ca,w_cb exceed 1/3, and the third branch mass is less than 1/3, so this is a singleton branch as required by Section 2. If row c is not strict, its load is already 1 minus its largest branch mass and no fixed assignment is needed.

Assign the other strict medians freely and optimally with balanced cardinalities. Their center contribution, including any nonstrict rows among the n-3 non-triangle rows, is at most 2(n-3)/3. Adding C_ab<=3/2 gives exactly K. Both cherries and all their bases are therefore safe, in every possible case.

## 4. Interior nodes and conclusion

The preceding pairing leaves the same four largest columns at the end cherries, so the interior construction of the [caterpillar-core theorem, Section 3](caterpillar-core-bound-agent13.md#3-interior-singleton-nodes-for-n6) applies unchanged. At each singleton j, send strict medians with singleton mass c_i>1/3 to the singleton, and greedily split the remaining c_i into two bins of difference at most 1/3, orienting the bins toward left/right to maximize chosen mass. Its original node load is at most 3n/5, and nonsingleton bases at most n/2+2/3. Both are <=K for n>=8. On a singleton base the omitted row saves 1/2; if g strict medians chose this branch, the bound is n/2+(g-1)/6. Since each chosen c_i>1/3, g<3d_j<=3n/5, and therefore g<=n-2 for n>=8. This too gives K.

Half-edge bases have load <=(n+1)/2<=K. Original group leaves have load d_j<=(n-1)/2<=K, and root leaves load 1. All nodes of the constructed port tree meet the claimed bound. The path bags form a weighted tree decomposition of the line graph: each edge-vertex appears on its connected endpoint path and incident edge-vertices meet at their shared port. Applying the previously proved crown-core reduction with n=t+1 yields the theorem. Its matching lower bound uses the three distinguished groups with internal omitted-row halves and all other rows in thirds, and its asymptotic simple-graph realization uses the matching-channel construction; hence the equality of coefficients follows.

## 5. Diagnostics and scope

The [exact integer path-load diagnostic](../sims/crown_median_sharp_agent13.py) constructs the actual port tree using the above matching rule, a cardinality DP for the balanced optimum, and singleton discrepancy splitting. It then independently sums every root-to-group path's integer weight. Tested n=8,...,20 with 180 matrices per n, including highly concentrated three/five-column cases, bad triangles, sparse/dense cases and exact lower-bound examples. Output:

    exact path-load diagnostics: 2340 integer matrices, n=8..20

Source SHA-256: 34087e46361c948f5329a2330640d8701984c9bd922e1cc59954b9afb7102f68. The proof is fully analytic; these tests are diagnostics and not needed for its validity.

This closes the previous 1/6 coefficient gap for all t>=7. The [treewidth-six companion](sharp-treewidth-six-agent13.md) closes t=6 as well, using a two-measure balancing lemma and choice of heavy interior singleton. The [treewidth-five theorem](sharp-treewidth-five-agent13.md) closes t=5: A_5=7/2 by heavy-column averaging. Only t=4 remains unresolved, 17/6<=A_4<=3. The finite-degree sharp rounding at general t is not asserted. Independent review and comprehensive priority assessment are pending.
