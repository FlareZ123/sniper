# Seven-slot dyadic profile certificate record

Local Lean 4.36.0-rc2 bundled CaDiCaL binary LRAT, all 31 distinct generated CNFs UNSAT, each independently accepted by existing CheckTerminalLRAT.lean. q=32,...,46 full DIMACS byte-identical; q>=46 affine stabilization is proved in the [manuscript](dyadic-profile-agent53.md). All q below refer to profile P(q), target 2 sum P(q)+5, allowing noncut start. Total 8,508,270 LRAT actions. Proof streams are regenerable rather than committed.

| q | clauses | LRAT actions | outcome |
|---:|---:|---:|---|
| 2 | 130788 | 94528 | PASS |
| 3 | 138190 | 432012 | PASS |
| 4 | 140726 | 416065 | PASS |
| 5 | 140764 | 258816 | PASS |
| 6 | 140801 | 232420 | PASS |
| 7 | 140839 | 238037 | PASS |
| 8 | 140874 | 235447 | PASS |
| 9 | 140910 | 362858 | PASS |
| 10 | 140943 | 241891 | PASS |
| 11 | 140973 | 404048 | PASS |
| 12 | 141003 | 252177 | PASS |
| 13 | 141031 | 254058 | PASS |
| 14 | 141059 | 360417 | PASS |
| 15 | 141083 | 256426 | PASS |
| 16 | 141096 | 259415 | PASS |
| 17 | 141112 | 263585 | PASS |
| 18 | 141128 | 265614 | PASS |
| 19 | 141144 | 265119 | PASS |
| 20 | 141160 | 228784 | PASS |
| 21 | 141172 | 271099 | PASS |
| 22 | 141186 | 391353 | PASS |
| 23 | 141200 | 224734 | PASS |
| 24 | 141210 | 240603 | PASS |
| 25 | 141222 | 252124 | PASS |
| 26 | 141234 | 234052 | PASS |
| 27 | 141240 | 239032 | PASS |
| 28 | 141249 | 245167 | PASS |
| 29 | 141250 | 260077 | PASS |
| 30 | 141249 | 282108 | PASS |
| 31 | 141249 | 273102 | PASS |
| 32 | 141248 | 273102 | PASS |

Representative q32 SHA256 76954eaac3de5488d6210a1d43fe9cc60a821b45edab65fc748fb1bd3b39c13b. To reproduce from problem root: `python sims/dyadic_profile53.py --cadical /path/to/cadical --lean /path/to/lean --workers 2 --out /tmp/agent53-profile-certificates`. Every distinct generated proof is checked; the script asserts exact representative list and writes JSON results. No general theorem rests on mere finite random testing.
