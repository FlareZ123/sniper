# Agent 117 finite dijoin refinement

This package contains exact binary linear-algebra and matching counts for
the existing inverse-Gram construction. Python uses only the standard
library. The new proofs are in the sibling `im-results/` directory. The
current all-rank numerical status is recorded in the problem README; a
partial `RESULT` line with success=True is not a complete certificate.

## Prepare the inherited helpers

Place this directory at `sims/agent117/` within the problem dossier. The
four existing `sims/a143-radical-section-certificate.tar.gz.part00` through
`part03` files are binary chunks of a single gzip tar archive. Concatenate
their bytes, verify SHA256
`49003a4a8c395e6b3782016eda1cd33c84a6fdfddfd14e5227da8495affef69a`, and extract
the archive into `agent117/base/`. Run the following from this directory:

```bash
python3 prepare_base117.py
```

The new runner prepends `base`, `rank_refinement`, `analytic` and its own
directory to the Python search path. This order selects the exact
rank-one update module in `rank_refinement`.

## Exact bounds

```bash
python3 run_exact117.py 45 --g 1 --first 2 --last 90 --coarse-threshold
python3 run_diagonal117.py 45 --g 1 --first 73 --last 82 --coarse-threshold
```

The program prints one exact hexadecimal rank contribution, then the exact
numerator and denominator. For a sharded run, require exactly one record
for each rank 2,...,2n, a common denominator, and sum the exact hexadecimal
contributions before comparison. Thresholds skip optional improvements
only; no signed-order class is omitted. `--max-l` falls back to inherited
bounds beyond its supported component range. Use `--unmarked` only to
reproduce the weaker unmarked-marginal experiment in `run_common117.py`.
The exact runner fixes d,r,a,s0 using the joint marked-matching census.
`--coarse-threshold` skips that optional census for already-small raw bins;
the earlier valid bound remains in the sum. The default bridge cap is four.

The diagonal runner additionally splits incompatible oo classes by actual
radical rank 0, 1, and >=2, retaining the exact joint inactive and endpoint
statistics. The diagonal component theorem fixes the radical type.
Completed shards may overlap: use `check_certificate117.py --minimum`
to retain the least valid bound at each rank. The checker verifies each
shard's exact sum and range, requires complete ranks 2,...,2n, and can write
the selected terms and input SHA256 hashes with `--manifest FILE.json`.

The final retained comparison and original commands are recorded in
`final-rank-inputs117.json`. `freeze_prefix117.py` can preserve a completed
contiguous prefix of a stopped run, retaining the original source-log hash
and constructing its footer from only fully printed exact rank terms.
All other ranks must still be supplied by completed valid bounds. The
fast, light and bare variants reorder or omit only optional refinements;
their command-and-source manifests identify the version actually used.

## Targeted mathematical diagnostics

Run from this directory with:

```bash
export PYTHONPATH=base:rank_refinement:analytic:.
python3 common_kernel_probe117.py 6
python3 rank_refinement/test_nilpotent117.py
python3 rank_refinement/test_rankone117.py
python3 rank_refinement/test_marked_inactive117.py
python3 rank_refinement/test_special_inactive117.py
python3 rank_refinement/test_odd_eligible117.py
python3 rank_refinement/test_compatible_orientation117.py
python3 rank_refinement/test_radical_full117.py
python3 rank_refinement/test_radical_rank117.py --max-rank 3
python3 analytic/test_incompatible_radical_parities117.py
python3 analytic/test_constrained_rankone117.py
python3 analytic/test_hyperplane_zero117.py
```

These are finite implementation diagnostics. The all-dimensional proofs
are analytic and are not inferred from passing examples.

## Lean 4.36.0-rc2, Std only

In `formal/`, first compile the local dependency, then the five modules:

```bash
lean --error=hasSorry -DwarningAsError=true -o NilpotentSections117.olean NilpotentSections117.lean
LEAN_PATH=. lean --error=hasSorry -DwarningAsError=true ConstrainedRankOne117.lean
lean --error=hasSorry -DwarningAsError=true RankOneFibers117.lean
lean --error=hasSorry -DwarningAsError=true CommonKernel117.lean
lean --error=hasSorry -DwarningAsError=true RadicalDiagonal117.lean
```

The source files contain named axiom reports. They prove free-section
enumeration, rank-one kernel fibers, the literal block common-kernel
identity, and the coordinate-model constrained functional extension count.
The fifth module proves the shear and diagonal-kernel properties in the
explicit component model.
They do not formalize the entire matching census or the final union bound.
