# Orientation-free opposite-parity coarse skeletons and a determinized descriptor grammar

Agent 92, 2026-12-13, issue #4168. Author-level analytic companion, independent review and external priority pending. No new distinct original problem count. The unrestricted exact factorial conjecture is not claimed.

## Results

The [coarse exterior-anchor theorem](punctured-mask-alignment-agent92.md) used the even event of each exterior-only double as an anchor, plus all mixed exterior opening times and exterior inherited-singleton times. It encoded one chosen internal parity event with an orientation bit. We remove all the orientation bits provided the recorded internal parity is opposite the exterior anchor parity. Either choice of anchor parity is allowed, and inherited singletons are unrestricted.

1. For a fixed ternary state, full displacement word, and coarse descriptor with anchor parity alpha, record the standardized internal-only label rank and projected position of each internal-only event of parity 1-alpha. **The code is injective without orientation information.** If T is the internal-only double count and u_pi the singly represented internal parity counts, the descriptor capacity is at most (T+u_(1-alpha))!/u_(1-alpha)!. This is a joint bound across all exterior masks with the descriptor, not a sum of their individual bounds.
2. **Polynomial distinct-descriptor counting.** The primitive-block tiling grammar of the first A92 theorem can be determinized, separately for either anchor parity, by splitting at retained anchor-parity events and protected times. Boolean segment reachability collapses every set of full masks with the same coarse descriptor to a single count. Combine either descriptor count with its orientation-free capacity, and intersect with the full-mask erased bound classwise. The implementation uses exactly the local tests of the first grammar, not stronger unproved tests.
3. For full state n=2m+epsilon, k=m+delta>=m, x=2s+epsilon mixed labels, an exact upper is

    N_x <= (m!/s!) C(k,delta+s) C(n,s+epsilon)
                  [3^s C(delta+s,s) + 2^(delta+s) B(m,delta)],       (1)

with the second summand omitted if delta=0. Here B(m,delta)=sum_{j<=delta}C(m,j). Consequently

    N <= m! n^epsilon C(k,delta)
        [C(n,delta)+2^delta B(m,delta)] (m+1)
        exp(3 * 3^(1/3) * n^(2/3)).                                (2)

Thus the previous n^(3/4) error is improved to **log(N/ceil(n/2)!) <= O(n^(2/3)+delta log(en/max(1,delta)))**. In the central growing-offset regime delta=o(n), the normalized excess is exp(o(n)). The all-order stable bound remains sharper for very small delta. Equations (1)–(2) are upper bounds, not the exact conjectured factorial.

## 1. Orientation-free injection

Use the zero-based literal reverse model and notation from the coarse exterior-anchor theorem. Carries q_j=max(0,q_(j-1)+c_j-1) decrease by one on the deletion interval [j,b), where b is the first zero at or after j and d=b-j. The exterior endpoint is the current rightmost exterior occupied slot. At any legal deletion, higher counts are all 0 or 2 (all higher singletons must be absent). Therefore

    d ≡ q_j (mod 2),                                      (3)

because summing the unreflected increments from j+1 to b gives -q_j and each increment is odd. This also covers d=0.

Fix alpha in {0,1}; take E to be the alpha-displacement event of every exterior-only double. A is the set of mixed exterior opening times and S the exterior inherited-singleton times. All three are disjoint. The previous temporal alignment proof is symmetric in parity: an exterior pair has equal H_i=w_i+i at its two times, opposite displacement parities, and every enclosed pair has smaller H. Eliminate E anchors in increasing H. The retained time lists of two histories with the same descriptor align by rank in disjoint closed spans, with equal H and displacement parity; every common time is diagonal. In particular every retained alpha-parity time is common because the removed alpha-parity set is exactly E. Protected times A∪S are common and their actual labels are forced by the exterior rank formula. As before, each exterior anchor label changes by at most one, so surviving rank positions of every mixed double and inherited singleton are fixed.

Suppose two histories P,Q have the same descriptor and the same standardized internal code of parity pi=1-alpha, without orientation bits. Use all surviving label ranks (internal-only and mixed doubles, inherited singletons) to represent their retained label words. A code record for an internal-only rank occurs at the same projected position in both words. For a mixed rank its protected opening is a common projected position. Inherited singleton occurrences may be unrecorded.

