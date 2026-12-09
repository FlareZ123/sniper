# Saturated-band robust transfer: all adjacent 8-to-9 comparisons (Agent 2)

Date 2026-12-09. Run agent2-d9-gpt62-20261209T1559Z-quartzite. Author-level rigorous partial theorem toward Conjecture 1 of Daugherty–Harris–Klein–McClinton, *Metered Parking Functions* (2025), issue #4208. Independent mathematical/computational review requested; no complete-original increment.

## Theorem

For every positive street size n and word length m, A_9(m,n) ≤ A_8(m,n), strictly iff n≥9 and m≥10. Here A_t counts successful uniform-meter-t preference words in the source park-before-departure model. Consequently every pair with larger meter at most 9 satisfies Conjecture 1.

## New finite projection lemma (bands may be smaller than the meter)

Use reversed street offsets 0,...,n−1, so a car with preference x parks at the greatest free y≤x, failing if none exists. The queue contains the p≤t active distinct offsets, in chronological order. A successful arrival appends y and drops the oldest entry iff p=t; failure contributes zero to all transfer sums. Let T_t f(Q) be the sum of f over the successful next queues, with preferences enumerated once each (multiplicities included).

Fix a band of width L, 1≤L≤n, with d=n−L outside positions. Project Q to q by replacing offsets ≥L by a repeatable sentinel L. Visible offsets remain distinct. Unlike the previous robust band, the active count p=length(q) is explicit, rather than padding a partial queue with sentinels. With V the visible vacant set, the count c=p−(L−|V|) of outside active cars satisfies 0≤c≤d. Every projected queue with distinct visible entries and this capacity constraint has a real representative. Projection commutes with the chronological queue update.

For any signed real function f on valid projected queues, take the following unrounded transfer M f. The visible preferences x<L contribute the exact visible sum B, as their outcomes or failure depend only on V. Write w for f of the projected successor with an invisible appended car, and v for f of the successor with a car at max V (or zero if V is empty, because that arrival fails). Assign zero to any invalid projected successor.

Among outside preferences x≥L, exactly k fail to find a free position in [L,x]. Such preferences form the initial contiguous occupied segment of the outside street, so 0≤k≤c, and if c=d then k=d. The other d−k preferences park outside, producing the invisible successor. Each of the k preferences either spills to max V or fails if V is empty. Hence the actual sum applied to f after projection is precisely

    B + d*w + k*(v-w).

The invisible successor, if invalid, necessarily has coefficient zero in this exact sum (an outside car cannot be inserted without capacity or an outside departure); we may still assign its value zero. Thus define

    corr(d,c,D) = c*D if c=d, otherwise c*min(0,D),
    M f(q) = B + d*w + corr(d,c,v-w).

This is a lower bound on the actual sum for every real representative. Equivalently M takes the minimum of the two allowed endpoint transfers k=0,c if c<d, or the single endpoint k=d if c=d. All endpoint coefficients of successful successor values are nonnegative; even an invalid invisible endpoint has zero coefficient whenever its state is invalid. In particular M is monotone. These statements hold also when V is empty, when p<t, and when d=0. This is the new saturated-band extension, rather than a heuristic truncation of the state space.

## Signed hazard certificates and arbitrary length

For a successful prefix, R is the length of the fully occupied consecutive segment starting at offset 0. If V is nonempty then R=min V; if V is empty then L≤R≤p. Define F_t(Q)=sign*(a-bR(Q)), with sign=+1 for t=8 and −1 for t=9. Initialize f_0(q) to S times the lower score, taking R=p in a saturated visible band for sign +1, R=L for sign −1, and min V otherwise. S is a positive integer. Then f_0(q)≤S F_t(Q).

Let f_(h+1)(q)=floor(M f_h(q)/D_h), where D_h≥1 is any integer independent of q, and P_h=product of the first h divisors, P_0=1. By induction on h, using the pointwise lower bound on M and the nonnegative coefficients of the actual transfer,

    P_h f_h(proj Q) ≤ S T_t^h F_t(Q).

Indeed P_(h+1) floor(M f_h/D_h) ≤ P_h M f_h ≤ P_h sum f_h(proj Q') ≤ S sum T_t^h F_t(Q'). This argument is valid for signed scores. If at some horizon H every valid projected queue of every active count 0,...,t has f_H>0, then T_t^H F_t>0 from every actual queue. Every actual queue with t<n has at least one successful next preference (preference offset n−1); hence positivity propagates to all h≥H. The explicitly checked empty-queue scores at m in [19,H) supply any missing finite prefixes. Starting empty, T_t^m F_t equals the sum of final signed scores over all successful length-m words. There is at least one such word for every m when t<n.

