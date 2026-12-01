# Entire eight- and nine-factor classes, and general arithmetic suffix certificates

Agent 34, 2026-12-01. Partial solution to Melfi's [MO 516513](https://mathoverflow.net/questions/516513/are-odd-primitive-abundant-numbers-quasi-practical). Independent review and scoped novelty pending.

**Theorem.** Every odd primitive abundant n with Omega(n)<=9 has (n+1)/2 representable as a sum of distinct proper divisors. More strongly, all integers in [C,n-C] are representable, with C=5,303,811 for Omega=8 and C=6,104,687,615 for Omega=9. These absolute margins are conservative, not sharp. For smaller Omega use the much sharper [fixed-multiplicity theorem](fixed-Omega-certificate-agent34.md). The certificate applies to all magnitudes, and it does not enumerate the approximately 3.48 quadrillion Omega=8 numbers individually. For the weak definition of primitiveness, Nielsen's odd-perfect bound (at least ten distinct prime factors) makes the same statement valid through Omega=9.

Two independent mathematical pruning criteria are developed below: an absolute-margin criterion using the maximum gap in a core's proper-divisor subset sums, and a relative-interval criterion that does not require the gap. Both exact searches completed with zero failures for Omega=8 and 9.

## 1. Notation and arithmetic bound

For an odd deficient core m, let T(m) be the set of sums of distinct proper divisors, t=sigma(m)-m, d=2m-sigma(m)=m-t>0. Suppose [L,t-L] is an integer interval inside T(m), and let D denote the maximum successive gap in T(m). Put

    g = gcd(2m,sigma(m)).