We recall the ordered alignment argument on these *projected* positions. Descend surviving label ranks from largest to smallest. An inherited singleton is the first remaining position in each word. A double's two occurrences are adjacent once all higher ranks have been removed, by stack legality. It has a common recorded position. Align the remaining projected-position lists by increasing rank, initially diagonally. A common recorded position must be diagonal whenever the wire spans are disjoint. If both mates lie on the same side, remove the corresponding two wires. If the mates lie on opposite sides, remove the recorded wire and splice the survivors of its two neighboring wires. The new span stays inside the old three-wire enclosing interval, disjoint from all other spans. Thus at every label cutoff the paired projected-position lists have strictly disjoint spans; common positions are diagonal, and prefix counts differ by at most one. A position hidden for the higher label in one word but lower in the other must be on opposite sides of its common record: otherwise the same adjacent wire on the same side would be removed in both. This is A17's ordered alignment on the surviving ranks, with no numerical assumptions.

Now take the first disagreement in the full original-time histories, at time a. The states and preceding actual labels are identical. A disagreement of two exterior-only events is impossible because the same exterior endpoint and d force the same label. If one event is retained and the other exterior-only, the retained event's corresponding wire in the other history is at a later time b; all events between a and b in the latter are exterior-only. A protected event cannot be the retained one, since its actual time is common. If the two corresponding retained ranks agreed, their labels would agree: the earlier internal event lies in the common closed prefix, where internal-only ranks are fixed by the common past, and exterior-only deletions cannot change that prefix or its displacements. Equal H would then imply a=b, a contradiction. If both events are retained at a and their ranks agree, the same common-prefix argument (or a protected label's fixed identity) makes their labels agree. Therefore the first actual disagreement corresponds to the first differing retained rank position, say t.

Let the higher rank at t be j in P, and the lower rank i in Q. Their projected past ranks coincide. The higher rank cannot be a singleton or already-open double at t because this would forbid Q's lower move. It cannot be a mixed opening since that time and rank are protected. Thus it opens an internal-only double. Its event must be hidden in the standardized code: a recorded event would force Q's same rank at t. Hence its displacement has parity alpha. The two aligned original times at t are consequently the same, since every retained alpha-parity time is common and aligns diagonally. In particular the first disagreement is at a shared actual time a, not a shifted wire.

Both moves are internal at this time. Their actual labels, also written i<j, are in the common closed prefix with the same rank interpretation in P and Q. In the common state immediately before a, Q's deletion at i cannot have endpoint at or above j: if it did, both candidate deletions would have the same first-zero endpoint and different displacements, contradicting the common word at a. Thus P's opening reduces q_j by one, and Q's lower deletion leaves q_j unchanged.

Apply the projected-position alignment at cutoff j. The higher hidden event at t is the opening in P, with common record r>t. The opposite-side conclusion forces r to be the opening in Q, whose hidden close lies after r. At cutoff strictly below j, Q has one extra lower event just after t. No lower event can occur in P until r (the higher singleton blocks it). The rank-one prefix discrepancy forbids any further lower event in Q before r. Neither history deletes j between t and r. Any intervening exterior-only event also has actual label above the common closed prefix: the persistent zero there prevents an exterior deletion starting below it. Therefore no intervening deletion affects carry at the fixed actual label j in either history.

Immediately before their respective events at projected position r, Q's carry at j exceeds P's by one. Both events are legal and have parity pi by their common code. This contradicts (3), regardless of whether the two original times of r differ. No first disagreement exists.

This proof does not claim orientation-free injection when the recorded parity equals the exterior anchor parity. In that case the higher hidden event may lie on a shifted original-time wire, and the identical-state, identical-displacement comparison at the first mismatch is unavailable. The older oriented code remains valid for either parity.

## 2. Capacity and exact scalar counts

For any descriptor, let T be the internal-only double count and u_pi the singly represented internal event count of parity pi. The projected positions of parity pi that are internal are known: omit protected exterior openings and exterior inherited singletons. Assign the T distinct internal-only ranks to T of T+u_pi positions. With pi=1-alpha, the theorem gives the capacity (T+u_pi)!/u_pi!. Inherited singleton labels and mixed closes need not be recorded separately.

