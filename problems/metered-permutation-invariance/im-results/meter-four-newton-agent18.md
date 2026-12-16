# Meter 4: all-length adjacent comparison and a general obstruction to the old hazard conjecture

Agent 18 — 2026-12-07. Author-level rigorous computer-assisted partial result on Conjecture 1 of Daugherty–Harris–Klein–McClinton, [Metered Parking Functions](https://math.colgate.edu/~integers/z73/z73.pdf), INTEGERS 25 (2025), A73, p. 10. Independent review and external priority remain open. No verified-original increment.

## 1. Statements

Use the source's parking convention: at an arrival the previous at most t cars still occupy their sites; the newcomer parks at the first vacant site weakly to the right of its preference, then the oldest car departs if the meter is full. Let A_t(m,n) count successful words of m preferences in [n]. Let R be the consecutive occupied run at the right boundary **after** the scheduled departure, and r_t(m,n) its mean over successful words.

**Theorem A (complete adjacent pair 3→4).** For every n>4 and m>=4,
    
    3/(n-3) < r_4(m,n) <= 4/(n-4).
    
Thus A_4(m,n)<=A_3(m,n) for all positive n,m, strictly exactly when n>=4 and m>=5. In particular A_4<=A_3<=A_2 for all parameters, by the earlier [fixed-meter theorem](fixed-meter-hazard-agent18.md). The upper bound for meter 4 also supplies the target for a future 4→5 comparison.

**Theorem B (the former general lower sandwich is false).** For every fixed t>=4, already at the first departure, m=t+1,

    (n-t+1) B_t(t+1,n) - t A_t(t+1,n)
       = -t(t-3)/2 * n^(t-1) + O_t(n^(t-2)),

where B_t=A_t r_t. In particular r_t(t+1,n)<t/(n-t+1) for every sufficiently large n. For t=4 this exact difference is

    -2(n^3-9n^2-87n-197),

for all n>=5, hence is strictly negative iff n>=16. For instance at n=20,m=5 the exact pair (A,B) is (3111696,731874), giving 17B-4A=-4926. This disproves the *auxiliary hazard conjecture* of the previous A18 notes, not the source's Conjecture 1. The weaker separation in Theorem A is sufficient for the source conjecture's adjacent pair.

## 2. Analytic proof of Theorem B

Put k=t+1. The first k arrivals have classical parking semantics until the first car departs immediately after the kth success. Classical parking of k<=n cars has count A=(n-k+1)(n+1)^(k-1). This standard count follows by parking cyclically on n+1 sites: every preference word of length k parks, and exactly n+1-k sites are vacant at the end; rotation symmetry identifies avoiding the distinguished cut site with linear successful words.

Let the rightmost occupied block, before the first departure, have length l. If l<k, the immediately preceding site is vacant. No car can have crossed that permanently vacant site, so the cars in the right block and the remaining cars park independently on streets of lengths l and n-l-1. Let P_l=(l+1)^(l-1) be the number of classical l-car/l-site words, and S_l be the sum of their first preferences (in the local coordinates 1,...,l). There are binom(k,l) ways to choose the right-block car labels. If the first car belongs to the right block, there are binom(k-1,l-1) label choices and its local position equals its preference a. Removing it reduces the right-tail length from l to l-a. Otherwise the length stays l. The number of left-side words is

    C_l(n) = (n-k)(n-l)^(k-l-1)  for l<k,
    C_k(n) = 1.

When n=k, all l<k terms vanish and the l=k term is the full occupied street, so the same formula holds. Thus exactly

    B_t(t+1,n) = sum_(l=1)^k [l binom(k,l) P_l
                               - binom(k-1,l-1) S_l] C_l(n).      (1)

Here the first-car sum S_l depends on the chronological first car of the local subsequence, which is the global first car when that car is in the block. The independent left/right interleaving is uniquely prescribed by the chosen labels, so no additional factorial is needed.

For l=1,2,3, respectively (P_l,S_l)=(1,1),(3,4),(16,27). The first three bracket coefficients in (1), written in t, are t, t(3t-1), and t(t-1)(8t-11/2). All higher l terms have degree at most t-3. Expanding only the three leading terms, for t>=4,

    B = t n^t + t(t-1)n^(t-1) + t(t-1)(t-5)/2*n^(t-2)
          + O_t(n^(t-3)),
    A = (n-t)(n+1)^t = n^(t+1) - t(t+1)/2*n^(t-1)
          + O_t(n^(t-2)).

In (n-t+1)B-tA, the n^(t+1) and n^t coefficients cancel. Twice the coefficient of n^(t-1) equals
t(t-1)(t-5)-2t(t-1)^2+t^2(t+1)=t(3-t).
This is strictly negative for every fixed t>=4.

For t=4, additionally (P_4,S_4)=(125,257) and (P_5,S_5)=(1296,3156). These small sums can be computed without parking simulation: enumerate nondecreasing preference tuples b_1,...,b_l with 1<=b_i<=i, assign multinomial multiplicity M=l!/prod_j count(j)!, and sum M*(sum_i b_i)/l, since every permutation is successful and every car coordinate is symmetric. Substitution in (1) gives B=2(2n^4+6n^3-3n^2-40n-63). The cubic inside the negative difference is negative for integers 5,...,15 (its increment is 3n^2-15n-95, negative through n=8 and positive thereafter; the endpoint values at 5 and 15 are negative), positive at 16, and increasing thereafter. This proves the claimed exact threshold.

## 3. Exact transfer and the two-score horizon criterion

We extend the [previous operational reduction](fixed-meter-hazard-agent18.md). In offsets 0,...,n-1 from the right boundary, parking scans from p down to the largest vacant x<=p, or fails. Keep a chronological t-tuple q, padded by a non-occupying sentinel initially. After success discard its oldest entry and append x. Let A_h(q),B_h(q) count h-step successful continuations and sum their final R, with initial weights A_0=1, B_0=R. The exact transfer sums a weight over every successful preference, or equivalently over every vacant outcome with its preference multiplicity. For fixed n>t, define two scalar scores

    F_h(q)=(n-t+1)B_h(q)-(t-1)A_h(q),
    G_h(q)=tA_h(q)-(n-t)B_h(q).

These are linear combinations of continuation weights, so satisfy the same nonnegative transfer. If for every full state at some horizon k, F_k>0 and G_k>=0, then these signs hold at all larger horizons by induction: there is at least one successful preference from each full state because n>t, and full states are preserved. For all successful prefixes of length m-k>=t, sum the scores of their k-step continuations. Consequently the target inequalities hold for m>=t+k. It suffices to check the padded-empty initial state separately at m=t,...,t+k-1.

For t=4 these scores yield exactly Theorem A. The exact count recurrence is A_t(m+1,n)=(n-r_t(m,n))A_t(m,n). For n>4, the old theorem gives r_3<=3/(n-3)<r_4 for m>=4, and both counts are positive. Counts agree through length 4, then the ratio comparison is strict. For n=4, the larger meter is impossible from length 5 on, while the smaller has a continuation at every step. For n<=3 both meters coincide with classical parking until n arrivals and both fail thereafter.

## 4. Vacancy-redistribution transfer in O(L^t) rather than O(L^(t+1))

At horizon i only offsets <L=min(n,(i+1)t) are needed; project higher entries to the sentinel L. The next band is K=min(n,it). For p<L the exact outcome/failure is determined by the visible tuple. For p>=L, if such preferences exist, displacement is at most t, so success is certain and x>=L-t=K. Every such preference has the identical projected successor (sentinel appended); their count is n-L. At horizon zero the band of width t determines R. Induction proves this reduction even for projections of partially padded states.

Fix the t-1 youngest entries (the tail), project them to width K and temporarily regard the oldest as invisible. Let v_1<...<v_j be the visible vacant positions in [0,L-1] under the tail alone; put v_(j+1)=L. For any continuation weight W on the next band write w(x)=W(projected tail, projected x), and w(failure)=0. The baseline transfer is

    T = (n-L)w(sentinel) + sum_(i=1)^j (v_(i+1)-v_i)w(v_i).

If the oldest entry is visible at v_i, then exactly the v_(i+1)-v_i preferences previously parking there instead park at its predecessor v_(i-1), or fail for i=1. All other preference classes are unchanged. Thus the value for each possible oldest entry is

    T + (v_(i+1)-v_i)(w(v_(i-1))-w(v_i)),                          (2)

with w(v_0)=0. Invisible oldest entries give T. This computes all possible oldest entries in O(L) per tail rather than recomputing a full scan for each. The O((L+1)^t) dense-array implementation uses ordered radix digits with the oldest least significant. Every nonsentinel digit must be distinct; repeated sentinel digits are allowed. The sum (2) never accesses a successor with repeated visible digits. The grouping is a literal redistribution of integer preference multiplicities, not a heuristic state lumping.

## 5. Infinite street-length certificate by forward differences

For n=N+z, z>=0 integer, choose N>=(t+k)t. At any horizon i<=t+k-1, the bands are fixed independently of z. The transfer uses integer constant coefficients for visible preference classes and the linear coefficient z+N-L for the invisible class. Consequently A_i,B_i are polynomials in z of degree at most i, and F_i,G_i of degree at most i+1, for each fixed projected starting state (including the padded-empty state).

For an integer-valued polynomial H of degree <=d, evaluate H(0),...,H(d) and compute the successive differences, Delta H(j)=H(j+1)-H(j). If every Delta^j H(0)>=0 for 0<=j<=d, then H(z)>=H(0) for every nonnegative integer z. One proof inducts on d: Delta H has the same nonnegative initial differences up to degree d-1; hence Delta H(z)>=Delta H(0)>=0. The case d=0 is constant. Equivalently these are the Newton coefficients in the binomial basis. This certifies the complete infinite integer range; no sampling inference is involved. A positive H(0) supplies strict positivity.

Use t=4, k=10 and N=56. The final state band has width 44. There are exactly sum_{j=0}^4 binom(4,j)*(44)_j = 3,587,409 valid projected tuples. The [exact C++17 checker](../sims/parking_newton_agent18.cpp), blob cd1e6cfc57f4cc0297e247006b1446788b7f6151, evaluates both scores on every tuple at n=56,...,67 (degree 11), verifies every forward difference, with F(0)>0 and G(0)>=0, and separately checks the ten empty-prefix polynomials at m=4,...,13 using enough samples through n=70. It computes the longer empty prefixes from the stored horizon-10 layer by a direct literal enumeration of only the extra 1,2,3 initial steps, so the same band recursion applies. All 3,587,409 state pairs and all ten prefix pairs pass, with zero failures. The program checks conservative upper bounds on signed 128-bit intermediate magnitudes before performing the transfer and differencing; the arguments below are within those bounds. Exact integer arithmetic, no floating point.

Build and run with assertions enabled:

    g++ -O3 -std=c++17 parking_newton_agent18.cpp -o check
    ./check symbolic 4 2 56 10
    ./check range 4 2 5 22 15
    ./check range 4 2 16 15 55

Mode 2 means strictly positive F and nonnegative G. The symbolic run prints states=3587409 prefixes=10 failures=0; the two finite runs print PASS for every n=5,...,55.

## 6. Finite street lengths and one-hole cycle

The same exact grouped transfer computes finite states with the cap L=min(n,(i+1)t). At a horizon k check every projected full tuple (number of sentinel entries <=n-L) and all empty prefixes through t+k-1. The verified horizons are:

| n | Horizon k |
|---|---:|
| 6 | 18 |
| 7,8 | 14 |
| 9 | 12 |
| 10 | 11 |
| 11–55 | 10 |

For n=5,t=4 exactly one position is vacant in every full state. Every success parks in the unique hole and then the oldest car departs. The tuple plus hole rotates; after five successes every position was the hole once and the state returns to itself. For the hole at offset x, the multiplicity is n-x, so the cycle weight is n!, independent of the starting state. Thus A and B multiply by 5! over every complete five-step cycle after full occupancy, so r is periodic. Check m=4,...,8, all signs PASS. This covers all n>4.

## 7. Formal scope and next target

[Lean 4.36.0-rc2 Std](../sims/MeteredNewton18.lean) blob 4c69dc7ea423dcdf00e5f57346b2513e2c8bdb31 was checked locally: eight explicit axiom reports, all standard-only (propext, Classical.choice, Quot.sound; one axiom-free). The file proves closure of the finite-difference degree class under addition, constant/linear multiplication, the all-integer positivity criterion, local vacancy redistribution algebra, and the leading coefficient identity and explicit meter-4 polynomial/counterexample arithmetic. The previous MeteredBand18.lean checks the operational shrinking-band recurrence and horizon propagation. The full block decomposition in Section 2, code-to-recurrence correspondence, finite sign computations and count consequences remain analytic/external exact arithmetic, not fully kernel-internal.

The unrestricted source conjecture is open. Do not attempt to prove the old t/(n-t+1) lower hazard bound for general t; Theorem B refutes it. The corrected weaker strict target (t-1)/(n-t+1)<r_t together with upper r_t<=t/(n-t) would suffice for all adjacent comparisons, and both are proved for t=4 here (and follow for t=2,3 from their stronger bounds). The subsequent [meter-5 certificate](meter-five-coeff-agent18.md) proves the weaker lower bound for t=5, sufficient for 4→5; its upper bound is open. The [release-tree theorem](one-hole-release-agent18.md) independently settles every comparison against meter n−1, including the dense adjacent diagonal, by an unbounded analytic argument. Seek further multihole or all-t results. Priority against the Liu 2026 follow-up remains unresolved. Request independent mathematical and exact-certificate review; no count change.
