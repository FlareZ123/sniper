# Independent-column affine-pattern lemma

**Status:** established structural lemma; not a solution of the equal-rank support-partition problem.

## Statement

Let (M) be a matrix of rank (r) over a field (K), and choose (s) linearly independent columns (c_1,ldots,c_s). Partition the rows according to their value pattern on these columns: for (alphain K^s), let
[
S_alpha={i:(M_{i,c_1},ldots,M_{i,c_s})=alpha}.
]
Then every row submatrix (M[S_alpha,:]) has rank at most (r-s+1).

The symmetric statement holds for (s) linearly independent rows: partition the columns by their value patterns on those rows, and every resulting column submatrix has rank at most (r-s+1).

For a binary matrix, any two distinct nonzero columns are linearly independent over every field. Thus the (s=2) case gives a four-way partition of the rows into classes of rank at most (r-1). If three linearly independent binary columns are available, the eight pattern classes each have rank at most (r-2).

## Proof

Let (W=operatorname{Row}(M)), so (dim_K W=r). Each selected column defines a coordinate functional (lambda_j:W	o K). Linear independence of the selected columns is exactly linear independence of (lambda_1,ldots,lambda_s). Hence
[
L=(lambda_1,ldots,lambda_s):W	o K^s
]
is surjective and (ker L) has dimension (r-s).

For each (alphain K^s), the fiber (L^{-1}(alpha)) is either empty or an affine translate (w_0+ker L). Its linear span is contained in (operatorname{span}({w_0}cupker L)), so has dimension at most (r-s+1). Every row in (S_alpha) belongs to this fiber, proving the row-rank bound. The column statement follows by applying the same argument to (M^mathsf{T}).

For the binary (s=2) corollary, if two nonzero binary columns were scalar multiples, evaluating at a row where the first is (1) forces the scalar to be (0) or (1), making the second zero or equal to the first. Thus distinct nonzero binary columns are independent.

## What it does and does not give

This gives a (2^s)-way row partition for (s) independent binary columns, with each class of rank at most (r-s+1), and a dual column partition. It does **not** by itself give a two-way support partition: merging pattern classes can raise their combined row span. In particular, the four classes for (s=2) need not be mergeable into two rank-((r-1)) classes.

A useful next question is whether the actual support pattern inside these affine fibers permits a two-colouring whose two colour matrices both have rank at most (r-1). Any strengthening must explicitly handle the merging obstruction.

## Pattern-union refinement

More generally, for any subset (Psubseteq K^s), let (W_P) be the span of all rows whose selected-column pattern lies in (P). Then
[
dim W_Ple r-s+dimoperatorname{span}_K(P).
]
Indeed, (L(W_P)subseteqoperatorname{span}(P)), while the kernel of (L|_{W_P}) is contained in (ker L), which has dimension (r-s); rank-nullity gives the bound.

Consequently, if the actual pattern set (P) of (s) independent columns can be partitioned as (P=P_1sqcup P_2) with (dimoperatorname{span}(P_i)le s-1) for each (i), then the corresponding two row groups each have rank at most (r-1). This is a sufficient condition for a two-hyperplane row cover. It reduces that particular route to a finite pattern-set problem in (K^s), but does not assert that every pattern set admits such a partition.
