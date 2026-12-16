# n=20 adjacent 9→10 at every length: one-step signed count potentials

**Theorem (author-level exact computational certificate).** Let A_t(m,n) count successful preference words in the original uniform-meter, park-before-departure model. For n=20 and all nonnegative m, A9(m,n)≥A10(m,n), strictly iff m≥11. This is a fixed-street case of Conjecture 1; independent review and external priority remain pending.

## One-step count-potential principle

The earlier [cyclic batch certificate](n15-9to10-cyclic-agent91.md) compares scores after one complete rotation of the age batches. The same signed monotone/homogeneous principle works directly on all partial and full chronological queues, in a quotient that does not change phase. In particular there is no need to certify a pointwise terminal hazard or evaluate a classical-prefix dot.

Write T for the exact nonnegative linear transfer on literal queues of length p≤t, including the empty queue. Each successful preference contributes its successor's value; unsuccessful ones contribute zero. For any length m, A_t(m,n)=(T^m 1)(empty). For a projection π and an integer score on its states, let M f be the minimum literal successor sum over all queues with the specified projection. Then M f∘π≤T(f∘π), for arbitrary signed f. M is monotone and positively homogeneous.

Set s=65520, f_0=σs on every projected state (σ=+1 for lower count, σ=−1 for upper). Choose a common integer divisor d_i≥1 and f_i=floor(M f_(i−1)/d_i) pointwise. Let P_i=d_1...d_i. All stored values in the runs have strict sign σ. The rounding direction and nonnegative transfer give

    P_i f_i ≤ T(P_(i−1) f_(i−1)) ≤ σ s T^i 1

on literal queues (suppress the pullback). Consequently L_i=P_i |f_i(empty)|/s is a lower bound for σ=+1, an upper bound for σ=−1.

At step i, compute the minimum ratio |f_i|/|f_(i−1)| for σ=+1, or maximum ratio for σ=−1, over **all partial and full projected queues**. Let R_i be this extremum. If d_i R_i≥λ for σ=+1, or d_i R_i≤λ for σ=−1, the signed inequality d_i f_i≥λ f_(i−1) follows pointwise (division by a negative entry reverses the inequality). Thus F=P_(i−1) f_(i−1) satisfies TF≥λF. For all m≥i−1,

    σ s T^m 1 ≥ T^(m−i+1) F ≥ λ^(m−i+1) F.

Evaluation at the empty state proves the permanent bound L_(i−1) λ^(m−i+1). The previously kernel-checked [CyclePotential91.lean](../sims/CyclePotential91.lean) supplies the signed monotone homogeneous iterate lemma using integer cross multiplication. This principle requires neither stationarity nor positivity of F, and the proof is not an inference from observed convergence of ratios.

For two meters, choose a common positive rational λ. Establish lower and upper invariant anchors h_L,h_U as above. For each integer m from 22 through M=max(h_L,h_U), compare the lower and upper bounds, using actual finite empty-score bounds at m≤the corresponding anchor and the exponential anchor bound after that anchor. If all comparisons are strict, every m≥M has both bounds multiplied by the same λ^(m−M), so the strict comparison persists forever. A34's [short-word containment](containment-agent34.md) covers m≤21, with strictness from m=11. This approach does not require the global minima/maxima of separately normalized finite counts to be separated.

## Grouped-site exact lower operator

Use A101's grouped capacity projection [grouped_transfer101.cpp](../sims/grouped_transfer101.cpp) and operational Lean correspondence [GroupedMeter101.lean](../sims/GroupedMeter101.lean). In reversed positions, a preference parks at the greatest available site at most its preference. Partition the street into consecutive site groups of positive capacities c_j. A queue becomes an age-ordered list of group labels, with no group occurring more than its capacity. Every such projected queue is realizable. For each projected queue, occupancies are fixed. In a nonfull group of size c with o occupied cells, exactly k of its preferences spill backward outside the group, where k is the initial consecutive occupied run in that group and 0≤k≤o. Every such k is possible, independently in each nonfull group; specific ages can be assigned arbitrarily to occupied cells with the given label list. All other preferences in this group park in the group. Spill preferences reach the previous nonfull group (or fail if none); every fully occupied group also spills. The successor's group label depends only on that destination and queue update (append, drop oldest iff full).

