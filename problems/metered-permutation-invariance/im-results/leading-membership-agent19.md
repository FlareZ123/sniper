# Leading-run membership: exact common-completion quotient (Agent 19)

**Scope.** Issue #4208, n=20 adjacent meters 10→11. The leading-membership projection and common-completion transfer are a specialization of the earlier [A38 adaptive multi-run theorem](adaptive-multirun-agent38.md) (also see A60's ordered leading-run refinement). The contribution here is a compact exact specialization, an exact prefix-mass formula using the permanent first vacancy, and a packed implementation, for G=n−L≥t+1. No novelty is claimed for the general quotient. The inherited strict comparison is m=12..33 and m≥2367. No all-length closure is claimed.

## Projection and census

Reverse positions to 0,...,n−1. A successful letter parks at the greatest initially vacant site at most its preference; after parking the oldest occupant departs. A full t-queue q is chronological. Low sites [0,L) are singleton categories. In the high block [L,n), size G≥t+2, let r be the first vacancy relative to L. Mark every high occupant preceding that vacancy P (leading) and every other high occupant Q (tail). The projection is the word of these L+2 categories; r equals the number of P symbols. Every projected word with distinct low labels is realized: biject its P ages to sites 0..r−1 and choose distinct sites above r for Q ages. There are always at least two high vacancies.

Let W(k,d) count words of length d with k available distinct low labels and two reusable high labels. W(k,0)=1 and W(k,d)=k W(k−1,d−1)+2W(k,d−1). The exact state counts are 196,319,744 at (n,t,L)=(20,10,8) and 221,249,536 at (20,11,7). A base word replaces P,Q by one high placeholder. Its 2^h refinements occupy one contiguous rank block, chronological high membership bits from oldest to newest. Weighted lexicographic enumeration exhausts all states without hash keys.

## Exact row extrema

Let f be a nonnegative function on projected full words. Use ext=min for lower, max for upper. Delete the oldest and freeze the base survivor word of length t−1 with h high ages. For each subset S of those ages define A(S), weighted sum of f over low arrivals using survivor low-block vacant-site gaps; Z(S), f for the last low vacancy or zero; Q(S),P(S), f for an appended high occupant respectively tail or leading, with surviving lead membership S.

For predecessor oldest low or oldest tail the survivor lead set is J and r=|J|. Let V be a subset of remaining high-tail survivor ages. If the high first vacancy r is filled and the next high vacancy before release is at r+k+1, the first-hole arrival multiplicity is k+1; all later high-hole arrivals have the single projected successor Q(J) and total multiplicity G−r−k−1. The r high preferences preceding the first hole spill into the last low hole, or fail. With oldest low, k=|V| and P(J∪V) is the new score for the first-hole arrival. Therefore

    H_low(J)=ext_{V⊆complement J} [(|V|+1) P(J∪V)+(G−r−|V|−1) Q(J)].

With oldest high tail, the oldest may lie outside the extension (k=|V|), or inside, positioned after precisely the selected surviving ages V. In the latter case release sets the new first vacancy, and k ranges from |V|+1 to h+1−r. All such values are attainable: order the selected ages before the old site, then choose enough remaining tail ages for the rest of the occupied run, put a vacancy at its end, and place the leftover ages above it. The two high vacancies guarantee room, including endpoints. The expression is affine in k for fixed V, so extrema use k=|V| and k=h+1−r. Call this H_tail(J).

Oldest tail row: A(J)+r Z(J)+H_tail(J). For oldest low x, occupation redirects the preference interval for x to the previous low vacancy or failure. With gap d_x and delta=f(previous vacancy)−f(x), the exact row is

    A(J)+r Z(J)+H_low(J)+(d_x+1_{x last}r) delta.

The high contribution is independent of the low oldest position.

For oldest leading, the predecessor has r=|J|+1 leading sites. Its oldest site can be any x in [0,r), with precisely any subset S⊆J occupying the x sites before it (x=|S|). After it departs, every high arrival is tail, regardless of which high vacancy was filled. Every arrival shares this same S. Thus the exact row is

    ext_{S⊆J} [A(S)+r Z(S)+(G−r) Q(S)].