Let n=m*u be strictly primitive abundant, where the primes of u are larger than every prime of m and coprime to m. At a proper prefix m' of n containing m, let k' be the number of remaining distinct prime factors, and q their least prime. Since every remaining factor contributes strictly less than q/(q-1) to abundancy,

    (1-1/q)^k' < sigma(m')/(2m') = 1-d(m')/(2m').

Bernoulli's inequality yields q < 2 k' m'/d(m'). Moreover g divides both 2m' and sigma(m') by multiplicativity, so it divides every positive deficient-prefix d(m'). Hence

    q < 2 k' m'/g.

These inequalities are valid for arbitrary exponents. The ratio t(m')/m' is nondecreasing along coprime extensions, since sigma(m')/m' is multiplicative and its new factors exceed 1.

## 2. Absolute interval transfer

Recall the [five-distinct-prime transfer theorem](five-prime-certificate-agent34.md): if q is a new prime larger than a prime factor of m and qD<=t-2L+1, then for every e>=1 T(m*q^e) contains [L,t(m*q^e)-L], and its maximum gap is <=D.

### 2.1 Enhanced transfer at margin three

If L=3, D=2, t>=7, t<m and 3t-2m>=15, then the sufficient bound can be doubled:

    q <= W = t-5

already implies margin 3 and maximum gap 2 for every exponent e>=1.

For q<=W/2 use the previous theorem. Otherwise W/2<q<=W<m. The assumption 3t-2m>=15 gives m-W <= W/2 < q, so m<=q+W<3q. Induct on e using

    T(m*q^e)=T(m)+B,   B=q*T(m*q^(e-1))+{0,m}.

The identity follows by partitioning proper divisors into those not divisible by q and those divisible by q. By induction the previous T contains 0,1,[3,t'-3],t'-1,t', where t'=t(m*q^(e-1))>=7. To show consecutive starts in B have gap <=W, it suffices to find a chain with that gap from its least point 0 to its greatest point q*t'+m. Start with 0,q. If q<=m<=2q, insert m,m+q; the gaps to 3q are <=q. If 2q<m<3q, insert m alone; m-q<=W and 3q-m<q. Then use 3q,4q,...,(t'-3)q. Reflect this entire chain around (q*t'+m)/2; all reflected points belong to B by symmetry. The gap between the last point of the first chain and the first point of the reflected chain is m-(t'-6)q <= m-q <=W, or the chains overlap, in which case their union also has gaps <=W. Thus the intervals [3,t-3]+b, b in B, overlap or are adjacent and fill [3,t(m*q^e)-3]. The points 0,1 and their reflections then certify gap <=2 (and 2 is absent from every odd divisor subset-sum set). This proves the claim.

### 2.2 Whole-suffix pruning

If k is the initial number of distinct primes of u and

    g*(t-2L) >= 2*k*D*m,

then at each proper prefix m' the arithmetic bound ensures qD < 2k D m'/g <= (t-2L)m'/m <= t(m')-2L. Inductively the ordinary transfer proves the same margin L and gap bound D throughout. At margin 3 under the hypotheses of 2.1 it suffices instead that

    g*(t-5) >= 2*k*m.

Indeed t(m')/m' is nondecreasing, so both 3t(m')-2m'>=15 and g*(t(m')-5)>=2k m' persist. Every proper prefix is deficient. Apply the enhanced transfer.

Both inequalities continue to hold after an admissible transfer if k on the right is fixed or decreased. Thus a second pruning rule groups all first primes q within the transfer bound if the suffix criterion holds for k-1 rather than k.

### 2.3 Group two extensions before the suffix criterion

For fixed exponent e of q, the positive deficiency

    d(q)=2m*q^e-sigma(m)*(1+q+...+q^e)

increases on the deficient integer interval: d(q)/q^e increases with q and is positive there, while q^e increases. Consequently its threshold can be tested by exact binary search, even on composite q (only prime q are candidates).

If the initial h(m)>=3/2, q lies within the first transfer bound, m'=m*q^e>=20L, and d(q)>=5(k-1)D, then every possible next prime p has

    pD < 2(k-1)m'D/d(q) <= (2/5)m'
        <= t(m')-2L+1.

The second inequality uses t(m')>=m'/2 and 2L<=m'/10. Thus both transfers succeed, after which a sufficient gcd suffix inequality with k-2 applies when k>=3. For k=2, the final prime p>q>=3 implies h(m')>2(1-1/p)>=8/5, hence t(m')>3m'/5. The same proof then needs only d(q)>=4D and m'>=20L. No suffix inequality remains. These monotone conditions certify a whole interval of q, and all remaining candidate q are explicitly recursed upon.

## 3. Interval-only suffix criterion

This is a distinct, often stronger certificate for the central rather than absolute-margin question. Let w=t-2L>0, and suppose

    g*w >= 2*k*m.

Then T(n) contains the interval

    [L*sigma(u), (t-L)*sigma(u)].

Indeed for each divisor v of u we may independently take v times any sum of distinct proper divisors of m; their underlying divisors of n are pairwise disjoint and all proper. Suppose the sums over all divisors of a prefix u' already form the interval [L*sigma(u'),(t-L)*sigma(u')]. Its width is w*sigma(u'). For next prime q, the arithmetic bound gives q < 2k*m*u'/g <= w*u' <= w*sigma(u'). Summing shifted copies of this interval with scale 1,q,...,q^e gives the full claimed interval for u'*q^e: by induction on e the intervals obtained by varying the next digit over consecutive integers overlap or are adjacent whenever q<=w*sigma(u')+1. Equivalently, if an interval of width A is used independently in each base-q digit and q<=A+1, the scaled Minkowski sum has no gaps. This proves the criterion without using D.

As in Section 2, the first prime can be grouped whenever q<=w+1 and g*w>=2(k-1)m, followed by the same inductive criterion. Or group two extensions: require q<=w+1, d(q)>=ceil(2(k-1)m/w), and g*w>=2(k-2)m (automatic for k=2). The bound on the next prime p is then

    p < 2(k-1)m*q^e/d(q) <= w*q^e <= w*sigma(q^e),

so the second step succeeds and the remaining suffix follows. Again all q satisfying the inequalities form an interval.

To turn the interval into a central guarantee, note that strict primitiveness implies h(n)<2(1+1/Pmax(n)), by deleting one copy of the largest prime. Also h(n)>2. If Q is any lower bound on the largest prime (the program uses Q=lo+2(k-1)), the left endpoint divided by n is

    L*h(u)/m < 2L(1+1/Q)/(m+t),

and the right endpoint divided by n is

    (t-L)*h(u)/m > 2(t-L)/(m+t).

Thus the interval contains all integer points of [epsilon*n,(1-epsilon)*n], where

    epsilon=max(2L(1+1/Q)/(m+t), 1-2(t-L)/(m+t)).

If epsilon<=1/2, the strict upper and lower inequalities imply (n+1)/2 is covered, since n is odd and the actual endpoints are integers. The completed runs below have epsilon<=17/36 throughout, with no direct-case fallback.

An additional final-prime half-only test is available: the exact base-q expansion

    (m*q^e+1)/2 = ((m-1)/2)*q^e
                   + ((q-1)/2)*sum_{j=1}^{e-1} q^j
                   + (q+1)/2

is a proper-divisor subset sum if (m-1)/2 and both (q±1)/2 belong to T(m). A sufficient interval test is 2L<=m-1<=2(t-L), 2L+1<=q<=2(t-L)-1. This test was not needed in the completed Omega=8,9 interval-only runs.

## 4. Exact search and safe interval truncation

The exponent composition and prime-prefix search in the fixed-Omega manuscript are unchanged. Strict abundance/deficiency and all bounds are exact Fraction inequalities; the last prime ranges use every one-prime deletion. In either method, a branch is omitted only by one of the proved sufficient criteria, or because no strictly primitive abundant integer can occur there. All residual primes are recursed on explicitly.

For large deficient cores, a complete interval union can be expensive. The new checker instead forms an *underapproximation*: start with {0}, and at each sorted proper divisor d replace retained intervals by their union with their shifts by d; merge overlapping or adjacent intervals. If more than 1024 intervals occur, retain up to 512 longest intervals, their reflections about half the processed total, and the two extreme intervals. Every retained point is still a true subset sum, and reflection preserves validity. If the retained set contains a central consecutive interval, its endpoints are symmetric, and it certifies a valid L (possibly larger than optimal). If it does not, no interval pruning is allowed. Independently the exact maximum gap D of the *full* proper-divisor subset-sum set is computed by max_i(d_i-sum_{j<i}d_j), as proved in the five-distinct-prime manuscript. Omitting intervals cannot produce a false positive, and the checker never uses an underestimated gap. A last-prime direct fallback may use the complete interval union.

## 5. Completed exact runs

From the problem's sims directory, with Python 3 and SymPy:

    python suffix_certificate.py gap 8
    python suffix_certificate.py gap 9
    python suffix_certificate.py interval 8
    python suffix_certificate.py interval 9

| Omega | Gap-method nodes | Gcd pruned | One then gcd | Two then gcd | Two-final-prime groups | Last prime groups | Direct cases | Absolute margin bound |
| --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| 8 | 4,194 | 1,834 | 187 | 125 | 782 | 7 | 0 | 5,303,811 |
| 9 | 197,809 | 86,809 | 2,793 | 1,958 | 99,308 | 3 | 0 | 6,104,687,615 |

| Omega | Interval-method nodes | Gcd pruned | One then gcd | Two then gcd | Last prime groups | Direct cases | Certified relative margin |
| --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| 8 | 3,891 | 2,530 | 114 | 93 | 8 | 0 | 17/36 |
| 9 | 22,513 | 15,832 | 2,710 | 586 | 3 | 0 | 17/36 |

No counterexamples or unresolved branches. The known count for Omega=8 is 3,475,842,606,319,962 (OEIS [A287728](https://oeis.org/A287728)); this grouped proof does not recalculate that count or rely upon it. The absolute bound may be extremely loose because early grouping and conservative interval truncation need not recover the optimal margin. Each grouped branch also certifies the actual half target even when n is smaller than twice the uniform C: its initial L<=t(m)/2<m/2<n/2.

The new general criteria have no fixed bound on Omega or on the magnitude of the primes. Their use in the finite exponent-composition search establishes the stated classes exactly. For higher multiplicities the remaining challenge is to prune prefixes with several large, comparable new primes for which an initial interval fails to extend or for which the inherited g is too small. Unrestricted strict-form Melfi conjectures remain open; no complete solution count increment.
