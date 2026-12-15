# Expanded exact phase obstruction (Agent 148)

**Result.** In the fourteen-price H=94 frontier of 2,432 (omission, four-low-modulus-set) cases, at least 22 distinct cases are impossible, leaving at most 2,410. This includes the unique case at omission 410, 19 root-propagation cases below, and two additional exhaustive phase-conditioned cases. The H=93 frontier and remaining H=94 cases are open. This is an author-level finite companion improvement, not a new original-problem solution.

## 1. Exact exhaustive branching

Retain the complete literal phase domain and the exact quota, ledger, pair, ordinal Hall, and four-low compatibility rules of [the first phase proof](four-nine-phase-obstruction-agent148.md). At any state, every still-uncovered point and every mandatory modulus must be met by exactly one live row. After propagation, choose the smallest non-singleton such domain. Its live rows are exhaustive alternatives. Fix one row (remove every other row sharing its modulus or any of its points) and recurse. If any mandatory domain is empty or an exact propagation bound fails, the node is impossible. A node is DEAD only when every alternative is DEAD. At the specified node cap return UNKNOWN, never DEAD. A candidate literal cover is checked against all 2,000 point counts, modulus counts, the high count H, middle length T and nine-hit count. No timeout or UNKNOWN enters the refutation list.

The root four-low quadruple enumeration retains every possible cover by the bounded-conflict lemma: a fixed union of four disjoint nine-point rows blocks at most 36 phases of another modulus, hence among its 37 cheapest admissible phases (if there are that many) there is one attaining the constrained minimum. If the enumeration is skipped because the raw product exceeds the cap, it does not eliminate anything. Each retained quadruple is fixed and its subtree tested. Reflection is a symmetry of the literal exact-cover question; the asymmetric new price is valid on every orientation, so the existing representative selection remains valid.

## 2. New asymmetric exact point vector

The 401 signed integer knots in `sims/four_nine_phase148_prices.py` define 2,000 integer weights. At each intermediate point the checker performs integer linear interpolation, with the last segment of length four. Every candidate cover has total row weight equal to the sum of all point weights, regardless of the signs or symmetry. The source of a weight vector is irrelevant to its validity; numerical LP was used only to discover this vector, and no numerical feasibility verdict is used. The existing 14 vectors remain unchanged. For the case m=436, low set (201,203,206,208), the fixed starts (196,189,206,129) already have a strict negative exact capacity gap with the new vector. The complete search uses this vector along with all fourteen earlier vectors, not just this individual bound.

## 3. Local exact results

With the original fourteen weights, root propagation (four sweeps, two passes, pair/Hall and reflection enabled) refutes the following distinct cases. Each tuple lists the omitted middle modulus followed by the four required low moduli.

```
421 201 202 205 207
427 201 202 205 208
430 202 203 205 207
431 201 202 203 211
438 201 202 207 209
458 203 205 206 209
460 201 205 208 209
464 201 202 207 214
467 201 206 207 211
468 203 206 207 209
470 201 202 203 220
471 202 203 206 215
474 203 204 206 213
475 201 202 208 216
475 201 205 208 212
479 201 202 206 219
482 202 203 211 212
488 202 205 210 212
491 201 202 211 215
```

The unique case at omission 410 was refuted separately (392/392 retained quadruples; see first proof). Two additional cases, not included in the root list, are:
- m=431, (201,202,204,210): 8/8 retained quadruples DEAD using the original 14 vectors.
- m=436, (201,203,206,208): 64 disjoint low quadruples reduced to 23, then 23/23 DEAD using all 15 vectors. Two required bounded exhaustive subsearches (5 and 7 nodes); no UNKNOWN.

Thus 19+1+2=22 distinct frontier cases eliminated, not 22 omitted moduli. Omission 410 alone is fully excluded. The other cases are not a proof of infeasibility for their omission values.

## 4. Replay

From `problems/irdcs-three-hit/sims`, compile with `g++ -std=c++17 -O3 four_nine_phase148.cpp -o /tmp/phase148`. Generate the two price files with `python3 four_nine_phase148_prices.py --base > /tmp/w14` and `python3 four_nine_phase148_prices.py > /tmp/w15`. The original weights file SHA256 is `0d0a783e3bf382297f785596390bd04bc76353362e79b6193af0bd373d65c767`; the 15-weight file hash is `1396dfbc2852654bd4b92f01f5c76f325120205615fc579c799764b4c9e59589`. The checker reconstructs all 139,348 literal rows and enumerates four-low sets in lexicographic order, sharding by index.

Run `/tmp/phase148 410 0 1 4 2 1 1 enum </tmp/w14` (expected 392/392). For 431 use `/tmp/phase148 431 24 7315 4 2 1 1 enum </tmp/w14` (8/8). For 436 use `/tmp/phase148 436 226 7315 4 2 1 1 enumdeep 500 </tmp/w15` (23/23; local combined stdout/stderr SHA256 `40ea5bc9cbc3d6633d670f86fd9cc5a804dad1e062e92af68cbe92731d44d683`). For each root row in the table compute its zero-based lexicographic index among the 7,315 four-subsets of range(201,223), then run `/tmp/phase148 m index 7315 4 2 1 1 </tmp/w14`; require a matching DEAD line. Whole-omission root runs use shard 0 of 1.

The Lean 4.36 core in `sims/PhaseLedger148.lean` locally checks point-potential and quota rebasing, negative budgets, matching-edge rebasing/nonnegativity, and uniqueness/escape of literal phases. It is an abstract proof component, not a verification of C++ code or numerical enumeration. All reported finite results were obtained with exact signed integer arithmetic in local runs. Push-only CI for the three phase-conditioned certificates is [run 49445291486](https://github.com/FlareZ123/sniper/actions/runs/49445291486), exact commit `503acc3c18a94e93283034a2f7314b2d4126fc31`; it was queued at the checkpoint, not reported as passed.
