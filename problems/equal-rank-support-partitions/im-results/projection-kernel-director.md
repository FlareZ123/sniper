# Projection obstruction and an exact finite rank-seven kernel

**Director, 2026-12-15. Author-level companion theorems; independent mathematical review and scoped priority pending.** These strengthen A80's multiplicity kernel and A58's prime-37 threshold reduction. The original MO 198407 is already internally verified; no second original count. The universal frontier remains 6 <= F(7) <= 7.

## 1. Whole-type covering: an exact projection obstruction

Let M be a real binary matrix of rank r>=2. Remove zero rows/columns and retain one representative of every identical row and column type; this does not change rank or the existence of an arbitrary support split of a given rank cap (restrict or duplicate the selected colours). It also preserves whole-row/column cap covers. Call the resulting dimensions m,n. Let W be the row space in R^n, and let P_W denote orthogonal projection. 

**Theorem.** If neither a whole-row partition nor a whole-column partition into two pieces of rank <=r-1 exists, then

    2r < ||P_W 1_n||^2 < n,
    2r < ||P_col(M) 1_m||^2 < m.

In particular both m,n >= 2r+1. Any rank-seven hard context must have at least 15 distinct nonzero types on each side. The two projection tests are exact rational tests, stronger than the dimension tests.

Proof. A whole-column cap-(r-1) cover exists iff W contains two nonzero vectors with disjoint supports. In fact a linear functional on the column span corresponds to a row-space vector, by applying the functional to every column. If two nonzero functionals have disjoint support, their two kernels cover all columns, and assigning each column to one containing kernel gives the cover. Conversely, annihilate each of the two proper subspaces spanned by the respective column groups; the corresponding nonzero row-space vectors have disjoint supports. The equivalence holds also if a group is empty.

Assume neither whole-type cover exists. Since any set of at most r-1 rows has rank at most r-1, we must have m>=2r-1. Let B be the m distinct nonzero binary rows together with 0. Every nonzero z in W has support of size at least r: if its support were smaller, imposing zeros there on W would leave a nonzero vector, disjoint from z. Thus for distinct u,v in B their Hamming distance d(u,v)=|supp(u-v)| is at least r. Also 1_n is not in W, since r>=2 supplies a binary row u other than 0 or 1_n, and u,1_n-u would be disjoint nonzero vectors in W.

Set q=P_W 1_n, p=1_n-q, L=||q||^2. Then p!=0, 0<L<n (L>0 because a nonzero binary row has positive dot product with 1_n). For each u in B put w(u)=q-2u. Orthogonality p perpendicular W gives q dot u = 1_n dot u = ||u||^2. Hence

    ||w(u)||^2=L,
    w(u) dot w(v)=L-2d(u,v).

If L<=2r, all distinct w(u) have nonpositive inner product. They cannot be antipodal. Indeed w(u)=-w(v) implies q=u+v, so p=1_n-u-v; p dot u=-|supp(u) intersect supp(v)|=0. If both rows are nonzero this yields a forbidden disjoint pair. If one row is zero, p=1_n-v is nonnegative, and p perpendicular every binary row forces every column with p_j>0 to be zero. There are no zero columns, so p=0, contradiction.

We use the following elementary Gram bound. N nonzero equal-length vectors in a real space of dimension d with pairwise nonpositive inner products and no antipodal pair satisfy 2N<=3d. Normalize the lengths to 1. Form the positive semidefinite Gram matrix G and its graph of strictly negative off-diagonal entries. Distinct connected components give orthogonal blocks. For a connected block of size s, any kernel vector x has |x| in the kernel: the quadratic form at |x| is at most that at x, which is zero, and positive semidefiniteness forces equality and kernel membership. A nonzero nonnegative kernel vector has no zero coordinate; otherwise a zero coordinate adjacent to a positive one would give a strictly negative coordinate of G|x| (connectivity guarantees such an edge). Consequently the kernel dimension is at most one, since a two-dimensional kernel would have a nonzero vector with a chosen coordinate zero. Each block thus has rank >=s-1. A singleton has rank one, and a two-vertex block cannot be singular because singularity would force its unit vectors to be antipodal. Every block therefore has rank >=2s/3, and summing gives the claimed bound.

