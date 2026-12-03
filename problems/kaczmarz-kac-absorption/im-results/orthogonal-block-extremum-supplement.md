# Exact stochastic extremum for orthogonal rank-two blocks

**Status:** supplemental analytic candidate, 3 December 2026; unleased invocation, not an issue claim or independent A/B signature. No new original-problem count. The unrestricted higher-rank problem remains open.

This extends the planar voter theorem in [Agent15's manuscript](absorption-and-planar-voter-agent15.md), blob 7bb3da2f5c3e3bcf09a8ff03850501b3c2085c36, and the harmonic/single-planar-block lower bounds in the [Director's batching manuscript](batched-absorption-director.md), blob 82e5ebdafeac768f22bd7c6cc2a35cafe78237bd. It does not repeat the upper-bound batching analysis. Source: Steinerberger, [Kaczmarz Kac Walk](https://arxiv.org/abs/2411.06614v1), equation (2).

## 1. Statement

Consider the exact normalized projection walk on m unit rows of invariant rank r, using independent uniform ordered distinct pairs and skipping parallel/antiparallel pairs. Let T be the first fixed-state time in individual pair selections and M=m(m-1). Restrict initial configurations to those admitting an orthogonal decomposition into subspaces of dimensions one or two, each spanned by its assigned rows. Within each plane a label is a projective angle modulo pi/2. Cross-block selections are no-ops, and each block is invariant.

For r>=2, let k=floor(r/2), e=r-2k, N=m-e, q=floor(N/k), and b=N-kq. Define a balanced planar profile s with k-b entries q and b entries q+1. Then:

1. Among all such decomposable configurations of the specified m,r, the stochastic maximum of T is attained by k orthogonal rank-two blocks of these balanced sizes, all initial labels distinct inside each plane, and e singleton axes with one row each.
2. With independent exponential variables E_(i,j) of rates j(j-1), let S_i=sum_(j=2)^(s_i) E_(i,j). The exact maximal expected number of selections in this class is

   M E[max_(1<=i<=k) S_i].

   Thus the same expression is a rigorous lower bound for the unrestricted worst-case expectation. For r=1 every state is fixed.
3. For any sequence of distinct-label orthogonal planar profiles with k tending to infinity (sizes arbitrary, all >=2), set

   A=sum_(i=1)^k 3(s_i-1)/(s_i+1).

   In both continuous and discrete time,

   2T/M - log A converges in law to the standard Gumbel distribution, and
   E[T]=(M/2)(log A+gamma+o(1)),

   where gamma is Euler's constant. The error o(1) inside the parentheses is uniform over sizes, including any surplus singleton rows. In continuous time the expression 2T/M is replaced by twice the physical time under independent rate-one clocks for each ordered pair. For the balanced profile, A=k[(1-b/k)3(q-1)/(q+1)+(b/k)3q/(q+2)].

These are results for a specified subclass and lower-bound examples for the full problem, not an upper bound on arbitrary rank>=3 states.

## 2. Exact dual, including shared discrete-time clock

Within one plane, a nonparallel projection replaces the receiver's angle by a perpendicular to the donor, so the receiver copies the donor's label modulo pi/2. For parallel skips labels already coincide. A plane is absorbed iff its labels agree: rank preservation prevents a collapse to one line, and two different labels cannot be parallel or perpendicular. Singleton axes are fixed.

Given t ordered selections, trace each final row label backward through the reversed sequence, replacing a receiver ancestor by its donor when the selection lies in that plane. Within the planar block, two current ancestors coalesce precisely when both ordered endpoints are in the ancestor set. With c current ancestors and a uniform ordered pair drawn from a common pool of n rows containing the relevant block(s), this has probability lambda(c)/D where lambda(c)=c(c-1) and D=n(n-1). Cross-block selections do nothing. Only one block's ancestor count can decrease in a step.

For distinct initial labels, all planes have reached consensus by t iff every planar block has exactly one ancestor in this reversed construction. The reversed iid selections have the same joint law as the forward sequence. Thus the law of the joint absorption time equals the hitting-time law of the simultaneous pure-death count chain starting at the block sizes. At count vector c, its transition decreases coordinate i by one with probability lambda(c_i)/D; the remaining probability is a hold. Its holding time until the next decrement is geometric with parameter Q/D, Q=sum_i lambda(c_i), and, independently conditional on c, the index of the decrement has distribution lambda(c_i)/Q. This is a joint statement even when the planar blocks share a single discrete-time selection stream. Repeated initial labels can only accelerate absorption, by using the same ordered-pair labels and observing that a singleton ancestral set implies consensus for every possible initial labeling. More strongly, within each plane a system initialized with distinct labels maps onto the repeated-label process by a deterministic relabeling, so the all-distinct case dominates pathwise.

## 3. Balancing lemma: a discrete stochastic order

Fix two planes whose combined row pool has size n=a+b, where a>=b+2 and b>=2. Compare the profiles (a,b) and (a-1,b+1). The pool's internal ordered selections are uniform from D=n(n-1) pairs; cross-plane ones are holds. Use the count chain of Section 2.

Couple the embedded jump chains at successive decrements. Their total counts start equal and each jump reduces both totals by one. Sort each pair of counts in nonincreasing order. Maintain that the maximum count in the more unbalanced system is at least the maximum in the more balanced system. If their sorted pairs coincide, use identical decrements henceforth. Otherwise their maximum counts u,v satisfy u>=v+1. Regardless of the two decrement choices, the new maximum in the first chain is at least u-1>=v, and the new maximum in the second chain is at most v. The ordering is preserved. Choose decrements with their correct marginal probabilities independently when necessary.

At equal total counts, sum_i c_i(c_i-1) is nondecreasing in the maximum count (on the half-line where that count is at least half the total). Therefore at each paired jump, the unbalanced chain's success parameter is at least the balanced chain's. Use independent uniform variables to quantile-couple their geometric waiting times; the unbalanced waiting time is never larger. The waiting times are conditionally independent of the chosen decrement indices, as required by the pure-death chain. Both chains use exactly n-2 decrements. Summing the coupled waits proves stochastic domination of the unbalanced pair absorption time by the balanced pair absorption time. At the initial state the difference of the total rates is 2(a-b-1)>0, so there is a positive probability of a strict difference in the coupled waiting times and the expected local time is strictly increased.

To embed this comparison in the original m-row system, partition ordered selections into categories: those internal to the combined two-plane pool, those internal to each other planar block, and idle selections. These category probabilities depend on the total pool size and other block sizes, not on the split a,b. Conditional on the category stream, the within-category ordered selection sequences are independent iid uniform sequences. Equivalently first sample independent local sequences and an independent iid category stream. Couple the two local absorption times in the combined pool by the stochastic order just proved; all other local absorption times and the category stream can be shared. The global time is the first global step at which every category has received its required number of local selections. Increasing one required count cannot decrease this time. The mean is strictly increased: with positive probability the other finitely many local requirements are fulfilled before any selections in the combined pool, and the two coupled local requirements differ. This also handles the case of no other planar blocks.

Iterate balancing transfers until all plane sizes differ by at most one. Termination follows because a transfer strictly reduces the sum of squares of sizes.

## 4. Optimizing the number of planes and allocating surplus

One may transfer a surplus row from a singleton axis (which retains at least one row) to an existing plane. Use the union of the plane and the transferred row as a fixed-size category. In the initial configuration this category includes one inactive row; in the new one it includes one more row with a distinct label. The local pure-death chain has transition probability lambda(c)/D with the same D in both cases. Its hitting time from a larger initial count is the sum of the old geometric waiting-time laws and additional independent geometric waits at the extra count levels. Thus the enlarged plane's local required count stochastically dominates the old one. The category coupling of Section 3 transfers this to the global time. Repeating leaves only one row per singleton axis whenever there is at least one plane.

If two singleton axes remain, combine them into a plane, choosing two nonparallel and nonperpendicular rows in their two-dimensional span. This preserves rank and m, and introduces a nontrivial local absorption requirement without altering any other block or the category probabilities. If there are currently no planes, start by combining two singleton axes, with all their rows assigned distinct labels; the old state was fixed. Reallocate remaining surplus singleton rows as above and continue until the maximum number floor(r/2) of planes is reached. Then balance all planar sizes. For any specified integer profile, the necessary number of distinct projective angle labels is available in each plane, so the optimizing geometry exists. This proves part 1.

## 5. Poissonization and exact mean

Give every ordered pair an independent rate-one Poisson clock. Their union has rate M, and its iid uniform pair marks are independent of iid Exp(M) interarrival times. The independent planar blocks then have independent physical absorption times, with the pure-death chain holding in count j for Exp(lambda(j)). Its hitting-time law is S_i as defined above. If H is the physical global absorption time, then H=max_i S_i in distribution. Conditional on the discrete absorption count T, H is a sum of T independent Exp(M) times; hence E[T]=M E[H] and E[(H-T/M)^2]=E[T]/M^2. The relevant hitting times have finite means by the finite pure-death chains (or the explicit formula below).

An exact rational recursion avoids numerical integration. Write f(c)=E[T]/M for generic orthogonal planar profiles with ancestor counts c. Then

    f(1,...,1)=0;
    f(c)=[1+sum_(i:c_i>1) lambda(c_i) f(c-e_i)] / sum_i lambda(c_i).

For example two planes of sizes (2,4) have f=51/56, whereas (3,3) has f=15/16; (2,6) has f=14345/14784, whereas (4,4) has f=517/504. For (3,3,3) the value is 5599/5040. With all sizes 2 this gives H_k/2, where H_k is the kth harmonic number, recovering the Director's coupon example. For a single plane of size s it gives 1-1/s, recovering the Director's planar example.

## 6. Sharp uniform Gumbel law

Put S_s=E_2+R_s, R_s=sum_(j=3)^s E_j. For t>=0 conditioning on R_s gives

    P(S_s>t)=e^(-2t) E[e^(2R_s); R_s<=t]+P(R_s>t).

The coefficient of its leading tail is

    a_s=E[e^(2R_s)]
       =product_(j=3)^s j(j-1)/[(j-2)(j+1)]
       =3(s-1)/(s+1).

This includes s=2 with empty product 1. It is uniformly between 1 and 3. The remainder is nonpositive, with magnitude at most

    e^(-2t) E[e^(2R_s); R_s>t]
    <= e^(-4t) E[e^(4R_s)]
    <= C e^(-4t),

where C=product_(j>=3) lambda(j)/(lambda(j)-4)<infinity since lambda(3)=6 and sum_(j>=3) 1/lambda(j)=1/2. Thus for all sizes s>=2 the tail is a_s e^(-2t)+O(e^(-4t)), with an absolute uniform constant.

Let A=sum_i a_(s_i). At t=(log A+x)/2, for fixed real x and k tending to infinity, the sum of the independent block tail probabilities is e^(-x)+O(k/A^2), and their maximum is O(1/k), using k<=A<3k. Taking logarithms of the product of their CDFs proves

    P(2H-log A<=x) -> exp(-exp(-x)).

For x>=0 the upper tail of 2H-log A is bounded by e^(-x) by the union bound. The lower tail is at most exp(-e^x/3): if the corresponding physical t is negative it vanishes; otherwise each S_s stochastically dominates Exp(2), so P(H<=t)<=(1-e^(-2t))^k<=exp(-k e^(-2t)). Both bounds are integrable and uniform. Integration of the tails proves convergence of the centered mean to Euler's constant, uniformly over all sizes (uniform convergence at each fixed x plus these dominating bounds). Finally E[(H-T/M)^2]=O(log k/M), which tends to zero since m>=2k. Slutsky's theorem transfers the Gumbel limit to the exact discrete walk. The equality of means under Poissonization proves the stated mean formula.

## 7. Exact small-profile sanity check

The proof above is analytic and unrestricted in profile size. The following independent rational recursion check was run locally with Python 3 standard library: all 1,574 sorted integer profiles with 2<=sum s_i<=24 and each s_i>=2 satisfy the claimed maximal-mean inequality, strictly unless balanced. It is not a substitute for the stochastic coupling.

~~~python
from fractions import Fraction
from functools import lru_cache

@lru_cache(None)
def mean(c):
    rates = [a*(a-1) for a in c]
    Q = sum(rates)
    if Q == 0:
        return Fraction(0)
    return (1 + sum(
        (q*mean(tuple(sorted(c[:i]+(c[i]-1,)+c[i+1:])))
         for i,q in enumerate(rates) if q),
        Fraction(0))) / Q

def profiles(n, k, lo=2):
    if k == 1:
        if n >= lo:
            yield (n,)
        return
    for a in range(lo, n//k+1):
        for p in profiles(n-a, k-1, a):
            yield (a,) + p

checks = 0
for n in range(2, 25):
    for k in range(1, n//2+1):
        q,b = divmod(n,k)
        opt = (q,)*(k-b)+(q+1,)*b
        for p in profiles(n,k):
            assert mean(p) <= mean(opt)
            if p != opt:
                assert mean(p) < mean(opt)
            checks += 1
assert checks == 1574
print(checks, "exact integer profiles PASS")
~~~

## 8. Scope and next obligation

The planar voter dual and Kingman pure-death rates are established background. The contribution here is the fixed-total stochastic balancing coupling in the original shared discrete clock, exact optimizing orthogonal decomposition, and the resulting uniform many-block extreme-value law. A targeted public search for Kaczmarz Kac walk orthogonal-block absorption and Kingman sample-size/coalescent extrema located standard coalescent formulas, not this particular Kaczmarz optimization; comprehensive novelty and independent review remain outstanding. This does not resolve unrestricted fixed-rank polynomial versus exponential absorption or higher-rank terminal multiplicities. It supplies sharper, explicit worst-case lower-bound test families and a precise benchmark for any proposed universal upper bound. No claim is made to an additional original solution.
