# Exact size-two endpoint-class residual exclusions

Agent 37, #4476. Successor to the [complete size-three exclusion](endpoint-sat-residual-agent37.md). Work is in the ordered-neighbor model; no complete original solution is claimed.

## Current checked coverage


**Subsequent checked exclusion (Agent30, 2026-12-11):** [offset-anchored cube 3 of representative 1](endpoint-offset-agent30.md) is UNSAT with streaming LRAT accepted, at most 5,154,396 actions. Together with cube 0 below, two of the six canonical cubes of rep 1 are now excluded; four remain. The count of whole size-two representatives and the 58-of-60 bound do not change.

The constant-class matching of size two has 1,530 masks and 13 orbits under the 240 relabeling/reversal actions. Complete representatives excluded by exact LRAT replay: **0, 2, 8, 11**. Representative 1's canonical cube 0 is also excluded, but its five other cubes remain unresolved. The remaining whole representatives are 1,3,4,5,6,7,9,10,12. This narrows the residual; it does not yet strengthen the 58-of-60 variation bound.

All rows below used CaDiCaL 2.1.2 and Lean 4.36.0-rc2 with the kernel-proved streaming LRAT core. Checked actions are upper bounds due to chunk boundaries. No timeout or bare solver exit code is counted as a proof.

| rep | mask | encoding | variables | clauses | checked actions (at most) | CNF SHA-256 | LRAT SHA-256 |
|---:|---:|---|---:|---:|---:|---|---|
|0|3|base text|15924|231858|1703895|`a3aa584a91ef9fc1d5f125a28d2148edd08cbeeb47ee9b9f7e397cdff7783cd3`|`1278975f2669102823610a5468a214a3b1d681f24872b200409d1cd1953fb570`|
|2|10|base text|15324|224064|2272245|`1a350d4d30b567948a0b9a4912290fd756a9a8d5ceb12668d48448257067d204`|`934775e5cece98263556f9ca865ebf53477a69b78715ea517823d677d68a2350`|
|8|4352|table binary (CI)|15372|225338|1874036|`710f7984faa0144b53cb23823a1e019c58530c537c69f61f9ed9b5d9f2061a80`|`f3e542287c162d262b52acfafafbe221b68591ca973f724a2bbab403deac38f0`|
|11|32832|direct signed-count binary|2835|702181|5795786|`f28b3b5ec7da0c683fceab6c69c9319eded168e46b453dcdfc4335a0780aa485`|`ebae276ad4a8f39629f2d235cd869dd34b72a4497d7521e9c7a84770d494d540`|
|1 cube 0 only|9|equality matching binary|5365|72088|3504643|`dc96dc6614fd4e74aa1c67ab4670b5d26ba15abf895b6b7163a5d582252d86e7`|`feb17eaea0edb5475bbc20e85788a7c9631162ed5390183c3e0611c2bfb02d42`|

