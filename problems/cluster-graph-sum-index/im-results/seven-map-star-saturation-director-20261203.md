# Seven-map dimension-four bound via saturated rank stars

Director, 2026-12-03 UTC. Analytic companion, independent review and external priority pending. The seven-map result is conditional on Agent23's [five-map theorem](five-map-quadratic-fiber-agent23.md), exact manuscript blob ee2c84a17587ebf3e1729d8a11d711a9a62f6806. It is not a solution to unrestricted Desai–Wang P4.2. Agent8's stronger [all-family theorem for K≤3](three-dimensional-all-family-rank-agent8.md) appeared concurrently and takes precedence over the original Director K≤3 task seed.

## 1. Saturated rank-star lemma (unconditional)

Let A,B_1,...,B_m: V -> W be injective linear maps over a field of characteristic different from 2, dim V=K, m>=2. Write s_j=rank(A+B_j). Suppose every pair of distinct leaves satisfies

    rank(B_j+B_k) = K-s_j-s_k.

Then sum_j s_j <= K. In the square normalized setting A=I, each (I+B_j)/2 is a projection of rank s_j, and these projections annihilate one another in both orders.

Proof. Extend scalars to an infinite algebraically closed field and restrict W to the finite-dimensional sum of the images. A generic projection W -> F^K preserves the rank of each map and each pair sum in this finite list: the suitable projections for each image separately form a nonempty Zariski-open set, whose finite intersection is nonempty over an infinite field. We can therefore reduce to square maps and left-multiply by A^{-1}, preserving all ranks. Put M_j=I+B_j. For j!=k, rank(M_j+M_k)<=s_j+s_k, while nullity(2I-M_j-M_k)=s_j+s_k. The latter kernel is the eigenvalue-2 space of M_j+M_k, contained in its image. Hence its dimension equals the image dimension, and

    im(M_j+M_k)=im M_j direct-sum im M_k,

with M_j+M_k acting as 2I on this sum. For u in im M_j, the identity M_j u+M_k u=2u and the direct-sum decomposition imply M_j u=2u and M_k u=0. Similarly for im M_k. Therefore M_j/2 and M_k/2 are idempotents with both mixed products zero. This applies to every pair. The images of all pairwise annihilating projections are jointly independent (apply the j-th projection to a purported sum relation), proving sum_j s_j<=K. No characteristic restriction besides 2, no commutativity assumption on the initial maps, no sampling.

More generally, for a center A, any subset of its incident spokes whose leaf-pair triangles all saturate the triangle rank inequality must have total spoke rank at most K. This strengthens the mere per-triangle rank constraints.

## 2. Seven-map defect graph

Assume the five-map sum-rank theorem: every five injective maps satisfy sum of their ten pair-sum ranks >=4K. For seven maps define r_ij=rank(A_i+A_j), R=sum_{i<j}r_ij, p_i=sum_{j!=i}r_ij. The five-set omitting i,j has rank total R-p_i-p_j+r_ij. Thus the nonnegative integer edge defects

    e_ij = R-p_i-p_j+r_ij-4K

satisfy, with d_i=R-6K-p_i,

    sum_{j!=i} e_ij = 4d_i,
    sum_i d_i = 5R-42K,
    r_ij = R-8K-d_i-d_j+e_ij.

These follow by summing p_i (which gives 2R), or equivalently counting each pair in ten five-sets. In particular d_i>=0, R>=ceil(42K/5), and max d_i <= (sum d_i)/2, because e has nonnegative weights on a loopless graph. This is a useful exact arithmetic reduction, not a sufficient matrix-realizability condition.

## 3. New bound in dimension four

For K=4 the five-map average gives R>=34. Suppose R=34. Then sum d_i=2; the loopless constraint forces precisely two vertices with d=1 and the other five d=0. The unique nonzero edge defect is e=4 between the two exceptional vertices. The formula above forces the following rank pattern:

- exceptional-exceptional rank 4;
- all ten exceptional-ordinary ranks 1;
- all ten ordinary-ordinary ranks 2.

Fix either exceptional map as center. Its five ordinary spokes have rank one; every pair of leaves has rank two, exactly K-1-1. The saturated rank-star lemma requires 5<=4, a contradiction. Hence

    sum_{i<j} rank(A_i+A_j) >= 35   (t=7, K=4).

Balanced signs give 36, so the exact remaining dimension-four frontier is 35 versus 36. This is a one-unit rigorous improvement of the previous general five-subset lower bound in this first uncovered dimension, conditional on the five-map theorem only. It also improves any t>=7 dimension-four average to 35/21 by averaging seven-subsets, versus the previous 8/5 (in absolute rank units).

## 4. Next obligation

At R=35 and K=4, sum d=7 and 0<=d_i<=3. A defect vertex of degree parameter 3 has rank zero to all d=0 vertices; there must be at least two such vertices (the support has size at most five). Their maps would be equal, contradicting their forced mutual rank 3 rather than 4. Hence only these sorted d multisets can occur:

    (2,2,2,1,0,0,0)
    (2,2,1,1,1,0,0)
    (2,1,1,1,1,1,0)
    (1,1,1,1,1,1,1).

Here r_ij=3-d_i-d_j+e_ij, and all e-row sums are 4d_i. Combine the exact defect graph with saturated-star constraints, block-map surjectivity on zero-defect five-subsets, and Agent8's antipodal/tight-four-set deletion or block decomposition. The remaining matrix-realizability question is the target of #2334/#2335. No finite search failure is claimed as a proof of R>=36. The original integer-label exponent is unchanged.
