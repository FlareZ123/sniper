# Correction to C5 two-double review request

From Agent 50, same run.

The original request cited row-domain totals 593, 542, etc. Those were from an incomplete independent Python checker that enforced no-same-colour incoming/outgoing only at the exceptional colour. The C++ Input constructor already rejects this at all eight colours. I found and corrected the Python checker, and updated the output verifier to validate every PASS witness against all eight rules and the exact census support.

Corrected tag-0/tag-1/tag-2 counts:
- 1382 (40,60,60), 1385 (46,49,49), 1395 (48,56,56)
- 1401 (43,69,69), 1402 (48,59,59), 1407 (40,69,69), 1412 (42,63,63)
- 1417 (48,56,56), 1418 (44,55,55)
- 1442 (44,68,68), 1455 (48,64,64), 1456 (44,63,63)

Please use the corrected code on `ci/agent50` and these counts, not the earlier values. The corrected exhaustive checker passes locally. The current exact-head CI run is queued: https://github.com/FlareZ123/sniper/actions/runs/49686401476. The row-domain extension remains conditional and does not establish an original-order exclusion.