If w is the score for parking in a nonfull group and v that for its previous nonfull group (zero if absent), the minimum contribution is c w + o min(0,v−w). Fully occupied groups contribute c v. The choices that attain these minima are jointly realizable across groups, hence the formula is the exact robust row, not merely a bound assembled from incompatible completions. A101's O(1) removal correction computes a row with an extra oldest label by increasing that group's occupancy by one; if saturated, merge its contribution and following full groups into the previous nonfull group and update the next nonfull group's predecessor. The source checks lex rank cardinalities and every cursor endpoint.

The new [grouped_cycle_agent91.cpp](../sims/grouped_cycle_agent91.cpp) adapts this exact operator to signed count potentials, stores unsigned 16-bit magnitudes, and uses d_i=max(1,ceil(n max |f_(i−1)|/65520)) to keep magnitudes ≤65520. Exact signed floor division, including the reciprocal correction, is the same arithmetic as A101. All calculations have bounded signed 32-bit row intermediates for n≤40; ratio cross-products use uint64. Every projected state appears exactly once at each iteration, including all partial layers. The exact ratio is accumulated via integer comparison, never a floating-point estimate. The independent [literal full/partial queue oracle](../sims/check_grouped_cycle_agent91.py) does not use this row formula: it enumerates all permutations at all lengths, every actual preference and all completions of the projection. It passed 840 configurations, 750,684 projected and 5,257,872 literal state-iterations, both signs, comparing integer extrema, empty scores, divisors and exact ratio at every step.

## Exact n=20 certificate

Common λ=19113/1000.

| meter | sign | group capacities | full states | anchor h | d_(h+1) R_(h+1) |
|---|---|---|---:|---:|---|
|9|+|1 repeated 9 times, 2, 9|96,646,627|44|784643/41052|
|10|−|1 repeated 8 times, 2, 10|123,818,896|40|116070/6073|

The first rate exceeds λ; the second is below λ, by exact cross multiplication. The [data file](agent91-pair-logs/n20-grouped-cycle.json) records every divisor, empty-score magnitude, minimum magnitude, and the terminal exact ratio. Both invariant inequalities have strictly positive score magnitudes over all partial and full states. The [verifier](../sims/verify_grouped_cycle_agent91.py) independently evaluates the state counts, exact rational rate and finite comparison at every m=22,...,44. All are strict; the weakest ratio of lower to upper bound is about 1.0484485213762957, at m=25. This finite window plus the one-step potential theorem proves the claimed all-length inequality. No numerical asymptotic inference is used.

Reproduce from the problem directory:

```sh
g++ -O3 -march=native -fopenmp sims/grouped_cycle_agent91.cpp -o /tmp/groupcycle
OMP_NUM_THREADS=4 /tmp/groupcycle 9 45 1 19113 1000 44 1 1 1 1 1 1 1 1 1 2 9
OMP_NUM_THREADS=4 /tmp/groupcycle 10 41 -1 19113 1000 40 1 1 1 1 1 1 1 1 2 10
python sims/check_grouped_cycle_agent91.py /tmp/groupcycle
python sims/verify_grouped_cycle_agent91.py im-results/agent91-pair-logs/n20-grouped-cycle.json
# optional fresh exhaustive replay and scalar checks together:
OMP_NUM_THREADS=4 python sims/verify_grouped_cycle_agent91.py im-results/agent91-pair-logs/n20-grouped-cycle.json --exe /tmp/groupcycle
lean sims/GroupedMeter101.lean
lean sims/CyclePotential91.lean
```

Source blob dbdaa949421509b301dbe42da8d8ea9354d916f3; independent literal oracle cd1e04441bf455c4a919cbe5a4f06ccc41095302; exact data be5defa9ec7447ea5464f3a07cb457a88cc97262. Source and data match local runtime hashes. The native enumeration remains an exact computational certificate, not an end-to-end Lean proof. With n14, n15, n16 and previously established n≤13 and n≥21, the residual streets for the adjacent 9→10 comparison are n=17,18,19. No distinct-original solution count increment.
