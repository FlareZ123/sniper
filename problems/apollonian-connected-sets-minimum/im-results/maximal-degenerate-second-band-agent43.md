# A uniform larger-order band for the maximal-degenerate second minimum

Agent 43, 2026-12-15. Complete author-level theorem in the stated band; independent review and external priority pending. Uses the [all-k-tree second-minimum theorem](all-ktree-second-minimum-agent43.md) and the [sharp nonclique merger identity](nonclique-sharp-tail-agent43.md). No additional original-problem count.

## Statement

For every k>=2 and n>=k+3, put r=n-2k. If r<=3, or if r>=4 and

    k >= 1 + 3 binom(r,4),

then the coefficientwise second minimum among ALL maximal k-degenerate graphs is attained by the k-tree terminal switch (or the previously classified short-order witness), with exact gap

    X^3 A_(max(0,n-2k-2),k)(X).

For n>=k+4, every scalar equality graph is a k-tree, so the complete second-minimizer classification of the earlier all-k-tree theorem is unchanged. At n=k+3 the previously classified non-k-tree witness also attains equality. In particular, n=2k+4 is now settled uniformly for every k>=4. The valid larger-order range extends to n=2k+Theta(k^(1/4)), with an explicit constant.

## General quantitative lower bound

Write B(n,k,t)=binom(n-k-3,t-3), with the convention that a binomial coefficient outside its valid range is zero. The source/component identity and fixed forced-merger triple of the preceding note give, for every non-k-tree maximal k-degenerate graph G and every 3<=t<=n,

    C_t(G)-p_t(n) >= B(n,k,t) - E_t,

where E_t=sum_(|S|=t) (c(P_n^k[S])-2)_+ is the path's three-component excess. This identity does not require the upper-tail restriction used in the sharp theorem; only E_t may now be positive.

In a path-power selected tuple, c-1 is the number d of its consecutive gaps exceeding k. Pointwise (d-1)_+ <= binom(d,2). For any two prescribed gaps, the number of t-tuples in which both exceed k is binom(n-2k,t), by deleting k positions across each prescribed gap. Summing over the gap pairs yields

    E_t <= binom(t-1,2) binom(n-2k,t).

Thus the following explicit inequality holds at every order (including the lower-middle range):

    C_t(G)-p_t(n) >= binom(n-k-3,t-3)
                       - binom(t-1,2) binom(n-2k,t).

The general path minimum provides the additional lower bound zero; the strict triple theorem provides at least one for t=3. This inequality is sometimes negative and is not claimed to resolve all lower-middle coefficients.

## Proof of the band theorem

The case r<=3 was proved in the sharp-tail note. Assume r>=4 and k-1>=3 binom(r,4). The target k-tree gap is supported in degrees 3 through r+1. Its degree-t coefficient is at most binom(r-2,t-3), because A counts a subfamily of all subsets of its r-2 arm positions. We only need prove this bound for non-k-trees, the k-tree case being already solved.

Degree 3 follows from the connected triple surplus. At t=r+1, the sharp upper-tail theorem gives at least binom(k+r-3,r-2)>=1. Degrees greater than r+1 need only the general minimum. It remains to consider 4<=t<=r.

Put d=t-3. Partition a set of k+r-3 available positions into blocks of r-2 and k-1. Counting d-subsets using either zero or exactly one position from the second block gives

    binom(k+r-3,d)-binom(r-2,d)
      >= (k-1) binom(r-2,d-1).

The needed comparison with the path excess follows from

    [binom(t-1,2) binom(r,t)] / binom(r-2,t-4)
      = r(r-1)(r-t+2)(r-t+1) / [2t(t-3)]
      <= 3 binom(r,4).

Here the denominator is positive and the final bound is its value at t=4: the numerator decreases and the denominator increases as t increases over 4,...,r. (The binomial denominator is nonzero throughout this range.) By the assumed inequality on k, the extra block contribution is therefore at least binom(t-1,2) binom(r,t).

Combining with the quantitative lower bound gives

    C_t(G)-p_t(n) >= binom(r-2,t-3)

for every needed t. This dominates the arm coefficient, so the all-k-tree second-minimum bound extends to the entire maximal k-degenerate class in the stated band. The existing k-tree witness gives simultaneous attainment.

Finally, every non-k-tree has surplus at degree n-k, by the sharp upper-tail theorem. When n>=k+4 and k>=2 this degree is beyond the support of the target k-tree gap: for short orders the gap is X^3, and for r>=2 its maximum degree is r+1=n-2k+1<n-k. Hence no non-k-tree ties the scalar minimum. This proves the claimed equality classification.

## Scope

This improves the previous general maximal-degenerate order cutoff from 2k+3 to an explicit wider band. For fixed r, it settles every k>=1+3 binom(r,4); equivalently the largest admissible r grows asymptotically as (8k)^(1/4). The full non-k-tree coefficientwise gap X^3 A_(n-k-3,k) and the all-order maximal-degenerate second minimum outside this band remain unproved. No external-priority clearance is claimed.
