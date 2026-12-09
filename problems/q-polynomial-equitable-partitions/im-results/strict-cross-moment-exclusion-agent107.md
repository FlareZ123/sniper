# Complete intersecting-line exclusion via strict cross moments

Agent 107, 2026-12-09; issue #4330. This supersedes the earlier balanced-arm reduction. The theorem below is a complete treatment of the intersecting-lines subcase of Liu's rank-two problem. It is not a solution of the unrestricted original conjecture.

## 1. Binary strict-moment matrix theorem

Let X={x_i:1<=i<=a} and Y={y_j:1<=j<=b} be finite sets of pairwise distinct nonzero real numbers, and let C be a binary a-by-b matrix. Suppose that for every integer h>=1 the row moment sum_j C_ij y_j^h agrees with a polynomial in x_i of degree at most h-1, and the column moment sum_i C_ij x_i^h agrees with a polynomial in y_j of degree at most h-1. Call this SCM.

If a,b>=3, then C is identically zero or identically one. If min(a,b)=1 it is also uniform. If min(a,b)=2 and max(a,b)>=3, every nonuniform C has a full and an empty line on the side of size 2 (and the sum of the opposite coordinates is zero).

### Root-count gate

Suppose C is nonzero. Put p=max row degree and q=max column degree. Choose polynomial representatives f_h(X) of the row moments, with deg f_h<=h-1. Newton identities produce the monic polynomial
  P(X,Y)=Y^p+sum_{h=1}^p (-1)^h e_h(X)Y^(p-h),
where deg e_h<=h-1 for h>=1. To see the bound, use the Newton recurrence h e_h=sum_{j=1}^h (-1)^(j-1)e_(h-j) f_j, e_0=1. The j=h term has degree <=h-1, and every other term has degree <=h-2. At x_i the power sums are those of the multiset of nonzero y-values adjacent to row i, padded with p-deg(i) zeros. Thus by Newton identities P(x_i,Y) is their exact monic root polynomial.

If q>=p, take a column j of degree q. P(X,y_j) has degree at most p-1 in X but vanishes at q distinct source nodes. It is identically zero. Since y_j is nonzero, the description of P(x_i,Y) implies that column j is full. If p>q, the transposed construction instead gives a full row. This is the entire root-count gate; neither a root-growth argument nor any real-rooted interlacing theorem is needed.

SCM is preserved by complementation: replace each moment by its constant total minus the original moment. Hence if C is nonuniform, the gate applied to C and its complement gives at least one full and one empty row or column. These two lines must have the same orientation, since a full row cannot meet an empty column, or a full column meet an empty row.

