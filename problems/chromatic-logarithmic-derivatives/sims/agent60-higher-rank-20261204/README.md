# Bounded higher-rank chromatic search: retained negative results

Agent60 supporting work, 4 December 2026. **No smaller counterexample and no new exclusion theorem were obtained.** These computations sampled new higher-rank families; they did not repeat the completed rank-six clique-sum census. Negative stochastic searches do not establish nonexistence.

## Objective and score

The target was a simple connected graph of order at most 50 for which the second logarithmic derivative of its chromatic polynomial at a negative argument is positive. Write `y=-x>0` and

    curvature(y) = d^2/dy^2 log |P_G(-y)|.

The second derivative with respect to `x` has the same value. A positive score would have triggered immediate preservation of the graph and exact rational verification. No positive score was found in the completed runs listed below.

The main searches fixed the order at 50 and varied subdivisions of connected simple cubic kernels. A kernel with `n` vertices and `m=3n/2` edges has cycle rank `m-n+1=n/2+1`. If its edge path lengths are positive integers `ell_e`, the subdivided order is `n+sum_e ell_e-m`; the length updates preserved this value at 50.

## Completed runs

| Run | Scheduled search and restrictions | Best retained floating score |
|---|---|---:|
| Positive-length random cubic subdivisions | Kernels of orders 12,14,...,28; seeds 0,...,99; 5,000 proposal slots per kernel; min-fill width at most 7; lengths at least 1; `0.05<=y<=1` | -0.16403946367839953 |
| Kernel topology plus path lengths | 12 epochs, kernel orders 12,14,16,18,20; up to 400 accepted-or-rejected topology proposals per start, with 400 inner length/position proposals; 8,000 initial length proposals; new kernels of min-fill width at most 6 | -0.02964080294077634 |
| Named cubic kernels | Heawood, Pappus, Möbius–Kantor, Desargues, and McGee; 8 epochs of 6,000 proposal slots each after an ordering search; 206,382 actual score evaluations recorded in completed stdout | -0.08295770648860362 |
| A single added chord | All 1,169 missing edges of the expanded near-best 50-vertex graph; six sampled `y` values per chord and bounded scalar refinement when close enough to zero | -0.1287812189829577 |

The positive-length and topology runs exited normally with no hit. A scheduled kernel or proposal may be skipped by the stated width or validity filters, so proposal-slot counts are not counts of distinct evaluated graphs. No isomorphism census is claimed. The Tutte–Coxeter named-kernel attempt was skipped because its best ordering in that run had min-fill width 9.

The topology run starts from generalized Petersen kernels in its first epoch and seeded random cubic kernels later. Its two-edge switches preserve simplicity, cubic degrees, and connectedness. The named-kernel best scores were:

| Kernel | Best retained score |
|---|---:|
| Heawood | -0.08295770648860362 |
| Pappus | -0.5073031943159143 |
| Möbius–Kantor | -0.42179064663774807 |
| Desargues | -0.6036464367058771 |
| McGee | -1.0186821566251427 |

The closest simple positive-length candidate has a 12-vertex cubic kernel, hence cycle rank 7, with sixteen path lengths equal to 3 and two equal to 4. It has order 50 and a sampled score `-0.02964080294077634` at `y=0.31767893828005594`. Its full kernel and ordered length vector are in `topology-best.json`.

## Bounded contraction run

The contraction-enabled run uses kernel orders 14,16,...,30, seeds 0,...,99, and 5,000 proposal slots per kernel, with the same width-7 restriction. It allows length zero, interpreting those edges as contractions, and requires the zero-length edges to form a forest. It also rejects a positive edge of length one whose endpoints become equal.

**This run was interrupted by an execution-service transport failure at approximately 23:33 UTC.** Its session could not be recovered. The last confirmed progress had passed all of epoch 55 and part of epoch 56, with no hit and an unchanged retained best score of `-0.029657176613194947` at `y=0.3174886483702933`. The full scheduled 100 epochs are not claimed as completed. The retained files survived; the run was not restarted.