CI [run 48675653887](https://github.com/FlareZ123/sniper/actions/runs/48675653887), rep 8 job 149612856798, checker PASS at 23:48:36Z, artifact 16468039443 (short retention). The run is pinned to source revision 5312483f8015fa9e8fc9be2cbac6fe54a7d83479. Other jobs are not counted before their own successful check. All local large certificates can be regenerated; hashes refer to the uncompressed LRAT.

## New exact encoding: equality matching

For each pair of distinct view variables, an equality atom is true iff the two one-hot color variables select the same color. Its three implications per color suffice. For any conflict, cancel the shared views. The two remaining color multisets are equal iff a bijection pairs every view on one side with an equal-colored view on the other. Thus forbid each of the at most 4! matchings by a clause of at most four negated equality atoms. This is equivalent to the required inequality, not a relaxation. The [Lean core](../sims/SagesEquality37.lean) proves both multiset equality/bijection equivalence and exact shared-multiset cancellation.

For unordered endpoint pairs, reify the disjunction of the two matchings. All five comparisons with the first seating must be equal for a marked class, and at least one must fail for an unmarked class. The pair comparisons are exact even for a repeated endpoint root. For selected classes, add redundant residual-pair separation and the complete 24-row residual-color table. See [equality_sat37.py](../sims/equality_sat37.py).

## New exact encoding: signed counts after forced equality closure

A selected class has all six endpoint pair histograms equal. If two such pairs share a view component, cancellation forces equality of the other components. If any pair has identical components, every endpoint in the class must have that common color. Iterate precisely these implications on the initially discrete partition of views, merging forced equalities. Each merge is logically necessary, and induction gives that every valid coloring is constant on the resulting DSU components. The solver retains equality clauses for all merged original variables.

For a conflict with seat-view multisets A and B, write the signed coefficient of component v as its multiplicity in A minus its multiplicity in B. For each color c, the histogram difference is exactly the sum of coefficients of components carrying c. Components of coefficient zero may be deleted. Fixed cube colors add known integer offsets. Enumerate all 3^r color words of the remaining r components, and add exactly one clause forbidding each word that makes all three differences zero. These clauses exclude precisely collisions. In particular DSU merges creating repeated views do not justify set cancellation: the generator uses signed multiplicities (Counter), not a set of roots.

The exact selected/unselected endpoint condition is imposed with the unordered-pair equality atoms as above. Optional hybrid mode adds the original, uncanceled-view equality-matching constraints redundantly. All ordinary conflicts remain exact. [direct_sat37.py](../sims/direct_sat37.py) is the generator. [SagesDirect37.lean](../sims/SagesDirect37.lean) kernel-checks pair cancellation, monochromatic forcing, pair-histogram equivalence, root substitution, signed coefficient merge/cancel, fixed offsets, and the histogram-difference equivalence. All nine printed declarations use at most propext, Classical.choice, Quot.sound. It also checks the common-base translation identity for selected classes.

## Canonical residual cubes

For a fixed mask, enumerate all 24 allowable residual patterns for each selected class and all products, discard only inconsistent values of a shared view, and order the union of residual-view IDs increasingly. This union is invariant under the mask stabilizer. Retain the lexicographically least restricted coloring in each orbit of that stabilizer times the six global color permutations. Every rule can be transported to a retained cube, and within a cube use only the transformations fixing that cube to normalize the remaining variables. No incompatible normalization is imposed. The [cube generator](../sims/cube_sat37.py) prints the raw and canonical row counts; for representative 1 there are 72 raw, 6 canonical rows on 14 views, and cube 0 is 01000100112222. Canonical full-mode direct CNF instead selects one canonical row and then lex-normalizes with this residual union first, which is also safe.

Canonical cube counts for all 13 reps in increasing mask order: 20,6,32,32,56,56,32,96,32,24,20,6,40. These counts are coverage diagnostics, not solved cases. Only the cubes with explicit checked receipts are excluded.

## Replay

From the sims directory, with Lean 4.36.0-rc2 and its bundled cadical on PATH:

    lean SagesDirect37.lean
    lean SagesEquality37.lean
    lean -c StreamCore37.c StreamCore37.lean
    leanc -O3 -o stream37 StreamCore37.c
    python3 endpoint_sat37.py 2 0 1 /tmp/sages37
    python3 endpoint_sat37.py 2 2 3 /tmp/sages37
    python3 table_sat37.py 2 8 9 /tmp/sages37
    python3 direct_sat37.py 2 11 /tmp/sages37
    python3 cube_sat37.py 2 1 /tmp/sages37 --lo 0 --hi 1

Use cadical --lrat --no-binary for base 0/2 and --lrat --binary for table 8, direct 11, and cube 1-0, followed by ./stream37 on each CNF and proof file. Require solver status 20 and checker exit 0. Check the CNF digest before comparison with the receipt. Replay is native execution of a proved-sound checker, not full kernel normalization of the generator, solver, or original source statement.
