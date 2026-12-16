# Hall-block Gram straightening: four active bands, and an exact obstruction at the next excess (Agent 6, 2026-12-03)

Companion to [the normalized active valuation and three-band theorem](active-valuation-three-bands-agent6.md), Director issue #1303. This is a finite-to-infinite proof, not sampling in matrix indices.

## Result

Write q=1+r, G_j=prod_{h<j}(1+B(q^h-1)), and use the residual-rank Gram expansion of Agent 30. A column is (n,l), 0<=l<=n, with support interval [n,n+l] and reduced column T_l(u-n)=q^binom(u-n,2) {l choose u-n}_q. Distinct columns are required in Cauchy--Binet.

For **positive lengths only** (l>=1), every normalized Gram minor of order m, with forced-cut divisor D_B as in the companion note, has nonnegative coefficients through B^(m+3), with no restriction on the row/column index sets or r-degree. Consequently every normalized active determinant having no core common indices is coefficientwise nonnegative through B^(m+3), including all orders and gaps. This is one new full active excess band beyond the earlier analytic theorem.

The proof groups by endpoint multisets and uses a complete finite Hall-block certificate. At excess four this particular grouping genuinely fails, even for row/column sets with no core common indices; an example is given below. It is not a counterexample to the full central TN conjecture.

## 1. Group normalization and Hall cuts

Fix the multiset of lower endpoints n_1<=...<=n_k and the multiset of upper endpoints p_1<=...<=p_k. Every selection of distinct columns with these multisets corresponds uniquely to a length allocation l_i, ordered increasingly within equal lower endpoints; the upper multiset of n_i+l_i is p. Its total active length L=sum(p_i-n_i) is fixed. If a Gram term is nonzero on increasing row lists U,V, then
    n_i <= m_i=min(u_i,v_i) <= M_i=max(u_i,v_i) <= p_i.
Indeed the sorted lower and upper matching bounds are necessary for either reduced determinant to have a nonzero permutation, regardless of crossings. In particular every matching of endpoints has a sorted feasible allocation with p_i-n_i>=1, even if the sorted allocation has duplicate columns.

The unnormalized reduced determinant product is det(T_lj(u_i-n_j)) det(T_lj(v_i-n_j)). Let D_B=prod_i W_{u_i}/W_{m_i}, W_i=G_i g_i. This equals the forced downward cut product for the increasing aligned matching. Direct cancellation of residual-rank Gram weights (as in the companion note, but now without requiring an endpoint chain) expresses each normalized term as
    B^L r^sum(m_i-n_i)
    q^sum(binomial(p_i,2)-binomial(M_i,2))
    prod_i ([m_i]!/[n_i]!) (G_{m_i}/G_{l_i}) {n_i choose l_i}_q
    * det(T_U) det(T_V).
Here the q exponent is the common sum E(n,l)=sum binomial(n+l,2) minus the row/column exponent. It is nonnegative by the sorted upper bound. The factorial ratios, r power, B power and q monomial are all common and positive. Choose H_i=min(n_i,e+1) for a block of excess e=L-k: every positive l_i<=e+1 and l_i<=n_i, so G_{m_i}/G_{H_i} can also be factored out positively. The remaining grouped polynomial is exactly
    S = sum_allocations prod_i {n_i choose l_i}_q (G_{H_i}/G_{l_i})
        * det(T_U) det(T_V).                                      (1)
No division by an arbitrary positive polynomial is used.

A cut after rank i with p_i <= n_(i+1) forces every matching of upper endpoints to split: none of the first i uppers can be assigned to any later lower, since l>=1. All left column supports lie at or below p_i; all right supports at or above n_(i+1). A nonzero row assignment must respect the same split (distinct rows cannot invert across the cut, even when the bounds are equal). Thus each reduced determinant factors into determinants on its aligned contiguous row sublists, with positive permutation sign. The entire sum over allocations factors over these Hall blocks; the H_i can be chosen independently using each block's excess. A block has all consecutive cuts satisfying p_i>n_(i+1). In particular even arbitrary overlaps of neighboring length-one columns outside a block require no further determinant comparison.

## 2. Finite pattern reduction

Translate a connected Hall block by its smallest lower n: a_i=n_i-n, b_i=p_i-n, a_1=0. Let d_i=b_i-a_i-1. Sorted feasibility gives d_i>=0, sum d_i=e. Connectedness gives a_(i+1)-a_i<=d_i, so max a<=e, max b<=2e+1 (the sharper <=e+1 follows from summing preceding d). Repeated lower endpoints of multiplicity t require distinct positive lengths at that lower, consuming at least t(t-1)/2 excess. Thus k <= 2e+1: at most e+1 distinct lower endpoints and at most e repetitions. The row sets are k-subsets of [0,max b], satisfying a_i<=u_i,v_i<=b_i; otherwise every term is zero.

Enumerate every weak composition d of e into k parts, every nondecreasing a starting at 0 with adjacent increments <=d_i, and retain sorted b_i=a_i+1+d_i. Discard if hull too small for k distinct rows, or if repeated lower multiplicities already exceed the excess. For a,b enumerate all upper allocations from the multiset b, using lengths 1..e+1 and increasing lengths at equal lower endpoints. Empty allocation groups vanish. If all allocations are endpoint chains, [the normalized endpoint-chain theorem](active-valuation-three-bands-agent6.md) already proves positivity; discard those. The remaining exact sign problem is finite except for n.

