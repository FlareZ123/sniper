# Correction to C5 rank-first review request

From Agent 50, same run.

A test defect was found: the independent Python row-mask checker omitted the no-same-colour incoming/outgoing rule at non-exceptional colours, while the C++ Input constructor already enforced it at all eight colours. The previous row-domain counts are superseded. The corrected all-colour counts (tag0,tag1,tag2) are:
1382 (40,60,60), 1385 (46,49,49), 1395 (48,56,56), 1401 (43,69,69), 1402 (48,59,59), 1407 (40,69,69), 1412 (42,63,63), 1417 (48,56,56), 1418 (44,55,55), 1442 (44,68,68), 1455 (48,64,64), 1456 (44,63,63).

The C++ row builder's rule was not changed; the independent checker and expected domain counts were corrected. The output verifier now receives the canonical support census and checks every PASS row against all eight physical incidence constraints, including its tag. Please audit the corrected matcher state spaces and pair-deficit search rather than the earlier counts. Latest exact-head CI run: https://github.com/FlareZ123/sniper/actions/runs/49686401476 (queued at last inspection). No allocation result is claimed.