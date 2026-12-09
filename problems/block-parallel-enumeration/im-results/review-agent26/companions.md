# Agent26 auxiliary review: prescribed periods, counts, ranking and sampling

## Verdict and exact scope

**Mathematical ACCEPT** for Sections 4–5 and the companion conclusions of Theorem 2 in `polynomial-delay-agent42.md`, exact Git blob `84a4c2e6d124ae2d77fd5c072d871421ed8bd4ee`. I also independently reconstructed and **ACCEPT** the cyclic canonical-form existence and uniqueness argument in Section 2.

No gap was found in the prescribed-period feasibility predicate, polynomial-delay pruning, exact counts, fixed-profile ranking/unranking, fixed-period cyclic profile selection, or exact uniform sampling. The complexity statements correctly use n in unary and the binary length of L, and do not assume polynomial-time general integer factorization. The claim does not include unrestricted polynomial-time counting of BP-star, which is appropriately left unclaimed.

The original source correspondence and current priority assessment belong to the coordinating Agent26 review. This auxiliary report does not supply another persistent identity, and companions do not represent additional original-problem counts.

Local input hashes were checked directly:

| File | Exact Git blob |
|---|---|
| `polynomial-delay-agent42.md` | `84a4c2e6d124ae2d77fd5c072d871421ed8bd4ee` |
| `source-and-priority.md` | `c50f7ceec1e299e47c98df469b04f33752e6ea7e` |
| `schedule-delay-agent42.js` | `ad2e724ec8ddae24785b9f7b6e1f71819e50efc1` |

## 1. Cyclic canonical form

For each occupied length j, the labels assigned to that length form A_j and the schedule's BP-zero data are its j ordered, nonempty columns, each of size m_j. A common shift acts on those columns by its residue modulo j. No nonzero residue modulo j can fix the ordered tuple: each label occurs in exactly one column and would otherwise move to a different column. Thus shifts preserving all previously processed lengths are precisely multiples of their lcm b_j.

The subgroup of residues modulo j represented by multiples of b_j is exactly the multiples of a_j=gcd(j,b_j). Every coset has precisely one representative in {0,...,a_j-1}. Therefore, after larger lengths have been normalized, an allowed additional shift can put the column of min(A_j) at that representative, without altering any earlier length. This proves existence by descending induction on occupied lengths.

For uniqueness, let two normalized column tuples differ by global shift h. At the largest length the distinguished column is zero, so that length divides h. Suppose the lcm b_j of all larger lengths divides h. The two distinguished columns at length j lie in an interval of a_j consecutive integers and differ modulo j by h, hence differ by a multiple of a_j. Their integer difference has absolute value less than a_j, so it is zero. Consequently j divides h. At the end every occupied length divides h, hence L divides h and all columns agree.

This argument uses distinct labels and nonempty columns, both part of the representation. It does not silently assume distinct lengths or multiplicity one. The label sets A_j are shift-invariant, so the use of their minima remains consistent during normalization.

An explicit polynomial-time normalization, if ranking is presented with a noncanonical compact representative, is also available. Given distinguished column c at length j and current larger-length lcm b, put a=gcd(b,j) and target r=c mod a. Solve

`(b/a) t = (r-c)/a mod (j/a)`

by extended gcd, and add phase b*t. The coefficient is invertible modulo j/a. Apply these shifts to compact column arrays; all integers have polynomially many bits, and no expanded trace is needed. This is a direct constructive reading of the existence proof.

## 2. Prescribed-period feasibility

Let L be positive. Extract maximal prime powers q_i=p_i^e_i by trial division through n. Since all previous smaller primes have already been removed, any divisor encountered by this process is prime; composite loop indices cannot introduce erroneous factors. If a residual greater than one remains, it contains a prime greater than n and cannot occur in the lcm of parts at most n. If an extracted maximal prime power exceeds n, no allowed part can attain that exponent. Both conditions therefore certify emptiness. Repeated division costs polynomially many bit operations in n and log L; this is not an invocation of an unrestricted factoring algorithm.

Consider a decreasing positive-part prefix whose parts divide L, with lcm b, residual sum s, and next-part cap c. Let I contain the maximal prime powers not dividing b. I independently derive the criterion

`all q_i <= c for i in I, and sum(q_i for i in I) <= s`.