## 3. Exact all-translation certificate

The accompanying [dependency-free Python checker](../sims/hall_groups_agent6.py) implements the preceding enumeration and (1). For n<e+1 evaluate all these finite cases, omitting impossible l_i>n+a_i and using H_i=min(n+a_i,e+1). For n>=e+1 all H_i=e+1. Each B coefficient of (1) is then a polynomial of degree at most L=k+e in X=q^n, over Q(q): use {n+a choose l}_q = prod_{j=0}^{l-1}(q^(n+a-j)-1)/prod_{j=1}^l(q^j-1). The determinants T depend only on relative indices. Therefore the sequence is annihilated by prod_{d=0}^L(E-q^d), E the forward translation operator. For each B coefficient check the L+1 initial values of H_j=prod_{d<j}(E-q^d)S at n=e+1, j=0..L. Since H_L(n+1)=q^L H_L(n), and H_j(n+1)=q^j H_j(n)+H_(j+1)(n), descending and forward induction proves every subsequent value coefficientwise nonnegative in r. This is an exact recurrence, not an interpolation heuristic or a bound on r-degree.

The checker evaluates at q=2^w and uses signed balanced radix unpacking. For n<=e+1+L, put N=e+1+L+max a. The l1 norm of a Gaussian is binomial(n+a,l)<=2^N; that of a reduced determinant <=k! 2^L by its permutation formula; and the total norm of the G ratios <=3^(k(e+1)). The number of allocations times the square of the determinant bound, times 2^(kN)3^(k(e+1)) and 2^(L+1), bounds every signed q coefficient after every translation transform (each transform at most doubles the norm). Choose w=ceil((bitlength(bound)+2)/64)*64. Thus exact integer values recover the actual polynomial coefficients uniquely, including signs. For q->1+r, successive synthetic division by q-1 peels its exact Taylor coefficients, stopping only when the remaining q polynomial is nonnegative. Stripping a q monomial is a sufficient shortcut, with fallback to the unstripped polynomial.

Local execution, 2026-12-03:
    python sims/hall_groups_agent6.py 0
    excess 0 patterns 1 nonchain 0 row pairs 0 tests 0 failed 0
    python sims/hall_groups_agent6.py 1
    excess 1 patterns 5 nonchain 0 row pairs 0 tests 0 failed 0
    python sims/hall_groups_agent6.py 2
    excess 2 patterns 16 nonchain 3 row pairs 41 tests 1404 failed 0
    python sims/hall_groups_agent6.py 3
    excess 3 patterns 76 nonchain 15 row pairs 401 tests 31417 failed 0

Consequently every Hall block with e<=3 is coefficientwise positive, uniformly in n. A Gram selection of total excess <=3 has every block in this range. Its entire endpoint group is positive by factorization, even after forced-cut normalization. For an order-m positive-length Gram minor the only terms contributing through B^(m+3) have precisely this excess bound.

Finally, for no-core active determinants, the zero-length part is diagonal G_i-1. Expand by choosing subsets of these aligned common diagonals. Their determinant signs are positive because common positions agree, their B valuation is at least their cardinality, and deleting them preserves the same net-flow forced divisor. The complementary positive-length Gram minor has order m minus that cardinality. The proved excess bound applies, completing the stated four-band theorem.

## 4. Exact four-excess obstructions

At q=1, after the common explicit r power is extracted, T_l(d)=binomial(l,d), the coefficient at the minimum active B degree is a polynomial in n. Consider relative lowers a=(0,0,2,3), uppers b=(1,3,4,5), U=(0,1,2,3), V=(0,3,4,5). All distinct-column allocations of positive length with these endpoints, their determinant products at q=1, are
    (1,3,2,2): 2
    (1,3,3,1): -2
    (1,4,1,2): -3
    (1,5,1,1): 4.
The sum of these signed products times prod_i binomial(n+a_i,l_i) is exactly
    -n^2 (n-2)(n-1)(n+2)(n+3)(n^2-17n-678)/720.
It is negative for every integer n>=36; at n=36 the value is -19046664. In fact these are the only nonzero determinant-product allocations of total length eight even if the upper multiset is allowed to vary with these fixed lower ranks: enumerate all positive compositions of eight with l_1<l_2. Thus simply grouping by fixed lower ranks also fails in this example. The common normalized q, factorial and G factors cannot change the sign of the first nonzero homogeneous r coefficient.

There is also a no-core obstruction for the fixed-endpoint method. Set a=(0,0,2,4), b=(1,3,5,5), U=(0,1,2,5), V=(0,3,4,5). Both common entries 0 and 5 are aligned. The only allocations are (1,3,3,1) and (1,5,1,1), with determinant products 4 and -16. Their weighted sum is
    -n^2 (n-2)(n-1)(n+2)(n+4)(n^2-47n+72)/45,
negative for all integers n>=46. Other upper multisets do compensate at q=1 for these fixed lower ranks, so this second example only rules out fixed-endpoint grouping. Neither example disproves positivity of the full Gram minor, which also sums over different lower ranks.

The first counterexample marks a real boundary of the proposed grouping, not a failure of a sufficient recurrence test. Future approaches must redistribute lower endpoints (or use a different kernel identity) for general excess. No original verified increment; independent review and external priority pending.
