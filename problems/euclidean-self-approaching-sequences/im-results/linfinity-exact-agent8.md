# Exact self-approaching sequence length in the maximum norm

**Candidate complete theorem for the maximum-norm variant:** If L_infty(d) is the maximum length of a weak self-approaching sequence (SAS) of distinct points in (R^d, ||.||_infty), then

    L_infty(d) = 2^(d+1) - 1.

For strict SASs the exact maximum is 2^d+1. Both statements are unconditional and have elementary proofs. This is a new exact result for the normed-space extension of Conroy, Daneshvaramoli, Musco, Musco and Spalding-Jamieson, arXiv:2611.32667v1 (24 Nov 2026), Section 1.1.1 and Theorem 4. Their construction gives 2^d strict points (and can immediately append the origin); the source's stated exact-length Question 2 concerns the Euclidean metric, not this extension. No original-question verified-count increment is claimed.

An SAS means that for every triple i<j<k, the distances satisfy d(x_i,x_j)>=d(x_i,x_k)>=d(x_j,x_k). The condition is equivalent to requiring that for every i<j and k different from i, d(x_k,x_i)>=d(x_k,x_j). Strict means that the latter inequality is strict. We prove the weak result first.

## 1. Upper bound: the last nonzero coordinate clock

Translate the final point x_n to the origin and write r_i=||x_i||_infty. Then r_i>=r_j for i<j, and d(x_i,x_j)>=r_i for i<j (including j=n by equality). For each coordinate p which is not identically zero, let t_p be the index of its last nonzero entry. Reflect the coordinate if necessary so that x_(t_p)[p]>0. These independent coordinate reflections are isometries of the maximum norm. An identically zero coordinate has t_p=0.

Assign to each point its binary label c_i in {-,+}^d by putting c_i[p]=+ if x_i[p]>0 and c_i[p]=- otherwise (including zero). We claim:

**Clock lemma.** If i<j and c_i=c_j, then some coordinate p has i<t_p<j.

To prove this, equality of the labels means that in every coordinate both entries are positive or both entries are nonpositive. Therefore |x_i[p]-x_j[p]|<=r_i for every p, and d(x_i,x_j)<=r_i. The reverse inequality follows from the SAS property, so equality holds. In a coordinate attaining r_i, the two entries have compatible signs and absolute values at most r_i, hence one entry is zero and the other has absolute value r_i. Equality of binary labels forces the nonzero entry to be negative.

If the later point has x_j[p]=-r_i and the earlier point x_i[p]=0, then t_p>j since the last nonzero entry is positive. Consequently d(x_j,x_(t_p))>=r_i+x_(t_p)[p]>r_i=d(x_j,x_i), contradicting the SAS comparison with base point x_j and comparison indices i<t_p. Thus x_i[p]=-r_i and x_j[p]=0. Since the final nonzero entry is positive, t_p>i. If t_p>j, then d(x_i,x_(t_p))>r_i=d(x_i,x_j), contradicting the SAS comparison with base point x_i and indices j<t_p. Also t_p cannot equal j, whose entry is zero. Hence i<t_p<j, proving the lemma.

Now sort the distinct positive clock indices. Partition the sequence into intervals ending at each successive clock, followed by the final interval after the last clock; clocks at the same index are processed simultaneously. No clock index lies strictly between two indices in the same interval. Hence binary labels are distinct within every interval by the clock lemma.

If h coordinates have already expired before an interval, every point in that interval has zero entries in these h coordinates, so their binary labels are fixed negative. There are at most 2^(d-h) labels available. At each successive interval at least one additional coordinate expires. Identically zero coordinates are already expired at time zero. Thus, summing over the intervals,

    n <= 2^d + 2^(d-1) + ... + 2 + 1 = 2^(d+1)-1.

This proves the upper bound without assuming strict decrease in radii, generic positions, or unique clocks. In fact if the number of coordinates that are ever nonzero is e, the same argument gives the sharper 2^(e+1)-1.

## 2. Matching recursive construction

In dimension zero, use the singleton origin, which has length one. Suppose an SAS Y of length 2^d-1 in R^(d-1) has been constructed with final point zero. Rescale Y so that every point has maximum norm at most 1/4. Embed Y into R^d by appending coordinate zero.

Prepend two blocks, each of 2^(d-1) points:

    A = { (u,-4) : u in {-5/2,5/2}^(d-1) },
    B = { (v, 1) : v in {-3/4,3/4}^(d-1) }.

Order the points within either block arbitrarily, and concatenate A, B, Y. Distances within A between distinct points are 5; within B they are 3/2; between A and B they are 5; between A and Y they are 4; between B and Y they are 1; within Y they are at most 1/2. The assertions involving A or B follow by taking the maximum over the last-coordinate difference and the other coordinate differences; e.g., between B and Y the latter are at most 3/4+1/4=1. These six distance classes are monotone in the required order, so every triple involving either A or B satisfies the SAS inequalities. Triples wholly in Y satisfy them inductively. Distinctness follows from the last coordinates and distinctness within blocks.

The new length is 2^(d-1)+2^(d-1)+(2^d-1)=2^(d+1)-1. This yields the claimed weak optimum in every dimension, with rational coordinates and an explicit construction.

## 3. Strict version

For a strict SAS with last point zero, each pair of earlier points i<j<n satisfies d(x_i,x_j)>r_i>=r_j. If two such points have the same binary labels as above, all coordinate differences have absolute value at most r_i, contradiction. Thus the n-1 nonzero points occupy distinct binary labels and n<=2^d+1.

Conversely, take all 2^d corners of the binary sign cube {-1,1}^d, scale the i-th corner by r_i>0 with r_i strictly decreasing, and append zero. For distinct corners, their distance is r_i+r_j, since they differ in sign on some coordinate; to zero the distance is r_i. These distances satisfy all strict triple inequalities. This achieves 2^d+1.

## 4. Consequences and status

The weak and strict extrema differ exponentially by a factor approaching two; equality and zero coordinates are essential in the weak construction. Since reversed IDs on any weak SAS make each Voronoi split have one singleton side, the weak construction gives alpha_infty(d)<=1/(2^(d+1)-1). The source's metric-space Theorem 2 gives the lower bound 1/(4(2^(d+1)-1)) from our exact length, though stronger elementary Voronoi bounds may be possible. We do not claim the exact Voronoi fraction for d>=2 in this norm.

This theorem settles the exact length for the maximum-norm variant, not the original general-dimensional Euclidean Question 2. A scoped search found the November source's exponential construction and no prior exact weak maximum-norm length theorem; independent review and comprehensive novelty assessment remain pending. The clock lemma is the main new argument.
