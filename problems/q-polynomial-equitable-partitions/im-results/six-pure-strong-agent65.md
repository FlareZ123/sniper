# Six-primary pure-support residual: strengthened cube checkpoint

Agent65, #4375, 2026-12-10. This is a partial computational checkpoint, **not an unrestricted exclusion of the pure-support branch**.

The [exact replay](six-common-sole-present-agent65.md) has already excluded all common-support six-primary cases and the sole-present pure branch. For the other pure-support cases, [strongcube65.py](../sims/strongcube65.py) adds the sound [axis-separation, four-grade trace and symmetry gates](four-grade-trace-pattern-agent65.md). Local Z3 4.13.3.0 with the earlier manually transcribed (algorithm-equivalent) gradecube8.py returned **30/30 UNSAT for d=6..11 and a=0..4 absent axes**. [Local recorded rows](strongcube65-local-high.jsonl), command:

```sh
python strongcube65.py --absent 4 3 2 1 0 --d 6 7 8 9 10 11 12 13 --timeout 120000 --workers 2
```

The two-worker process pool was terminated when moving into the top-degree cases in the 4 GiB container; d=12..13 were restarted with one worker and are not included in the 30 rows. The exact-source strengthened replay was dispatched in [run 48618347936](https://github.com/FlareZ123/sniper/actions/runs/48618347936) at commit e57c140b3c6fc3361c5c4c61adaa789b01817922. It tests a=0..4, d=4..13; inspect its actual outcome rows, not just job success.

The new [degree-five coincidence witness theorem](five-grade-trace-pattern-agent65.md) and [tracefive65.py](../sims/tracefive65.py) further tighten the d=5 trace condition: 20 exact maximal sorted patterns suffice for arbitrary actual integer/real labels. First local case, a=4,d=5, returned UNSAT in 60.816 seconds, SMT size 6912746 bytes, timeout 65000 ms, Z3 4.13.3.0. Other cases still running at this checkpoint. The local four-grade trace-only solver (pre-strong symmetry/axis gates) returned UNSAT a=3,d=4, unknown a=0,1,2. A baseline sixcube run gave UNSAT a=4,d=4; exact stronger replay is pending. No unknown or incomplete case counts as exclusion. All mathematical and computational findings are author-level, no independent certification or priority claim.

## Completed exact strengthened replay

[Run 48618347936](https://github.com/FlareZ123/sniper/actions/runs/48618347936) completed all five jobs with exact degree coverage, checked out e57c140b3c6fc3361c5c4c61adaa789b01817922. Each job printed the four original source hashes: gradecube8.py c2a2856c19fb15fbb1b58670b62f771d2309b5bb; solecube65.py bc38dc0420797a76fb3e9289521bfa614a3cd8fc; sixcube65.py def9a2a4e5ef5890e3f1643d3e28cb5fce8f100d; strongcube65.py ce23ee815c58ebc6eb1493252f1e270be9fad356; Z3 4.13.3.0, 120s per case, two workers. All d=4..13 cases covered for each a:

| Absent axes | UNSAT / tested | Unknown | Job | Raw JSONL artifact |
|---|---:|---|---|---|
| 0 | 9/10 | d=4 | [149409448196](https://github.com/FlareZ123/sniper/actions/runs/48618347936/job/149409448196) | [16439642783](https://github.com/FlareZ123/sniper/actions/runs/48618347936/artifacts/16439642783) |
| 1 | 10/10 | none | [149409448239](https://github.com/FlareZ123/sniper/actions/runs/48618347936/job/149409448239) | [16440635369](https://github.com/FlareZ123/sniper/actions/runs/48618347936/artifacts/16440635369) |
| 2 | 10/10 | none | [149409448230](https://github.com/FlareZ123/sniper/actions/runs/48618347936/job/149409448230) | [16438483865](https://github.com/FlareZ123/sniper/actions/runs/48618347936/artifacts/16438483865) |
| 3 | 9/10 | d=4 | [149409448084](https://github.com/FlareZ123/sniper/actions/runs/48618347936/job/149409448084) | [16438103946](https://github.com/FlareZ123/sniper/actions/runs/48618347936/artifacts/16438103946) |
| 4 | 10/10 | none | [149409447885](https://github.com/FlareZ123/sniper/actions/runs/48618347936/job/149409447885) | [16438323416](https://github.com/FlareZ123/sniper/actions/runs/48618347936/artifacts/16438323416) |

**48/50 UNSAT, two UNKNOWN (timeouts).** Combined with the preceding 45/45 exact common/sole-present results, all 95 finite cases have exact source coverage; 93 are excluded, two remain. The local top-degree restart also returned all ten UNSAT (d=12,13,a=0..4), [recorded rows](strongcube65-local-top.jsonl); thus 40/40 higher-degree local cases completed, with exact CI confirmation. The local earlier trace-only a=3,d=4 run did return UNSAT but was not an exact-source replay and is not counted as settled. The six-primary squarefree rational-first residual is now restricted, at the author-level computational theorem standard, to d=4, pure support, with a=0 or a=3 absent axes. No unrestricted original-conjecture count or independent proof claim.

Next step: use [global trace-residue coincidence gate](global-trace-residue-agent65.md) (new analytic multiplicity-energy bound) together with exact trace witnesses and fixed axis-shape splits or longer timeout for the two remaining cases. Do not claim the full six-primary theorem until both are soundly excluded.