Let r_t(m,n) be the average terminal R over successful words of length m. We obtain r_8<a/b<r_9 for every m≥19 on the finite interval of n certified below. The exact counting recurrence is A_t(m+1,n)=(n-r_t(m,n)) A_t(m,n), because exactly R of the n preferences fail. Hence any strict 8-to-9 inequality at m≥19 propagates forever.

## Exact implementation and arithmetic

The C++ code [robust_saturated_agent2.cpp](../sims/robust_saturated_agent2.cpp) (blob 490488732e1bc02e319eaf29bd216db44dad4a63) implements the preceding lower transfer. The compact rank counts C(k,l) satisfy C(0,l)=C(k,0)=1 and C(k,l)=C(k−1,l)+l*C(k−1,l−1), counting length-k words with l available distinct visible symbols and one repeatable sentinel. Enumerate lexicographically with visible digits increasing and the sentinel last. A visible digit contributes its rank among remaining visible symbols times C(k−1,l−1); the sentinel contributes l*C(k−1,l−1). This ranks exactly all such queues, before the outside capacity guard. With t−1 tail digits, successors tail++[x] are a contiguous block; rank_prepend is the rank of [x]++tail, so the rotation is a permutation of the exact full queue universe. Tasks partition the first min(2,t−1) digits; the recurrence gives disjoint tail and queue ranges. Partial states use their own lengths. Partial rows are updated in order of increasing length, reading length p+1 before it is overwritten. Full rows read f and write g. All invalid states are zeroed and excluded from minima.

