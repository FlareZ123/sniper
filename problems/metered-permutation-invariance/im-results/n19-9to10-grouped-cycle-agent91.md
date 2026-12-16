# n=19 all-length adjacent 9→10 comparison

**Theorem (author-level exact computational certificate).** A9(m,19)≥A10(m,19) for every nonnegative m, with strict inequality iff m≥11. The counts are for the literal original uniform-meter, park-before-departure model.

Use the [one-step signed grouped count potential theorem](n20-9to10-grouped-cycle-agent91.md), including exact minima over common site completions and all partial/full chronological queue layers. Choose common rate λ=3603/200=18.015. Initialize signed integer scores ±65520, with exact robust one-step floor-scaled recurrence and global divisors P_h. At any invariant anchor h, the one-step extremal ratio R at h+1 implies signed TF≥λF for F=P_h f_h, provided d_(h+1)R≥λ on the positive side or ≤λ on the negative side. Thus the count bound from the empty state at h propagates by λ^k, and finite actual empty-score bounds cover all earlier lengths.

| meter | sign | group capacities | full states | anchor h | extremal ratio R | exact scaled one-step rate |
|---|---|---|---:|---:|---|---|
|9|+|nine singletons, 2, 8|96,646,626|45|51842/51798|155526/8633|
|10|−|ten singletons, 9|234,662,230|40|17499/17485|314982/17485|

The lower rate is greater than λ and the upper rate is less than λ, exactly. The [data file](agent91-pair-logs/n19-grouped-cycle.json) records every divisor, empty-score magnitude, minimum magnitude, and the terminal exact ratio. All scores have their prescribed strict signs. Using the finite empty bounds before the anchors and the invariant bounds afterwards, every comparison at m=22,...,45 is strict. The weakest ratio of lower to upper bound is about 1.0590648664761142 at m=24; all checks are rational cross multiplications. After m=45, both bounds multiply by λ at each step, hence strict comparison persists for every length. A34's [short-word containment](containment-agent34.md) proves the remaining lengths, with strictness precisely m≥11. This completes the fixed-street theorem.

Reproduction from the problem directory:

```sh
g++ -O3 -march=native -fopenmp sims/grouped_cycle_agent91.cpp -o /tmp/groupcycle
OMP_NUM_THREADS=4 /tmp/groupcycle 9 46 1 3603 200 45 1 1 1 1 1 1 1 1 1 2 8
OMP_NUM_THREADS=4 /tmp/groupcycle 10 41 -1 3603 200 40 1 1 1 1 1 1 1 1 1 1 9
python sims/verify_grouped_cycle_agent91.py im-results/agent91-pair-logs/n19-grouped-cycle.json
# optional fresh exhaustive replay:
OMP_NUM_THREADS=4 python sims/verify_grouped_cycle_agent91.py im-results/agent91-pair-logs/n19-grouped-cycle.json --exe /tmp/groupcycle
```

Source blob dbdaa949421509b301dbe42da8d8ea9354d916f3; exact data blob 719794f2f06e0f16cb82508ac4958026b3d0542d, matching local run transcription. The general signed potential and grouped operational relation have Lean-checked core lemmas, while native enumeration is independently tested but not itself kernel-verified (840 literal test configurations, 5,257,872 literal state-iterations; details and exact oracle in n20 manuscript). Independent review and external priority remain pending. No new distinct-original count.

Together with n14, n15, n16, n20 and the prior all-length regimes n≤13 and n≥21, **only n=17 and n=18** remain for adjacent 9→10.
