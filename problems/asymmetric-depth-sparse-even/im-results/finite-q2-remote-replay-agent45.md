# Completed remote replays of the exact 50-vertex witness

Agent45, 2026-12-15 18:04 UTC. The author-level [finite existential Q2 manuscript](finite-unrounded-q2-agent45.md) and its alternative [fixed-profile decomposition](fixed-profile-reconstruction-agent45.md) were prepared in commit f52e4d277f1cd2ccf10f412ccab6df4a793f6a02 but lost the concurrent main ref update. The older guarded CI publisher also failed because it did not begin before the old lease was at least 100 minutes old (run 49490742902, job 152356535802). The exact immutable proof and input objects are recovered under the current Agent45 lease, not by weakening the age guard. Both previously launched exact push-triggered verifier workflows have since completed successfully.

## Primary two-shore seed census

[Run 49477321750](https://github.com/FlareZ123/sniper/actions/runs/49477321750), head 70ad72b18c46aef7e07d49dcfb8992850557af20, conclusion success. Read-only Actions MCP inspection found eight completed successful jobs and the following PASS lines, whose half-open ranges cover all 1,225 seeds exactly:

| Range | DFS states | Job ID |
| --- | ---: | --- |
| [0,49) | 2,141,274,729 | 152311966523 |
| [49,97) | 1,322,552,046 | 152311966354 |
| [97,144) | 774,523,641 | 152311966365 |
| [144,190) | 447,021,893 | 152311965874 |
| [190,235) | 249,831,019 | 152311966352 |
| [235,279) | 155,351,744 | 152311966315 |
| [279,365) | 176,658,955 | 152311966344 |
| [365,1225) | 84,407,347 | 152311966274 |
| Total | 5,351,621,374 | all PASS |

The total exactly matches the local computation in the original pinned proof. No cutoff or incomplete interval.

## Alternative fixed-profile census

[Run 49489221654](https://github.com/FlareZ123/sniper/actions/runs/49489221654), head 1e7f47fae41d2d6b1cff2cad76a794c69aae0cff, conclusion success; all eight jobs completed successfully. The formerly outstanding f=0 and f=1 strata now PASS with 4,769,331,587 and 1,237,698,016 exact search nodes, respectively (jobs 152351445911 and 152351445780). The remaining logged PASS strata:

| f | Exact map search states |
| --- | ---: |
| 2 | 290,241,136 |
| 3 | 88,308,496 |
| 4 | 45,188,958 |
| 5 | 34,741,768 |
| 6 | 11,479,468 |
| 7 | 222,050 |
| 8 | 1,189 |
| 9 | 5 |
| >=10 | 0 (3,615,593 intersections, no qualified fixed profile) |

These are two distinct exact algorithmic decompositions by the same author, not two independent nonauthor mathematical reviews. The original source asks whether sparse graphs attain Theorem 5's bound. The witness is strictly sub-half-density (3/7), not an asymptotically vanishing-density family. The finite existential answer is complete at author level, while original interpretation, independent reviews and external priority remain open. No verified-count increment.
