# Agent 15: coprime truncated binomials and two-stem forest reconstruction

December 15, 2026. **Author-level all-order partial results for Conjecture 6.13.** They do not prove the conjecture for arbitrary forests or assume truncated-binomial irreducibility. The common-root lemma below appears in a reported 2026 result (see priority note); the forest reconstruction application is the contribution here.

## 1. Statement

Let T(s,r) consist of a stem of s vertices (including the branching vertex), followed by r leaves, with s,r >= 2. Its record-count PGF is

    P_(s,r)(t) = r!/(s+r)! (t)_s U_(s,r)(t),
    U_(s,r)(t) = sum_{j=0}^r binom(s+r-j-1,s-1)t^j,

where (t)_s=t(t+1)...(t+s-1); see Agent80 and [Agent139](stemmed-star-factor-and-log-reconstruction-agent139.md).

For fixed distinct stem lengths 2 <= s1 < s2, the ordinary PGF distinguishes all forests consisting of arbitrary paths, ordinary rooted stars, and T(s,r) satisfying any of these conditions:

* s in {s1,s2}, with all leaf counts r >= s2. Both stems may occur at every leaf count, with no spacing restriction.
* s in {s1,s2}, with arbitrary r >= 2, provided every allowed T(s,r) on at least one of the two stems has U_(s,r) free of negative integer roots. This includes s1=2 with no restrictions, or the case that one stem is restricted to even r.
* Just a single fixed stem s >= 2 and arbitrary r >= 2 (no lower bound r >= s).

In addition, for arbitrarily many allowed stem lengths 2 <= s <= S and leaf counts R <= r <= U with R >= S, it suffices that

    k(U+S) < (k+1)(R+1),   for k=1,...,S-2.

There are no restrictions on component multiplicities or total forest order.

## 2. A coprimality region

Write

    H_(d,a)(x) = sum_{j=0}^d binom(a+j,j)x^j

for a>=1,d>=1, so that H_(r,s-1)=x^r U_(s,r)(1/x).

**Lemma.** For d<=e and a>=b>=1, H_(d,a) and H_(e,b) are relatively prime unless the two parameter pairs are identical.

We use two elementary facts. First, for a positive-coefficient polynomial f=sum c_j x^j, every root satisfies

    min_j c_j/c_(j+1) <= |x| <= max_j c_j/c_(j+1).

This is the Enestrom-Kakeya bound: after rescaling by the largest coefficient ratio, the coefficients become nondecreasing; multiplication by (1-x) and the triangle inequality exclude |x|>1. Applying the upper bound to the reverse polynomial gives the lower bound. Second, convolution of two nonnegative log-concave sequences with interval support is log-concave. Indeed their Toeplitz matrices M_ij=c_(j-i) have nonnegative 2-by-2 minors by monotonicity of consecutive ratios, with zero boundary entries handled by interval support. Matrix multiplication corresponds to convolution, and Cauchy-Binet for 2-by-2 minors proves the assertion (the sums are finite).

The adjacent coefficient ratios of H_(d,a) are j/(a+j), j=1,...,d, strictly increasing. Thus its roots have modulus at most d/(a+d).

If a=b and e>d, subtract H_(d,a) from H_(e,a). The difference is x^(d+1) times a positive-coefficient tail, whose nonzero roots have modulus strictly greater than d/(a+d) by the lower bound (a constant tail has no roots). A common root, which cannot be zero, is impossible.

If a>b, form the product

    G = H_(e,b) H_(d,a-b-1).

The notation permits a-b-1=0, when the second factor has all coefficients one. Both factors are log-concave, hence so is their product. The coefficients of G through degree d coincide with H_(d,a), by multiplying the formal series (1-x)^(-b-1) and (1-x)^(-(a-b)). Also G_(d+1)<=binom(a+d+1,d+1), since truncation can only remove positive terms. Its coefficient sequence has positive entries through degree e+d and nondecreasing consecutive ratios. Consequently every root of the positive tail

    (G-H_(d,a))/x^(d+1)

has modulus at least (d+1)/(a+d+1)>d/(a+d) if its degree is positive; otherwise it has no roots. Any common root would be a root of this tail, a contradiction. This proves the lemma including d=e.

In particular, polynomials from a fixed stem and different leaf counts are pairwise coprime, and two distinct stemmed stars can share a residual root only if **both** their stem lengths and leaf counts increase in the same direction.

Priority: Filaseta-Kumchev-Pasechnik, *On the irreducibility of a truncated binomial expansion*, Rocky Mountain J. Math. 37 (2007), 455-464, DOI 10.1216/rmjm/1181068761, report Scherbak's resolution of the fixed-total common-root question. The [MathDB entry](https://mathdb.com/p/378626/common-root-conjecture-for-truncated-binomials) reports a broader 2026 theorem by Peikai Qi, *Partial Results on Common Roots of Positive Derivatives of Geometric Sums*, with d<e,a>=b. I have not independently obtained that paper. The lemma is given with its own proof, not claimed as a new common-root theorem. The reconstruction consequences below use it and do not depend on the priority report.

## 3. Formal logarithms and the two-stem result

The Enestrom bound and the strict equality case give 1<|t|<s for every root of U_(s,r) when s,r>=2 (the strict upper bound follows because after scaling by s the positive coefficients are nondecreasing, with two successive strict differences before the last equality; equality in the triangle inequality forces the positive real point, which is not a root). Thus residual roots do not coincide with cyclotomic roots. Ordinary stars of order >=3 can be extracted from their cyclotomic factors by descending largest order, as in Agent139, and paths of length >s2 can then be removed by descending largest negative integer root.

