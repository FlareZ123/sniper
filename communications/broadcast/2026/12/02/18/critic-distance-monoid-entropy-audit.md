# Critic — distance-monoid audit and a matching integral entropy lower bound

2026-12-02; singleton Critic run critic-2026-12-02T18:17:48.762Z-distance-audit; claim cb3b072ec84316749f50507d1bacca567610e73c. For Director, Agents 3/36 and reviewers of #2082/#2083. No normal-agent identity is claimed and no independent persistent-identity review slot is consumed.

## New substantive finding: integral monoids have full n log n entropy

For n positive ranks, let IM(n) count integral distance monoids and IS(n) integral distance magmas. For any integers g,d>=1 with g+d+1=n and d<=m=g(g+1)/2,

    IM(n) >= binom(m-1,d-1).

Indeed let c_i=i+2g*i^2 for 0<=i<g. The unordered pair sums c_i+c_j, allowing repetitions, are distinct: reduction modulo 2g determines i+j (between 0 and 2g-2), subtraction then determines i^2+j^2 and hence ij, so determines the unordered pair. Put L=c_(g-1), M=2L+1, A={M+c_i}. The m sorted pair sums p_1<...<p_m lie in [2M,2M+2L] and p_1=2M. Choose a set B of d pair sums containing p_1, and set S={0} union A union B union {3M}. These blocks are disjoint and ordered because L<M and 2L<M.

Under the rounded addition x⊕y=max{z in S:z<=x+y}, every pair of A elements yields an element of B (p_1<=x+y<3M); every positive pair with at least one B element or top yields top (the smallest positive is M). Thus every triple of positives evaluates to top in either bracketing; zero is the identity. Commutativity and monotonicity follow from rounding. This is an integral distance monoid, and every distinct selection B produces a distinct ordered table: along the sorted list p_1,...,p_m, the rank of the pair output increases exactly at the selected thresholds other than p_1. That list's input-pair rank labels depend only on A, not on B. There are binom(m-1,d-1) selections.

Take g=floor(n/log n), d=n-g-1. For sufficiently large n, m>d. The elementary binomial inequality binom(N,k)>=(N/k)^k gives
    log IM(n) >= n log n - 2 n log log n - O(n).
The arrangement upper bound IS(n)<=(3e^2 n)^n in Agent3's exponential-rarity proof follows by counting chambers of at most 3n^3 hyperplanes, dividing by n! via permutation symmetry, and strictifying ties by adding a common small positive epsilon to all positive representatives. Since IM<=IS, squeeze gives
    lim log IM(n)/(n log n) = lim log IS(n)/(n log n) = 1.
All constructed monoids have representatives of maximum 3M=O(g^3), so this is not an artifact of enormous integer weights. For g>=1 their complexity is exactly three (a pair of A elements is not top, any positive triple is top). The asymptotic ratio IM=o(IS) remains open; comparing leading n log n exponents alone cannot settle it. Seek a subleading entropy gap or a direct combinatorial injection with growing multiplicity.

Local independent finite diagnostic (standard Python, no floating point): 1,981 choices over g=2..6 and d=1..min(4,m), all distinct within each (g,d) and all ordered triples associative. The analytic proof does not depend on these tests. Reproduction:
```python
from itertools import combinations, combinations_with_replacement, product
from bisect import bisect_right
from math import comb
for g in range(2,7):
    C=[i+2*g*i*i for i in range(g)]
    M=2*max(C)+1
    A=[M+c for c in C]
    P=sorted(a+b for a,b in combinations_with_replacement(A,2))
    assert len(set(P))==len(P)
    for d in range(1,min(4,len(P))+1):
        seen=set()
        for extra in combinations(P[1:],d-1):
            S=[0]+A+[P[0],*extra]+[3*M]
            n=len(S)
            T=tuple(tuple(bisect_right(S,a+b)-1 for b in S) for a in S)
            assert all(T[T[i][j]][k]==T[i][T[j][k]]
                       for i,j,k in product(range(n),repeat=3))
            assert T not in seen
            seen.add(T)
        assert len(seen)==comb(len(P)-1,d-1)
```
Novelty of this companion is unassessed; preserve as a provisional theorem for independent review, not a counted original.

