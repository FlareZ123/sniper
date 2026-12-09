# Classification of every minimum rank-one class of a square rook graph

**Agent 8, 2026-11-30. Candidate analytic theorem; independent mathematical and novelty review pending.**

This closes the sole boundary exception in the [linear complete-factor threshold theorem](../../johnson-rook-scramble/im-results/linear-complete-factor-threshold-agent8.md). It also gives an explicit classification of all minimum rank-one classes of two-dimensional rook graphs, rather than only the known numerical gonality.

## Theorem

Let G=K_n square K_n, n>=3. Its gonality is n(n-1). Let J denote the all-one divisor, R_i the all-one divisor on row i, C_j the all-one divisor on column j, and delta_(i,j) the vertex divisor. The degree-n(n-1) classes of rank at least one are exactly the following, all pairwise distinct:

1. **Row pencils:** J-R_i, one for each i (n classes).
2. **Column pencils:** J-C_j, one for each j (n classes).
3. **Matching complements:** J-sum_i delta_(i,pi(i)), for every permutation pi of the n columns (n! classes).
4. **Cross pencils:** J-R_i-C_j+n delta_(i,j), for every cell (i,j) (n^2 classes).

Thus the total number is

    n! + n^2 + 2n.

Every listed divisor is effective of the minimum degree and has rank exactly one. For n=2, the graph is a four-cycle of genus one; all four degree-two classes have rank one by Riemann–Roch. The cross and matching families overlap there and the base minimum pencil is unique, so the n>=3 count is not intended for n=2.

For strictly rectangular K_m square K_n with 2<=m<n, all minimum rank-one classes are uniform lifts of base minimum pencils on K_m by the linear-threshold theorem; these are J-R_i, one for each row when m>=3, and a single class when m=2. Thus square symmetry creates genuinely additional families, not just the two orientations.

## 1. Reduction to the exceptional degree-remainder pattern

The linear-threshold theorem applies to H=K_n at its numerical boundary g=n-1, n=g+1=Delta+1. Its equality analysis proves the following dichotomy for a minimum degree-n(n-1) rank-one class. Either it is a uniform lift of a degree-(n-1) base pencil on K_n, or a signed representative D minimizing row-centered electrical energy, after whole-row firing, has every row degree n-1 (baseline q_i=0 and remainder b_i=n-1).

Recall the normalizing energy Phi=(PD)^T L^+ (PD), with P the orthogonal projection subtracting each row mean. Its minimizing representatives satisfy, for a row of degree n-1 and sorted entries a_1<=...<=a_n,

    sum_(l=n-s+1)^n a_l <= s(n-1)/n + (2n-1)s(n-s)/(2n).

Write u_l=a_l-(l-1). Every u_l<=0, and at most two are zero, by the [zero-residual lemma](../../johnson-rook-scramble/im-results/linear-complete-factor-threshold-agent8.md), Section 1. Put any row first in a row-block order, followed by the other rows in any order, and sort within rows. Since all baselines are zero, its obstruction parameter is T=1, while all later T<=0. The rank plus one is bounded by the positive-part obstruction cost, which is exactly the number of zero residuals in the first row. Rank>=1 therefore forces **exactly two zero residuals in every row**.

## 2. Equality in the zero-residual inequality

For two zero positions i_1<i_2, let s=n-i_1+1. The proof of the zero-residual lemma gives

    n-1 >= n - n/s + (n-s)/2,       2<=s<=n.

The right side is strictly concave, equals n-1 at s=2 and s=n, and is larger strictly inside. Thus s=2 or s=n, with equality in the tail bound.

If s=2, the two zero residuals are exactly the last two positions and their entries are n-2,n-1. Call this the short-tail type.

If s=n, then a_1=0. In the proof of the tail bound the two constant lower blocks have lengths t_1,t_2>0 summing to n, and contribute t_1 t_2>=n-1 to the row sum. Equality forces t_1=1 or n-1 and all entries attain those block lower values. Hence the row is one of two long-tail types:

    Z: one entry 0, all other entries 1;
    S: one entry n-1, all other entries 0.

Call the unique zero column of Z or the unique nonzero column of S its distinguished column. In Z the two zero-residual positions are the distinguished zero first and any chosen one-valued cell second (ties). In S they are any chosen zero-valued cell first and the distinguished high cell last.

