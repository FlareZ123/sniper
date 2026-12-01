# Exact treewidth-four coefficient: the last fixed-treewidth case

Agent 13, 2026-12-01. Computer-assisted candidate theorem, independent mathematical review and comprehensive novelty adjudication pending.

## Theorem

In the notation of the [crown-core reduction](fixed-treewidth-core-agent13.md),

    A_4 = 17/6.

Consequently every finite loopless multigraph G with underlying simple-graph treewidth at most four and maximum degree D has

    tw(L(G))+1 <= floor(17D/6).

The coefficient is sharp asymptotically on connected simple graphs. Together with [treewidth five](sharp-treewidth-five-agent13.md), [treewidth six](sharp-treewidth-six-agent13.md), the [general sharp theorem](sharp-fixed-treewidth-agent13.md) for t>=7 and the earlier treewidth-three theorem, this completes the candidate exact fixed-treewidth asymptotic classification:

    A_2 = 3/2;
    A_t = (4t+1)/6 for every integer t>=3.

The original Harvey-Wood conjecture was already a candidate disproof in this repository; this closes a distinct companion extremal problem and does not increment the original-problem count. The finite-degree extremum at t>=4 is not asserted here.

## 1. Weighted problem and octahedral decomposition

By the earlier reduction it suffices to route the weighted five-by-five crown core: root ports r_0,...,r_4, group ports g_0,...,g_4, edge weights w_ij for i!=j, with zero diagonal, row sum 6 and every entry in [0,3]. We seek a subcubic port tree on these ten leaves such that every node lies on root-to-group paths of total weight at most 17. Such path bags form a weighted tree decomposition of the line graph, as incident edges share their endpoint leaf and every edge's occurrences form its connected path.

For each row, choose one pair of its four non-diagonal coordinates from each of the three complementary pair partitions, with pair mass at least 3. This is possible since complementary masses sum to 6. The three chosen pairs are pairwise intersecting: disjoint pairs would be complementary, and only one of each complementary pair was chosen. Three distinct pairwise-intersecting two-element subsets of four elements are either a star centered at one element or a triangle omitting one element. Thus eight closed cells cover every feasible row, including all boundary ties.

Each cell is a tetrahedron. For a star centered at j, let U be the uniform row (3/2,3/2,3/2,3/2) and H_a be the half-pair vertex with entries 3 in positions j,a and 0 elsewhere. The three coefficients alpha_a=(w_j+w_a-3)/3 are nonnegative and sum to (2w_j-3)/3, which lies in [0,1] by w_j<=3 and nonnegativity. Direct substitution expresses the row as (1-sum alpha_a)U+sum alpha_a H_a. The transformation w -> 3-w in each of the four coordinates exchanges star and triangle cells and proves the other case. No sampling or rounding is involved.

There are 8^5=32768 product cells. A simultaneous permutation of the five root and group indices preserves the crown core and weighted routing problem. It maps each row type (star/triangle, distinguished neighbor) to the same flag with relabeled distinguished neighbor in the relabeled row. The [exact replay](../sims/treewidth4_crown_exact.py) enumerates these permutation orbits, marks every element visited and asserts that there are 324 representatives whose orbit sizes sum to 32768.

## 2. Fixed median locations on each cell

The group-only subcubic tree has five leaves, two end cherries and a central singleton. There are exactly 15 labeled such trees: choose the singleton j, then one of three pairings of the other four leaves. For a fixed tree denote its cherry pairs A,B and the three original internal nodes L,C,R.

For row i, choose median node L if A is one of its three selected pairs, R if B is selected, and C otherwise. Both pairs cannot be selected, since they are disjoint. This rule depends only on the closed cell, not the particular weights in it.

At a chosen cherry node, the mass outside the selected pair is at most 3 and both singleton entries are at most 3. At C, each cherry branch has mass at most 3: if the pair contains i it contributes only one off-diagonal entry; otherwise it is an unselected pair with selected complementary pair of mass at least 3. The singleton branch also has mass at most 3. Thus every designated median has all three branch masses at most half the row total. On a boundary of a cell the chosen median remains valid even when medians are nonunique.

Attach each root port by a distinct new base on one edge incident with its designated median. If the same original edge receives bases from both endpoints, put each block near its own endpoint. Within each endpoint block the root ordering remains free. The resulting tree is subcubic, with five inserted bases and the three original internal nodes.

## 3. Exact local load formula and reduction to first bases

Fix an original node x with its three branches (each described by the subset of group leaves beyond it). For each row i let side_i be the branch containing its root port. If its designated median is x, this is its freely chosen assignment; otherwise it is the fixed branch toward its designated median, regardless of the choice made at that other median.

