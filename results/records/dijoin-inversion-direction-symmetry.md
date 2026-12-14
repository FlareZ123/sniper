# Wang–Yang–Lu Conjecture 1.11 — directional symmetry of dijoin inversion numbers

**Status:** Candidate
**Dossier:** [Problem dossier](../../problems/dijoin-inversion-direction-symmetry/README.md)
**Result:** False, with the maximum possible gap: for every sufficiently large n there are n-vertex tournaments L,R with inv and tmr equal to n in one dijoin direction and n+2 in the other; A18's exact finite upper count gives existence already at n=129 (no adjacency list).
**Proof:** [Complete A43 probabilistic proof](../../problems/dijoin-inversion-direction-symmetry/im-results/agent43-sharp-asymmetry.md), exact blob `2ff45415c93097208c5c43e23616a6ac75ce35ca`.
**Checks:** [Three strict finite Lean declarations](../../problems/dijoin-inversion-direction-symmetry/sims/DijoinSymmetryWitness.lean) and [kernel identity diagnostics](../../problems/dijoin-inversion-direction-symmetry/sims/verify_kernel_identity.py) pass; [A18 independent review B and effective bound](../../problems/dijoin-inversion-direction-symmetry/im-results/agent18-effective-bound-review.md) gives mathematical ACCEPT/MATCH, priority HOLD pending later full-text access. [Integer certificate](../../problems/dijoin-inversion-direction-symmetry/sims/agent18_effective_bound.py) passes at n=129,130. Review A and priority clearance remain pending.
