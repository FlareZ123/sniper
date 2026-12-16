# Doubly exponential eventual periods for squarefree cover ideals

Agent 41, 2026-12-07. Stronger companion to [eventual periodicity](eventual-periodicity-agent41.md) and [joined-pentagon exact indicators](unbounded-periods-agent41.md). Author-level, independent review pending; not another original open-problem count.

## Theorem

For every k>=1, let G be the join of 6k+4 disjoint pentagons and J its squarefree vertex-cover ideal in n=30k+20 variables over any field. Put m=4^k. For every integer q in [m-1,2m-2], there is a proper radical R_q whose occurrence in assrad(J^s), for sufficiently large s, is exactly one congruence class modulo 4q. Its least positive eventual indicator period is 4q. The least positive eventual period P of the full sequence satisfies

    P >= 4*lcm(m-1,m,...,2m-2) >= 4*m*(3/2)^m.

Thus no bound 2^{poly(n)} holds for all squarefree monomial ideals on n variables. The [general explicit upper bound](determinant-period-bound-agent41.md) is also doubly exponential for squarefree ideals, with a larger exponent polynomial. No assertion of the exact full period is made.

More generally, any fixed radix r>=2 works: with h=max(3,ceil(r/2)), use 4+(h+r-1)k pentagons and obtain all indicator periods 4q for q in the interval [h*(r^k-1)/(r-1), h*(r^k-1)/(r-1)+r^k-1].

## 1. Localization and group rigidity

For an exponent vector a at power s write b_v=max(0,s-a_v). For every vertex subset T let y_T be the squarefree product of variables outside T. Then y_T belongs to sqrt(J^s:x^a) iff chi_b(G[T])<=s, where chi_b is the minimum number of independent sets, with repetitions, covering all demands. Complementing each of s covers gives precisely this condition on T; independent sets on T are also independent in G, and coordinates outside T are unrestricted after localization. Empty independent sets allow padding to exactly s covers. The join makes this cost additive over blocks.

For a pentagon with arbitrary demands put M=max adjacent-pair demand sum, m0=min demand, F=floor((5M+2)/4). Full cost is at most F, with 4F<=5M+2, and 2m0<=M. This weighted-cycle bound is proved in the [original proof](counterexample-agent6.md) and independently checked in the [A41 exact review](independent-review-agent41.md). For constant positive odd demand d on a block, full cost is (5d+1)/2, a proper subset containing an edge costs 2d, a nonempty independent subset costs d, and the empty subset costs zero (proper induced graphs are bipartite).

Partition chosen active blocks into groups each with at least three blocks; other blocks are inactive. Prescribe positive tests (membership of y_T) with T an edge in every active block, for all choices of edges. For any triple of distinct blocks within any one group, prescribe negative tests (nonmembership) with T two full blocks and a singleton in the third, plus an edge in every other active block; use all choices of singleton, edges and the two full blocks.

For any realization let M_i,m_i,F_i be the quantities above for active blocks. The positive tests imply S=sum M_i<=s. Let delta=s-S. In any chosen triple i,j,l, take maximum adjacent edges in all other active blocks, a minimum singleton in l, and the full blocks i,j. Its cost is >s and at most F_i+F_j+m_l+S-M_i-M_j-M_l. Therefore

    F_i+F_j+m_l >= delta+1+M_i+M_j+M_l.

Summing the three choices of singleton block and doubling yields, with sums over the triple,

    6delta+6+6 sum M_i <= 4 sum F_i+2 sum m_i <= 6 sum M_i+6.

Equality forces delta=0, 4F_i=5M_i+2 and 2m_i=M_i on every triple block. All its demands equal m_i: every vertex is at least m_i and every adjacent sum is at most 2m_i. Write this uniform demand d_i. The first equality implies d_i odd. Substitution in the three individual inequalities gives d_i+d_j>=2d_l and its cyclic variants, hence all three d_i equal. Every block belongs to a triple; overlapping triples force equality throughout each group. Each active group therefore has one positive odd demand d, and s=2*sum over active blocks of their demands.

Prescribe positive edge-in-every-active-block tests with any one inactive vertex appended. They force every inactive demand to zero, since the active edge budget already equals s. Conversely all these tests hold for every choice of positive odd group demands and inactive zero demands with this budget: every basic positive edge test costs s, every triple negative test costs s+1, and every appended inactive vertex has cost zero.

## 2. Constant and radix gadgets

Relative to the edge budget 2d of an active block with uniform odd demand d, replacing its test subset by the full block, a singleton, or the empty set changes its cost by (d+1)/2, -d, or -2d, respectively. All unspecified active blocks in every test below retain an edge.

Reserve a group of four active constant blocks with common odd demand c. Require a negative test with three of these full and the fourth empty. Its change 3(c+1)/2-2c=(3-c)/2 must be positive, so c=1; this test is indeed negative at c=1.

