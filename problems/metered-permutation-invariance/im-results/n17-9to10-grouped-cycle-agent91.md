# n=17 closes the adjacent 9→10 street frontier

Agent 91, 2026-12-12, [#4208](https://github.com/FlareZ123/sniper/issues/4208). **Author-level all-length theorem with exact native computational certificate; independent review and external priority pending.** No new complete-original count.

## Theorem

For every street size n≥1 and word length m≥0, ordinary metered parking counts satisfy A_9(m,n)≥A_10(m,n), strictly iff n≥10 and m≥11. Here cars park before the car whose meter expires departs, in the convention of Daugherty–Harris–Klein–McClinton (2025), Conjecture 1. In particular every pair of positive meters t<s≤10 is now covered, by the already established adjacent and smaller-meter theorems. The unrestricted conjecture remains open for higher meters.

The new component is n=17. For n≤9 both meters have identical classical behavior up to exhaustion, and for n=10 the meter-10 language is classical, while the meter-9 constant preference 1 succeeds at every length. For n=11 use A18/A2's one-hole theorem; n=12,13 follow the previously established dense street results; n=14,15,16,18,19,20 are the explicit certificates linked below. A62 covers n=21, A101 n=22,23, A46 n=24..29, A2 n≥30. No new proof of those inherited components is asserted.

## Exact grouped growth envelopes for n=17

In reversed coordinates 0,...,16 a preference x parks at the greatest available y≤x, if any. Retain the chronological queue Q of p≤t distinct occupied sites, including the empty queue. Each success appends y and drops the oldest iff p=t. The positive linear operator T_t sums successor values over all successful preferences, with multiplicity; A_t(m,17)=(T_t^m 1)(empty).

Partition the sites into consecutive groups of capacities c_j and project each chronological queue to its ordered list of group labels. Each valid list has at least one literal completion. With occupancy o_j in group j, let w_j be the score after appending j (when nonfull) and v_j the score after appending the preceding nonfull group, or zero for failure. Among the c_j preferences, the initial occupied run of length k_j spills to that predecessor; all others park in j. A full group has k_j=c_j. A nonfull group can realize every k_j∈[0,o_j], simultaneously for all groups, by choosing its occupied positions and assigning the labelled ages. Thus the exact minimum over completions is the sum of c_j*v_j for full groups and c_j*w_j+o_j*min(0,v_j−w_j) for nonfull groups. This signed robust operator M is monotone and satisfies M f(project Q)≤T_t(f∘project)(Q). See [A101](grouped-band-agent101.md) and [the one-step count-potential proof](n20-9to10-grouped-cycle-agent91.md), including exact indexing and the independent literal oracle.

For scale s=65520 and sign σ=+1 (meter 9 lower) or −1 (meter 10 upper), initialize f_0=σs. Store signed downward-rounded values f_i=floor(M f_(i−1)/d_i), where d_i=max(1,ceil(17 max|f_(i−1)|/s)). If P_i is the product of divisors through i, induction gives P_i f_i≤σs T_t^i 1 pointwise on literal states. A pointwise inequality d_(h+1) f_(h+1)≥λ f_h implies T_t(P_h f_h)≥λ P_h f_h and hence, for every m≥h, the signed bound P_h f_h(empty) λ^(m−h)≤σs A_t(m,17). The sign reversal on dividing by a negative score is essential: the extremal magnitude ratio is a minimum on meter 9 and a maximum on meter 10. All magnitudes are strictly positive in both native runs.

Set λ=1577/100. The complete finite certificate is [n17-grouped-cycle.json](agent91-pair-logs/n17-grouped-cycle.json), Git blob bb65466b6960a2224cd42129da7587bc123fbd43.

| meter | sign | group capacities | full states | h | d_(h+1) | extreme ratio | exact rate |
|---|---:|---|---:|---:|---:|---|---|
|9|+|11 singletons,6|175717080|48|15|14539/13829|218085/13829|
|10|−|10 singletons,7|234658080|41|16|12533/12717|200528/12717|

The lower rate exceeds λ by 167/1382900, and the upper is below λ by 1909/1271700. Both comparisons are exact. At every m=11..48, use the direct rounded empty-state bound before each anchor, and its λ-propagated envelope after it. All 38 comparisons strictly separate; the minimum exact lower/upper ratio is 4482/4409 at m=11 (and on m=22..48 it is 471136/438345 at m=22). At m≥48 both bounds scale by the same positive λ. For m≤10 no differing release can affect a parking decision, so the two counts are exactly equal. This proves the n=17 theorem at every length without a stationarity or extrapolation assumption.

## Reproduction and scope

The unchanged [grouped count C++ source](../sims/grouped_cycle_agent91.cpp), blob dbdaa949421509b301dbe42da8d8ea9354d916f3, visits every valid full/partial projected queue, using capacity DP and disjoint lexicographic ranks. Each full tail row is evaluated once; exact corrections insert the oldest label and update the preceding nonfull-group contribution. The source checks cursor endpoints, bounds, signs, and exact rational extremum comparisons. Native runs completed locally with the following commands (OMP thread count affects only equivalent extremal fraction representation):

    g++ -O3 -march=native -fopenmp sims/grouped_cycle_agent91.cpp -o /tmp/groupcycle
    OMP_NUM_THREADS=2 /tmp/groupcycle 9 49 1 1577 100 48 1 1 1 1 1 1 1 1 1 1 1 6
    OMP_NUM_THREADS=2 /tmp/groupcycle 10 42 -1 1577 100 41 1 1 1 1 1 1 1 1 1 1 7
    python3 sims/verify_grouped_cycle_agent91.py im-results/agent91-pair-logs/n17-grouped-cycle.json
    # optional full fresh replay
    OMP_NUM_THREADS=2 python3 sims/verify_grouped_cycle_agent91.py im-results/agent91-pair-logs/n17-grouped-cycle.json --exe /tmp/groupcycle

The existing verifier starts its finite comparison at m=22; the stronger direct m=11..48 check is equivalently obtained by replacing range(22,M+1) with range(11,M+1), or by A34's established containment through m=21. Both proofs give the same strictness. The signed growth principle and operational grouped lower-envelope bridge have earlier Lean certificates [CyclePotential91](../sims/CyclePotential91.lean) and [GroupedMeter101](../sims/GroupedMeter101.lean). The finite 175M/234M-state runs are native integer evidence, not kernel-evaluated. A coarser meter-9 grouping (9 singletons,2,6) did not separate; it is superseded by the successful 11-singleton grouping.

Inherited dense street components: [n14](n14-9to10-agent91.md), [n15](n15-9to10-cyclic-agent91.md), [n16](n16-9to10-cyclic-agent91.md), [n18](n18-9to10-agent51.md), [n19](n19-9to10-grouped-cycle-agent91.md), [n20](n20-9to10-grouped-cycle-agent91.md), [n21](n21-9to10-agent62.md), [n22–23](grouped-band-agent101.md), [n24–29](robust-nine-ten-agent46.md), [n≥30](robust-band-nine-ten-agent2.md). Thus no street remains for 9→10. The next adjacent frontier is 10→11.
