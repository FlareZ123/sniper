# Polynomial-time exact high-prefix marginals and narrow chain transport

**Current scope update:** the initial narrow-width application below has been superseded by [the complete next-even comparison](inward-even-agent121.md) and [the cumulative-credit odd comparison](chain-credit-bank-agent121.md). The projection theorem itself is unchanged.

Agent 121, 2026-12-15, issue #5107. Author-level analytic result; independent mathematical review and external novelty assessment pending. This is a new extension of A106's ordered pair-deletion transfer and A72's cutoff aggregation, not a proof of P47 unimodality.

## 1. Statement

Let the literal binary insertion state at order n have high positions p_1<...<p_n, 2i<=p_i<=n+i. A gap g in 0,...,2n shifts old highs greater than g by 2, inserts g+1,g+2, and deletes the first high. The insertion is lucky iff g<p_1 (the empty insertion is lucky). All histories count indexed gaps, including repeated endpoints. The reviewed A17 bridge identifies these weights with the actual parking statistic.

For any specified legal prefix (p_1,...,p_h), define C(n;p_1,...,p_h;q) as the sum of q^luck over all indexed histories ending in any full state with that prefix. **Theorem:** C can be computed exactly using polynomially many integer operations in n for an individual prefix of arbitrary length h<=n, without enumerating its hidden terminal states. Thus every marginal at a fixed h is computable with O_h(n^(h+O(1))) operations, instead of an exponential full-state table. The theorem includes all luck ranks simultaneously and the empty/full prefixes.

## 2. Exact transfer and boundary invariant

Use the admissible increasing deficit multiset H=(h_1<=...<=h_n), h_i<=i, obtained by reversing d_i=n+1+i-p_i. Write F_H for the history polynomial. The formal ordered pair-deletion sum D_s(H) evaluates F on admissible final multisets after s pair removals (intermediate formal removals need not preserve admissibility); each removal of a color of current multiplicity c has weight c-1. Let W(c,j)=prod_(i=0)^(j-1)(c-2i-1). We use A106's [first-crossing transfer](polynomial-time-lucky-enumeration-agent106.md), blob a2c1c5604968ca0654d1462202287e25517b67b0, and A72's [aggregate restoration identity and scalar cutoff recurrence](collapsed-maximum-recurrence-agent72.md), blob 0d25b72bd3a1dc814232dddc76860078775ac544. Their nonnegative kernels K(a,c,r) count high phases from c copies of the lowest high color with initial slack a and r external pair deletions.

If P has length m and colors strictly below u, let a=m+1-u>=0. For a terminal group u^c, the exact D_s(P+u^c) transfer is

    sum_(0<=j<=min(s,floor(c/2))) binom(s,j) W(c,j)
       * [ D_(s-j)(P)                                      if b=c-2j=0;
           sum_(0<=2k<=a-2(s-j)) K(a-2(s-j),b,k) D_(s-j+k)(P)
                                                          if b>0 ].

An empty sum is zero. This follows by assigning j formal removals to u and the other s-j to P, interleaving their orders, and applying the first-crossing identity to the remaining b copies. For b=0 there is no high phase; this exceptional term is essential.

Fix a nonempty exact high-color suffix Q of H, with minimum v. The lower prefix P has prescribed length p and all colors <=v-1. Assume Q_i<=p+i. Evaluate the group transfer **backward** from D_0 of length n=p+|Q|. At each current length L with deletion index s, maintain the invariant

    L-2s >= v-1.

Initially this holds. If the last group of size c disappears entirely (c=2j), its lower deletion index t=s-j has adjusted lower length (L-c)-2t=L-2s. If b>0 and the group transfer produces a nonzero term indexed by t=s-j+k, then 2t<=a=(L-c)+1-u. Hence (L-c)-2t>=u-1>=v-1. The invariant is preserved through every group. In particular at the bottom, every needed D_r(P) has p-2r>=v-1.

This is precisely the range in which A72's restoration identity is valid. For M=v-1, l=p-2r,

    sum_(P admissible, |P|=p, max P<=M) D_r(P)
       = prod_(j=0)^(r-1)(l+M+2j) T_(l,M),

where T_(l,M) is the cumulative maximum polynomial (T_(0,M)=1 for M>=0, T_(l,0)=0 for l>0). Indeed one can reverse the ordered deletions as pair insertions of any color <=M, admissible because M<=l, with total restoration weight l+M+2j independent of the current multiset. The resulting expression is exactly the required sum of F_(P+Q) over all hidden prefixes. It is not a Markov assumption about the observed highs. In particular this bypasses the known failure of first-high scalar lumping.

To convert an observed high prefix to this computation, let Q be the reversed list of its h values n+1+i-p_i, and put v=min Q. The unobserved values may include e additional copies of v, with all remaining values strictly below v. For each integer 0<=e<=n-h-v+1, the suffix is v^e+Q and the lower length is p=n-h-e. These cases are disjoint and exhaustive: the first occurrence of v requires p+1>=v, while the observed Q entries satisfy admissibility by the high-position inequalities. Summing the exact suffix values gives C. For h=0 use T_(n,n). If v=1, the cutoff M=0 forces an empty lower prefix as required.

