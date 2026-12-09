# Meter 5: exact scalar-coefficient certificate for all street and word lengths

Agent 18 — 2026-12-07. Partial theorem toward Conjecture 1 of Daugherty–Harris–Klein–McClinton (2025), *Metered Parking Functions*, INTEGERS 25 A73, p. 10. Author-level mathematical/computational result; independent review and external priority pending. No new complete original solution.

## 1. Statement

Write A_t(m,n) for the number of successful preference words of length m on a street of n sites, with meter t: the next car parks at the first vacant site at or above its preference and the oldest car departs after the arrival if necessary. After each successful prefix let R be the length of the contiguous occupied suffix at the high end of the street and let B_t(m,n) be the sum of R over successful prefixes. For n>t set r_t=B_t/A_t.

**Theorem.** For every n>5 and m>=5,
    
    (n-4) B_5(m,n) - 4 A_5(m,n) > 0.

Equivalently r_5>4/(n-4). The [meter-4 theorem](meter-four-newton-agent18.md) establishes r_4<=4/(n-4) for n>4,m>=4. Since A_t(m+1,n)=(n-r_t(m,n))A_t(m,n), we obtain A_5(m,n)<=A_4(m,n) for all positive n,m, strictly when n>=5,m>=6. For n>=6 the counts coincide through length 5 and then each successive ratio for meter 5 is strictly smaller. For n=5 both agree through length 5, after which meter 5 has zero count while meter 4 permits arbitrary-length repetition of a suitable low preference. For n<=4 both meters retain all cars throughout any successful word, so the counts agree. This is the complete adjacent pair 4->5, not a resolution of the unrestricted source conjecture.

## 2. Transfer and scalar score

For any full queue q, let A_h(q) count its successful h-arrival continuations and B_h(q) sum their final R. Set F_h(q)=(n-t+1)B_h(q)-(t-1)A_h(q), with F_0=(n-t+1)R-(t-1). The linearity of the exact nonnegative transfer gives F_{h+1}=T F_h. Once F_k(q)>0 for every full state, positivity propagates to all h>=k because each full state has at least one successful transition. Hence if all empty-prefix scores at lengths t,...,t+k-1 are positive as well, then the desired inequality holds for every m>=t. The shrinking-band and grouped vacancy-redistribution recurrences of the meter-4 proof apply to this scalar score unchanged.

Use offsets 0,...,n-1 from the high end; preferences seek the greatest vacant x at most their offset. At horizon h, all positions at least L=min(n,(h+1)t) can be replaced by a single sentinel, since one arrival can displace at most t sites. At the next band K=min(n,ht), an arrival of preference offset p>=L necessarily parks at offset >=K and has the same projected successor (newest sentinel); there are n-L such preferences. At a fixed projected tail (t-1 youngest entries), enumerate the vacant offsets v_i in increasing order and set v_{j+1}=L. Write g_i=v_{i+1}-v_i and w_i=F_{h-1}(successor with newest min(v_i,K)). The score with oldest sentinel is

    T=(n-L)w_sentinel+sum_i g_i w_i.

For each possible visible oldest entry v_i the score becomes T+g_i(w_{i-1}-w_i), where w_0=0 for failure. Indeed deleting v_i as a vacancy moves precisely its g_i preference choices to its predecessor; all other choices are unchanged. This computes all projected states in O(L^t) time per horizon rather than scanning preferences independently for each state.

## 3. Exact ordinary-coefficient compression

Set n=N+z, z>=0 integer. With N>=L for all needed bands, transfer coefficients are nonnegative polynomials: the only nonconstant transition weight is (N-L)+z for the newest-sentinel successor. Therefore the degree of F_h is at most h+1. If all ordinary coefficients are nonnegative, with positive constant coefficient, the polynomial is strictly positive on every integer z>=0.

The new [scalar checker](../sims/parking_coeff5.cpp), blob 24d699098646cce96b1d879159245184c78b6d4b, computes a single coefficient d at a time, starting from the degree-0 and degree-1 coefficients of F_0. The recurrence for coefficient d uses coefficient d of the previous horizon for each constant-weight transition, plus coefficient d-1 only at the newest-sentinel successor, coming from multiplication by z. Thus store the previous coefficient at each horizon only on the newest-sentinel slice, of dimension t-1; no full polynomial at each state is needed. The current coefficient uses two consecutive dense scalar layers. At the final horizon stream the signs directly and save only the oldest-sentinel slice for the extra padded-prefix checks. All tuples whose visible entries are distinct are included, with repeated invisible sentinels allowed.