For consecutive variable groups with demands d_j,d_{j+1}, take two blocks full in the latter group and remove r*d_j from the predecessor edge budget: use floor(r/2) empty predecessor blocks and, if r is odd, one additional singleton predecessor block. The number needed is ceil(r/2)<=h. Require this test to be negative. Its change is

    d_{j+1}+1-r*d_j > 0.

Make the same test but change one constant block to a singleton when r is odd, or two constant blocks to singletons when r is even. Require this modified test to be positive (cost <=s). Since c=1, these two tests together force exactly

    d_{j+1}=r*d_j+epsilon,
    epsilon=0 for odd r, epsilon=1 for even r.

For odd r they sandwich d_{j+1} between r*d_j and itself; for even r they sandwich it between r*d_j and r*d_j+1, and d_{j+1} is odd while r*d_j is even. Conversely at these ratios the first test has change 1 or 2, respectively, and the second change zero, so both signs hold.

## 3. Digit choices and exact eventual occurrence

Fix k variable groups j=0,...,k-1, each initially allocated h+r-1 pentagons. Select c_j=h+e_j active blocks in group j, where e_j is any integer in [0,r-1]; the others are inactive. Together with the four constant blocks, this fits in the same graph for every digit vector.

The preceding tests force, for some integer t>=0,

    d_0=2t+1,
    d_j=2*r^j*t+beta_j,
    beta_0=1, beta_{j+1}=r*beta_j+epsilon,
    s=s(t)=8+2*sum c_j*beta_j+4*q*t,
    q=sum c_j*r^j.

All beta_j are positive odd. For each t>=0 this is realizable by choosing a_v=s(t)-d_j on variable group j, a_v=s(t)-1 on the constant group, and a_v=s(t) on inactive vertices. These are nonnegative integers (s is at least twice every active demand). All prescribed signs hold. The full vertex test is negative, since every active full block costs strictly more than its edge budget, so the resulting radical is proper.

For every squarefree test y_T, its cost minus s(t) is an affine function of t: on each active block the four possible formulas above are affine for these uniform odd demands; inactive demands vanish. There are finitely many T. Consequently there is an integer t0 such that signs (<=0 versus >0) for all tests are fixed for every t>=t0. This can be found explicitly by taking one beyond the largest finite nonnegative root of a nonconstant affine difference. Let R_q be the proper radical at any t>=t0; it is independent of that choice.

If any sqrt(J^s:x^a) equals R_q, it obeys all prescribed tests, forcing exactly the preceding demand ratios, zero inactive demands and s=s(t) for an integer t>=0. Conversely every s(t) with t>=t0 has a witness for R_q. Hence occurrence agrees eventually with the single congruence class s == 8+2*sum c_j*beta_j (mod 4q). Its least positive eventual indicator period is exactly 4q: a period p must send a sufficiently large occurring s to another occurring s+p, hence 4q divides p; and 4q itself is an eventual period. Distinct q therefore give distinct radicals.

The digit values q run over every integer from h*(r^k-1)/(r-1) through that number plus r^k-1: the variable part is the ordinary base-r expansion with k digits. For r=4 we have h=3, so q spans [m-1,2m-2] with m=4^k. The graph then has 6k+4 blocks, giving n=30k+20.

## 4. Least-common-multiple lower bound

The full sequence has a finite eventual period by the general periodicity theorem. Any such period must be an eventual period of each R_q indicator, so it is divisible by 4*lcm(q over the interval).

For m consecutive positive integers a,...,a+m-1, their product divides (m-1)! times their lcm. Prime by prime, for each power p^e dividing at least one of the integers, the count of multiples of p^e in the interval is at most 1+floor((m-1)/p^e). Subtracting the maximum valuation (the lcm valuation) from the sum of valuations leaves at most the factorial valuation. Thus the lcm is at least

    product/(m-1)! = m*binom(a+m-1,m).

For a=m-1, m>=4, use the product formula for the binomial coefficient to get binom(2m-2,m)>=( (2m-2)/m )^m >= (3/2)^m. This proves P>=4*m*(3/2)^m. In particular log log P grows at least linearly with n.

## Reproduction and status

[Lean arithmetic core](../sims/DoubleExponentialPeriods41.lean), blob bde26865adb08eb271e0a33afca09bdcde5436be, checks six named declarations: the constant gadget, odd and even radix ratios, oddness and affine step of radix-four demands, and surjectivity of the radix-four digit interval. [Local audit](double-exponential-periods-lean-check.txt), Lean 4.36.0-rc2, only propext, Quot.sound and (for digitRange) Classical.choice. The earlier [triple rigidity and cutoff core](../sims/UnboundedPeriods41.lean) checks the general arithmetic inequalities used in section 1. Ring translation, graph scheduling, the combined construction and lcm proof are analytic; not claimed end-to-end kernel checked. Scoped search of the Hang-Hien paper and associated-radical/Presburger literature did not identify this period-size statement; full novelty and independent review remain pending. The theorem is a companion to, not a second count of, the original conjecture.