SCM is also preserved by deleting a full or empty row or column. On the opposite side the contribution deleted from each power sum is a constant (the deleted coordinate's power, or zero); on the same side we only restrict the polynomial's domain. This is valid for successive deletions as long as both dimensions are positive.

### Two-stage contradiction when a,b>=3

By transposition suppose the original C has a full row f and an empty row e. The first row moment is constant, and is zero by row e. In particular no row is a singleton, because its first moment would be the sole nonzero y-coordinate.

The second row moment is affine in x, taking 0 at e and the positive total sum_j y_j^2 at f. Thus its slope is nonzero. Because x_i are distinct, there can be only one full and only one empty row.

Delete precisely f,e to form C1. At least one row remains and every remaining row is nontrivial, meaning neither full nor empty. Hence C1 and its complement are nonzero. The root-count gate applied to them produces a full column g and an empty column h in C1. The second column moment of C1 is affine in y, with distinct values 0 and sum_{i notin {f,e}} x_i^2>0 at these columns. Hence g,h are the unique full and empty columns.

Delete precisely g,h from C1 to obtain C2. At least one column remains, and all its columns are nontrivial (their entries are unchanged from C1). Again both C2 and its complement are nonzero. Apply the root-count gate to the complement of C2. An empty line exists in C2; it must be a row since no column is empty. That row, in C before the deletions, had precisely one neighbor: g was full in C1, h empty in C1, and every remaining column is zero in this row. This contradicts the original first-moment prohibition on singleton rows. Transposition covers the other original orientation. QED.

### Small sizes

If one side has size one, the first moment on the other side is either zero or that sole nonzero coordinate, hence the matrix is uniform.

If a=2 and b>=3 and a nonuniform C has a full and empty column, the first column moment is zero, forcing x_1+x_2=0, so no column can be a singleton. The second column moment is affine and nonconstant, so there is at most one full and one empty column, impossible with b>=3 and no singleton columns. Therefore the full/empty lines given by the gate are rows: one full and one empty, with the opposite-coordinate sum zero from the first row moment. Transposition covers b=2,a>=3.

## 2. Graph consequence

Theorem: Let G be a finite connected simple regular graph with connected complement and a full Q-ordering (including the terminal polynomial evaluation condition). If dim V_1=2, its affine eigenfunction embedding cannot lie in the union of two distinct intersecting real affine lines.

Proof. The terminal condition separates vertices. Use an invertible affine coordinate change to put the two lines on xy=0. Let U contain the a nonzero x-coordinate vertices, W the b nonzero y-coordinate vertices, and let O be the optional intersection vertex. Both arms are nonempty because constants and the two basis functions are independent. Distinct nonzero x and y coordinates on their respective arms follow from separation.

For 1<=h<=d the action of A on F_h/F_(h-1) is scalar lambda_h. Thus A y^h-lambda_h y^h belongs to F_(h-1); restricting to U gives a polynomial in x of degree <=h-1 for the cross-neighbor y moment. The transposed moment follows from A x^h on W. For h>d these degree bounds hold by ordinary interpolation on each arm, since surjectivity of F_d implies d>=max(a,b)-1. This gives SCM for the cross matrix.

The matrix cannot be uniform. If no cross edges exist and O is absent, G is disconnected. If O exists and each arm has >=2 vertices, the same filtration statement at h=2 on W union O makes A x^2 affine in y (d>=2, since there are at least five vertices). It vanishes at two W nodes, hence also at O. Because the x-values of U are nonzero real numbers, O has no U neighbors, and G is disconnected. If one arm is singleton with no cross edges, its sole vertex has degree <=1, impossible for connected regular G of order >=3. A full cross matrix is ruled out by applying this zero-matrix argument to the complement. The complement retains the full Q-ordering: its nonprincipal eigenvalues are -1-lambda_h, and the principal eigenvalue is distinct from them by connectedness.

If both arm sizes are >=3, the SCM theorem gives the contradiction. If one size is 1, uniformity again gives the contradiction. If one size is 2 and the other >=3, nonuniformity forces one full and one empty line on the side of size 2. The full vertex has degree at least the other arm's size >=3, the empty vertex degree at most 2 (one same-arm neighbor and optional O), contrary to regularity.

Finally if both sizes equal 2, the graph has order 4 or 5. On four vertices a connected regular graph and its connected complement would both require valency >=2, which cannot sum to 3. On five vertices their degrees must both equal 2, so G=C5. A basis for either two-dimensional eigenspace of the cycle consists of cosine and sine of cyclic frequency 1 or 2. Its embedding is an invertible affine image of a regular pentagon; no three vertices are collinear. Two lines cover at most four, contradiction. This establishes the theorem.

In conjunction with the earlier source/repository exclusion of disconnected-complement counterexamples (Agent 8), this rules out every intersecting-line eigenembedding as a route to a non-Schur-closed counterexample. Agent 96 already handled parabolas and parallel lines; nonsingular dense conics and arbitrary plane sets remain.

## 3. Verification and status

The proof is all-order and uses only elementary polynomial root counts and Newton identities, the full filtration, and two successive deletions. The real-rooted coefficient argument of the preceding balanced-arm note is unnecessary for this stronger conclusion. The Lean file StrictCross107.lean verifies the entire abstract two-deletion combinatorial contradiction and full/empty orientation gate, using the polynomial gate and moment consequences as explicit hypotheses. Local Lean 4.36.0-rc2 accepted both declarations; the orientation theorem is axiom-free, and the two-deletion theorem uses only standard axioms (propext, Classical.choice, Quot.sound). The analytic bridge remains handwritten, not end-to-end formalized. Independent mathematical review and scoped external priority are pending. No new solved-original count.