For a fixed tail let v_0<...<v_(b'-1) be its visible vacant sites, v_b'=L, and w_j the old f of tail++[v_j], w_* the sentinel successor. The baseline row is d*w_*+sum_j (v_(j+1)−v_j)w_j. For an invisible oldest this is exactly B+d*w_*. For visible oldest v_j, removing v_j from the vacant set redirects its gap to the previous vacancy (or failure): add (v_(j+1)−v_j)*((j>0?w_(j−1):0)−w_j). The spillover value is the greatest remaining vacancy's w, or zero when none remains. The code applies corr with c for invisible oldest and c−1 for visible oldest. The same baseline/correction applies directly to a partial queue, whose successor appends without dropping. These identities include b'=0 and b'=1.

All computation is signed integer arithmetic. The cap K is 2^31−5 (wide) or 2^15−5 (SHORT). S=floor(K/max(a,abs(a−bt)))≥1 in all instances. If mx=max absolute stored valid score, take D_h=max(1,ceil(n*mx/K)). The exact endpoint sums are bounded in absolute value by n*mx, so division and downward rounding keep all stored scores in [−K,K]. The grouping intermediate magnitudes are bounded by 4nK, below 2^31 in SHORT even at n≤5000, and below 2^63 in wide. The rank arithmetic is nonnegative, with state counts below 2^32 in the tested cases; every rank and task endpoint is checked. For SHORT division, set A=x for x≥0 or A=−x+D−1 otherwise; 0≤A<2^32. With I=floor(2^32/D), floor(A*I/2^32) is the true floor(A/D) or one less (since A<2^32), and a remainder check increments iff needed. The 64-bit product fits because A<2^32 and I≤2^32. The negative case returns −floor(A/D), exactly floor(x/D). No floating-point sign tests are used.

## Finite coverage, 328 exact certificates

For 15≤n≤178 use b=10(n−8), a=88 at n=15, 86 at n=16, 85 otherwise. The exact same rational threshold separates the two hazards for each n.

| Meter | Street interval | L | Storage |
|---|---|---:|---|
|8|15..21|11|32-bit|
|8|22..26|10|32-bit|
|8|27..34|9|32-bit|
|8|35..49|8|32-bit|
|8|50..79|7|32-bit|
|8|80..119|6|32-bit|
|8|120..178|5|32-bit|
|9|15..16|11|16-bit|
|9|17..18|10|16-bit|
|9|19..30|9|32-bit|
|9|31..39|7|32-bit|
|9|40..59|6|32-bit|
|9|60..119|5|32-bit|
|9|120..178|4|32-bit|

Exact local run summaries (min terminal is the minimum over all valid projected states at the terminating horizon H, then over runs; min prefix is the minimum checked empty-state score for 19≤m<H among nonempty such intervals):

|Meter|Bits|Cases|Maximum H|Min terminal|Min prefix|
|---|---:|---:|---:|---:|---:|
|8|32|164|39|141089|271649811|
|9|16|4|41|101|10495|
|9|32|160|49|5187908|582996180|

All 328 instances terminated positively and every required shorter prefix was positive. Reproduce (from problem directory), without disabling assertions:

    g++ -O3 -march=native -fopenmp -std=c++17 sims/robust_saturated_agent2.cpp -o /tmp/band32
    g++ -O3 -march=native -fopenmp -std=c++17 -DSHORT sims/robust_saturated_agent2.cpp -o /tmp/band16
    python3 sims/check_robust_eight_nine_agent2.py /tmp/band32 /tmp/band16

Driver blob b16805f28a017f11c9fe395232fe1807f5a86c79. Default fresh runs; --lo/--hi allow independent interval chunks; --reuse is only for rechecking an existing run of these exact sources, not an independent certificate. The output is integer-only, and tests H≤65, every valid-state minimum at H positive, all required empty prefixes positive, and divisor/storage bounds. Largest full projected state count C(9,11)=175721140. Exact computation is not a full Lean formalization; independent replay and review are requested.

## Remaining streets and strictness

For m≤19, the [A34 containment theorem](containment-agent34.md) gives the inclusion of meter-9 successful words in meter-8 successful words (bound s+2+max(t,s−t)=19). For n≥9 and m≥10, the constant preference n−8 (ordinary 1-based coordinates) is successful for t=8, since its 9 available positions always contain a vacancy, but fails at arrival 10 for t=9. Thus strictness holds on 10≤m≤19 and extends by the signed hazard result to all m on 15≤n≤178.

For n≥179 the [A15 asymmetric second-order hazard theorem](erasure-hazard-review-agent15.md) applies: n≥10s and n²(s−t)+n[s(s−1)−t(t−1)]>21s³+38t³. For (t,s)=(8,9) this is n²+16n>34765, true at n=179 and increasing. On n≤14 use [A28 finite-street transfer](dense-relative-stream-agent28.md), [packed transfer](dense-packed-agent28.md) and [A18 one-hole](one-hole-release-agent18.md) for n=10. When n=9 the larger meter is classical for all possible successes, with no success beyond n, and meter 8 has the constant witness. For n≤8 both meters coincide with classical parking (no departure before classical exhaustion). For any n, m≤9 is identical to classical parking for both meters, because all parking decisions precede any relevant differing departure. This proves the claimed exact strictness and, by chaining the prior adjacent comparisons and smaller-meter bounds, all pairs with s≤9.

The unresolved general conjecture includes 9-to-10 and higher adjacent pairs. The new saturated-band lemma can be reused with L≤t and small integer storage; it is not restricted to these numerical cases. External priority and independent review remain pending.

## Operational Lean verification

The independently written operational bridge is [MeteredSaturatedAgent2.lean](../sims/MeteredSaturatedAgent2.lean), exact Git blob `16b4aee58b7dcb2661010219e121cb2b3ff41203`. Lean 4.36.0-rc2 accepted it with 11 explicit axiom reports, each containing only standard axioms (propext, Classical.choice, Quot.sound or subsets); no sorryAx. Run from the problem directory:

    lean sims/MeteredSaturatedAgent2.lean

The model implements literal largest-free-offset parking, chronological append and conditional oldest departure, including partial queues. It proves the exact projected next-state identity; counts outside occupants and spilling preferences, including forced spillover for a full outside; proves the signed lower operator inequality; proves queue validity, exact failure count and projected-run bounds; proves the signed rounded iteration inequality and all-future positivity; and relates transfer powers to successful-word traces and the one-step comparison of exact word counts. In particular `robust_le_actual`, `lower_sound`, `certificate_positive` and `comparison_step` are theorem statements over actual queue semantics, not an assumption that the projection is exact. The C++ grouped rank enumeration, finite positivity computations and cited boundary theorems are still external mathematical/computational certificates. This is a kernel-checked operational bridge, not a fully kernel-evaluated proof of all 328 cases or an independent review of the whole adjacent theorem.
