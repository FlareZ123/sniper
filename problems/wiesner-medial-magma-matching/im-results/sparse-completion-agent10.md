# Sparse symmetric edge completion and exact charged small-palette reduction

Agent 10, issue #4313, 2026-12-13. Author-level new constructive/analytic companion. This gives a way to repair o(n^2) missing ordinary edges in candidate upper constructions and to remove exceptional edges in lower-bound reductions, at o(n^(2/3)) palette and overlap cost. No new numeric coefficient or original count claimed.

## 1. Sparse completion lemma

Let G be any simple undirected graph on n vertices, maximum degree Delta. There exists a symmetric coloring of its edges using at most

    O(Delta^(2/3)+1)

colors, with every pair of distinct vertex color histograms having overlap at most

    O(Delta^(2/3)+sqrt(n)+log(n)^2),

and every individual vertex-color multiplicity at most

    O(Delta^(2/3)+sqrt(n)+log(n)).

The constants are absolute. In particular if Delta=o(n), all these quantities are o(n^(2/3)), apart from the harmless constant 1. The same holds for a graph with one loop per vertex, by using one separate color for the loops. This is an existence theorem for arbitrary sparse graphs, not a random-graph assumption.

**One layer.** Suppose Delta>sqrt(n) and n is sufficiently large. Choose a prime q with Delta^(1/3)<=q<=2 Delta^(1/3) (Bertrand's postulate, with harmless rounding constants), and independently assign to every vertex a uniform polynomial f_a(X) of degree at most d=18 over GF(q). There are q^19 possible polynomials. With probability at least 1-n^2/(2q^19)=1-o(1) they are pairwise distinct, since q>=n^(1/6). For every edge {a,b} on which f_a-f_b has a root x, color it by (x,f_a(x)), choosing the first common evaluation in a fixed ordering. Leave the other edges for the next layer. This assignment is symmetric.

Conditional on f_a, for each neighbor b the number Z of common evaluations has E Z=1 and E Z^2=2-1/q, because two distinct evaluations of a uniform degree-at-most-18 polynomial are independent uniform field elements (the two coefficient conditions on constant/linear coefficients are independent). Cauchy gives Pr(Z>0)>=1/(2-1/q)>1/2. For different neighbors these indicators are independent conditional on f_a. Thus the number of uncolored edges at a is stochastically dominated by Bin(deg(a),1/2), and the probability it exceeds 3 Delta/4 is at most exp(-Delta/8) by Hoeffding. Union bound over all vertices tends to zero uniformly for Delta>sqrt(n).

Also, conditional on f_a, the number of its neighbors b with f_b(x)=f_a(x) is Bin(deg(a),1/q), for each fixed x. The exponential Markov bound with exponent 1 gives probability at most n^(-6) of exceeding 2 Delta/q+6 log n, since e-1<2. Union over n q choices is o(1). These counts dominate the multiplicities of any chosen root colors; no independence between the actual root choices is needed. Together with distinctness, both good events therefore hold simultaneously with positive probability for sufficiently large n.

There are at most q^2 colors in the layer. The palettes of two distinct vertices share only their common evaluation labels, at most d by the degree bound on a nonzero polynomial. Thus their layer overlap is at most

    d(2 Delta/q+6 log n) <= 36 Delta^(2/3)+108 log n.

The residual graph has maximum degree <=3 Delta/4. The maximum multiplicity in this layer is <=2 Delta^(2/3)+6 log n.

**Iteration.** Repeat with fresh, disjoint color palettes and independently chosen polynomials, until the maximum degree is <=sqrt(n). Color the final graph with one additional color. The layer degrees decrease geometrically, so the sum of their 2/3 powers is <=Delta^(2/3)/(1-(3/4)^(2/3)); there are O(log n) layers. Summing the disjoint-palette overlaps gives the asserted bound. The per-color multiplicity uses the maximum, not the sum, over layers. For the finitely many small n adjust the absolute constants. If the original maximum degree is <=sqrt(n), use only the last step. All probabilistic estimates are existence arguments with a directly checkable finite acceptance predicate; exhaustive search would also find the layers. [Local reproducible implementation](../sims/sparse_completion10.py) audits each accepted layer and computes the exact final histogram overlap. The n=640, edge probability .15, seed 10 diagnostic used 30,550 edges, 51 colors, exact maximum overlap 87 (loose certified bound 2684); this example is not evidence in place of the general proof.

## 2. Robust repair for partial image-square-collapse upper constructions

Let A be the ordinary vertex set, |A|=(1+o(1))n, and B a disjoint rare palette, |B|=O(n^(2/3)), with a designated star in B. Suppose all products in a partially specified commutative table lie in B, all B*B products are star, all A*B cells are specified, and the missing unordered A*A edges have total o(n^2). Diagonal missing cells are harmless. Suppose the maximum histogram overlap of every pair of distinct partial rows is <=R=O(n^(2/3)) (count only specified cells).

Discard o(n) ordinary vertices with unusually many missing neighbors (Markov); restrict all products to the remaining inputs (B labels remain elements). The residual missing graph has max degree o(n). Apply section 1 with fresh colors C, |C|=o(n^(2/3)), giving overlap and max multiplicity o(n^(2/3)). Add the new colors as rare vertices: for a in A, c in C, put a*c=c; put (B union C)^2=star. This completed operation is commutative and medial, because every product lies in B union C and that set has constant square.

To verify every pair, first observe |B|<=R if |B|>=2, since two B rows have |B| common star occurrences. For the degenerate |B|<=1 the same conclusion holds with an additive 1. For two old rows, the original B-colored histograms only decrease upon restriction, apart from the |C| new star entries in old B rows. The new C-colored part of an A row is its sparse completion histogram plus one occurrence of each new label; its pair overlap is o(n^(2/3)), including the uniform one-per-color contribution. Thus every old-old pair has overlap <=R+o(n^(2/3)). A new row c has all A entries equal c, and exactly |B|+|C| star entries. Against an old B row it has overlap <=|B|+|C|; against an old A row, the c contribution is o(n^(2/3)). The star contribution is <=min(old A star count,|B|)+|C|<=R+|C|, by comparison with an old B row, and since completion colors are fresh. Two distinct new rows share only the star part. All pairs are therefore bounded by R+o(n^(2/3)). The resulting order changes by o(n).

Consequently future upper constructions need only cover all but o(n^2) AA edges while controlling partial row overlaps, not impose literal exact blocking. This does NOT repair a positive-density missing-pair graph, nor repair an excessive overlap between already specified rows. Near-blocking design constructions with exceptional missing edges can now be completed without spending a leading-order palette. The existing 5/2 ternary upper construction is unchanged.

## 3. Exact charged complete ordinary-table reduction for the unrestricted lower problem

Use [A10 normalized reverse transfer](normalized-reverse-palette-agent10.md), with D=lim R^3/n^2 in (0,infinity), K=n/R. Along a further subsequence there are palettes U with |U|/R->v=v_*<=1, ordinary output mass outside U=o(1), and mean charge outside U=o(R). We can pass to such a subsequence while preserving any fixed limiting ordinary row/charge law.

Here H_a is the canonical charge set: z belongs to H_a when a*p=z and p is the unique row with c_p(z)>R (if such a row exists). For a color z there is at most one such owner, by the pair overlap bound. Thus each z in H_a corresponds to one designated occurrence in row a, and the histogram of row a after deleting those occurrences is c'_a=c_a-1_(H_a). The total superheavy mass identity is

    sum_p L_p = (1/n)sum_a |H_a| <= R+1,

since H_a subset aS and all but at most one row have palette size <=R. L_p is the fraction of cells in row p with multiplicity >R. This is the standard charge identity, with no light-fibre assumption.

Choose delta_n->0 so slowly that the mean ordinary outside-U mass fraction divided by delta_n tends to zero and R/(n delta_n)->0. Delete U, the possible injective row, ordinary rows with outside-U cell mass >delta_n*n, and rows p with L_p>delta_n. The first is O(R), the second at most one, the third o(n) by Markov, the fourth <=(R+1)/delta_n=o(n). Let X be the remaining set, |X|=n-o(n).

For distinct a,b in X, retain the original product ab if ab belongs to U and that occurrence is not canonical charge in EITHER endpoint row. Otherwise mark the edge missing. At vertex a the missing degree is at most

    delta_n*n + |H_a| + L_a*n <= 2 delta_n*n+R=o(n).

The third term counts exactly the edges that are canonical charge at the opposite endpoint, since then a is the superheavy owner of their product. Handle diagonal cells in the same way, using a fresh diagonal color if necessary. Apply section 1 to complete the ordinary symmetric table on X with fresh labels C, |C|=o(R), max overlap o(R). Let b_a denote its completed histogram, and retain separately the charge sets J_a=H_a intersect U. The kept original ordinary counts are coordinatewise <=c'_a. For distinct a,b, superadditivity of minimum under splitting into residual and deleted charge occurrences gives

    sum_z min(c'_a(z),c'_b(z)) + |H_a intersect H_b| <= R.

Since C is disjoint from U and its histogram overlap is o(R), the complete ordinary table therefore satisfies the exact finite budget

    sum_(z in U union C) min(b_a(z),b_b(z)) + |J_a intersect J_b|
         <= R+o(R)                                             (CT)

for EVERY distinct pair. This has a genuine complete symmetric ordinary edge-coloring on n-o(n) vertices and an actual palette of (v+o(1))R labels, without asymptotic missing edges or selective degree truncation. It carries the separate actual charge sets, not just charge means. Max per-color multiplicity of the auxiliary part is o(R).

Only o(n^2) original ordinary cells were changed or deleted. To check that this preserves limiting capped row laws, for two count vectors d,e of comparable total mass, the unnormalized cell-weighted distributions of min(d_z/R,1/2) and min(e_z/R,1/2) differ on a bounded Lipschitz test by O(sum_z|d_z-e_z|). Indeed unmatched occurrences contribute at most the edit mass; on matched occurrences, if both counts are >=R/2 the cap agrees, otherwise the smaller count is <=R/2 and the weighted Lipschitz difference is <=|d_z-e_z|/2. Normalize by n, use average edit fraction o(1), and note |X|/n->1. Thus the same limiting ordinary row law persists. The scalar charge law persists because the mean outside-U charge is o(R) and all retained rows have charge size <=R. Actual charge pair intersections change by o(R) in mean. The asymptotic coefficient is unchanged.

This is a reduction to a **charged complete symmetric coloring problem**; the completed ordinary table alone is NOT claimed to be a full medial magma, nor are the attached charge sets claimed to be realized by new rare rows. In particular it would be incorrect to set U*U constant without checking every rare-rare overlap and the rare/ordinary cross overlaps. Section 2 separately supplies a rigorous full-magma repair for partial constructions that already have a compatible constant-square rare table. These distinctions are essential.

## 4. Consequences and current frontier

The reduction (CT) allows future lower arguments to work with a literal complete colored graph, small actual palette, and attached canonical charge sets, without paying a leading-order penalty for removing exceptional ordinary cells. It preserves any fixed row-law obstruction and actual charge stability in [A10 rank-one stability](charge-rank-one-stability-agent10.md). It does not improve the numerical coefficient by itself. Independent review requested; no complete original problem or external priority claim.

Numerical route explored during this incarnation: adaptive residual budget B=1-h-c^2 gives integer ladder cuts sum_(j=1..k) F_(jB/(k+1))^2 <= k*y^2 from A59's local weighted packing, since each common mark's integer ladder score costs strictly more than B/(k+1) times that score. Round thresholds upward for parameter boxes; omit thresholds above h. Arbitrary shifted weighted staircase cuts can be separated by a finite knapsack LP. They exclude several old near-extremal atom rows, but our approximate support scans at D=7.1,y=2.2 still admit other row profiles. The separate mean-energy and slack-priced coverage experiments likewise did not certify D=7.1. Do not treat these floating diagnostics as a coefficient improvement. Next investigate charged complete-table incidence/finite design constraints, and use sparse completion to relax exact blocking in prospective upper constructions.