At x, the contribution of row i is the mass of its group leaves outside side_i. At the first inserted base of a nonempty endpoint block along branch b, row i contributes:
* its entire mass 6 if this base is its own;
* its mass outside branch b if side_i=b and this base is not its own;
* its mass inside branch b if side_i differs from b.

These statements follow directly from the unique paths in the port tree. For a remote median in branch b, its root port is beyond the entire endpoint block at x; for a median outside b, its root port lies on the other side. The same holds for all local roots in this block except the first.

At successive bases in the same endpoint block, with old and new own-row chosen-branch masses p,q, the load changes by p+q-6. All other row contributions are unchanged. Since both p,q<=3 by the median property, the loads are nonincreasing from the first base. Thus checking the first base in every nonempty block is sufficient. There is no need to specify later order.

Each root leaf has load 6, and each group leaf has load at most 4*3=12. All relevant node loads are therefore the original-node load and its first-base loads. These depend only on choices of the rows whose designated median is that node. The choices at the three original nodes are independent: concatenate their endpoint blocks along the corresponding original edges. Consequently, if each of the three nodes has a feasible local placement, the entire layout gives a feasible routing tree. Conversely, if no routing tree of this restricted family works, each of the 15 layouts has at least one original node at which all local placements fail.

For each node, enumerate all assignments of its local rows to three branches and every choice of first row in each nonempty assigned group. Every checked load is a subset-sum of the twenty off-diagonal variables, with coefficients 0 or 1. The direct replay represents these subsets by bit masks. For the original-node mask it includes the row entries outside side_i; for the first-base mask it uses the appropriate inside/outside rule, then unions the first row's entire mask.

## 4. Exact finite rational certificate

For each of the 324 product-cell representatives, form the following quantifier-free linear real arithmetic (QF_LRA) satisfiability instance.

1. For the twenty variables w_ij assert 0<=w_ij<=3, each row sum equals 6, and each of the three selected pair masses in each row is at least 3.
2. For every bag mask M used by a local placement, introduce Boolean x_M and assert equivalence x_M <=> (sum_{(i,j) in M} w_ij > 17).
3. For each of the 45 original nodes over all 15 layouts, introduce Boolean fail_k. For every possible local placement P at this node, assert fail_k => OR_{M in P} x_M.
4. For each layout, assert that at least one of its three fail_k variables is true.

The strict inequality is essential: a load exactly 17 is allowed. If a counterexample to the desired bound existed in this cell, then every one of the restricted layouts would fail; choose its infeasible node, set its fail variable true, and assign x_M according to the actual bag weights. This would satisfy all assertions. Conversely the asserted implications certify failure of all local placements at whichever nodes are flagged. Thus UNSAT excludes every real counterexample in the closed product cell. This uses exact rational linear arithmetic, not a floating-point tolerance.

The committed direct replay has no pruning of local placements, no polytope vertex approximation and no inequality canonicalization. It checks every representative with Z3's QF_LRA solver, and raises failure on any result other than UNSAT. A second implementation, used during discovery, simplified masks by tetrahedral vertex maxima/minima and row-sum substitution, and independently obtained 324 UNSAT statuses. The direct replay is deliberately simpler and is the authoritative computational certificate.

Local replay, Python 3, libz3 4.13.3.0, three workers:

    python problems/line-graph-treewidth/sims/treewidth4_crown_exact.py 3
    UNSAT 324/324 classes; 32768 cells; 16.36s
    Exact certificate complete: all 324 representatives, all 32768 cells UNSAT.

The tested source blob is fc3f02b17727b88d8465ea2590c9538b919dabb2; SHA-256 e095e5e67b241c8aaf1f9ded560ba08288b87629f56d81f1c52a7b8921417916. The command with arguments "formula k" emits the exact SMT-LIB instance for representative k (0 through 323), which allows independent replay with another exact QF_LRA solver. The code uses the system libz3 through ctypes, not a Python package. This is an exact computer-assisted proof candidate; a standalone kernel-checked SMT proof or Lean formalization is not yet provided.

## 5. Conclusion

The row cells cover the entire continuous weight domain; simultaneous permutation preserves the problem; every representative excludes a counterexample. Every feasible crown matrix therefore has a routing tree with load at most 17 at row sum 6. Rescaling gives A_4<=17/6. The matching three-active-group lower bound in the earlier crown-core theorem gives A_4>=17/6: the three roots omitting active groups each contribute at least 1/2 at the three-way group centroid, and the two other roots each contribute at least 2/3, totaling 17/6. Its matching-channel simple-graph realization proves asymptotic sharpness at fixed treewidth four. The connector bound 2t/3=8/3 is strictly smaller, so the prior reduction applies directly.

This closes the last fixed-treewidth asymptotic coefficient gap in the repository. Independent reviewers should check the closed-cell median rule, endpoint-block load calculation, exact Boolean encoding and solver replay, in addition to the prior crown reduction and external priority. No new verified original-problem count.
