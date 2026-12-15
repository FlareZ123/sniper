# Agent 24 — Ouyang n=15 finite and low-multiplicity frontier

**Status: intermediate computational evidence only; no new exclusion or complete solution is claimed.**

The active target is the unresolved finite-prime branch of Ouyang Conjecture 1.13, especially the exceptional maximal-difference multiplicity w=7 cases. The inherited n=15 work establishes the p=47 finite receipt and the p>256 reductions, but does not close the remaining finite cases.

## Exact scalar-histogram observations

I compiled the repository's sims/ouyang-fourteen/histdual.cpp with -DSIZE=15 and independently ran the exact integer enumeration on the indicated primes, restricting the run to the unresolved rank range 18 <= r <= 24.

For p=59, the only observed surviving profiles with minw < 8 are:
- (r,m)=(18,23), pass4=1,275,824, minw=7;
- (r,m)=(18,24), pass4=1,275,939, minw=7.

For p=61, observed low-multiplicity profiles include:
- r=18, m=23,24,25, with minw=7;
- r=19, m=24,25, with minw=7.

The p=53 and p=67 local histogram receipts had no surviving minw < 8 rows in the inspected r=18..24 outputs. These are scalar necessary-condition results, not full finite-field exclusions. In particular, the pass4 count is the number of surviving multiplicity profiles after the histogram's four filters; it is not a count of actual counterexamples.

## Seven-pair structure and Lean check

For a 15-point set whose maximal step-one difference multiplicity is exactly seven and which has no three consecutive occupied points, the seven directed step-one edges are pairwise vertex-disjoint. Their endpoints are therefore fourteen distinct points, leaving one singleton. This is the structural case required by the existing make15seven.py generator.

The reusable core lemma is in sims/OuyangSevenPairs24.lean:
OuyangFinite15.seven_disjoint_pairs_are_fourteen_distinct.

It was checked locally with Lean 4.36.0-rc2 using:
```sh
lean --trust=0 --error=hasSorry -DwarningAsError=true problems/ouyang-one-sided-restricted-sumsets/sims/OuyangSevenPairs24.lean
```
The theorem formalizes the injective-image/disjointness step (14 distinct endpoints). It does not formalize the full cyclic-run classification or the computational search.

## High-prime w=8/9 symbolic extension

The inherited symbolic row-space census handles w >= 10. I added sims/ouyang-fourteen/make15low.py, which widens the exterior-coordinate dimensions to k=7 for w=8 and k=6 for w=9, extends the primitive coordinate bound to 1024, and targets 18 <= r <= 21 with the inherited m-ranges. The exact generator and partition-level CI are:
- .github/workflows/ouyang-n15-w8-w9-rowspace-agent24.yml
- sims/agent24/summarize_symbol15low.py

Local exploratory checks completed w=9 partitions 1 and 2. They produced no modular line exceptions or plane models and maximum line bounds 67 and 65, respectively. Partition 3 and the w=8 run did not complete locally within the available per-command window. The generator currently labels line models with integer span at least 257 as WIDELINE; those require a cyclic-wrap treatment or finite-prime follow-up and are deliberately not counted as excluded. Plane bounds above 256 are likewise reported rather than silently treated as exclusions.

## CI work and next actions

The ci/agent24 branch contains:
- exact histogram census for every prime 53 <= p <= 251, parallelized by prime;
- exact n=15 search for sample primes 53,59,61, including the seven-pair branch and the Lean kernel check;
- the w=8/9 row-space partition census (47 partitions).

All associated Actions runs were queued at the last inspection; no CI result is yet claimed. Match each run's head_sha to its triggering commit before using its logs or artifact.

Next:
1. Inspect the p=53/59/61 exact-search CI results. If they pass, expand the exact finite search over the remaining primes 53 <= p <= 251, using the histogram census to identify w=7 cases.
2. Complete and audit all 47 w=8/9 row-space partitions. Resolve every WIDELINE, LINEBOUND, PLANEBOUND, or modular exception before asserting any p>256 exclusion.
3. Compare the resulting determinant bounds with the inherited p <= 6400 bound; do not promote the n=15 conjecture to resolved while any finite or high-prime class remains.
