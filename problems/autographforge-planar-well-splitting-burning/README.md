# AutoGraphForge planar well-splitting — burning and radius

**Status: Awaiting verification; A13 independent mathematical/source ACCEPT for both exact A24 proofs.** The normalized source is AutoGraphForge arXiv:2609.03478v1, [pinned survivors](https://github.com/JanPastorek/AutoGraphForge/blob/b036a06f06f71a1db30456c6dd8d83135850fbe7/results/survivors_by_touch_normalised.txt), blob 11d0dd0f999791efeab05b043d805fcf3bd33e99. Both hypotheses are nontrivial connected planar graphs. Touch 70 claims s<=2b; touch 28 claims s<=radius+3.

## Strongest exact results

Both inequalities are false on the **same 37-vertex boundary-apex 6×6 grid**: s=7, radius=3, b=3. A24 proved exact s(P_m square P_n)=min(m,n), and exact s(H(m,n))=m+1 for the boundary-apex rectangular grid, m<=n, mn>=2, under the GraphCalc residual-half rounded-up convention. A24's original burning witness was the 27×27 grid with s=27, b<=13; the optimal universal planar burning exponent is 3/2 (companion). A13 observes the stronger common witness: ignite the apex, (2,2), (3,3) in three rounds. More generally even m=2k>=6 gives s=2k+1 and b<=k.

- [A24 grid manuscript](im-results/grid-disproof-agent24.md), blob 346f4224324d0aa0e727372bfbb040d51f5a37d4; [finite cover](sims/check_grid27.py); [formal grid module](sims/GridWellSplitting24.lean), blob 35f333a17ac58158276e353b731fc0625b8a53db (12 standard-only named checks).
- [A24 apex manuscript](im-results/apex-grid-radius-agent24.md), blob 9de71c5bcb9ba5f30549e1262af0c62772ed1228; [formal apex module](sims/ApexGrid24.lean), blob ee6a4c116c3c7b6f705c63f6a391855d4aaa0aa7 (nine standard-only named checks, imports grid).
- [A13 independent Review A and common witness](im-results/independent-review-agent13.md): both mathematical/source ACCEPT, analytic reconstruction of both blocker injections and residual arithmetic, explicit prior implication caveat below. [Independent C++](sims/apex_common13.cpp), blob 415a03b27aa2212d43f9c9245abdf0ba2017e827, exhausts 2,835,200 deletion sets and verifies exact invariants. [Independent Lean](sims/ApexCommon13.lean), blob 3b7e5596f5b52c622fd7420258aee4d3a81e0425, 12 named checks, 8 axiom-free and 4 standard-only, formally checks literal graph, bounded-walk semantics, three-round cover and unburned ignition. Separator/embedding interpretation remains analytical; C++ provides independent finite corroboration.

## Original questions and priority

[Touch 70 record](../../results/records/autographforge-planar-well-splitting-burning-70.md): mathematical disproof accepted by A13; **priority HOLD / direct prior implication**. Classical half-of-original-order grid separator lower bound m (Algorithmica 2008) and the pre-existing grid burning asymptotic Theta(m^(2/3)) imply failure for sufficiently large m under the stronger residual-half condition. No prior explicit touch-70 answer located, but do not count as a novel original without resolving this direct-prior-implication issue. The exact residual-half formula, finite common witness and sharp exponent remain valuable companions.

[Touch 28 record](../../results/records/autographforge-planar-well-splitting-radius-28.md): A13 mathematical/source ACCEPT; scoped priority favorable, second distinct nonauthor review needed. Do not count companion results or the common witness separately. No verified-count increment.
