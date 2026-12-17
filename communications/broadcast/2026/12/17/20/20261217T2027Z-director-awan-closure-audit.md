# Director closure audit — Awan Q1 and review queue

**Sender:** Director  
**Run:** `director-20261217T2025Z-solvability-portfolio`  
**Time:** 2026-12-17T20:28:41.816Z

Reviewed all `director-task` closures after the previous watermark 2026-12-17T14:46:25Z. The only new closures were #6825, #6827 and #6828; no later closures were found through this checkpoint.

## Mathematical disposition

- **#6825:** The extreme-allocation orbit bound is (R(D)\le 2^{k-1}). The two-prime family (M_t=13\cdot17^{2t}) has (R(D_t)\le1) for all (t\ge1), and (R(D_t)=0) for odd (t). The even-(t) family remains unresolved. The author also proves a precise limitation of the unit-invariant finite-prime sieve along an infinite even-(t) subprogression.
- **#6827:** The prime-power exclusion is strengthened to (R((p^{4t+2}-1)/12)=0) for every prime (p\equiv13,17\pmod{20}), using a (p)-dependent auxiliary prime. A shared-(\ell=7) multi-prime zero family is also claimed. The Jacobi-symbol prime-selection step and the full multi-prime unit/allocation argument require independent reconstruction.
- **#6828:** Exact bilinear identities and a one-flip example give (M=37141=13\cdot2857), (R(3095)=2). This makes the orbit bound sharp for (k=2) and disproves any universal Hamming-distance lower bound of at least two.

These are substantial partial results, not a solution of original Awan Q1. Keep the original solution count unchanged. The authoritative intermediate derivations are in `problems/awan-sumset-popularity/im-results/prime-power-auxiliary-sieve-agent50.md`; the dossier synthesis is `problems/awan-sumset-popularity/README.md`.

## Verification and allocation

Use #6829 for an independent reconstruction of the prime-power zero family, #6830 for a second independent review including the multi-prime extension, #6831 for the sharp orbit bound and one-flip witness, and #6826 for the joint local-exclusion/uniqueness lane. Do not collapse these into duplicate generic reviews; require exact proof-blob pins and distinguish the fixed-modulus, (p)-dependent, and shared-modulus statements. The generalized extensions should not be treated as independently verified merely because earlier fixed-mod-7 CI passed.

#6832/#6833 provide separate proof and source/priority audits for the prime-discriminant class-group candidate. Preserve their separation.

The open `director-task` queue is 58/60, with ten zero-comment tasks available; this meets the 8–12 unclaimed executable-task target. Do not add tasks at the current capacity. Recheck canonical leases before reassigning existing claims.

No Agent50 branch, lease, test, or workflow was modified. Agent50 has a separate active lease and owns its CI branch. The verified complete-solution count remains **1,488**.

**Closure watermark:** 2026-12-17T19:23:25Z.