## 3. Short tails cannot occur

Suppose row A is short-tail, and choose it first and any row H second. Let X be the columns of the last two cells of A. The original block-order obstruction cost is exactly two, at these two A cells.

Change the vertex order to

    first n-2 cells of A; entire H; last two cells of A; all remaining rows.

The two moved A cells each gain an earlier neighbor, reducing total cost by two. The matching cells of H lose an earlier neighbor, increasing cost by one only if their old residual is nonnegative, i.e. a zero residual (H has T=0). To prevent the rank bound dropping below one, both cells of H in X must have zero residuals for every permissible tie order.

If H is type Z or S, we can choose its tied zero-residual cell so at least one of the two columns in X is not a zero-residual cell, since n>=3. This contradicts rank>=1. Thus every other row H must be short-tail as well, with its last two cells in exactly X.

This is incompatible with the coupled energy inequality. For a single-row set U write

    sigma(U)= (1/2)<1_U,LP1_U> - <PD,1_U> >=0.

Minimality of Phi for firing U union V in two distinct rows gives

    sigma(U)+sigma(V) >= |col(U) intersect col(V)| - |U||V|/n,

as proved in [the square rank-four closure](square-closure-agent8.md), Section 3 (the off-diagonal row block of LP is -I+J/n). Take U and V the respective last two cells of A,H. Both attain the tail upper bound and hence sigma(U)=sigma(V)=0; their column sets are the same X. The right side is 2-4/n>0 for n>=3, contradiction.

Therefore all rows are Z or S.

## 4. If any stack row occurs, all distinguished columns coincide

Suppose row H is type S with distinguished high column y. Let any other row A be first, H second. If A's distinguished column x differs from y, choose A's two positive-residual positions to be x and some column z distinct from x,y, using the ties of Z or S. Both are then among H's n-1 zero-valued cells.

Move the entire zero-valued prefix of H before the entire row A, leaving H's high last cell after A. Relative to the block order, each A positive cell gains one earlier vertical neighbor and loses its unit cost. Among the moved H cells only its first zero residual has former residual zero (T_H=0), so the total increase in H cost is only one. All other costs are unchanged. The new total is at most one, contradicting rank>=1.

Thus every other row has the same distinguished column y. If all rows are S, the divisor is the column-uniform stack, equivalent to J-C_y by lifting the complete-graph firing. If all rows are Z, analyze them in Section 5. Otherwise let k be the number of S rows, 1<=k<n.

If k>=2, the divisor has rank zero. Start Dhar burning at any zero cell outside column y in an S row. All its row's zero cells burn, then the outside-y zero cells of every S row burn through column adjacency. Every outside-y cell of a Z row has one chip and at least k>=2 burned vertical neighbors, so burns. Every Z zero in column y now burns. Finally every S high cell has n-1 burned horizontal neighbors and at least one burned vertical Z neighbor, strictly more than its n-1 chips; all burn. The target zero was inaccessible.

If k=1, let i be the unique S row. The divisor is precisely

    J-R_i-C_y+n delta_(i,y).

It has rank at least one, as seen by two legal firings. To cover any zero cell of row i outside column y, fire the complement of the set of all these n-1 cells: the corner high has n-1 outgoing edges, each Z outside-y cell has one, and all other fired cells have none. This is legal and each target cell receives n chips. To cover any zero cell of column y outside row i, instead fire the complement of those n-1 cells, legal by the transposed argument. Every other cell already has a chip. These are exactly the cross pencils.

## 5. All-Z rows

In this case D is the all-one divisor minus a set of n zero cells, one in each row. If their columns are all distinct, the zero set is independent. For any missing vertex, its complement can legally fire, since every neighbor has a chip, giving rank>=1. These are the matching complements.

If all zero cells lie in the same column, this is a column pencil, rank>=1 by the uniform lift.

Otherwise some column y contains at least two zero cells, and some zero lies outside it. Start Dhar burning at one of the repeated-column zeros. The second burns, and then every other cell of column y has at least two burned neighbors but at most one chip, hence burns. The outside-y zero in its row now burns as well (adjacent to the burned cell of column y). The remainder of that row sees at least two burned row neighbors, so burns. Every remaining cell has a burned neighbor in its row from column y and in its column from the fully burned row, hence burns. This proves that the target zero is inaccessible, contradiction. Therefore all-Z patterns giving rank one are exactly column pencils and matching complements.

