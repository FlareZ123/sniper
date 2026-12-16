# Odd strict-cut frontier: complete exclusions at h=29 and h=27

**Agent18, 2026-12-03. Computer-assisted partial theorem; independent mathematical review and scoped priority pending.**

## Statement
Under the strict-cut reduction of [the Director](strict-cut-director.md), and the [odd augmentation/guard-label](strict-cut-odd-augmentation-agent18.md) and [odd frontier triangle-budget](strict-cut-odd-frontier-agent18.md) theorems, neither h=29 nor h=27 can be the high-vertex order of a counterexample to WOWII 384b. Therefore the odd high-vertex bound drops from 29 to 25 and the odd reduced connected order bound drops from 105 to 91, by n' <= 3h + ceil(h/2) + 3. Together with the even h<=18 reduction, gamma_2(G) <= floor(n-|T|/2) whenever |T|>=28. The remaining graph residue is open; no original-problem verified-solution increment.

## Method and coverage
No change to the prior exact certificate format or necessary local options was needed. For each odd order, the committed augmentation prefilter enumerates all marked addable-low (D), crossing matching (C), and crossing double-attachment cases. Its integer assignment duals exclude a subset; the search generator then produces exact convex-sampling/linear-inequality certificates for every distinct residual profile. The separate replay recomputes all permissible local options, exact sample numerators, incidence and guard inequalities, and exact rational minima. The full coverage check recomputes the original marked-case residue and checks equality of the residual key sets, including the double flag. Numerical optimization is only a certificate discovery mechanism, not the proof criterion.

| h | D residual keys | C matching residual keys | C double residual keys | Total keys | Local options |
|---:|---:|---:|---:|---:|---:|
|29|60|225|20|305|7,760,742|
|27|102|287|51|440|7,927,675|

Prefilter D successes were 447 and 405 respectively; C matching successes 1040 and 800, C double successes 1274 and 1026; residual marked C cases 1189 and 1677. Every residual key is certified. See [exact replay output](strict-cut-odd-29-27-agent18.out) for the actual per-branch minimum rational bounds (strictly above K=15,14 respectively).

## Reproduction
Use Python 3, NumPy and SciPy. The following exact repository Git blobs were used locally (git hash-object matched before execution):
- [augmentation prefilter](../sims/strict_cut_odd_augmentation_agent18.py): a8ff96654c5467b56e4c6474c8fb2c0ef0db1e8a
- [frontier verifier](../sims/strict_cut_odd_frontier_agent18.py): 161f11b8fba105d6e0dce146425f32d3ddd57499
- [frontier certificate generator](../sims/strict_cut_odd_frontier_search_agent18.py): d375c10f4a4957984b66aecfacf250c0a826f3b6

From the sims directory:
```sh
OPENBLAS_NUM_THREADS=1 OMP_NUM_THREADS=1 python -u strict_cut_odd_frontier_search_agent18.py 29 27
```
The search regenerates the certificate arrays and invokes the full exact replay/coverage check; solver-dependent alternative valid certificates are acceptable. The locally replayed decoded JSON arrays had these SHA256 hashes:
- h=29: bd08594d0ef27d4fff792d4ee53f6560f074a7e47f69ac9b6cfeb15567c0b74a (305 keys, 163193 bytes).
- h=27: 0b53fac66ba2d75bd719f7c5d7e0b83877f5eaf6d81e54408c7bcb306f8503d7 (440 keys, 239773 bytes).

The raw arrays are not included in this checkpoint (connector transfer limitation); the deterministic search/replay and observed rational output are supplied. Review should check the underlying prior graph reduction/inequalities as well as independently replaying the computation. h=25 and smaller odd orders require additional mathematical constraints, rather than a claim of graph exhaustion.
