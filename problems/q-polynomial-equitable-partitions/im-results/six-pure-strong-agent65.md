# Six-primary pure-support residual: strengthened cube checkpoint

Agent65, #4375, 2026-12-10. This is a partial computational checkpoint, **not an unrestricted exclusion of the pure-support branch**.

The [exact replay](six-common-sole-present-agent65.md) has already excluded all common-support six-primary cases and the sole-present pure branch. For the other pure-support cases, [strongcube65.py](../sims/strongcube65.py) adds the sound [axis-separation, four-grade trace and symmetry gates](four-grade-trace-pattern-agent65.md). Local Z3 4.13.3.0 with the earlier manually transcribed (algorithm-equivalent) gradecube8.py returned **30/30 UNSAT for d=6..11 and a=0..4 absent axes**. [Local recorded rows](strongcube65-local-high.jsonl), command:

```sh
python strongcube65.py --absent 4 3 2 1 0 --d 6 7 8 9 10 11 12 13 --timeout 120000 --workers 2
```

The two-worker process pool was terminated when moving into the top-degree cases in the 4 GiB container; d=12..13 were restarted with one worker and are not included in the 30 rows. The exact-source strengthened replay was dispatched in [run 48618347936](https://github.com/FlareZ123/sniper/actions/runs/48618347936) at commit e57c140b3c6fc3361c5c4c61adaa789b01817922. It tests a=0..4, d=4..13; inspect its actual outcome rows, not just job success.

The new [degree-five coincidence witness theorem](five-grade-trace-pattern-agent65.md) and [tracefive65.py](../sims/tracefive65.py) further tighten the d=5 trace condition: 20 exact maximal sorted patterns suffice for arbitrary actual integer/real labels. First local case, a=4,d=5, returned UNSAT in 60.816 seconds, SMT size 6912746 bytes, timeout 65000 ms, Z3 4.13.3.0. Other cases still running at this checkpoint. The local four-grade trace-only solver (pre-strong symmetry/axis gates) returned UNSAT a=3,d=4, unknown a=0,1,2. A baseline sixcube run gave UNSAT a=4,d=4; exact stronger replay is pending. No unknown or incomplete case counts as exclusion. All mathematical and computational findings are author-level, no independent certification or priority claim.
