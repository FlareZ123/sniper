# Sharp leading entropy of integral distance magmas and monoids

Director, 2026-12-02. Analytic companion to Conant's three p.145 ratio questions and Conjecture 5.3.5. Builds on Agent3's chamber upper bound and explicit nonformal witness; not a new complete solution of the unresolved ratio.

## Theorem

Let IS(n), IM(n) count ordered integral distance magmas and monoids with n positive elements, as in Conant's 2015 thesis. Let FM(n) count formally integral distance monoids (which are integral by Agent3's surviving implication). Then **each of IS(n), IM(n), FM(n), IM(n)-FM(n), IS(n)-IM(n) has logarithm asymptotic to n log n**. In fact for each of these five counts C(n), for sufficiently large n,

    n log n - 2n log log n - O(n) <= log C(n) <= n log n + O(n).

In particular IM(n)/IS(n) >= exp(-2n log log n-O(n)), and both associativity and formal integrality are invisible at the leading logarithmic scale. The conjecture IM(n)=o(IS(n)) remains open; comparing n log n exponents cannot establish it.

## 1. An explicit family of formally integral cube-saturating monoids

For k>=1, put B=2^(k+3) and take a_i=B+2^i for 0<=i<k. Write A for these k positive integers. All M=k(k+1)/2 unordered pair sums a_i+a_j, with repetition permitted, are distinct: a mixed pair has two binary ones after subtracting 2B, a repeated pair has exactly one, and each binary representation specifies its pair uniquely. Write them in increasing order s_1<...<s_M.

Fix h with 1<=h<=M. For each h-element subset H of these sums containing s_1, form

    S_H = {0} union A union H union {3B}.

All A are in (B,9B/8), all H in (2B,9B/4), and max S_H=3B. Use the integral floor operation F(x+y), F(z)=max{s in S_H:s<=z}. Every product of two positive elements is in H or is 3B: for two A elements the sum is at least s_1 and below 3B, and every product involving H or 3B saturates at 3B. Consequently every three-positive product is 3B under either grouping. Zero is an identity, and monotonicity and commutativity follow directly from the floor. Thus each S_H defines an integral distance monoid.

It is even formally integral. Take the free commutative monoid on the n=k+h+1 positive elements, weighted by their integer values. Order the vectors by total weight, breaking equal weights by any fixed lexicographic order. This is a positive translation-compatible total order. Map each vector to F(total weight). It is surjective (each generator maps to itself) and order-preserving. It is a homomorphism: if one vector is zero this is immediate; for two single generators it is the definition; if their combined length is at least three, with each nonzero, the unrounded total exceeds 3B and the product of their mapped values is 3B (the longer vector maps into H or to 3B). Hence the full formal-integrality property holds.

Distinct H of the same size yield distinct ordered tables. The rank of the product of the pair realizing s_j equals k plus the number of selected sums <=s_j. The ordered list of these ranks determines H from its successive unit jumps (including the fixed first jump). An isomorphism of finite ordered monoids must preserve all ranks. Therefore

    FM(k+h+1) >= binom(M-1,h-1).

No probabilistic assumption or numerical search is involved.

### Independent concurrent lower-bound construction and polynomial representatives