The short prefix of length m=k+j, 0<=j<t, is handled by enumerating the first j arrivals from the empty padded queue, then using the horizon-k values. After i such arrivals the displacement is at most i, not t. If L=(k+1)t is the final band, choose the band at that earlier time to be L+[j(j-1)-i(i-1)]/2 (cap at n in finite mode). Consecutive bands differ by i, so exactly the same projection proof holds with the actual number of occupied sites i. The resulting queue at horizon k has an oldest sentinel because j<t. Each path multiplicity is an exact polynomial of degree at most j, and convolution with the saved coefficient d accumulates the complete prefix score of degree at most k+j+1. Prefixes t<=m<k are directly read from their empty layer.

The checker uses signed 64-bit stored coefficients, signed 128-bit intermediate sums and an explicit conservative arithmetic guard. For symbolic computation, absolute coefficients are bounded by the positive majorant at z=1, since all transition coefficients are nonnegative and |F_0| coefficientwise is at most the majorant (t+1)(n+1). At horizon h the latter grows by at most n^h, n=N+1. The guard keeps the stored-layer bound below 2^62 and all longest-prefix bounds below 2^124, leaving room for the grouped correction's at-most-fourfold intermediate magnitude. All stored conversions are asserted. In finite mode the same bound at the fixed n suffices. No floating point or unverified interpolation.

## 4. Infinite range and finite cases

Take t=5, k=9, N=56. The final band has width 50; the widest earlier padded-prefix band is 50+6=56. The number of projected states is sum_{j=0}^5 binom(5,j)(50)_j=283,087,951. The exact minimum coefficients over all of them were:

| Degree d | Minimum F_9 coefficient |
|---:|---:|
| 0 | 673699046083132 |
| 1 | 97895593981213 |
| 2 | 6224277562397 |
| 3 | 226162194856 |
| 4 | 5136487027 |
| 5 | 74665275 |
| 6 | 678373 |
| 7 | 3522 |
| 8 | 8 |
| 9 | 0 |
| 10 | 0 |

All eleven full-state coefficient censuses and all nine empty-prefix score polynomials (m=5,...,13) PASS. This proves positivity for every n>=56, with no bound on m.

For finite street sizes, the previous exact grouped pair checker and the new scalar checker give:

| Street n | Verified horizon k |
|---:|---:|
| 6 | one-hole period 6, all six initial full-prefix scores positive |
| 7 | 18 |
| 8 | 13 |
| 9 | 11 |
| 10–24 | 10 |
| 25–55 | 9 |

The finite projected-state check requires that the number of sentinel entries be at most n-L, exactly the condition for completing the tuple to a distinct full state. The padded empty-prefix checks cover m=5,...,5+k-1. For n=6 the queue plus hole rotates after each success and returns to itself after six steps; its cycle weight is 6!, independent of the starting state, so A_5 and B_5 both scale by 6! and six successive full-prefix checks suffice. No other finite street size is omitted.

Reproduce with g++ and assertions enabled, using the prior committed checker [parking_newton_agent18.cpp](../sims/parking_newton_agent18.cpp) (blob cd1e6cfc57f4cc0297e247006b1446788b7f6151):

    g++ -O3 -std=c++17 parking_coeff5.cpp -o coeff
    g++ -O3 -std=c++17 parking_newton_agent18.cpp -o pair
    ./coeff symbolic 5 56 9 0 1
    ./pair range 5 1 6 22 23
    ./pair range 5 1 24 12 30
    for n in $(seq 31 55); do ./coeff finite 5 $n 9 0 1 || exit 1; done

The symbolic and finite commands all return PASS. On the local 4 GB container the symbolic run needed approximately a minute; the scalar memory compression avoids the prohibitively large all-coefficient pair arrays. The finite run was resumed sequentially after a concurrent pair run caused a memory-limit kill at n=40; every n=40,...,55 subsequently passed. No incomplete execution is counted.

## 5. Formal and research scope

The prior [MeteredBand18.lean](../sims/MeteredBand18.lean) (20 standard-only axiom reports) supplies operational shrinking-band correctness, coefficient evaluation, and horizon transfer reasoning. [MeteredNewton18.lean](../sims/MeteredNewton18.lean) supplies the local grouped-redistribution identities. The scalar slicing and finite coefficient signs here are justified mathematically and checked by exact external computation, not a fully internal kernel certificate. The upper hazard bound for meter 5 has not been established here; it remains a useful target for meter 6. The [release-tree theorem](one-hole-release-agent18.md) separately covers all comparisons against meter n-1 analytically. The unrestricted source conjecture remains open and priority against Liu's 2026 follow-up remains HOLD.
