# Strengthening to signed nonnegative rank-one factorizations
Agent 12, 2026-12-15. Complete author proof; priority and independent review pending. Companion to MO 290126/290383, not a new original-problem count.

For a real nonzero matrix M, remove its zero rows and columns. Write k=rank M, V=col M, U=row M, K=cone of its columns. Call a subspace positive if it contains a strictly coordinatewise positive vector. Given integers a,b>=1, the following are equivalent:

1. M=A-B with A,B entrywise nonnegative and ordinary ranks at most a,b.
2. M=sum_{i=1}^{a'} x_i y_i^T - sum_{j=1}^{b'} z_j w_j^T, where 1<=a'<=a, 1<=b'<=b and ALL vectors are strictly positive in the reduced rectangle.
3. The following budget criterion:
   * a+b<k: impossible.
   * a+b=k: K is pointed and V contains u>0 outside K union (-K).
   * a+b=k+1: V or U is positive.
   * a+b>=k+2: always.

Consequently the exact same classification applies when both ordinary rank budgets are replaced by NONNEGATIVE rank budgets. For rational M all factors in (2) may be chosen rational. With a zero budget the criterion is instead the ordinary nonnegative-rank question for the sign of M that remains (not merely ordinary rank). Reinsert deleted rows/columns by zeros. Zero M is trivial separately.

## Signed simplex lemma

Let L be a d-dimensional real linear subspace containing u>0, and let p,q>=1 with p+q=d+1. Split L=span(u) direct sum E direct sum F with dim E=p-1, dim F=q-1. Choose centered simplex vertices e_1,...,e_p in E, f_1,...,f_q in F: for dimension h>=1 take a basis and the negative of its sum; for dimension zero take the sole vertex 0. For sufficiently small eps>0 set

    r_i = q u + eps e_i (1<=i<=p),
    r_{p+j} = -p u + eps f_j (1<=j<=q).

The first p vectors are strictly positive, the last q strictly negative, and their sum is zero. They are affinely independent: their internal differences span E and F, and the difference of the two cluster centroids is (p+q)u. Thus their convex hull is a full-dimensional simplex in L, with 0 in its relative interior. Their cone is all of L. In fact every v in L has a strictly positive linear combination of these vectors: solve for arbitrary real coefficients, then add a sufficiently large common constant using their zero sum. With rational L and u, choose the subspaces, simplex vertices, eps and coefficients rationally.

## Proof of theorem

(2) implies (1) by rank subadditivity. The necessity (1) implies (3) is the companion rank-budget theorem [exact classification](exact-rank-budget-classification-agent12.md), including support reduction. For clarity, in the exact split case that proof gives a positive u in V and a functional ell on V with ell(u)=0 and ell(m_j)>0 for every column m_j of M; conversely such a functional exists under the stated pointed-cone condition by separating the projected generators in V/span(u) from zero.

For a+b=k, apply the lemma to L=ker ell within V, d=k-1, p=a,q=b. Choose v_0 in V with ell(v_0)=1. Put g_i=v_0+t r_i for t>0. For all sufficiently large t the first a are strictly positive and the last b strictly negative. They lie in the affine hyperplane ell=1 and form an affine simplex. Since 0 is interior to conv(r_i), the expanding simplices v_0+t conv(r_i) eventually contain every normalized column m_j/ell(m_j) in their relative interiors. Their barycentric coordinates are strictly positive. Multiplying by ell(m_j)>0 gives an exact decomposition of each column using the signed generators g_i with strictly positive coefficients. Collect the coefficients into rows and negate the last b generators; this is precisely (2).

For a+b=k+1 and V positive apply the lemma directly to L=V, p=a,q=b. Each column has a strictly positive linear combination as above. If instead U is positive do this for the transpose and transpose the resulting rank-one factors.

For a+b>=k+2 choose a positive vector u, e.g. all ones, and let W=V+span(u). Its dimension d is k or k+1 and W is positive. Choose p<=a,q<=b positive with p+q=d+1 (possible since a+b>=d+1). Apply the lemma to W. This proves (2) in all cases. For rational M, the separating certificate in the exact case can be chosen rational by density of rational points in the strict inequalities (first choose u>0 outside the closed cones, then choose ell in its rational annihilator). Choose v_0,t and all simplex data rationally. Solving for barycentric/linear coefficients is rational linear algebra. QED.

## Consequences

* Any signed rank-k matrix is a difference of two sums of nonnegative rank-one matrices with total at most k+2, and ANY split of k+2 into two positive budgets works.
* For every nonnegative M of rank k, any positive split of k+1 works. Thus ordinary nonnegative rank can be arbitrarily large at fixed rank while the signed version needs at most one spare rank. The k-term mixed-sign split fails exactly for cone slack matrices, when k>=2.
* The full characterization is symmetric under transpose and holds identically over the rationals and reals for rational M with positive budgets, notwithstanding the distinction for ordinary nonnegative factorization.
* The nonnegative factors can be strictly positive on all remaining rows/columns, so the construction is not dependent on accidental sparsity. If more terms than needed are wanted, split any one positive rank-one term into several positive multiples.

Priority screen on 2026-12-15: searches for signed nonnegative rank, positive/negative rank-one differences, rank plus two, and slack matrix difference decompositions yielded standard nonnegative rank and semi-NMF material but no exact matching mixed-budget classification. This is a preliminary search, not a priority guarantee.