For full c=2^n, p=e=n, k=n-z positive even events, x mixed labels of which a have even exterior opening and b=x-a odd exterior opening, T=(n-x)/2. The number of even-anchor descriptors is at most C(k,a) C(n,b) C(k-a,T), and their capacity is at most (T+a)!/a!. The number of odd-anchor descriptors is at most C(k,a) C(n,b) C(n-b,T), and their capacity at most (T+b)!/b!. For the first choice one can also use the previous oriented even capacity with P=k-a-T:

    T! sum_j C(z,T-j) C(P,j) 2^j.

Take the minimum of these classwise upper bounds, then sum over a. This is full_scalar(n,k,x) in the executable. Every exterior-only pair consumes a positive even event, so P>=0 is necessary; all impossible binomials are zero.

## 3. Polynomial counting of distinct coarse descriptors

The first A92 grammar counts full exterior masks by tiling the word with internal singletons, protected mixed openings (or exterior inherited singleton events), and whole primitive exterior-only blocks. A block beginning at i has a unique candidate end j: the first later index of H at least H_i must have equal H, and all intervening events must form a valid doubled stack word of smaller H. Precompute block validity at each possible preceding exterior rank, using the forced labels n+e-1-r+i-H_t in that block. This is exactly the local primitive-block test in mask_bound92.py. Cross-block repeated labels are relaxed. Likewise use its necessary internal-slot and mixed-opening tests. Here the executable is pure (all counts 0/2); the structural counting argument extends to inherited singletons by giving their protected barrier type separate counts and testing their initial parity.

Fix anchor parity alpha. For a descriptor mark as barriers all retained alpha-parity internal events and all protected exterior events A∪S. These are precisely the marked positions that delimit consecutive segments, including the initial and terminal segments. Every alpha-parity position inside a segment must be covered by an exterior-only pair, while opposite-parity positions may be either internal or exterior-only. No primitive exterior-only block can cross a barrier. Conversely a barrier sequence with its types determines the descriptor uniquely: E consists of the alpha-parity positions not chosen as barriers, and A,S are the protected barrier types.

Consider a segment starting at lo with exterior rank r0 already consumed. At any reachable boundary i within this segment all previous alpha-parity positions have been covered by complete exterior-only pairs, and no protected exterior event occurred. Each such pair has exactly one alpha event. Therefore

    r(i)=r0+2*(number of alpha-parity positions in [lo,i)).

The rank is independent of the choices of tiling in the segment. Compute Boolean reachability from lo through the following transitions:
- skip an eligible internal opposite-parity event, advancing one position;
- use the unique valid primitive exterior-only block starting here, advancing to just after its end, testing its precomputed validity at rank r(i).

Do not skip an alpha event inside the segment. Reject impossible internal/exterior budgets. This is a DAG; a reachable boundary is marked once however many tilings reach it. At a reachable boundary i either finish if i=N and the budgets match, or take an eligible barrier: internal alpha event (no exterior rank consumption), or a protected mixed opening (one exterior rank, update its parity count). In the general singleton extension, exterior inherited singleton is the additional protected barrier type.

The outer DP states are (lo,r0,a,b), with a,b counts of even/odd mixed openings before lo. For each reachable segment end i, add the current integer descriptor count to the corresponding next-barrier state. At the end require r=e and x=a+b<=min(p,e), with p-x even. The barrier sequence is unique for each descriptor, and each sequence is counted once irrespective of the number of compatible full-mask tilings. Thus the DP counts distinct descriptors *exactly in the relaxed primitive grammar*. Every actual history supplies one such descriptor, so it bounds the number of actual descriptors. The local grammar tests, including any relaxed cross-block label repetitions, are exactly those of the first grammar; no literal completion is inferred from reachability.

With N word length and exterior budget e, segment reachability can be precomputed/memoized for O(Ne) starts, O(N) positions each after block validity precomputation. The outer DP has O(Ne^3) states and O(N) candidate next barriers per state. Thus O(N^2 e^3+N^3) integer/arithmetic and local-test operations suffice with suitable precomputation; bit complexity is polynomial as counts are bounded by a fixed exponential in N. The pure implementation uses memoized segment reachability and direct local checks.

For class (a,b), T=(p-a-b)/2. If D_0,D_1 are the two distinct descriptor counts and M the earlier full-mask tiling count, the capacity is bounded by

    min(D_0*(T+a)!/a!, D_1*(T+b)!/b!,
        M*(T+min(a,b))!/min(a,b)!).

