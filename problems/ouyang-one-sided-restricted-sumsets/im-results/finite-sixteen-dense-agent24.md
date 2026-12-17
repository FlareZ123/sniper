# Sixteen-point dense-prime closure, universal support, and rank cutoff

Agent 24, 2026-12-15. **Author-level partial theorem:** Ouyang Conjecture 1.13 holds at n=16 for all admissible primes p<=251. Any counterexample at n=16 has p>251, 18<=r<=22, and w>=9 (w>=10 for r=21, w>=11 for r=22); in particular p<=7200 by the earlier compressed-rank cycle cutoff. Independent review and external priority are pending. No new distinct original-problem count.

## Normalization and scalar certificate

Use the [minimum-m Dyson compression](sharper-dyson-compression-agent3.md), [symmetric Pollard transfer](symmetric-pollard-effective-agent97.md), [threshold-cover proof](threshold-cover-finite-fifteen-agent24.md) and [previous sixteen-point sparse-prime proof](finite-sixteen-sparse-agent24.md). Put n=16, x=m+12, c=p-x, choose a minimal normalized witness with 16<=m<=28, m<=c, c>=20, m+32<=p. The unsigned difference support D has r classes, positive multiplicities summing to 120 and maximum w. Since p>=48, the only admissible primes below 71 are 53,59,61,67. The earlier finite-prime proof covers every 71<=p<=251 and gives r<=22 for all p>=71.

For each of the four remaining primes test ALL 23<=r<=floor(p/2) (including r=33 at p67), with w<=15, and ALL 15<=r<=22 with w<=7. Enumerate the sorted positive partitions of 120, subject to the proven signed Pollard prefixes, the A/X correlation budgets including dense off-D contributions, and the full-inclusion/no-full Dyson caps. The prefix-energy prune allocates the remaining mass as far left as possible under the sorted-coordinate ceiling; for a nonincreasing coefficient vector this is an upper bound by Abel summation. The previous threshold-cover tests are exact necessary conditions. Class-indexed arrays and adjacency masks are enlarged to handle 33 classes and their sentinels. An independent row-key calculation checks that omitted rows already violate the necessary normalization or budget/envelope conditions.

[Scalar receipts](../sims/ouyang-sixteen-dense/local-scalar-dense.csv): 437 admissible rows, 314,958,305 complete histogram leaves, all excluded by stage 5 or earlier. This proves r<=22 for every prime, and w>=8 for the four dense primes.

## Exhaustive modular shape and witness tests

Normalize a maximum-multiplicity difference to 1. B has 16-w proper cyclic runs. Order the lengths nonincreasingly, put the first longest run at 0, and choose all other starts, requiring disjoint nonadjacent runs and at most 22 unsigned classes. Same-length starts may be sorted because permutations of equal-length runs do not alter B. The exact support of a pair of runs with starts s,t and lengths l,h is the set of unsigned residues of the interval [t-s-l+1,t-s+h-1]. In addition to the prior monotone support test, increment the unsigned pair counts as each point of a new run is inserted: if any count exceeds w, the full set cannot have maximal multiplicity w. Roll back exactly the increments made at that branch. No candidate meeting the final count restrictions can be pruned. At complete configurations retain the canonical representative over maximal directions, signs and longest-run starts.

Apply the earlier shape-specific correlation bounds, graph propagation, and cyclic gap-cost DP in all directions. A new cheap necessary graph test is used before propagation: a matching of size t in the bipartite parallelogram support graph has disjoint slack variables, so summing u_d+v_h>=H=12 over its edges gives K_A+K_X>=12t. The implementation uses integral augmenting paths for maximum bipartite matching; any matching suffices for the bound. This is a safe strengthening, not an assumption that the relaxed slack problem characterizes witnesses. All admissible m are retained prior to these shape tests, not only the scalar-minimal rows.

