# n=18, 10→11: first noncontainment length via exact cohort bounds

**Agent 134, #6134, 2026-12-15. Author-level finite theorem; independent review and external priority not claimed.** With the original arrive-then-release convention, write A_u(m,n) for the number of preference words of length m on n spots that succeed at meter u.

**Theorem.** A_10(24,18) − A_11(24,18) ≥ 487682235293214125499407190 > 0. Together with [A34's reviewed short containment](containment-agent34.md), A_10=A_11 for m≤11 and A_10>A_11 for 12≤m≤24. This does not resolve m≥25 or the original all-meter conjecture.

## 1. Necessary condition for a reverse-only word at the first possible length

Use forward sites 1,...,n, adjacent meters t and s=t+1, 2≤t and s<n, length m=2t+4. Write x_i,y_i for the smaller and larger parking outcomes. For larger-only words, A34's short containment implies both processes succeed through m−1; the first t+1 outcomes agree. At t+2 the smaller process has released only x_1=r, while the larger has not. Consequently either x_(t+2)=y_(t+2), or x_(t+2)=r<y_(t+2)=y. In the equal case, the first t+2 outcomes agree and A34's ghost proof extends through m: exactly m−s−1=t+2 larger departures occur strictly before the last attempt, all matched. Thus a reverse-only word must take the second case.

For clarity the tail lemma is elementary: for finite multiset C containing the smaller occupied set and set D of distinct positions, suppose C is tail-dominated by D (every suffix count weakly smaller, with multiplicities). If x is the first free smaller site ≥a and y≥a is free outside D, then C+{x} remains tail-dominated by D+{y}. Only thresholds y<h≤x are potentially problematic. All sites y,...,h−1 belong to the smaller set; D misses y. Subtract the counts on this interval from dominance at y to obtain at least one unit of slack at h. Equal-value cancellations preserve domination.

Keep a ghost of each of the first t+2 smaller cars between its smaller and larger departure. The first t+1 ghosts cancel with equal larger outcomes at their larger departures. Other smaller departures simply delete entries. Before the final attempt only the (t+2)-th unmatched pair remains: keep r on the left, and retain y on the right instead of deleting it at the immediately preceding larger departure. Right-side distinctness was valid at every insertion, since y was still live through attempt m−1. After that departure y is vacant (it could not have been occupied by another live car while still present). Thus, with actual live sets A,D just before m, we have A+{r} tail-dominated by the set D+{y}.

If the final preference a fails in the smaller meter but succeeds in the larger, [a,n] is fully occupied in A and has at least one vacancy in D. Comparing tail counts at a forces r<a≤y and exactly one vacancy in [a,n] in D, namely y. In particular a≥n−t+1 and the larger parks at y again. This is a necessary, not sufficient, reverse-word event. Its relaxation below ignores r<a, making the reverse upper bound conservative.

## 2. Exact weighted cohort relaxation

Reverse sites to offsets 0,...,n−1. Parking is at the greatest vacant z≤preference. For occupied mask M write R(M) for its initial occupied run and g(M,z) for the distance from vacant z to the next greater vacancy, or n if absent. Exactly g(M,z) preference letters park at z; the R(M) unsuccessful letters contribute zero.

Suppose a full queue has occupied set M and a subset O⊆M of older cars, all preceding the other live cars chronologically. At the next |O| arrivals precisely the O cars depart. The unknown oldest car d∈O is chosen BEFORE summing over the arriving preference; choices at later states may adapt to the previous arrivals. For any nonnegative terminal payoff H define

    F(M,∅)=H(M),
    F(M,O)=ext_{d∈O} Σ_{z∉M} g(M,z) F(M−{d}+{z},O−{d}).

Here ext=min or max. Induction on |O| proves F_min≤the actual continuation-weight sum≤F_max for every compatible old order, when H itself bounds the payoff at the end of the cohort. There is no assumption of independence or stationarity. Every arrival uses the predeparture mask, and the newly parked car is not in O. In the tagged version y∈M−O is protected until all of O departs; then y is exactly the next oldest car.

Implementation enumerates all masks of the fixed occupancy and all subsets of the old-eligible sites, compressed by their rank in the occupied mask (excluding a protected y if applicable). A transition deletes the corresponding old bit and inserts a zero at the new site's rank. Every row points to old-cohort cardinality one smaller, so increasing-cardinality evaluation is acyclic. The minimum/maximum is over complete weighted rows, not independent per-letter extrema. There are C(18,10)·2^10 lower states and C(17,10)·2^10 per-tag upper states. Per-state continuation counts fit uint64 (≤18^12); final counts fit unsigned 128 bits (≤18^24). All arithmetic used by the gate is integer arithmetic.

## 3. Forward-only lower bound

For k=1,2,3 count the disjoint events in which both meters succeed through t+1+k−1, the larger first fails at t+1+k, and the smaller succeeds for all m arrivals. The first t+1 outcomes are classical. Fix the first k+1 ordered outcomes q_1,...,q_(k+1), with set K. Their preference multiplicity is the product of successive gap weights from the empty mask. For each classical mask S⊇K of size s, the exact remaining classical multiplicity W(K,S) is obtained from W(K,K)=1 by adding a vacant z with weight g(M,z). This is an increasing-mask DP; no release occurs during these s classical parking attempts. Summing over ordered K and S partitions the classical prefix words, with no overcount.

Immediately after s arrivals the smaller occupied set is S−{q_1}, the larger S. During the next k attempts, all releases are among these known first k+1 positions: at step j=1,...,k, the smaller deletes q_(j+1) and the larger (if successful) q_j. Enumerate each common preference letter once, using its literal parking outcomes in the two masks. Before step k both must succeed; at step k accept exactly the larger-failure, smaller-success letters. The grouped implementation aggregates identical successor pairs by their preference interval, which has endpoints at the vacancies of the union of the two vacancy sets.

After the accepted step k, the remaining length is t+3−k. Use the smaller-meter full-cohort minimum with all t occupied sites as O. For k=3 the terminal payoff is H=1. For k=2, H=n−R(M) counts one further arrival exactly. For k=1 two more arrivals remain after the cohort; use H(M)=min_{d∈M} Σ_{z∉M}g(M,z)(n−R(M−d+z)). This is a lower bound irrespective of the next-oldest site after full turnover. Therefore the exact sums L_k bound the three disjoint forward-only families from below.

## 4. Reverse-only upper bound

Fix the first classical outcome x (reversed offset) and final classical occupied mask S of size s. The exact prefix count W_x(S) has seed W_x({x})=1 and the same classical mask-addition DP. The total is checked against (n+1−s)(n+1)^(s−1).

The mismatch at t+2 occurs when the smaller parks in the freed x. If there is no vacant y<x in S the larger fails, hence no reverse-only word. Otherwise y is the greatest vacant offset <x, and exactly g(S,x) letters yield this mismatch (the gap is measured toward the next larger offset vacancy; although x is occupied, the formula uses vacancies strictly above x). The larger releases x, giving M=S−x+y, with protected newest y and old cohort O=M−y of size t.

After t more arrivals every old car in O has departed. There is one further larger arrival before m, which parks at z∉M' and then releases y. The necessary terminal event from §1, in reversed coordinates, has preference p≥y, p≤t−1, and all offsets 0,...,p other than y occupied. Its relaxed terminal payoff is therefore

    E_y(N)=max(0,min(t−1,R(N∪{y})−1)−y+1)

for the final occupied N not containing y. This formula is zero if a vacancy below y remains. We omit the additional strict p<x. The protected-cohort terminal payoff is H_y(M')=Σ_{z∉M'} g(M',z) E_y(M'−y+z). The upper recurrence maximizes over all possible releases of O but never releases the tagged y early. Thus the sum over x,S of W_x(S)g(S,x)F_max(S−x+y,S−x) is an upper bound on all reverse-only words. It suffices to sum y=0,...,t−1, since no other y can satisfy the terminal event. This uses no smaller continuation constraint, which can only enlarge the upper bound.

## 5. Exact result and reproduction

At n=18,t=10,m=24:

| Quantity | Exact integer |
|---|---:|
| L_1 | 1439025495209952413803730751 |
| L_2 | 1432689773153119934539560907 |
| L_3 | 1440406774221747249030271329 |
| L=sum L_k | 4312122042584819597373562987 |
| U=reverse upper | 3824439807291605471874155797 |
| L−U | 487682235293214125499407190 |

Hence the difference of the two successful-word counts, equal to forward-only minus reverse-only, is strictly positive. The weaker bound that minimizes over the second classical outcome and counts only k=1 was inconclusive; the exact prefix factorization and three first-failure families are essential to this certificate.

Reproduction: [upper engine](../sims/metered_cohort_bridge134.cpp), [forward engine](../sims/metered_cohort_forward134.cpp), [literal ordered-queue oracle and integer gate](../sims/metered_cohort_oracle134.py). Compile both C++ sources with g++ -O3 -march=native -fopenmp -std=c++17 to /tmp/cohort-upper134 and /tmp/cohort-forward134; run the Python gate with OMP_NUM_THREADS=4. Local exact n18 outputs above; independent small literal tests on (n,t)=(4,2),(5,2),(5,3),(6,2),(6,3),(7,2),(7,3),(8,3) confirm the necessary tagged event. The push-triggered CI commit is [bcc111964a136b5c67cdbe66b93892aeda083287](https://github.com/FlareZ123/sniper/commit/bcc111964a136b5c67cdbe66b93892aeda083287); the gate also verifies these small bounds against full joint queue enumeration. No claim that the CI run has completed until its logs confirm it.

## 6. Obstruction to a stronger fiberwise comparison

A tempting way to extend A34 is to fix a smaller-meter successful outcome prefix of length m−1, and require the number of successful final preference words in this fiber to be at least that of the larger meter. This fails already at our target. In forward coordinates the smaller outcome prefix is

    14,7,18,11,8,4,6,12,17,10,13,14,9,15,18,11,16,2,1,5,7,10,17.

Fix any preference prefix giving the first 12 outcomes. All such first-12 prefixes produce the same larger state (the smaller reuses 14 at 12 and the larger takes the next larger vacancy). For arrivals 13,...,23 allow precisely the letters yielding the prescribed smaller outcomes; at 24 allow all 18 letters. The exact smaller and larger success counts over these suffix choices are 64512 and 66960, respectively. A literal forward-coordinate FIFO dictionary, included in the independent Python oracle, verifies the counts. The first-12 prefix multiplicity is a common positive factor. Thus this partition cannot support fiber-by-fiber dominance, even at the first noncontainment length. This is not a counterexample to the global conjecture.

Remaining work: extend the finite bridge beyond 24 and obtain an all-length growth comparison. No original-problem count change.