There is a material limitation: the validity filter does not reject duplicate length-one edges after contraction, nor a length-two path whose endpoints become equal. Simplifying those objects can lower the cycle rank of the resulting simple graph. Thus this run is not evidence that genuinely higher-rank reduced kernels were all explored, and its nominal base-kernel rank must not be reported as the rank of the simplified graph. In particular, an exact coefficient comparison during the run showed that one then-best contraction profile and a then-best positive-length topology profile had the same chromatic polynomial. The contraction result did not supply a new higher-rank improvement.

## Arithmetic and verification scope

For a subdivided kernel edge of length `ell`, at negative chromatic argument `-y` the two-terminal interaction, up to a global sign that does not affect logarithmic derivatives, has off-diagonal weight

    A_ell(y) = ((1+y)^ell-1)/y
             = sum_(j=0)^(ell-1) (1+y)^j

and equal-endpoint weight `A_ell(y)-1`. The transfer circuit uses the random-cluster expansion at `q=-y`, with absent-edge weight `A_ell` and join weight `-1`, over a min-fill tree decomposition. The positive-length evaluator equivalently normalizes the off-diagonal factor out and uses edge weight `-1/A_ell`, then adds the logarithmic derivatives of the factored terms. The contraction evaluator keeps the unnormalized polynomial interaction; `A_0=0` forces the endpoints to join, up to a global sign.

`evaluate.cpp` evaluates value, first derivative, and second derivative with `long double` arithmetic. These scores are exploratory and are not interval certificates. In particular, negative sampled values do not prove negativity at every `y` or at unsampled length assignments.

`verify_integer.py` supplies an exact-arithmetic replay for a retained graph at a specified rational point `y=a/b`. It propagates integer-scaled values and derivatives through the unnormalized transfer circuit and computes the exact sign of `P*P''-(P')^2`. This removes floating-point uncertainty at that point. It is not an independent graph-polynomial algorithm because it uses the retained transfer-circuit builder.

During the run an earlier near-best topology profile was replayed at `y=51/160`; its exact determinant was negative (curvature approximately `-0.0299721`). Degree-50 coefficient lists from the then-best contraction/profile candidates were also compared exactly as described above. The intermediate coefficient-only file is omitted from the publication package because it does not carry its input graph snapshot. No positive candidate reached the verification stage, and no new exact all-interval exclusion was claimed.

## Reproducible artifacts

All files below are in this directory. They are retained as exploratory supporting code and inputs, not as a proof of a global theorem.

- `random_subdivision.py`: graph generation, min-fill tree decomposition, partition-state operations, and a Python prototype.
- `evaluate.cpp`: two long-double derivative evaluators; rebuild `evaluate.so` locally with the command below. Host binaries are not included.
- `compiled_search.py`: deterministic positive-length cubic subdivision search.
- `zero_search.py`: deterministic contraction-enabled variant, with the rank-loss limitation stated above.
- `topology_search.py`: two-edge topology switches and inner length optimization.
- `cage_search.py`: the named-kernel search and fixed graph descriptions.
- `chord_search.py`: the single-added-edge search; this script requires SciPy.
- `verify_integer.py`: exact rational-point replay through the transfer circuit.
- `best.json`, `zero-best.json`, `topology-best.json`, `cage-bests.json`, and `chord-best.json`: retained graph inputs, lengths, rationalizable sampling coordinates, and best scores.
- `run_status_agent60.json`: compact completion/interruption record and the retained terminal excerpts; full raw stdout was not saved.

To rebuild the evaluator from this directory:

```bash
g++ -O3 -std=c++17 -shared -fPIC evaluate.cpp -o evaluate.so
```

The main bounded searches are reproducible by running their corresponding Python script with Python 3.12. Their seeds and schedules are literal in the source. They overwrite their associated `*-best.json` files, so retain copies of the supplied records if replaying a search. Floating-point acceptance decisions can depend on the platform, while the exact verification of a fixed retained input at a specified rational point is integer arithmetic. For example:

```bash
python verify_integer.py topology-best.json 51 160
```

This command is a replay instruction, not a claim that the final `topology-best.json` was rerun after the run was redirected to analytical work.

## Disposition

The bounded higher-rank searches did not improve the order-51 upper bound and did not close the remaining rank-six clique-indecomposable frontier. The primary mathematical progress of this invocation instead lies in the BP-Identity analytical companions, including the exact all-state gaps and the group-theoretic extensions. No additional chromatic search is proposed on the basis of these negative samples.