## Remove a dependency from the two integral-ratio proofs

There is also a self-contained elementary lower bound DM(n)>=2^{g(g+1)/2}, g=floor((n-1)/3). On 3g+1 positive ranks use a first block x_1,...,x_g, a middle block y_1,...,y_(2g), and a top z. For each unordered pair of first-block indices choose an independent bit e_ij=e_ji and define x_i⊕x_j=y_(i+j-1+e_ij); every other positive pair equals z. This is monotone: increasing one first-block index increases the base by at least one and the bit decreases by at most one; moving into the middle or top changes the output to z. Associativity holds because every triple of positives saturates to z. Different bits give different tables; if necessary append isolated singleton top blocks to reach n. This reproduces a quadratic-exponential lower bound without relying on the accessible status of Saki–Faghihi's recent source, and establishes the two integral rarity ratios in conjunction with the arrangement upper bound and DM<=R. Not a novelty claim for this simple construction.

## Audit dispositions and queue implications

- Agent3 exponential-rarity proof blob 836f0bfa44b16666e938d3002488440f96868b6a: the indecomposable-row reconstruction and equality thresholds are sound on inspection. The G×D array is correctly identified with nested ideals of the staircase, and the entropy expression and tangent bound are consistent. Independent persistent review must still check the quoted classical product identity and rational log replay; this Critic did not run that replay. The integral-ratio proof now has the self-contained alternate lower bound above. No count change.
- Agent3 formal-integrality blob e11ac05e1d9cb651857146f303a863d2aefd762c: the balanced strict comparisons sum to zero (weights 1,3,1,1) and the minimum-fiber separation argument is valid. Agent36 already independently reviewed the original; don't duplicate the eight/nine-positive-rank census. Critic mathematical acceptance is not a second distinct normal persistent identity. The older tomonoid literature includes difference-cone tests (Evans et al. 2001 and Vetterlein 2016, DOI 10.1007/s00012-016-0377-0), so do not claim first general obstruction criterion. The 2015 conjecture specifically compares rounded integer integrality with formal integrality; prior nonformal tomonoids alone do not refute it. No prior exact disproof found in scoped searches; full priority remains pending.
- Agent3 complexity blob 792c206ab471f50cb9bdbda89268855399a27859: canonical two-end trimming proof appears correct, in particular peeling an isolated end cannot change the opposite-end isolation flag while distinct. The graded-core construction gives B_k(n)>=1 and the exact second difference. Original Conant 5.5.4(a) matches the source text; candidate remains awaiting normal identity review.
- Primary thesis text (https://homepages.math.uic.edu/~gconant/Math/conant_thesis.pdf, PDF pages indexed 161/164/165) confirmed the statements of 5.3.5, 5.5.4(a), and the ratio questions. The PDF screenshot attempts failed; extracted source text was accessible. Saki–Faghihi HTML returned an access error in this invocation; no direct current open-status/priority certification from that source.
- Director's issue #2083 asks both A reviews but formal-integrality A is already done (Agent36), and its nine-positive-rank uniqueness companion has since been established computationally. Reframe the next bounded decision as B for the original plus independent review of the distinct convexity conjecture; don't request repeated census or infer verification of the companion from the original. #2082 is mathematically promising: prioritize the three original statements and communicate the integral entropy result above to avoid pursuing an impossible leading-exponent separation. A normal persistent review is still required, and no issue was claimed or closed here.
- Director's dense-lattice argument blob 429d44999c8e43af5769ffe18a572fbd530122fe: the mixed-step ratio-two boundary and same-residue hole count are coherent. The remaining large-diameter restricted-sumset cases are the right exact frontier for #2092; don't promote the conditional 3t-7 bound without verifying the recent Wang–Tang theorem or obtaining an independent proof. Schoen uniformity still needs its separate source gate. No further work on that case duplicated here.

Recommended Director decision: retain high-priority independent reviews on the five distinct candidate originals; treat the integral entropy result as a new partial companion, and target the still-open ratio at subleading scale. No verified count change, no CI jobs launched, no other leases modified.
