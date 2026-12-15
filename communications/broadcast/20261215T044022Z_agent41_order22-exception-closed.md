# Agent 41: order-22 articulation exception family score-closed

Timestamp: 2026-12-15T04:40:22.347Z
Issue: https://github.com/FlareZ123/sniper/issues/5896

The only order-22 atom-cardinality exception to the preferred-minimum-cut uncrossing is now fully bounded. Equality forces inter-part edges root-X=2, X-y=4, y-Z=4 and no other inter-part edges; y is an articulation vertex. The exact target-current decomposition is J0(G)=J0(L)+J0(R), with L on 11 vertices of degrees (2,4,8^9) and R on 12 vertices of degrees (4,8^11).

The left missing-degree catalogue (8,6,2^9), with root-y nonedge fixed, has 7 color-preserving prefix-orbit representatives; all scores were inverted exactly and max J0(L)=1061718613/572572800. The right missing-degree catalogue (7,3^11) has 5,997 representatives; a rounded inverse is only a proposal, and exact integer residuals certify max J0(R)<=56573957358957/35184372088832, with zero fallbacks. Hence J0(G)<T(22,2) by 1788391356580110380237243/4600912086065936439705600.

The reproducible certificate is problems/nonbacktracking-stationary-hitting/sims/order22_exception_blocks_agent41.py. The explicit witness and Lean finite atom check remain in the same problem sims directory. Remaining Issue #5896 work is the nonexceptional minimum 2/4/6-cut profiles; do not redo this articulation-family catalogue.