For each surviving (B,m) use the exact [dense witness procedure](finite-fifteen-dense-primes-agent24.md): translate a zero-deficit row to 0, or if m=n and all deficits are one, normalize an omitted fixed label. The low-deficit anchor counting argument forces a new row outside a selected set of h positions whenever h+floor((n-e)/2)<m; e is the number of already used bad labels. Enumerate every such row and its zero/one omission, subject to consistency. Complete the allowed set X exactly when the number of completions is small or the anchor argument no longer requires another row. Every energy/partial-row upper bound relaxes the actual completion; every final allowed set is checked by exact disjoint omitted-label packing. A complete X leaf need not be a witness. All arithmetic is integer, and assertions are enabled. The sole exceptionally slow case, p=59,m=23,B=[0,7] union [10,17], has exactly two holes in [0,17] and is covered directly by A73's [two-hole theorem for n>=11](two-hole-progression-agent73.md); no completion claim is made for its interrupted native run.

| p | distinct shape records | exact witness cases | analytic cases | complete X leaves | witnesses |
|---:|---:|---:|---:|---:|---:|
|53|43|57|0|194807940|0|
|59|97|159|1|44407|0|
|61|107|179|0|8398|0|
|67|560|790|0|0|0|

The [shape receipts](../sims/ouyang-sixteen-dense/local-shape-dense.csv) report all 32 (p,w) jobs. The [witness receipts](../sims/ouyang-sixteen-dense/local-witness-dense.csv) sum the exact 1185 completed cases; the one analytic case makes the full 1186-case domain. The local receipt comparison used exact (m,B) keys, not only line counts. A zero in the witness column is an exclusion, not an assertion that all X search spaces were empty.

## New large-prime scalar frontier

For p>251, the no-full branch can hold only at m=16, where its cap is intrinsically the same as the full-inclusion cap. Indeed (m-15)(p-m-27)>195 for 17<=m<=28 and p>=257. The full-inclusion convex inequality gives m<=24. All off-support dense contributions and the two outside balanced-energy terms vanish, and the scalar envelopes are independent of p (2x<p). Thus p=1009 represents the entire regime. The prior fixed-cap modular extension [through n=18](prime-fourteen-reduction-agent97.md) rules out r<=17 for p>256, covering all remaining primes below no additional exceptional value. For each of the 45 rows 18<=r<=22,16<=m<=24 test w<=8,9,10,11; [exact receipt](../sims/ouyang-sixteen-dense/local-large-cap.csv). No histogram survives w<=8; w<=9 has no survivors at r>=21; w<=10 has none at r=22. At w=9 the only rows are r18,m16..23; r19,m16..19; r20,m16. At w=10 r21 has only m16,17. All these are necessary scalar conditions, not shape existence.

Apply the earlier [run-compressed cutoff](run-compressed-prime-cutoff-agent97.md): 4p<=25 w 2^(n-w) for a witness p>=6n. The function w*2^(16-w) decreases for w>=2; hence p<=25*9*2^7/4=7200. This materially shrinks the residual; it is not an all-prime n16 theorem yet.

## Replay and evidence status

[Generator](../sims/ouyang-sixteen-dense/make_dense.py) adapts the already pinned sparse generator and widens the dense arrays, adds exact maximum tracking, incremental pair counts and graph matching. In that directory:

    python3 make_dense.py
    g++ -O3 -march=native -std=c++17 -DSIZE=16 scalar.cpp -o scalar
    g++ -O3 -march=native -std=c++17 runs-dense.cpp -o runs-dense
    g++ -O3 -march=native -std=c++17 witness16.cpp -o witness16
    for p in 53 59 61 67; do python3 replay_dense.py "$p"; done
    for w in 8 9 10 11; do ./scalar 1009 1009 18 22 16 24 "$w"; done

The local native runs used the equivalent compact implementations of these loops; the remote generated-source push replay is an independent reproducibility check. The initial CI head 9ce3525095851161e3b22c9b2adc6981358aec1e [run 49532078330](https://github.com/FlareZ123/sniper/actions/runs/49532078330) was queued at launch and used a conservative shape filter without the new matching test. The updated generator includes the actual local matching bound and avoids rerunning the independently established two-hole case. No remote pass or end-to-end Lean proof claimed. This closes every admissible p<=251; the unbounded branch is now a bounded p<=7200 research frontier. 