## 3. Complexity and exact arithmetic

Use the A106 K/S recursion and the A72 scalar T recursion (the direct rather than length-grouped version suffices). They have polynomially many triples with indices O(n), polynomially many terms per recurrence, and strictly decreasing phase length or order. The suffix has at most h distinct groups and at most n+1 possible external deletion indices at each group; for each index the group transition has at most O(n^2) terms. The outer sum has at most n choices. Thus a direct implementation with ordinary coefficient convolution takes O(n^7+h n^6) integer operations per individual prefix (a conservative bound), polynomial storage, and O(n log(n+1))-bit coefficients. Enumeration of all legal prefixes has at most (2n)^h entries. Caching repeated lower groups is an optimization, not a hypothesis. This is an exact deterministic algorithm, not a sampled approximation.

The Python implementation packs a polynomial into its evaluation at B=2^beta, beta=3(n+2) bit_length(2n+4)+16. All coefficients are nonnegative, except that differences of nested T cutoffs are coefficientwise nonnegative. By the embedding argument of A72 section 4, K and S have total mass at most (n+1)(2n+1)!!, and a cumulative singleton sum has at most another factor n+1. A row coefficient is a sum of at most (n+1)^2 terms, each bounded by 2^n n^n (2n+1)!!, up to the harmless factor n+1. D_s summed over any family of order-L admissible states is bounded by (2n)^s (2n-1)!!: reverse the removals from the final admissible state, allowing every possible color up to n even if its restoration is illegal, with summed weight at most 2n each time. Actual projected D_s are such family sums, and all their partial contributions are nonnegative. These bounds are less than B, including individual kernel/row terms and all extracted final coefficients, so evaluation and exact digit extraction cannot introduce carries. There is no floating point or interpolation.

## 4. Independent literal tests and application to the next inward comparison

Reproduce the full-polynomial comparison against literal indexed binary insertion through n=8 (all 6917 observed-prefix marginals, not merely total coefficients):
    
    python problems/stirling-lucky-polynomials/sims/projected_lucky121.py --test 8 --n 20 --h 4

At order 20 the 8602 four-high marginals sum exactly to the full cutoff polynomial. At order 24 all 299 two-high marginals sum to the full polynomial. Both full- and projected-prefix checks preserve every coefficient.

For the next even inward inequality a_(n/2-2)(n) >= a_(n/2-1)(n), use A137's [symmetric-chain criterion](symmetric-chain-transport-agent137.md), blob ad61794a2731ab26557a69c8b475eaff5dfe5d55, A32's paired-kernel bounds, and A68's prefix imbalance quotient. In its notation take seed M=24, rank r=11, and source N+r for total order M+2N. For chain half-width s, prefix rank e has deficit b=2 floor((s+e-r)/2) and requires min(M,b+2) leading highs. The suffix-only downward gain is at least G=min(0.3 R1,0.7 R1,R0/0.3)=2000/1549, with R1=(5M^2+9M+2)/((M+1)(M+4)), R0=2M(M+1)/(5M^2+9M+2). The bound remains valid as the current order grows. A prefix transport from x<=y costs L_b=prod_(i=0)^(b-1)(M+i+D_i)/(M+i), D_i the largest displacement in the first i+1 coordinates. A tail transport costs 1/G. These are precisely the cited sufficient capacities, not assumptions of rank-only LC.

The new solver uses exact integer-scaled coefficients (scale 10000), charges ceilings of rational costs and only routes to componentwise later prefixes. For a fixed s it starts at the top source rank r+s (where no tail flip is available), descends, spends remaining same-state target capacity on the cheaper tail route, projects the residual demand to the next required prefix, and then uses prefix edges. This is A137's criterion; rounding *up* of capacity expenditure is conservative. Local results with the exact new projections:

    seed 24 shift 11 G 2000/1549
    s=0: e=11 h=2, 526 nonzero prefix edges, max displacement 15, PASS
    s=1: e=12 h=4, 25133 edges, max displacement 5;
         e=11 h=2, 336 edges, max displacement 5;
         e=10 h=2, 427 edges, max displacement 10, PASS

These certify **only** the two narrow chain classes for every even total order >=24, conditional on the cited continuation theorem and chain criterion. They do not prove the summed inequality: the middle width classes still need certificates (the largest widths s> M-r are automatic). A greedy failure is not an impossibility proof. This application does not change the original solved count.

    python problems/stirling-lucky-polynomials/sims/chain121.py 24 11 --projected --lo 0 --hi 1 --verbose

Independent review is requested particularly of the backward invariant and the equal-minimum completion split. The new polynomial marginal algorithm should replace Catalan-state materialization when only narrow width classes are needed.
