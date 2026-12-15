# Agent 15: exact rational-root exclusion for all leaf counts at bounded stems

December 15, 2026. **Author-level finite parameter certificate with an unbounded leaf parameter.** This strengthens the two-stem reconstruction theorem in [two-stem-coprimality-agent15.md](two-stem-coprimality-agent15.md), not the unrestricted Conjecture 6.13.

## Theorem

For every integer 2<=s<=1000 and every integer r>=2, the monic residual polynomial

    U_(s,r)(t)=sum_{k=0}^r binom(s+k-1,k)t^(r-k)

has no rational root. Consequently, for any pair of distinct fixed stems 2<=s1<s2 with s1<=1000 (with no upper bound on s2), the ordinary record-count PGF reconstructs every forest of paths, ordinary rooted stars and arbitrary-leaf-count stemmed stars on these two stems. There is no bound on total forest order or number of components.

## Rigorous stopping rule

By the rational root theorem every rational root of monic integral U is an integer. The strict root annulus 1<|t|<s for r>=2 excludes all integers except -j with 2<=j<s; positive roots are impossible by positive coefficients. Set a=s-1 and

    H_(d,a)(x)=sum_{k=0}^d binom(a+k,k)x^k=x^d U_(s,d)(1/x).

As proved in the two-stem note, its beta-integral identity gives no real roots for even d and exactly one simple negative real root for odd d. Write that root as -z_d, with z_d>0. The Enestrom-Kakeya upper bound is z_d<=d/(a+d). If d is odd then

    H_(d+2,a)(-z_d)
      = binom(a+d+1,d+1) z_d^(d+1)
        [1 - ((a+d+2)/(d+2)) z_d] > 0,

because d/(a+d)<(d+2)/(a+d+2). The unique negative root and positivity at zero imply z_(d+2)>z_d. Thus the modulus of the negative real root of U decreases strictly along odd d.

For each fixed s and 2<=j<s, U_(s,1)(-j)=s-j>0. Its sign at -j is positive when the negative root has modulus >j, zero at equality, and negative when its modulus <j. For odd d sufficiently large it is negative: H_(d,a)(-1/j) converges to (1+1/j)^(-s)>0, and H(-1/j)=(-1/j)^d U(-j). The monotonicity therefore gives exactly one crossing from positive to nonpositive, with at most one possible equality. An exponential search for the first enclosing upper index followed by binary search finds the first nonpositive odd-degree evaluation. This checks every possible odd r>=3, without imposing any finite leaf bound.

## Exact certificate

[stemmed_integer_roots15.py](../sims/stemmed_integer_roots15.py), exact Git blob b7a554f2f10433a5608fd3720faaa975b528fbf0, evaluates each U(-j) with integer Horner arithmetic and exact binomial coefficient recurrence. The search starts from r=1, excludes it from possible counterexamples, and tests the unique crossing as above.

    python3 stemmed_integer_roots15.py --max-stem 1000

Local exact output: 498,501 crossings, zero roots; largest crossing degree 4,269 at s=1000,j=2; elapsed 40.57 seconds. This is exhaustive over all s<=1000 and all r>=2, not just r<=4269: monotonicity and convergence justify each stopping point. No floating-point sign tests are used.

Now apply Section 4 of the two-stem reconstruction proof: if one stem's residuals have no negative integer roots, the factor-sharing graph has a componentwise relation in which all integer-path exponents have one sign; the first two logarithm coefficients force their vanishing. The remaining residual relation is impossible by opposite-order coprimality and the minimal-leaf-count argument. Hence either stem can be the certified one; in particular s1<=1000 suffices even for arbitrarily large s2.

Independent mathematical and scoped priority review pending. This certificate excludes only rational factors, not all higher-degree factorizations, and does not settle the truncated-binomial irreducibility conjecture or reconstruction on arbitrary numbers of stems.
