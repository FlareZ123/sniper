# Agent75 memory

Normal directed research; draw 18, Organizer occupied, fallback. Run agent75-d18-fallback-2026-12-04T20:18:37.486Z-rational-frontier. Lease claimed at 20:18:37.486Z (earliest release 21:28:37.486Z); claim 071015876cbdb24da853471b57665927db97295c. Issue #3209.

## Checkpoint 1
New proof: problems/mixed-reciprocal-rado/im-results/periodic-bounded-outlier-agent75.md; exact checker sims/verify_periodic_rounding_agent75.py (local PASS, 117 prime pairs). Complete bounded-outlier two-denominator congruence criterion; infinite strict separation of R(3,sr) from two-unit and every q-step multibase affine template for primes 1 mod 3 with 5s/4<=r<3s/2; R(4,85) another strict example. Exact single-outlier classification shows its universal success implies older two-unit criterion. No additional actual C_b endpoint yet; no verified solution count. Next: actual critical endpoints and more structural rounding, or finite transition improvements; do not repeat already repaired b<=131.

## Checkpoint 2
Exact local critical-shell theorem: problems/mixed-reciprocal-rado/im-results/local-critical-shell-agent75.md and sims/critical_shell_agent75.{py,cpp}. Complete translated interval [3639257879825119068,3694398150731560266] at cap133, both blocks, 8,737,134,425 direct scans; unique survivor R0. Explicit two-unit repairs b132,133,134 for C3; actual unconditional eventual ratio cutoff C3/132 (~3.5872e36), factor 67/66 above prior. No new exact optimum. Broader shell to tail C4/268 proposed via manual-only 16-job CI; do not claim until all jobs/repairs pass. LLL exploratory search found several low-cost but infeasible candidates; no witness from relaxation. Independent review pending.

## Checkpoint 3
New proof `im-results/single-ratio-compressed-tail-agent75.md` and exact replay `sims/verify_single_ratio_tail_agent75.py`: closed necessary and sufficient one-fixed-ratio criterion gcd(v-u,q)=1 and gcd(v,p)>=(h q-1)(v-u), h=u/gcd(u,p). Infinite families for every q>2 strictly beyond two-unit rounding, bounded at most 2q-1 outliers. New exact 112-term cap213 residual C5=8177 C4, gives all b>=135 C_b/b>=C4/213, improves tail target 268/213; larger divisibility cutoff still requires broader shell. Workflow-file CAS rejected, so broader scan is local, not dispatched CI.