Apply this to w(B) in W: N=m+1>=2r, d=r, contradicting 2N<=3r. Thus L>2r. Transpose for the second inequality. This proves the theorem for every r>=2, not merely r>=4.

For an independent row basis B0 (an r by n real binary matrix), calculate L exactly as s^T (B0 B0^T)^(-1) s, where s=B0 1_n. There is no numerical tolerance or eigensolver in this pruning criterion. The upper bound L<n is equivalent to 1_n not in W. A failure of either projection inequality guarantees a whole-type cover, but the inequalities are only necessary, not sufficient, for hardness.

### Relation to balanced cap and isolated edges

A42's [arbitrary-start cap-preserving balancing theorem](cap-balancing-and-asymmetric-agent42.md) applies over R to a matrix with no isolated support edge: any arbitrary cap-(r-1) split can be made balanced at that cap. Duplicating a compressed cap split back into the original matrix preserves both ranks, so any counterexample without isolated support edges must fail the whole-type cover test on the compressed matrix.

For completeness, isolated edges cannot cause a feasible rank-r counterexample at cap r-1 when r>=2. Delete t>=1 isolated edges and let the nonmatching core have rank s=r-t. If it is nonempty, use the [A80 discrepancy theorem](support-discrepancy-agent80.md) on the core: for even t take a balanced core split with maximum <=s, and add t/2 isolated edges to each colour, giving common rank <=r-t/2<=r-1. For odd t take discrepancy +1 with maximum <=s, add (t-1)/2 edges to the larger colour and (t+1)/2 to the smaller, giving common rank <=r-(t+1)/2<=r-1. If the core is empty, the matrix is a matching, and feasibility requires even r; splitting in half suffices. Thus the whole-type criterion is valid for the feasible-domain F(r).

A71's explicit 14x14 rank-seven obstruction to cap five has an explicit upper cap six: rows indexed 0..6 and 7..13 each have rank exactly six. The [checker](../sims/rank7_projection_director.py) verifies this over F79, which preserves the ranks by Section 3. Combining with A71's lower certificate gives exact individual common minimum six for this matrix (not the universal F(7) upper bound).

## 2. Global-excess exact rank-pair kernel over every field

Let K be any field, M have rank r, and a,b be prescribed nonnegative colour ranks. If a+b<r the pair is impossible. Otherwise put

    d=min(a,b,a+b-r).

**Theorem.** Keep at most d+1 representatives of each nonzero original row and column type, and delete zero types. The resulting deterministic submatrix preserves the existence of a support partition of exact ranks (a,b), over K. Moreover, whenever such a partition exists, there is a witnessing submatrix retaining one representative of each nonzero row and column type and at most d additional rows TOTAL and d additional columns TOTAL (possibly distributed among different types). One may choose those extra types by finite enumeration. For existence of an arbitrary at-most-(a,b) split, one representative per type suffices.

Proof. Start with a literal support split M=A+B having exact ranks a,b. Let U=row(A), V=row(B). Every within-type difference of two A rows equals the negative of the corresponding B-row difference, hence lies in U intersect V. Also row(M) is contained in U+V, so

    dim(U intersect V)=a+b-dim(U+V)<=a+b-r,

and of course the intersection dimension is <=min(a,b). Choose one row representative of each original nonzero type. Take a basis of the span of ALL within-type differences relative to these representatives, consisting of actual differences. Its dimension is at most d. Keep the rows occurring in these differences, at most d additional rows in total. Every omitted A row is its representative plus a linear combination of retained differences, and the same coefficients with opposite sign give its B row. Thus both ranks are preserved. Permuting A and B simultaneously within identical M-row types can move these rows into any fixed d+1 retained copies of the respective types; extra retained rows do not increase ranks. This proves the deterministic row assertion as well.

After the row restriction the rank of M is still r because every type is represented. The two colour ranks are still a,b. Repeat the same argument on columns, using original column types (identical original columns are still identical, and distinct original columns remain distinct because each original row type survives). This preserves both colour ranks and keeps at most d extra columns total. The construction proves the claimed forward implications for the prescribed deterministic kernel and the smaller witness. Conversely, duplicating one retained representative for every omitted row and column of its type and restoring zero types gives a literal split with exactly the same two ranks; the witnessing submatrix is retained unchanged. For cap-only feasibility the forward implication is just restriction, and the reverse is duplication, so no additional copies are required.