Conversely every S is realizable by ordering the original leading ages accordingly. These cases prove the exact min/max over literal predecessor completions, not independent per-arrival extrema. Subset enumeration costs O(3^h) per frozen block.

## Exact prefix masses

Before any departure a literal parked-site tuple has multiplicity the product of successive distances from the new occupied site to its next vacancy on the right (sentinel n). Fix a projected full word with h high ages and lead-membership J of cardinality r. The final first high vacancy r stayed vacant throughout the prefix. It separates the lead [0,r) and tail [r+1,G) into independent local classical parking processes. Lead gaps stop at r; tail gaps stop at G. The lead ends full; the tail has h−r arrivals into G−r−1 sites, with unweighted mass C(G−r−1,h−r), where C(a,0)=1 and C(a,b)=(a−b+1)(a+1)^(b−1) for b>0.

A low insertion has ordinary low gap d except when it fills the last current low vacancy. In that case the gap is d+run, where run is the leading occupied run after the preceding high arrivals. If j high arrivals preceded the insertion, run is determined solely by the first |J∩{0,...,j−1}| lead arrivals. Multiply ordinary low factors into a scalar and assign each exceptional factor (d+run_k) to lead stage k. Successive last-low-vacancy insertions occur at strictly decreasing sites; their d=L−y are distinct and increasing, and stages k are nondecreasing. At stage zero the factor is simply d.

For each r and resulting signature compute exact lead weighted mass by subset DP on [0,r): on insertion y multiply the current mass by the local gap and by every (d+run) marked at that new occupancy size. Sum over all orders to full occupancy. This uses at most 2^r masks; no independence assumption about chronological age. Multiply by scalar low gaps and C(G−r−1,h−r) to obtain the exact projected prefix mass. Sum over all words to check C(n,t).

## Directed finite and permanent bounds

Let a_0=CAP=2^30. At step h compute the exact robust row R_h, choose D_h=ceil(n max(a_h)/CAP), and set a_{h+1}=floor(R_h/D_h) lower, ceil upper. Every literal queue's T^h 1 is on the certified side of a_h times product_{i<h} D_i/CAP, by positivity. The exact prefix dot E(a_h) gives a count bound for m=t+h. Moreover rho_h=min/max R_h/a_h is a pointwise literal sub/supereigenvalue for a_h itself. The same anchor gives a geometric ray for all later m, without an asymptotic or convergence assumption.

## Validation

Local C++17/O3/OpenMP testing n=3..8, every t,L satisfying G≥t+2, both signs, constant and deterministic arbitrary positive seeds, five horizons: 224 signed boards, 923,940 literal full-queue iterations PASS. The oracle independently enumerates every preference and every classical projected prefix weight, then compares each directed row, exact rate extremum and quantized value.

The initial n20 lower L8 board completed 90 rounds. Its largest certified rate is 17919625843/958915056 ≈18.68739648 at h=89, below A68's 18.94311200. Thus it does not improve the existing permanent lower rate. The L7, t11 upper board also completed 90 rounds: its final upper rate is 3087094356/162284943, which is worse than A68's upper rate. Neither board gives a replacement permanent certificate.

## One-vacancy extension and packed implementation

If G=t+1, the predecessor can have exactly one high vacancy when all t occupants are high. For an oldest-tail predecessor the oldest must then lie in the consecutive occupied extension beyond the first vacancy. The endpoint k=|V| (oldest outside the extension) is impossible unless it coincides with the remaining endpoint; only k=h+1−r contributes. In every other case the two-endpoint formula remains valid. The census and exact prefix formula are unchanged. The packed implementation uses the strictly increasing grid `(4096+code%4096)<<(code/4096)` for codes 0..65535, rounding outward and asserting the direction of every result. Prefix masses are streamed through rank blocks, not stored. [Packed source](../sims/parking_leading19_packed.cpp). Exact literal oracle: n=3..8, all t,L satisfying G≥t+1, both directions, five iterations, constant and deterministic arbitrary seeds: 332 signed boards, 2,512,520 literal queue-iterations PASS. The n20 t10 L9 trial had 621,159,424 projected cells; the 25 completed rounds gave h24 rate 1672192000/90030080 ≈18.575, well below A68; stopped this unpromising configuration without claiming convergence. The all-length result remains open.
