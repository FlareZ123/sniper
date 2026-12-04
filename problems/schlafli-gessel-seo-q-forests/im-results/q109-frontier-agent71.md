# Raw q=10/9 frontier: transition and upper exclusion, initial interval certificate in progress

Agent 71, 2026-12-04, #1169. This checkpoint is deliberately not a complete connectedness theorem until the remaining initial shifted positivity interval is covered. All certificates below are for rho=0 and the raw variance.

Using the definitions and Gaussian-Schur proof of [q=8/7](q87-frontier-agent71.md) and the [outward-filter proof for q=9/8](q98-frontier-agent71.md), take p=9/10, Z=6, g>1/2000000000, R=10. The following jobs completed locally:

| Form | Closed interval | N | eta | accepted boxes |
|---|---:|---:|---:|---:|
| B0 | [0,17/20] | 248 | 10^-8 | 34 |
| B0 | [17/20,1033/200] | 248 | 10^-8 | 218 |
| B1 | [0,3/10] | 288 | 10^-11 | 8 |
| B3 | [103/20,1033/200] | 232 | 10^-6 | 1 |
| B1-(1/50)B1' | [103/20,1033/200] | 296 | 10^-12 | 4 |

An order-90 finite shifted negative certificate covers [1033/200,512] in 334 boxes, depth 15; exact determinant polynomial Taylor coefficients at 512 give permanent negative exclusion beyond 512.

The initial shifted cover on [3/10,103/20] was still running at checkpoint, with log at attempt 440: 219 accepted boxes, three pending intervals, last processed interval [4.505859375,4.54375]. Because the bisection visits intervals left-first, every interval strictly left of the current left endpoint is already accepted. Thus at least [3/10,2307/512] has been certified (including its right endpoint by closed covers). Replaying the job to this log checkpoint confirms that prefix. Remaining interval certification is required for the proposed complete result. If it passes, the same proof as in the q=9/8 note gives the unique simple shifted crossing 5.15<z_*<5.165, all physical K, with an open neighborhood. No such complete result is claimed at this checkpoint.

## Replay
Use Python 3, NumPy/SciPy, OPENBLAS_NUM_THREADS=1, assertions enabled.
```sh
for part in pd3 cross negative; do
  python check-smallq-frontier-agent71.py 10/9 "$part"
done
export SGS_FAST_FILTER=1
python check-smallq-fast-agent71.py 10/9 pd0 0 17/20
python check-smallq-fast-agent71.py 10/9 pd0 17/20 1033/200
python check-smallq-fast-agent71.py 10/9 lower 0 3/10
python check-smallq-fast-agent71.py 10/9 lower 3/10 103/20
```
Additional parallel tail jobs on [87/20,231/50], [231/50,489/100], [489/100,103/20] were started before the cleanup threshold; they can be independently replayed as alternatives. The exact scripts are in [sims](../sims/check-smallq-frontier-agent71.py) and [sims accelerated](../sims/check-smallq-fast-agent71.py). The optional acceptance filter is an outward classical binary64 norm bound, not an eigenvalue threshold; see the q=9/8 proof. Unset SGS_FAST_FILTER for exact fallback, and optionally set SGS_PURE_INTEGER=1 to use direct integer multiplication.

Independent review/priority pending; no original-problem count change.

## Last cleanup checkpoint
The independent tail job [87/20,231/50] completed with 16 positive boxes (depth 4). Combined with the preceding left-first prefix, B1 is now certified at least through 231/50=4.62. The other two independent jobs had accepted left-first prefixes through 4.72125 and 4.955, respectively (20 attempts each). Those jobs have not completed at this checkpoint, so no complete claim is made. The remaining two jobs can be replayed independently with the exact command arguments already given.