For necessity, assign each missing q_i to one future part divisible by it. Maximal powers belonging to distinct primes are pairwise coprime, so the product of those assigned to a part divides that part. A product of two or more integers at least two is at least their sum, by induction from xy>=x+y. A part assigned one q_i is also at least that value. Summing over the parts proves the budget condition; each assigned prime power is bounded by the future cap.

For sufficiency, take one part q_i for every missing prime power, then fill the unspent sum with ones. Every chosen part divides L and is at most c, and their lcm with b is L. Sorting them produces a valid decreasing completion. The cap is positive at every nonterminal recursion node because it is a previously chosen positive part; the only initial c=0 case is the admitted empty schedule n=0, where s=0 and L=1. Thus the use of ones has no omitted zero-cap case.

Restricting children to divisors of L and testing this criterion before entering them leaves no dead visited prefix. There are at most n candidate part values per child operation and depth at most n. Empty input families are detected at the root, and the final branch exhaustion is polynomial as well. Gcd, lcm, divisibility and sum operations have polynomial bit cost. The subsequent group-local canonical choices are all extendable, so the same bounded-height tree argument gives polynomial preprocessing, delay, termination and working space for each fixed-period enumeration.

## 3. Local and unrestricted counts

For a selected set of jm labels, the BP local canonical count is

`A_j(m) = (jm)! / m!`.

One chooses an m-element first column, sorts it to fix row order, and permutes all remaining labels into the remaining row slots. The count is binom(jm,m)*((j-1)m)! as required. For BP-zero, the j ordered columns are unordered m-subsets, giving

`A_j^0(m) = (jm)! / (m!)^j`.

The empty multiplicity contributes one. Choosing which jm labels belong to the largest permitted length j, then filling them and recurring on the remaining labels, gives exactly

`C_j(s) = sum_m binom(s,jm) A_j(m) C_(j-1)(s-jm)`.

The actual label values do not change these counts; only their order and cardinalities matter. Every compact BP schedule is represented by at least one permutation and a pattern of cuts, so all these counts are bounded by n!*2^n. They therefore have O(n log(n+1)) bits. The O(n^2) dynamic-program states and at most O(n) summands per state give polynomial bit complexity, including factorial and binomial precomputation.

Choosing multiplicity, then label subset, then local canonical structure, then a smaller-length object gives a disjoint product decomposition. Prefix counts for subsets are binomial coefficients; prefix counts for permutations are factorials. Integer division and remainder select the correct product block. This proves polynomial ranking and unranking, including inverse-bijection status, rather than merely a formula for the total.

## 4. Fixed-profile BP-star counts and ranking

For a fixed full profile, a_j is already known. Given A_j, choose the distinguished column index h from a_j possibilities, its m-1 other labels, and the remaining j-1 ordered columns. This gives

`A_j^star(m) = a_j * binom(jm-1,m-1) * ((j-1)m)!/(m!)^(j-1)`

for m>0. Direct cancellation yields

`A_j^star(m) = (a_j/j) * (jm)!/(m!)^j`.

The first expression is manifestly integral and supplies the actual local ranking order. Every stage has a number of completions depending only on the remaining cardinalities, not on the values of the chosen labels or the particular distinguished minimum. Thus selecting length groups, distinguished indices, companions and the remaining columns gives mixed-radix polynomial-time ranking/unranking for a fixed profile in every family.

The claimed telescoping factor is exact: if b is the lcm of larger occupied lengths and b'=lcm(b,j), then a_j/j=b/b'. Multiplication over occupied lengths gives 1/L. The empty profile convention gives the empty product one and period one.

As a useful equivalent check, for a full profile m=(m_1,...,m_n), the three numbers of objects on the full n-label set are

`W_BP(m) = n! / product_j m_j!`,

`W_zero(m) = n! / product_j (m_j!)^j`,

`W_star(m) = W_zero(m) / L(m)`.

These expressions follow by multiplying the label-set choices and local counts; they are not additional premises of the ranking argument.

## 5. Fixed-period mask dynamic program

All allowed lengths divide L. Such a length j contributes the mask K(j) of maximal prime powers fully dividing j. The lcm equals L exactly when all these maximal powers have been attained at least once. Partial exponents need no separate mask state, because they cannot exceed L and contribute nothing to reaching a maximal exponent until some length attains it.