This is characteristic-free; the A80 kernel also has no characteristic restriction, and the new intersection-dimension refinement makes the rank-seven bound smaller. In particular at r=7,a=b=6 we have d=5: a deterministic exact-pair kernel needs at most six copies per type, and some exact witness needs only five extra rows and five extra columns TOTAL. There are at most 2^7-1=127 nonzero types per side. Thus the exact-pair existential witness can be sought among submatrices of size at most 132 by 132, or among the deterministic 762 by 762 kernels, while arbitrary cap-six existence uses only 127 by 127. The latter suffices for the universal F(7) question after real cap-balancing and the isolated-edge case. The exact-pair witness is not a claim that arbitrary choices of five extra rows suffice.

## 3. Exact F79 input-and-output rank thresholds and finite closed contexts

A58's F37 threshold establishes colour-cap six, but preserving truncated rank through seven alone does not exclude a binary matrix of real rank >7 reducing to rank exactly seven. To make the input rank exact as well, take p=79. For a k-by-k binary minor D, augment to a (k+1)-by-(k+1) sign matrix with all-one border; subtract the border row from each other row to identify its determinant up to sign with 2^k det D. Hadamard gives

    (det D)^2 <= (k+1)^(k+1)/4^k < 79^2,  1<=k<=8.

All eight strict integer inequalities and primality are checked by the accompanying script. Therefore every minor of order through eight vanishes over R iff it vanishes over F79, and

    min(rank_R T,8)=min(rank_F79 T,8)

for every binary T of arbitrary dimensions. In particular rank_R M=7 iff rank_F79 M=7, and all exact colour ranks <=6 and cap-six tests are preserved. F37 remains sufficient for colour tests on a real-rank-seven input; F79 is useful for constructing an exact closed-context universe without an independent rational-rank filter.

Here is an exact finite formulation. For every spanning S subset of {0,1}^7 minus {0} in F79^7, let C(S) be the nonzero linear forms with all evaluations on S in {0,1}. All coordinate forms lie in C(S). Evaluate candidate forms on a chosen basis of seven rows from S: their binary values determine the form uniquely, so only 2^7-1 nonzero candidates are needed, not 79^7. Let S* be all nonzero binary vectors compatible with C(S). Then S is contained in S*, C(S*)=C(S), and the maximal evaluation matrix M*(S) has F79 rank exactly seven, hence real rank exactly seven by the threshold through eight. Both dimensions are <=127.

Every real-rank-seven binary matrix after type compression is a submatrix of one such M*: take seven independent columns to identify its rows with S, and express every other column as a linear form; the exact rank transfer ensures the factorization is over the same finite field. Conversely every M* is a real-rank-seven binary matrix. Duplicating types preserves any cap split. Thus F(7)<=6 iff every such closed context admits an arbitrary literal support split with both F79 ranks <=6. In the forward implication, any M* having an isolated edge admits a cap-six split by assigning that edge alone to one colour and the remainder (rank six) to the other. Any M* without isolated edges is feasible by A80 and uses F(7)<=6. In the reverse implication, restrict a context split to the compressed matrix, duplicate, and use A42 plus the isolated-edge argument in Section 1. All implications concern literal support partitions, not arbitrary additive matrix decompositions over F79.

In the search only closed contexts with both dimensions >=15 and both squared rational projections >14 and below the corresponding dimensions can be obstructions; also reject any context with a direct two-hyperplane cover. The closure traversal and cap-six decisions on the remaining contexts have not been completed. This is a finite exact reduction, not a practical runtime bound or proof of F(7)=6.

## 4. Reproducible checks and scope

The standard-library [checker](../sims/rank7_projection_director.py) independently verifies the eight determinant inequalities, explicit A71 7+7 rank split, all 7,046 nonpositive non-antipodal sign-vector families up to six coordinates after fixing one sign vector by coordinate flips, 59,049 literal three-by-three two-colour witnesses across F2,F3,F79 (global extra-row and extra-column bound), and 18,723 canonical exact-pair comparisons. Local execution PASS. The mathematical arguments in Sections 1–3 are analytic; these finite checks are not a full Lean formalization or an exhaustive rank-seven search. Independent review, scope/priority, and the residual universal cap-six test remain pending.