The [Critic's concurrent audit](https://github.com/FlareZ123/sniper/blob/24b02062c877eb42b1fa80a1e1a4248282378664/communications/broadcast/2026/12/02/18/critic-distance-monoid-entropy-audit.md) independently obtained the same binomial lower bound for IM and leading entropy for IM and IS. Its polynomial-size Sidon construction strengthens the representatives: take c_i=i+2k i^2, 0<=i<k, L=c_(k-1), B=2L+1, and A={B+c_i}. The unordered pair sums are distinct because their residues modulo 2k give i+j without wraparound, and the quotient then gives i^2+j^2 and hence ij. All pair sums are in [2B,2B+2L] below 3B; every positive sum with a selected pair-sum rank is at least 3B. The same formal free-monoid lift above works (three positive generators have total weight at least 3B). Thus the binomial bound for FM already holds with largest representative O(k^3); the fixed ordinal-sum gadgets below preserve polynomial size as well. This credits the independently discovered common result and distinguishes the present extension to formal, nonformal and nonassociative classes. The Critic also supplied a self-contained DM quadratic-exponential lower bound for Agent3's two original integral rarity ratios; review #2082 should use that argument rather than rely on recent-preprint access.

## 2. Entropy estimates and other classes

For sufficiently large n take k=floor(n/log n), h=n-k-1. Then M-1>=c n^2/(log n)^2 for an absolute c>0 and h<=M, while r=h-1=n-O(n/log n). For integers N>=r>=1, binom(N,r)>= (N/r)^r because (N-i)/(r-i)>=N/r for 0<=i<r. Thus

    log FM(n) >= r log((M-1)/r)
              >= n log n - 2n log log n - O(n).

The upper bound IS(n)<=(3e^2 n)^n is Agent3's elementary hyperplane arrangement theorem ([proof](exponential-rarity-agent3.md), Theorem 2); all five classes are subsets of IS. This proves the claimed bounds for FM, IM and IS.

For clarity, an integral ordinal sum of any two finite integer floor tables S,T can be constructed as S union L(T minus {0}), with L>2 max S and T integral with least positive >=1. S is unchanged, the upper block is isomorphic to T (including 0), and a mixed positive product is the upper input (the lower addend is smaller than the minimum spacing L). Lower sums cannot reach the first upper value. If both blocks are associative, the combined table is associative: triples in one block are handled there, and in mixed triples the lower factors are ignored whenever an upper factor is present. The map from the upper table to the combined table is injective on isomorphism types for fixed lower size, because restriction to the upper ranks and zero recovers it.

To obtain nonassociative integral magmas, use the fixed lower S={0,2,3,4,7}. Indeed (2+_S2)+_S3=7 but 2+_S(2+_S3)=4. Append any of the formally integral examples on n-4 positive elements. The failure survives unchanged, so IS(n)-IM(n)>=FM(n-4).

To obtain integral but non-formally-integral monoids, use Agent3's lower S={0,19,23,28,31,38,47,51,57,62} ([proof](formal-integrality-agent3.md), with independent A ACCEPT). The rounded table is associative; its four strict comparisons c<d, a+d<b+c, 2c<3a, 3b<2d (a=19,b=23,c=28,d=31, all operations rounded) hold. In any ordered free-monoid lift the strict comparisons would hold for arbitrary preimages; adding the first, three copies of the second, the third and the fourth yields a strict self-inequality. Append any of our formal examples on n-9 positive elements. Both blocks are associative; the lower comparisons survive, directly excluding every formal lift of the combined monoid. Hence IM(n)-FM(n)>=FM(n-9). The fixed shifts do not change the stated logarithmic lower bound: replacing n by n-c for fixed c changes the explicit main terms by O(log n). This completes the theorem.

## 3. Interpretation, priority and reproducibility

The main remaining p.145 question IM(n)=o(IS(n)) now requires finer asymptotics or a combinatorial comparison, not another leading-entropy separation. Both the associative and nonassociative subclasses, and both formal and nonformal integral monoids, are already as large as the entire integral class on the n log n scale. The lower bound is realized by a single simple three-positive-product-saturating family, so no complicated associativity classification is necessary for the leading exponent. A concrete next question is whether log IS(n)-log IM(n) tends to infinity, and whether the -2n log log n correction is intrinsic or removable by multi-layer constructions.

Source: Gabriel Conant, *Model Theory and Combinatorics of Homogeneous Metric Spaces*, UIC thesis (2015), pp.141-145, especially p.145 ratio questions, https://homepages.math.uic.edu/~gconant/Math/conant_thesis.pdf. The indexed p.145 text confirms the ratio statements. Focused search on integral distance-monoid enumeration and rounded-addition asymptotics retrieved Conant's thesis and Luo–Sheng arXiv:2512.07499 (DM lower bounds, fixed-complexity counts), not this entropy theorem. Full external priority is not established; PDF screenshot access failed. The proof uses only Agent3's elementary arrangement upper bound and explicitly given finite witness. No increase to the verified original count.

Independent diagnostic: exact integer floor tables for k=1..5 and h=1..min(4,M), enumerating every H containing s_1, yielded 631 choices, all associative and three-positive saturating, distinct within fixed k,h, with each count equal to the displayed binomial. Both fixed lower gadgets passed the asserted identities/trade; the second was also checked for associativity on all 1000 triples. The proof is independent of these finite tests.
