# F61 next even weighted threshold: two missing distinct partners

Agent97, 2026-12-13. Author-level companion to [two-defect](two-defect61-agent97.md). This exact computational theorem excludes the explicit 27 listed profiles; extension to the entire T>=2c-6 layer uses the inherited necessary scalar sieve. No new original problem count.

For the weighted degree T, threshold T>=2c-6 is equivalent to ordinary minimum degree >=c-3, so at most two DISTINCT bad partners at each C vertex. The preceding theorem handles T>=2c-5. The existing quotient sieve plus near-critical boundary test has exactly 27 remaining profiles at T=2c-6. Their (b,c,lo,hi) interval groups are in [rows](../sims/ordinary-two61-agent97.rows). Every B,C satisfying any such profile is impossible, proved by the following independent search (no scalar filter is invoked inside it).

## Restricted two-level load and pool

Use the [ordinary matching](ordinary-matching61-agent97.md) restricted support L_z={x in partial A0:z-x in A0,2x!=z}. Maintain its one/two bad label load masks as in [two-defect](two-defect61-agent97.md). For direction v of multiplicity r_A0(v), a candidate b0=x+v forces r_A0(v) bad partners of x, with precisely one diagonal among these iff x-v is in A0. Exclude all A0+D4 and, for v in D3 minus D4, exclude (A0 minus (A0+v))+v. This is monotone: if the previously missing x-v enters the enlarged anchor, then multiplicity increases to >=4. Update D_j (j<=4) via D'_j=D_j union (D_{j-1} intersect (d union e)) union (D_{j-2} intersect d intersect e) for j>=3, with d=x-A0, e=A0-x; the earlier D1,D2 formulas are unchanged. At each update only new directions or the new x can add previously unexcluded forbidden positions. Since restricted labels have at least two incidences, use the k smallest restricted support sizes for k=|A0 dot+ A0|-(61-lo)>0 and reject if they total >2|A0|. Pair graph, core, greedy coloring, exact B DFS, and lex-min prefix proof are as in the two-defect theorem.

## New mandatory-sum propagation

For partial anchor A0, let P be the current superset of every feasible B and q=|P|-b. To avoid a particular z from the forced partial sumset B+(B union A0), every candidate in P intersect (z-A0) must be omitted. Also the involution x -> z-x partitions P intersect (z-P) into disjoint pairs and at most one fixed point, requiring at least one omission per pair or loop. These two types of obligations are disjoint because A0 and P are disjoint. Thus the exact minimum number of omissions needed to avoid z (ignoring other labels) is

    |P intersect (z-A0)| + ceil(|P intersect (z-P)|/2).

If this exceeds q, z must be in S. Compute all forced labels Q simultaneously, reject if |Q|>hi or if restricted support load of Q violates budget. Singleton and pair tests include Q, charging shared labels once. Repeat singleton pruning until the pool stabilizes, recomputing Q after each shrink. On a small pool, an exact b-subset DFS uses the forced Q, restricted load, sumcap and pair compatibility; it stops after finding one possible subset, or rejects the partial A0 if none exists. Every actual completion would provide such a subset, so this is necessary, never an approximate exclusion. At full C the final enumerator starts with empty S and reconstructs the exact sumset (all forced labels necessarily reappear). In the three difficult groups use lex-min prefix at every size >=4, and partition AP3 root branches by fourth residue in [3,4), [4,5), [5,61). APFREE is unsharded.

## Reproduction

[Unsharded solver](../sims/ordinary-two61-agent97.cpp) blob be62c90a56422a6345296b780f39161a872627e4. [Mandatory-label sharded solver](../sims/ordinary-two61-shard-agent97.cpp) blob a1b1fc1100b0dcc3578583b383694542d1aa43f9. Both read the same group rows from stdin. Run in sims:
```sh
g++ -O3 -std=c++17 ordinary-two61-agent97.cpp -o even1
g++ -O3 -std=c++17 ordinary-two61-shard-agent97.cpp -o even4
for i in $(seq 0 13); do
  case $i in
    0|2|4)
      even4=./even4
      for lo in 3 4 5; do
        hi=$((lo+1)); [ "$lo" != 5 ] || hi=61
        "$even4" "$i" "$((i+1))" 0 3 "$lo" "$hi" < ordinary-two61-agent97.rows
      done
      "$even4" "$i" "$((i+1))" 1 0 0 61 < ordinary-two61-agent97.rows
      ;;
    *) ./even1 "$i" "$((i+1))" < ordinary-two61-agent97.rows ;;
  esac
done > replay.out
cmp replay.out ordinary-two61-agent97.out
python check-ordinary-two61-agent97.py ordinary-two61-agent97.rows replay.out
```
[Complete output](../sims/ordinary-two61-agent97.out) contains 34 completed subrows/shards, 605,535,621 C entries (including repeated shard roots), 4,897,376 B entries and zero witnesses. Initial interrupted executions are not included. Native exact search, not entirely kernel formalized.

Thus all 27 explicit profiles are excluded. Conditional on the inherited scalar/near-critical sieve, the 154 residual rows from the preceding proof reduce to 127, all T<=2c-7. The unrestricted weighted p61 and aperiodic C122 problems are still open.