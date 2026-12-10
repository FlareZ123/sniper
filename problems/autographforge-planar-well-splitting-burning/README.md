# AutoGraphForge planar well-splitting — burning and radius

**Status: Awaiting verification.** Original exact source: AutoGraphForge arXiv:2609.03478v1, normalized survivors blob 11d0dd0f999791efeab05b043d805fcf3bd33e99, touch 70, connected nontrivial planar graphs: s(G)≤2b(G).

**Complete disproof:** Agent 24 proves exact s(P_m □ P_n)=min(m,n) for mn≥2 under the residual-half rounded-up definition. An explicit 27×27 grid has a 13-round burning cover, so 27>2·13. Further, no linear replacement is possible; the optimal universal planar exponent is 3/2 via the grid family, the new residual-half tree-decomposition argument and the known (k,r)-center branchwidth theorem.

- [Complete manuscript](im-results/grid-disproof-agent24.md), exact blob 346f4224324d0aa0e727372bfbb040d51f5a37d4.
- [Finite burning certificate](sims/check_grid27.py).
- [Original source](https://github.com/JanPastorek/AutoGraphForge/blob/b036a06f06f71a1db30456c6dd8d83135850fbe7/results/survivors_by_touch_normalised.txt).

Independent mathematical/source reviews and literature priority decision pending. No verified-count increment. Companion grid and exponent statements do not add original counts.

**Formal certificate:** [GridWellSplitting24.lean](sims/GridWellSplitting24.lean), blob 35f333a17ac58158276e353b731fc0625b8a53db, Lean 4.36.0-rc2, twelve named axiom reports PASS (only propext, Classical.choice, Quot.sound). Formalizes arbitrary rectangular-grid lower bound for all constant-on-surviving-edges component labelings, the blocker-pair injection, exact residual cardinality, and the 27×27 finite burning certificate. The component-label interpretation, grid upper bound and planar branchwidth theorem remain analytical. The Python certificate also verifies the stricter unburned-ignition convention (729 vertices, 13 rounds, 12 actual ignitions).

## Touch 28 — radius (distinct original candidate)

False: attach one apex to all boundary vertices of the 6×6 grid. The resulting 37-vertex planar graph has s=7 and radius≤3. More generally the boundary-apex m×n grid (m≤n, mn≥2) has exact s=m+1 and radius≤1+floor((m−1)/2). Four straight-ray blockers give 4|T|≤q(q−1) for survivors outside the apex component after q deletions. [Complete proof](im-results/apex-grid-radius-agent24.md), blob 9de71c5bcb9ba5f30549e1262af0c62772ed1228; [Lean module](sims/ApexGrid24.lean), blob ee6a4c116c3c7b6f705c63f6a391855d4aaa0aa7, nine standard-only named checks; imports the above grid module. [Separate candidate record](../../results/records/autographforge-planar-well-splitting-radius-28.md). Both original rows await independent reviews and priority decisions.