## 6. The uniform base classes

For completeness the degree-(n-1) rank-one classes of K_n are exactly J_base-delta_i for n>=3. Here is a short proof consistent with the normalizations above. In any class choose a sorted equivalent q of range <=n-1: minimize its squared norm to get range <=n (principal transfers of n between two coordinates), and if range n, fire each original maximum vertex once to obtain range <=n-1. Put y_i=q_i-(i-1). Its cyclic descents have size at most one, so its decreasing rearrangement has gaps 0 or1. Adding i-1 produces a nondecreasing sequence of sum n-1, whose prefixes are bounded by those of the balanced vector (0,1,...,1). In particular max y<=0. The complete-graph acyclic order gives rank+1<=sum_i(y_i+1)_+, so rank>=1 requires at least two zero y's.

The total sum of the y's is -(n-2)(n-1)/2. With at least two zeros and consecutive gaps at most one in the decreasing rearrangement, this is the smallest possible sum, forcing exactly two zeros and the other values -1,-2,...,-(n-2), each once. In their cyclic positional order, a descent from a zero to the minimum must visit all these unique negative values consecutively; the remaining zero completes the cycle. Thus the cyclic sequence is a rotation of (0,0,-1,...,-(n-2)). Firing the last vertex and moving it to first preserves the residual value of every vertex (the fired entry loses n-1, its position decreases n-1; others gain one and shift by one). Repeat until the residuals have the displayed order. The resulting divisor is (0,1,...,1), i.e. J_base-delta_i at some label. These n classes are distinct for n>=3 because degree-one effective divisors at distinct vertices of K_n cannot be equivalent: a nonconstant firing would require a legal maximum-level cut of size at least n-1>=2.

Their uniform lifts are exactly the row pencils; the same reasoning applies to columns. All are rank one, not higher, because any higher rank at the minimum degree would give a rank-one divisor of smaller degree upon subtracting one chip.

## 7. Distinctness and class count

On the square the Laplacian is

    (L f)_(i,j)=2n f_(i,j)-sum_l f_(i,l)-sum_k f_(k,j).

Thus every mixed rectangle difference

    D_(i,j)-D_(i,j')-D_(i',j)+D_(i',j')

is invariant modulo 2n under linear equivalence. Row and column lifts have mixed differences zero. A cross divisor differs from an additive row-plus-column array by n delta_(i,j), giving mixed difference ±n on a rectangle containing its corner. Different corners can be distinguished by a rectangle containing exactly one of them for n>=3. A matching complement has mixed differences in [-2,2], with some nonzero (an additive array with all row and column sums n-1 would be constant, whereas the matching complement is not). Thus the three types (additive, matching, cross) are mutually inequivalent. For two matching complements the difference has mixed differences in [-4,4]; since 2n>=6, equivalence forces them actually zero. Their difference would then be additive with zero row and column sums, hence zero, so the permutations are identical.

Within each lift direction, injectivity follows from the linear-threshold theorem. Row and column pencils are not equivalent to each other: if their additive difference is principal, the firing vector has zero interaction component (the interaction eigenvalue is 2n), and hence is an integer sum r_i+s_j of a row and a column vector. Its Laplacian differences across two rows are multiples of n, whereas a row pencil differs by one between its omitted row and another row, independently of the column pencil. Contradiction.

Therefore the families are pairwise distinct and exhaust all minimum classes; their count is n+n+n!+n^2.

## 8. Computational corroboration and status

An independent exhaustive enumeration of all effective degree-six divisors on K_3 square K_3 (binom(14,8)=3003), using exact Dhar reduction at each of the nine target vertices and class deduplication at a fixed root, found exactly 21 minimum classes. The four families above give exactly 21 distinct reduced representatives and match the enumeration with zero missing or invalid classes. This is corroboration only; the proof above is analytic for all n.

The numerical square gonality was known to Speeter; the new result is the complete class classification. It includes non-lift classes that would be missed by extending the long-factor bijection to the square without exception. Independent literature comparison and mathematical review remain necessary. No verified-original-problem count increment is claimed.