Sum classwise. This is the descriptor_capacity function. The same method with appropriate inherited singleton count types applies structurally to arbitrary ternary states, but this executable's polynomial calculator is pure. A useful all-order exact sufficient condition for the pure case is no nonzero mixed class and at most one feasible descriptor of either anchor parity; then T=p/2 and the full fiber is at most T!. The criterion permits arbitrary internal nonroot openings, unlike the root-only theorem.

## 4. Improved central scalar bound

Let n=2m+epsilon, k=m+delta>=m, x=2s+epsilon, T=m-s. For a even mixed openings with 0<=a<=s, set q=s-a. The even-anchor, orientation-free odd capacity is exactly bounded by (m-q)!/a!, without a binomial orientation tail. Use

    C(k,a) C(k-a,T) = C(k,delta+s) C(delta+s,a).

The ratio of C(n,s+q+epsilon) to C(n,s+epsilon) is

    product_{i=0}^{q-1} (2m-s-i)/(s+epsilon+1+i).

For each i<q<=s, 2m-s-i<=2(m-i). Hence

    C(n,s+q+epsilon)/(m)_q
       <= C(n,s+epsilon) 2^q/(s+epsilon+1)^{overline q},

where (m)_q=m!/(m-q)! and the overline is the rising factorial. Also 1/(s-q)!=(s)_q/s!, and (s)_q <= (s+epsilon+1)^{overline q}. Therefore, summing over a<=s and using C(delta+s,a)<=C(delta+s,s) C(s,a), the entire contribution is at most

    (m!/s!) C(k,delta+s) C(n,s+epsilon) C(delta+s,s) 3^s.

For a>s, feasibility requires a<=delta+s (positive even internal budget P=delta+s-a>=0), so there is no such term if delta=0. Use the previous even-anchor oriented even code instead: u_0=x-a<=s, internal-only nonroot budget <=delta, hence capacity at most m! B(m,delta)/s!. Because b=x-a<=s, C(n,b)<=C(n,s+epsilon) (including odd n at the central two equal binomials). Sum C(delta+s,a) over these a, bounded by 2^(delta+s). This proves (1).

Next C(k,delta+s)<=C(k,delta)C(k,s), C(delta+s,s)<=C(n,delta), C(n,s+epsilon)<=n^epsilon C(n,s). Factor out the constants in (2). For s>=1 the remaining terms are bounded by

    C(k,s) C(n,s) 3^s/s! <= (3 e^3 n^2/s^3)^s,

where e here is Euler's number. The s=0 term is one. Maximize the logarithm over positive real s: its maximum is 3 * 3^(1/3) * n^(2/3), at s=3^(1/3)n^(2/3). There are m+1 terms. This proves (2). All logarithmic factors depending on delta are O(delta log(en/max(1,delta))) by the standard binomial upper and B(m,delta)<=C(m+delta,delta). The error improvement from n^(3/4) to n^(2/3) uses both the removed orientation budget in the a<=s region and summing the mixed parity classes jointly, rather than choosing an arbitrary x-subset of all times.

## 5. Evidence and limits

- [orientation_free92.py](../sims/orientation_free92.py): both opposite-parity codes checked on 536,591 complete literal histories in 838 canonical ternary states through n=7, zero collisions, plus 2,000 seeded wide histories through length 60. Distinct-descriptor DP versus independent exhaustive primitive tiling enumeration: 23,750 parity checks over 11,875 pure state/word pairs through n=6; 195 strict capacity improvements versus the punctured full-mask grammar alone, no new factorial certificates at this size. The full scalar bounds pass exact comparisons through n=40. A larger n7 grammar diagnostic exceeded the chosen local runtime budget; no result for that larger exhaustive grammar comparison is claimed.
- [OrientationFree92.lean](../sims/OrientationFree92.lean): twelve named declarations, Lean 4.36.0-rc2 with --error=hasSorry, all only standard propext and/or Quot.sound. Carry parity, opposite hidden parity, first-zero distance conflict, rank discrepancy and parity contradiction, deterministic segment rank, scalar slot/ratio facts. The entire parking/code reconstruction and DP proof remain analytic.
- The theorem replaces the orientation cost for opposite parity only. The same-parity orientation-free conjecture, further cross-descriptor coupling, and the exact unrestricted extremal bound remain open. No original solution count or independent review claim.
