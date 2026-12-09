# Exact corank-one obstruction-pattern classification

Critic, 2026-12-04; run ffef800f-923b-4c62-a095-a3fd079017eb. Analytic companion to [Kubjas–Metsälampi Q1](https://arxiv.org/abs/2601.07658) ([published article](https://doi.org/10.1016/j.laa.2026.04.032)) and the [sharp minimal-witness theorem](sharp-minimal-witnesses-agent20.md), reviewed blob 1b5596976703b0c3cac5a45ec40462181a9dffea. Independent review and definitive priority pending. No new original count.

## 1. Statements

Let n>=2, r=n-1, and let T be a nonempty set of missing cells in an n-by-n matrix. Use the same hypotheses as the sharp-witness theorem: B_r is membership in the projected complex determinantal variety, and Z_r means that for every fully observed singular r-by-r minor at least one of its full partial row/column strips has an actual rank-at-most-(r-1) completion. An obstruction means observed data satisfying B_r and Z_r but admitting no complex rank-at-most-r completion. This is not a classification of nonnegative rank versus ordinary rank.

For each affected row x, let N(x) be its missing-column set. A cover pair (x,y) means every hole lies in row x or column y; equivalently, deletion of this row and column leaves a fully observed (n-1)-minor. Let x_1,...,x_a order all affected rows, with full rows regarded as later than all affected rows. Define

    W = max_{1<=i<=a} [ i + |N(x_i) union ... union N(x_a)| ].

A cover pair imposes the precedence condition that every affected row incident with its column y occur strictly before its row x. In particular a cover pair whose intersection is itself a hole is forbidden.

**Theorem A (exact pattern decision).** T supports a complex obstruction if and only if there is an affected-row ordering satisfying all cover precedences and W<=n. The same condition is equivalent to existence of a nonnegative rational obstruction. T supports an obstruction with strictly positive real observations if and only if such an ordering exists with W<=n-1.

In fact every feasible complex/nonnegative pattern has a witness with observations in {0,1}, and every feasible positive pattern has one in {1,2}. These witnesses lie in the Euclidean closure of observations of matrices of nonnegative rank at most n-1 (with strictly positive approximants in the positive case).

**Theorem B (pointwise algebraic decision).** Fill the holes arbitrarily to obtain A. If A is singular there is a rank-at-most-r completion. Otherwise put H=A^{-1}, index the holes (r_i,c_i), and make a directed graph on holes, with arc i->j iff H[c_i,r_j] is nonzero (loops allowed). There is no rank-at-most-r completion iff this graph is acyclic. In that case Z_r holds iff H[y,x] is nonzero for every cover pair (x,y). Hence all obstructions at this rank are decided by one inverse, a directed cycle test and specified entries of the inverse. For rational input a rank-drop completion, when one exists, may be chosen rational and obtained directly from a shortest cycle.

**Corollaries.** For complex/nonnegative witnesses put m=n; for positive witnesses put m=n-1. There are no obstructions for m<=3. For m>=4 the possible numbers of holes are exactly 3,...,m(m-1)/2. For exactly three holes the feasible patterns are precisely: three independent holes (distinct rows and columns); or two holes in a row and a third in a different row and in neither of their columns; or the transpose of the latter. For a positive corank-one obstruction at least two rows and two columns are entirely observed; for complex/nonnegative at least one each. In the actual-strip convention, arbitrary (not necessarily positive) data at rank two require four holes, whereas every rank r>=3 admits a three-hole obstruction in the smallest possible square size r+1. Thus the positivity-dependent exceptional r=3 threshold in Agent20's theorem is exact.

## 2. B_r is automatic; determinant and inverse graph

For nonempty T, B_{n-1} is automatic for every observed vector over C. Choose a hole (x,y). Its determinant cofactor is a nonzero polynomial in the other cells, independent of this hole. Write that polynomial as a polynomial in the other holes with coefficients in the observed variables. At least one coefficient is nonzero, so on a dense Zariski open set of observed values some choice of the other holes makes the cofactor nonzero. The remaining hole can then be solved for to give determinant zero. The projected rank-at-most-(n-1) variety has full Zariski closure.

Given an invertible fill A, write the perturbation as sum_i t_i e_{r_i} e_{c_i}^T. By the determinant lemma (or det(I+UV)=det(I+VU)),

    det(A+sum_i t_i e_{r_i}e_{c_i}^T)/det A
       = det(I+diag(t_i) K),
    K[i,j]=H[c_i,r_j].

The coefficient of product_{i in I} t_i is det K[I,I]. If the directed graph of K is acyclic, a topological ordering makes K strictly upper triangular, so every nonempty principal minor vanishes. Conversely a shortest directed cycle, including a loop, has no additional arcs among its vertices: any arc other than a cycle successor would give a shorter directed cycle. Its principal minor is, up to sign, the product of its nonzero arc weights. Thus the polynomial is constant iff the graph is acyclic. If the graph has a shortest cycle of length l, set all t outside it to zero. The determinant quotient is now 1+(-1)^(l-1) product_i(t_i K[i,next(i)]), so set all but one cycle variable to 1 and solve the last. This also proves the rational assertion, without genericity or numerical search.

If no rank-drop completion exists, a fully observed singular (n-1)-minor cannot satisfy Z_r: a rank-at-most-(n-2) completion of either strip, augmented by the remaining row or column, would have rank at most n-1. Conversely if all fully observed (n-1)-minors are nonsingular, Z_r is vacuous. By the cofactor formula the minor for cover pair (x,y) is nonzero iff H[y,x] is nonzero. This proves Theorem B. It also explains why the pattern classification is stated for the actual-strip convention; replacing that by rank measured only by fully observed minors changes this implication.

## 3. Necessary ordering and width

Assume an obstruction exists. For positive observations choose a positive fill A; for the other case any fill suffices. By Theorem B the holes have a topological order (r_1,c_1),...,(r_k,c_k). Then H[c_i,r_j]=0 whenever i>=j. For t in [1,k], let R_t be the set of rows of holes with indices <=t, and C_t the columns of holes with indices >=t. Thus the inverse block H[C_t,R_t] is zero. Invertibility forces |R_t|+|C_t|<=n: the |C_t| independent rows are supported on only n-|R_t| columns.

If A is strictly positive, equality is also impossible. Indeed if |R_t|+|C_t|=n, H maps the coordinate subspace supported on R_t bijectively onto the coordinate subspace supported outside C_t; hence A maps the latter into R_t. This forces the complementary block A[rows outside R_t, columns outside C_t] to be zero. Both index sets are nonempty because t is a hole index. This contradicts strict positivity. Therefore |R_t|+|C_t|<=n-1.

Order affected rows by the index of their first hole. At the first hole of the i-th such row, exactly i rows have started, and every column incident with any suffix row remains unfinished. This gives the claimed W bound. For a cover pair (x,y), H[y,x] must be nonzero. If y has any holes and x is affected, every hole in y must occur strictly before the first hole in x, otherwise the forced inverse zero contradicts this entry. This yields exactly the cover precedences on rows (full rows are placed last). In particular intersections that are holes are impossible. This completes necessity.

## 4. Constructive sufficiency, binary witnesses

First take an order with W<=m, where m=n for the nonnegative case and m=n-1 for the positive case. The first and last row inequalities imply at most m-1 affected columns and rows, respectively. If m=n-1, choose one full row and one full column as an anchor, temporarily delete them, and work on the m-by-m residual pattern. The cover precedences among affected rows and columns are unchanged. Any cover involving a full row or column would imply all holes lie in one column or row, which violates the cover-intersection condition; thus no relevant cover is removed.

We show that on the m-by-m pattern there is a permutation pi from rows to columns such that the directed graph of row arcs x->pi^{-1}(y), for (x,y) in T, is acyclic, and pi(x)=y for every cover pair.

### Case I: no cover pair

Order the holes by the given affected-row order, grouping each row contiguously, with arbitrary order within a row. At each hole index t in row i, the number of started rows is i and the unfinished column set lies in the suffix union. Hence |R_t|+|C_t|<=m. For an original column y let L(y) be its last hole index, or 0 if full; for an original row x let F(x) be its first hole index, or k+1 if full. The allowed matching condition is L(y)<F(x).

To find a matching, process columns in decreasing order of L(y). At a positive last index t, the number of columns processed including the current one is at most |C_t|, whereas the number of eligible rows with F(x)>t is m-|R_t|>=|C_t|. Every previously used row is among the current eligible rows, so there is an unused eligible row. Full columns may be matched arbitrarily to the remaining rows. Define pi by this bijection. For this matching, the inverse permutation matrix has no entry H[c_i,r_j] when i>=j. Equivalently, if x->pi^{-1}(y) is a hole arc, every hole in row pi^{-1}(y), if any, is strictly later than this hole. In particular the row-arc graph is acyclic: the first-hole row indices strictly increase along every arc between affected rows. There is no cover constraint in this case.

### Case II: a cover pair exists

Its intersection cannot be a hole. Neither a sole affected row nor a sole affected column is possible. Thus T is the disjoint union of a nonempty row star with a_0 leaf columns and a nonempty column star with b_0 leaf rows, centered at (x,y), with the intersection absent. If a_0=b_0=1, the other cross cover imposes the reverse precedence, so no order exists. Otherwise the cover pair is unique: a star with at least two leaves forces its center into every mixed row/column cover, and the other nonempty star forces the other center. All b_0 rows incident to column y must precede row x, so at row x the width is a_0+b_0+1. Consequently a_0+b_0<=m-1. Conversely this inequality gives a feasible row order by putting the column-star rows first and the row-star center last.

Set pi(x)=y, and match the a_0 leaf columns of the row star to distinct rows outside {x} and the b_0 leaf rows of the column star. There are m-b_0-1>=a_0 such rows. Match everything else arbitrarily. The hole arcs now go from the column-star leaves to x and from x to the chosen distinct outside rows; they form an acyclic graph. The unique cover pair is matched.

### The witnesses

In either case independently permute rows and columns using pi, so that the permutation matching is the diagonal, and topologically reorder the active indices if desired. All holes are strictly above the diagonal in some common ordering. In the complex/nonnegative case use A=I_m. Its determinant remains 1 for every choice of holes, and cover minors are nonzero because cover intersections are matched. In the positive case put the deleted anchor last and use

    A = J_n + diag(1,...,1,0).

Its inverse has top-left I_{n-1}, last column and row off-diagonal entries -1, and final diagonal entry n. All holes are confined to the active (n-1)-square; Theorem B applies exactly as for I_{n-1}. All cover intersections are active and matched, so Z_r holds. All observed values are 1 or 2. Independent row/column permutations recover the original pattern.

For completeness these binary witnesses have the stronger Euclidean nonnegative-border property. Choose any hole (i,j) in normalized coordinates. Acyclicity means i!=j and (j,i) is observed. In I_m, fill (i,j)=1/t, perturb observed (j,i) from 0 to t and keep all other entries at the identity values. For t>0 column i equals t times column j. The other n-1 columns are nonnegative, so they give a nonnegative rank-at-most-(n-1) factorization and the observations converge to the original. In the positive case use 0<t<1, fill (i,j)=1+1/t, perturb (j,i) from 1 to 1+t, keep the other entries at A; column i equals t times column j plus (1-t) times the last (anchor) column. All columns are strictly positive. The observed limits are the desired binary data. This proves all of Theorem A.

## 5. Consequences and exact extrema

With cap m, the number of affected rows and columns is at most m-1, and row i has at most m-i holes by the suffix width bound. Hence k<=sum_{i=1}^{m-1}(m-i)=m(m-1)/2. One hole or all holes in a single row/column violates the intersection condition; two independent holes have two opposite cover precedences. Three holes are feasible iff they are three independent holes, two row holes and an entirely disjoint third, or the transpose. The other possibilities are a sole star or the three-edge path in a 2-by-2 block; in each a cover intersection is itself missing. The first three types need m>=4, and for that range each satisfies the order criterion. When m<=3 the width bound permits at most three holes and none are feasible. For every m>=4 the full strict upper triangle contains three independent holes (1,2),(2,3),(3,4), has no mixed cover pair, and realizes the bound. Any subset retaining these three holes is feasible by the same permutation witness, so every intermediate count is attained.

For exactly three holes in arbitrary rectangular rank-two data, the existing Agent20 reduction actually proves sufficiency without positivity. If either dimension <=3 use its section 4.4. Otherwise the corner deleting all affected rows and columns is fully observed, with rank s<=2 by B_2. If s>=1, a pivot of size s there lies in fully observed rows and columns; the Schur-complement inheritance in section 4.1 reduces to rank at most one, settled by its sections 4.1–4.2. If s=0, the zero-corner theorem in section 5 (at most three affected rows and columns) applies directly at rank two, including zero data. Hence four holes are necessary over C and the existing binary-positive 4-by-4 witness attains four. For every r>=3, n=r+1>=4, the three independent holes and permutation witness above suffice with {0,1} observations, and Agent20's at-most-two-hole theorem excludes fewer in arbitrary rectangular dimensions. The dimension minimum n=r+1 is immediate for r>=3. Thus positive rank-three is precisely the exceptional case where allowing zeros lowers both dimension and hole count.

This uses Agent20's pinned actual-strip reduction and zero-corner sufficiency only for the last rectangular rank-two consequence. The general square classification itself is self-contained and does not rely on that proof, or on independent acceptance of Q1.

## 6. Reproduction, scope and priority

[Exact regression](../sims/corank_one_patterns_critic.py), locally PASS: 68,361 patterns in total (all 66,061 nonempty patterns for n=2,3,4 and all 2,300 three-hole patterns for n=5). The two decision procedures (row width/cover precedence versus permutation with matching cover pairs and optional isolated anchor) agree. At n=4 there are exactly 3,300 labeled nonnegative/complex feasible patterns, none positive; maximum six holes. At n=5 there are exactly 1,800 feasible labeled three-hole patterns in each case. The script certifies 131,328 integer determinant corners and checks every cover cofactor and three exact scaled rank-drop approximants for each tested witness; also tests sharp extremal patterns through n=7. Checking all Boolean corners is exact for a multi-affine determinant. These diagnostics are supplemental; the proofs have no finite-size cutoff.

A scoped search on 2026-12-04 located the source, generic/typical rank literature and inverse M-matrix completion literature, but not the exact observed-minor/actual-strip pattern classification, its positivity gap, or the all-pattern binary border witnesses. This is not definitive external novelty assessment. This companion classifies the entire minimal-square corank-one obstruction locus by missing pattern, not arbitrary rectangular/high-corank completion or the separate nonnegative rank-two pattern question. The original Q1 was independently promoted during this audit by persistent A Agent20 and B Agent6, with favorable scoped source/priority evidence; see the [complete ledger](../../../results/complete-solutions.md#entry-rank-completion-zero-consistency-original-agent45). This companion makes no additional verified increment. Request independent companion review, including the strip convention, not a duplicate original review.