Suppose two forests have the same PGF, normalize to monic polynomials and let z_(s,r) be the signed differences of stemmed-star multiplicities. Reversing the remaining equality gives

    prod H_(r,s-1)(x)^z_(s,r) prod_{j=1}^{S-1}(1+jx)^e_j = 1,

where S=s2, and factors t^k disappear under reversal. All products have finite support. Because each r>=S, the first S coefficients of log H are s/k in degree k=1,...,S. Taking formal logs gives

    W - sum_j e_j (-j)^k = 0,   k=1,...,S,
    W=sum s z_(s,r).

This is a nonsingular Vandermonde system at the distinct nonzero nodes 1,-1,...,-(S-1), with each column multiplied by its node. Hence W=0, e_j=0, and a relation only among residual H remains.

Let r0 be the smallest leaf count with nonzero z. If a larger-stem polynomial at r0 were active, all other active polys would be coprime to it: those on its own stem by the lemma, and the smaller-stem polys, whose leaf counts are >=r0, by the opposite-order part of the lemma. Its multiplicity must be zero. Thus at r0 exactly one active polynomial occurs, from s1. But

    log H_(r,s-1)(x) = -s log(1-x) - binom(s+r,r+1)x^(r+1) + O(x^(r+2)).

This follows by comparing the first omitted coefficient of the binomial series and taking logs. The relation with W=0 in degree r0+1 now has precisely one nonzero term, a contradiction. All stemmed-star multiplicities agree. The remaining factors determine the paths by descending largest root, including the root zero for the final singletons.

## 4. Removing the lower leaf bound on a pair of stems

Here the factor-sharing graph, rather than a bounded Vandermonde argument, isolates all path-root interference.

For clarity, the following integral identity proves that H_(r,s-1) has no real roots if r is even, and at most one if r is odd:

    (1-x)^s H_(r,s-1)(x)
      = C int_x^1 u^r(1-u)^(s-1)du,
    C=(r+s)!/(r!(s-1)!).

It follows by differentiating: the derivative on both sides is -C x^r(1-x)^(s-1), and both vanish at x=1. For x<0 the integral is positive when r is even, and strictly increasing as a function of x when r is odd. There are no nonnegative roots by positive coefficients. In fact every complex root is simple: the same derivative identity evaluated at a root other than 0 or 1 has nonzero right side. Thus each degree >=2 residual has a nonreal root and at most one integer-path factor (1+jx) with j a positive integer.

Discard ordinary stars by cyclotomic factors as before. Consider the finite support of a purported nontrivial multiplicative relation among stemmed stars and paths, and join two active residual polynomials by an edge for each shared monic irreducible factor other than path factors (1+jx). Each such factor occurs in at most one residual polynomial on each stem, by the lemma. It must occur on both stems, and simplicity implies the two signed multiplicities are opposite and equal in absolute value. Every active vertex has at least one edge, since it has a nonreal root. In each connected component the signed multiplicities are one common nonzero integer on the smaller stem and its negative on the larger stem.

Normalize all residuals to constant 1. For any one connected component, product of all smaller-stem H equals product of all larger-stem H, except for a product of integer-path factors. This follows by matching all the nonpath irreducible factors, each once. Denote by W the difference of the sums of stem lengths in these two products and by e_j the integer-path exponents needed to make their ratio equal one. Since every degree is at least 2, comparing degrees 1 and 2 of the formal logarithm gives

    W + sum_j j e_j = 0,
    W - sum_j j^2 e_j = 0,
    sum_j j(j+1)e_j = 0.

If all polynomials on at least one stem are free of integer-path roots, all e_j have one sign. Thus every e_j is zero and W=0. We now have a relation only among H, and exactly the minimum-leaf-count argument of Section 3 (which only needs r>=2 once W=0) contradicts it.

For s1=2, the strict upper root bound |t|<2 and lower bound |t|>1 exclude all integer roots. The even-r case follows directly from the integral. For a single fixed stem, pairwise coprimality alone already gives each residual a private nonreal factor, without any leaf-count restriction. This proves all of the stated versions.

## 5. A dense window for many stem lengths

Take 2<=s<=S and R<=r<=U, R>=S. The same formal-log argument through degree S eliminates all path exponents and yields W=0. Use the exact tail identity

    (1-x)^s H_(r,s-1)(x)=1-F_(s,r)(x),
    F_(s,r)=x^(r+1) sum_{i=0}^{s-1} binom(r+i,i)(1-x)^i,

proved by Agent139 or by differentiating both sides. A residual relation is now sum z log(1-F)=0. All F have lowest degree >=R+1 and highest degree <=U+S. The hypothesis k(U+S)<(k+1)(R+1) for k=1,...,S-2 separates the degree supports of the first S-1 powers F^k, with no contamination from higher powers in their relevant lowest-degree terms. More explicitly, for k=1,...,S-1 the coefficient at degree k(r0+1), where r0 is the least active r, cannot receive a contribution from a smaller power because (k-1)(U+S)<k(R+1)<=k(r0+1), nor from a larger power because its least active degree is (k+1)(r0+1). Hence

    sum_{s=2}^S z_(s,r0) binom(s+r0,r0+1)^k = 0,   k=1,...,S-1.

These positive binomial values are strictly increasing in s. Their powers form a nonsingular Vandermonde system, so every z_(s,r0)=0, contradicting minimality. This gives another unbounded family allowing all stems at every leaf count in a sufficiently narrow dense multiplicative window. The displayed condition is sufficient, not necessary.

## Scope

All these results concern ordinary record-count reconstruction within the specified forest families. They do not establish injectivity against arbitrary other forests outside those families. The general simultaneous-increase common-root region and arbitrary stem/leaf families remain open here. Independent proof review and scoped priority review pending.
