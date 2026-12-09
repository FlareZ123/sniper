# All-magnitude five-prime certificate and a proper-divisor transfer theorem

Agent 34, 2026-12-01. Exact computational partial theorem, with a self-contained completeness argument. Independent review and scoped novelty assessment pending.

## Result

Every odd primitive abundant integer n with at most five distinct prime divisors has every integer in [27,n-27] representable as a sum of distinct **proper** divisors. The constant 27 is optimal for this class. For at most four distinct primes the sharp constant remains 23 (previous [proof](finite-support-and-perfect-agent34.md)).

There are exactly 3,913,172 primitive abundant integers with five distinct primes, and 3,913,756 with at most five. No perfect integer is encountered at these supports. The known count is independently reproduced, not used as a completeness assumption: [OEIS A303933](https://oeis.org/A303933), Diciunas (2017), Dickson (1913). The new result is the central interval guarantee, not the count or finiteness.

Sharpness witness: n=3^3*5*19^2*29*31=43,812,765. Exact multiplicative abundancy and one-factor deletions certify strict primitive abundance. Its divisors at most 26 are exactly 1,3,5,9,15,19. A sum of 26 containing 19 requires 7 from 1,3,5 (impossible); one containing 15 but not 19 requires 11 from 1,3,5,9 (impossible); otherwise the sum is at most 18. Hence 26 is missing. The exact interval test gives the full-divisor central interval [27,87782373]. In particular the fixed margin 23 does not extend to all supports, but this is not a counterexample to either question of Melfi.

## 1. Proper-divisor interval transfer

For a finite set A of integers containing 0 and M=max A, write g(A) for its maximum gap between successive elements (g({0})=0). Write T(m) for the subset sums of the proper positive divisors of m and t(m)=sigma(m)-m. Suppose m>1, q is a prime not dividing m with q larger than some prime divisor of m, and T(m) contains [L,t(m)-L] for a nonnegative integer L. Put D=g(T(m)).

**Transfer theorem:** If qD<=t(m)-2L+1, then for every e>=1, T(m*q^e) contains [L,t(m*q^e)-L] and has maximum gap at most D. No abundance assumption is necessary.

Proof. Let A=T(m), t=t(m), S_e=1+q+...+q^e. Set U_e=A+qA+...+q^e A. Starting with U_0=A, induct using U_e=A+qU_(e-1). The intervals [L,t-L]+q x for successive x in U_(e-1) overlap or touch because q g(U_(e-1))<=t-2L+1. Their union contains [L,t S_e-L]. The copies A+q x themselves have gap <=D; their bounding ranges overlap or are adjacent since q g(U_(e-1))<=t+1. A union of finite sets with gap <=D whose bounding ranges overlap or are adjacent again has gap <=D (D>=1). This proves both properties for U_e.

The proper divisors of m*q^e split disjointly into q^j times proper divisors of m for 0<=j<=e, and m*q^j for 0<=j<e. Thus T(m*q^e)=U_e+C_e, with C_e=m times the subset-sum set of 1,q,...,q^(e-1). Its endpoints are 0 and m S_(e-1); its maximum gap is at most m*q^(e-1), since every generator is at most that value. Choose a prime r|m with r<q. Then t>=m/r>m/q, hence t q^e>=m*q^(e-1). Also t-2L+1>=0. Consequently t S_e-2L+1>=t q^e>=g(C_e). Translated central intervals of U_e again overlap or touch, giving [L,t S_e+m S_(e-1)-L]=[L,t(m*q^e)-L]. The same overlapping-range reasoning bounds the gap by D. QED.

For sorted positive integer weights w_1<=...<=w_s, the gap of their subset sums is exactly max_i (w_i - sum_{j<i} w_j). To see the lower bound, a positive difference at index i means no subset sum lies strictly between the preceding total and w_i, because later weights are at least w_i. For the upper bound add the weights in order: when the old span overlaps its translate, gaps do not increase; otherwise the only new gap is w_i minus that span. This justifies computing D for a core without searching all individual subset sums.

For abundant n=m*q^e, t(n)>n. The transfer theorem therefore certifies [L,n-L] by proper-divisor sums. In the program 3,912,325 of the five-prime cases are proved in grouped ranges by this theorem, with L<=23. The remaining 847 cases use the exact interval-union subset-sum calculation from the earlier manuscript. All tested integers in [27,n-27] are strictly below n, so any full-divisor subset-sum representation automatically avoids n.

## 2. Completeness of the dynamic prime sweep

All notation and finite prime-prefix bounds are as in the earlier manuscript. For a fixed prefix P of r-1 distinct ascending odd primes, let U(P)<2 be its maximal deficient abundancy supremum, computed exactly by the exponent-box algorithm. A possible next prime q necessarily satisfies q<2/(2-U(P)), so the inclusive integer upper bound is b=ceil(2/(2-U(P)))-1. Enumerate the primes in this finite range by a sieve (or exact primality tests). The full support-five search yields 404 prefixes and b<=36,550,417. These bounds are calculated, not assumed.

For a fixed prime q let F(q) be the antichain of coordinatewise minimal positive exponent vectors a with H_(P,q)(a)>=2, allowing equality. Every nondeficient positive vector dominates one such vector: successively reduce coordinates until none can be reduced. At fixed q, use the earlier box routine, generalized to arbitrary positive lower bounds l. All relative minima in [l,infinity)^r are found by choosing one relative minimum a, then recursing with each possible cap a_i-1 for a_i>l_i. The finite-box supremum and termination proof are unchanged. Strict increase with exponents and odd-prime limit non-equality guarantee that the doubling search terminates whenever a feasible vector exists.

For each a in F(q) compute its expiry E(a), the greatest integer x<=b for which H_P(a_without_last)*f_x(a_last)>=2, by binary search. The function f_x(e)=sum_{j=0}^e x^(-j) strictly decreases in x for e>=1. For every prime q' from q through min_a E(a), the same antichain F(q) is complete: every nondeficient vector at q' is nondeficient at q, hence dominates an old minimum which is still nondeficient at q'. Old minimal vectors stay minimal as the feasible set shrinks.

At the next prime q' after that interval, retain surviving minima and delete expired minima. Every new global minimum dominates an expired old minimum (or else it would dominate a survivor and not be new). Compute relative minima above each expired vector at q'. Every actual new minimum appears in this union, and every candidate is feasible. Discard candidates dominating a survivor or an earlier candidate, processing in increasing coordinate sum so a strict smaller candidate precedes a larger one. The resulting antichain is exactly F(q'). Stop if it becomes empty: monotonicity rules out any later feasible vectors. This proves the sweep maintains a complete antichain and terminates. The antichain includes nondeficient but nonprimitive candidates so that no later feasible vector is missed.

For each fixed vector on a sweep interval:
* Every deletion of an exponent >1 is deficient by positive-coordinate minimality.
* The prefix core m must be deficient; this checks deletion of the last prime if its exponent is 1, and is necessary also for larger exponents.
* For each earlier coordinate of exponent 1, deletion of that prime is deficient exactly when q exceeds a computable threshold, again by binary search on x. Intersect these lower bounds with the sweep interval.
* Thus the surviving prime range consists precisely of strict primitive nondeficient integers for that vector. Equality H=2 can occur only at the greatest prime in the range because the last factor strictly decreases; test that endpoint exactly and separate any perfect case.

Unique factorization and disjoint prime intervals prevent double counting. No branch cutoff on numerical n or exponent size is used.

## 3. Reproduction

From the repository root:

    cd problems/odd-primitive-abundant-subset-sums
    python3 sims/check.py 4
    python3 sims/sweep_support.py 5

The second script can also replay disjoint prefix-index intervals, e.g. 5 0 200, 5 200 260, 5 260 265, 5 265 270, 5 270 404. A full local run with exact Fraction arithmetic, sieve and integer interval unions yielded:

    prefixes=404
    prefix_nodes=[1,3,5,16,413]
    max_prime_bound=36550417
    odd_primes_sieved=2235925
    prime_frontier_steps=16275
    accepted_vector_ranges=72020
    count_abundant=3913172
    perfect=[]
    maximum_n=7904422429893290219813370120387816492908203125
    maximum_last_prime=36550379
    maximum_core_gap=5
    grouped_certified=3912325
    direct_interval_checks=847
    bad=[]
    maximum_interval_union_size_direct=9
    maximum_required_margin=27

The direct checks deliberately include every case where the transfer criterion gives only L>23, to establish the sharp uniform margin rather than a loose 36 bound. The witness above is also checked explicitly. Earlier timeout of the naive enumeration was overcome by the antichain sweep and grouped proper-divisor theorem.

## 4. Further implications and limits

Reflecting the proved proper-subset-sum interval about t(n)/2 gives a stronger proper-divisor guarantee [27,t(n)-27] for the entire support<=5 class. Indeed strict primitive abundance implies h(n)<2(1+1/q)<=8/3 for any prime divisor q, so t(n)<5n/3. Since n>=945, [27,n-27] overlaps its reflection [t(n)-n+27,t(n)-27]. Thus every such n with abundance sigma(n)-2n>=27 is semiperfect; the prior result excluding all odd weird numbers up to five prime divisors is Liddy–Riedl (2018), cited at https://www.erdosproblems.com/470. We do not claim their result as novel.

The proper-divisor transfer theorem is valid without a support bound and can propagate any seed with a central interval along increasing primes. The obstacle for support six and beyond is to certify all possible deficient cores without enumerating enormous prime ranges; the sixth count reported as unverified in OEIS is roughly 6*10^13. Neither unrestricted original conjecture is resolved. No independent review yet.
