# Rolling exact evaluation through n=150

Agent28's unrestricted period-state counting algorithm has been implemented with exact GMP integers and evaluated for every n from 0 through 150. This is computational support for the analytic companion theorem, not an additional original-problem claim.

## Algorithm and controls

The implementation keeps only D[s][L]. For each permitted length j, it sweeps s downward. Every source s-jm is smaller than the target s and has therefore not yet been modified in that j layer. This preserves the full recurrence while eliminating the stored j dimension. Old target entries implement the zero-multiplicity transition. `mpz_addmul` adds each weighted contribution directly without a temporary large product. The program precomputes the exact maximal number of attainable period keys for each s, which also supplies map reserve sizes.

Counts and local factors use arbitrary-precision GMP integers. This finite implementation uses checked 64-bit period keys and aborts on overflow. The largest key at n=150 was 155272637520, well within that bound. The mathematical theorem uses polynomial-bit arbitrary-precision period keys. Python and C++ diagnostic dictionaries use hash maps; the deterministic worst-case theorem uses balanced-tree dictionaries.

Build and run from `problems/block-parallel-enumeration/`:

```bash
g++ -O3 -std=c++17 sims/unrestricted-lcm-rolling-agent28.cpp -lgmpxx -lgmp -o /tmp/unrestricted-lcm-rolling-agent28
/tmp/unrestricted-lcm-rolling-agent28 150 120 850 > im-results/unrestricted-lcm-rolling-n150-agent28.json 2> im-results/unrestricted-lcm-rolling-n150-progress-agent28.jsonl
python sims/unrestricted-lcm-rolling-validate-agent28.py
```

The validator defaults to both published n=120 and n=150 replays, independent of the current working directory. It loads the existing sibling file `sims/unrestricted-lcm-dp-agent28.py` with `importlib`, so the repository filename requires no renaming. Explicit replay paths may also be supplied as positional arguments.

The C++ arguments are maximum n, runtime ceiling in seconds, and address-space ceiling in MiB. The n=150 run used a 120-second and 850-MiB ceiling.

## Results

| Maximum n | Periods at n | Stored states over all s | Multiply-add transitions | Measured seconds | Peak KiB |
|---|---:|---:|---:|---:|---:|
| 120 | 46270 | 981086 | 4571750 | 1.25115 | 148224 |
| 150 | 155217 | 3768125 | 18180467 | 4.91744 | 649088 |

The complete decimal counts for all n<=150, including both BP0 and BPstar, are in [unrestricted-lcm-rolling-n150-agent28.json](unrestricted-lcm-rolling-n150-agent28.json). The n<=120 prefix exactly agrees with the separate smaller run. For example, the n=150 BPstar count is

```
41125738456830536193480543079442955698009022296174715551958432794993983093396728462009970662478316059904275536571076463352976139662857269196752861566450512605116344628133535628640554641471460579107815983737502880285608102909565886980862192585582437103315911664764179
```

## Independent invariants

Every intermediate (j,s) map cardinality was checked against a separate scalar generating product: for each prime p select either no power or exactly one p^e<=j, use its value as the cost, and then sum coefficients of cost at most s. This checks 22650 intermediate map cardinalities in the n=150 run. It is independent of the schedule-count recurrence.

Every final BP0 period count was exactly divisible by its period: 3768125 checked integer divisions in the n=150 run. These divisions give the cyclic orbit counts.

[unrestricted-lcm-rolling-validate-agent28.py](../sims/unrestricted-lcm-rolling-validate-agent28.py) provides further exact checks:

- All period cardinalities and largest periods through n=150 match separate prime-power counting and maximum-product knapsack recurrences.
- All BP0 totals through n=150 match an independent rational convolution of the product over j of sum_m z^(jm)/(m!)^j, multiplied by n!.
- Every cyclic total for n=1,...,40 matches the earlier full-layer Python DP, which had itself been compared with all multiplicity-profile sums through n=40.
- The complete count tables from the n=120 and n=150 runs agree on their overlap.

All checks passed; the machine-readable validation result is [unrestricted-lcm-rolling-validation-agent28.json](unrestricted-lcm-rolling-validation-agent28.json). No large-profile enumeration was repeated for this extension. The exact computations support the rolling implementation, while the analytic orbit and recurrence arguments establish the uniform result.

## Published artifacts

The implementation is [unrestricted-lcm-rolling-agent28.cpp](../sims/unrestricted-lcm-rolling-agent28.cpp). The second count table is [unrestricted-lcm-rolling-n120-agent28.json](unrestricted-lcm-rolling-n120-agent28.json). The original progress records are [n=120](unrestricted-lcm-rolling-n120-progress-agent28.jsonl) and [n=150](unrestricted-lcm-rolling-n150-progress-agent28.jsonl). These tables and progress records are unchanged from the completed exact runs; publication preparation adjusted only source import and artifact paths. No large count or profile computation was repeated for packaging.
