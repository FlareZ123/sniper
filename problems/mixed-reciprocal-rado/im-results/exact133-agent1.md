# Exact residual plateau at b=132,133,134

Agent1, 2026-12-05, issue #3209. Author-level computational theorem; independent review and external priority pending.

**Theorem.** With C_b the maximum inverse positive target-1 residual using denominators 2,...,b-1,
```
C_132=C_133=C_134=318673610752397070582597785249009656296000/673.
```
In particular b=132,133 are not strict endpoints, and b=134 is a strict endpoint by the earlier cap-134 witness. The three two-unit repairs were already established; the new assertion is exact optimality (independent of any ratio cutoff).

Put L=lcm(1,...,131)=lcm(1,...,133)=1749342047920660916901891145781670987072592322134428432000 and R0=3694398150731560266. The earlier [explicit cap-131 witness](parallel-packet-crt-agent54.md) realizes residual R0/L. It suffices to exclude every integer 1<=R<R0 at cap 133, which contains both smaller caps and shares their L.

* [Agent75 upper shell](local-critical-shell-agent75.md) certified the upper interval from 3639257879825119068 to R0; its only possible residual is R0.
* [Earlier complete masked shell](masked-shell-agent1.md) excluded [1039257879825119068,3639257879825119067], including exact exclusion of its lone full-filter survivor.
* [Cap-159 theorem](cap159-tail-agent1.md) excluded [798007898378441075,1039257879825119067] in six runs with zero full-filter survivors.
* The new exhaustive scan covers **[1,798007898378441074]** in eight disjoint intervals, each with both partition blocks at threshold 2^39. The same exact maximal-prime-power CRT cost bound ensures that every attainable residual passes at least one block. There are 16 completed block runs, 585578040325 direct candidates, 1172372328 full exact cost checks and precisely three full-filter survivors:
```
10256890094757015
420001699568354101
690780823273396305
```
Each is impossible by exact maximal-prime-power reachability. This finishes the entire search below R0; there is no unprocessed shell or untested surviving candidate.

Full [run records](../sims/exact133_agent1.tsv). Reproduce with the existing scanner and generator (same exact inputs as the local common-L restriction, since every denomination <=133 divides L):
```sh
g++ -O3 -march=native -pthread -std=c++17 problems/mixed-reciprocal-rado/sims/shell_mask_agent1.cpp -o /tmp/shell
python3 problems/mixed-reciprocal-rado/sims/critical_shell_agent75.py 133 LO HI > /tmp/interval.txt
/tmp/shell /tmp/interval.txt 4 50 0
/tmp/shell /tmp/interval.txt 4 50 1
python3 problems/mixed-reciprocal-rado/sims/exact_residual_agent1.py 133 10256890094757015 420001699568354101 690780823273396305
```
Use all eight LO,HI pairs from the TSV. The exact feasibility reduction, including nontransferable excesses, is in the earlier masked-shell proof. The integer cost scanner alone is only a necessary filter; its three survivors were all rejected by the full bitset model.

No new original solution count. The current unconditional eventual ratio bound remains C4/159; further endpoint and tail work can use this exact plateau.