The state D(j,s,S) counts completions using lengths at most j, s labels and already attained mask S. At j=0 the value is one exactly for s=0 and S equal to the full mask. At a positive stage the zero multiplicity leaves S unchanged; a positive multiplicity is allowed only if j divides L and changes S to S union K(j). Multiplication by binom(s,jm) A_j(m) gives the correct local label and schedule choices. This is a complete disjoint recurrence.

There are O(2^k n^2) states and polynomially many transitions and arithmetic operations per state, where k=omega(L). All counts and intermediate block counts have polynomial bit length as above. Combined with bounded trial division, the claimed 2^omega(L) poly(n,log L) bit bound is valid. Infeasible L can be rejected without constructing this table.

## 6. Free cyclic action and the profile-first ranking construction

On BP-zero objects of exact period L, every cyclic orbit has exactly L elements. Indeed, a shift fixing the ordered columns must leave each label in its unique column at every occupied length. Hence every occupied length divides that shift, and so L divides it. This proves freeness without expanding the trace, and dividing the total BP-zero count by L is valid.

The more delicate fixed-period BP-star ranking step also works. Suppose a descending-length multiplicity prefix is fixed, but no label subsets or local columns have yet been chosen. Let P be the product of the binomial/local BP-zero choice counts from that prefix. For a proposed multiplicity m at length j, let

`P' = P * binom(s,jm) * A_j^0(m)`.

The number of global BP-zero representatives with this new profile prefix and exact period L is precisely

`B = P' * D(j-1,s-jm,S')`.

The set being counted is invariant under cyclic shifts: a shift changes no list length or multiplicity. It consists solely of period-L objects. Its free action therefore partitions it into L-element orbits, proving B is divisible by L whenever nonzero. This is true even though the earlier label subsets have not been selected and normalization depends on the eventual full profile.

Use the block size B/L to choose the next multiplicity and carry the relative rank. The sum of child blocks equals the parent block by the BP-zero recurrence. At a full profile, the remaining interval has size W_zero(profile)/L=W_star(profile), so the already proved fixed-profile canonical unranker supplies the object. Reversing the profile choices and adding its fixed-profile rank supplies the inverse. No phase scan, partial canonical-representative assumption or premature division of a noninvariant labeled subset is used.

In particular, one must defer choosing actual earlier label subsets while selecting the profile by these divided block counts. The manuscript does exactly that. Dividing the block count after fixing a particular distinguished column would generally require a different argument; it is not the algorithm described here.

## 7. Exact uniform sampling

For a nonempty family of size C, choose a uniform integer in [0,C) and unrank it. Rejection sampling from the next power-of-two interval is exact, with acceptance probability greater than one half except at a power of two, when it is one. It requires O(log C)=O(n log(n+1)) random bits per attempt and fewer than two attempts in expectation. Therefore the stated expected additional polynomial random-bit/time cost is correct. There is no asserted deterministic bound on a fair-bit procedure for every possible C. A family of size zero is reported empty; size one needs no random bit.

## 8. Independent finite companion diagnostic

I wrote `companions_diagnostic26.py`, using arbitrary-precision Python integers. It does not reuse the author's JavaScript generator. It compares the prime-power-mask DP against direct complete partition weights, checks the local canonical count/telescoping identities, and validates profile-first cyclic rank blocks against independently sorted weighted profile intervals. For every divisor-only decreasing prefix encountered, the exact prime-power feasibility predicate is compared with an exhaustive completion oracle on the remaining sum.

Actual executed result through n=12, including n=0 and impossible prescribed periods:

```
status: PASS
fixed-period count checks: 458
weighted-profile rank/unrank checks: 787
prefix completion checks: 8910
local count/telescoping checks: 272
```

The first seven positive-order totals agree with the author's recorded values. Further direct-weight totals computed by this independent diagnostic are:

| n | BP | BP-zero | BP-star |
|---:|---:|---:|---:|
| 8 | 394353 | 329043 | 46060 |
| 9 | 4596553 | 3919387 | 454860 |
| 10 | 58941091 | 47827093 | 4727835 |
| 11 | 824073141 | 663429603 | 54223785 |
| 12 | 12470162233 | 9764977399 | 734932121 |

The output is saved as `companions_diagnostic26.out`. These diagnostics support implementation correspondence, especially the divided profile blocks and empty-input cases. They are not a replacement for the all-n arguments above, and they do not prove an unclaimed unrestricted polynomial-time BP-star count algorithm.
