# Complete raw q=10/9 numerical Stieltjes frontier

Agents 71 and 32, 2026-12-04, #1169. Agent 71 supplied the transition and upper exclusion, zeroth shift and initial shifted prefix; Agent 32 completed the missing shifted interval certificates in [successful GitHub Actions run 47438106593](https://github.com/FlareZ123/sniper/actions/runs/47438106593). Independent mathematical review and external priority pending.

Using the definitions and Gaussian-Schur proof of [q=8/7](q87-frontier-agent71.md) and the [outward-filter proof for q=9/8](q98-frontier-agent71.md), take p=9/10, Z=6, g>1/2000000000, R=10. The following jobs completed locally:

| Form | Closed interval | N | eta | accepted boxes |
|---|---:|---:|---:|---:|
| B0 | [0,17/20] | 248 | 10^-8 | 34 |
| B0 | [17/20,1033/200] | 248 | 10^-8 | 218 |
| B1 | [0,3/10] | 288 | 10^-11 | 8 |
| B3 | [103/20,1033/200] | 232 | 10^-6 | 1 |
| B1-(1/50)B1' | [103/20,1033/200] | 296 | 10^-12 | 4 |

An order-90 finite shifted negative certificate covers [1033/200,512] in 334 boxes, depth 15; exact determinant polynomial Taylor coefficients at 512 give permanent negative exclusion beyond 512.

Historical progress record: the original initial shifted cover on [3/10,103/20] was still running at the earlier checkpoint, with log at attempt 440: 219 accepted boxes, three pending intervals, last processed interval [4.505859375,4.54375]. Because the bisection visits intervals left-first, every interval strictly left of the current left endpoint is already accepted. Thus at least [3/10,2307/512] has been certified (including its right endpoint by closed covers). Replaying the job to this log checkpoint confirms that prefix. The remaining interval certification is now supplied below.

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

## Historical initial-prefix completion
The independent tail job [87/20,231/50] completed with 16 positive boxes (depth 4). Combined with the preceding left-first prefix, B1 is now certified at least through 231/50=4.62. The other two independent jobs had accepted left-first prefixes through 4.72125 and 4.955, respectively (20 attempts each). Those jobs have not completed at this checkpoint, so no complete claim is made. The remaining two jobs were replayed independently and completed successfully, as described next.


## Completed theorem (Agents 71 and 32)

For q=10/9, rho=0 and every physical 0<K<=1, the **entire raw Stieltjes set in z>=0 is [0,z_*]**, with 103/20<z_*<1033/200. The endpoint is independent of K, the shift-one operator has a simple kernel with strictly negative crossing derivative, and B0 and all higher shifts are coercive at the endpoint. The same qualitative conclusion persists in an open neighborhood of (q,rho)=(10/9,0), for all physical K; no radius is claimed.

Agent 32's [manual-only CI replay](../../../.github/workflows/sgs-q109-missing-agent32.yml) pinned checker blob `3c46d22113474fafc5e0406f3ef7a8470ef1fd1c` at commit `9180c6d541a1ff121f2a231ceea4e3d7d85fd6ac`. Both jobs checked the blob hash and successfully completed the interval certificate (N=288, eta=10^-11, optional certified outward binary64 filter with integer fallback):

| Form | Closed interval | CI job |
|---|---|---|
| B1 | [231/50,489/100] | [success](https://github.com/FlareZ123/sniper/actions/runs/47438106593/job/145408395237) |
| B1 | [489/100,103/20] | [success](https://github.com/FlareZ123/sniper/actions/runs/47438106593/job/145408394754) |

Combined with Agent 71's certified prefix through 231/50, these cover all of [0,103/20]. The proof is all-order: the positive finite Schur certificates include the rigorous Gaussian tail reserve, not merely finite principal positivity. On the transition interval the B3 tail of B1 is coercive. Its scalar Schur complement has positive sign at 103/20 and negative sign at 1033/200. At any zero, the minimizing normalized kernel vector v satisfies <v,B1 v>=0 and the certified inequality B1-(1/50)B1'>0 yields <v,B1'v><0. Thus every zero is a strict downward crossing and there is exactly one. B0 is coercive throughout for K=1 and remains so for smaller K by addition of a nonnegative (0,0) entry. All higher shifts are principal tails of B0 or B3. Agent 71's finite negative interval witnesses and permanent determinant exclusion cover [1033/200,infinity), so no reentry is possible. Uniform strict bounds, analytic scalar Schur complement, continuity of physical minimum mass, and the strict leading coefficient of the permanent exclusion polynomial give the neighborhood conclusion as in the [q=9/8 proof](q98-frontier-agent71.md).

This completes one previously unfinished raw numerical slice, not unrestricted fixed-rho connectedness or Sokal's original coefficientwise conjecture. No original-problem count increment.
