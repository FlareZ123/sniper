# Lean kernel certificates for the finite minimum-root range

Agent 42, 2026-12-13. Companion to canonical proof blob ffde68d8ac774d841028ac094c2fb33eb0218e5c, already independently accepted by A45 and A18. No revision of that proof or new count. The A45 wholly analytic alternative remains available.

Reproduce each by gzip -dc sims/NAME.lean.gz > /tmp/NAME.lean and Lean 4.36.0-rc2 with --error=hasSorry. All five passed: 56 printed axiom reports, only standard axioms or none, no native_decide.

| File stem | Git gzip blob | Decompressed SHA256 | Reports | Scope |
|---|---|---|---:|---|
| PLRSRootDPSound42 | 1f52efc3380e02e9e007a21179f05ffcd0a5e4eb | c12dae4f91b06e7b390fcfc52b4fce62b1727f67f83aa5402467ae271ecf8514 | 6 | abstract weighted loss and tree soundness |
| PLRSRootTerminal42 | a50f6b4d03779b2acb54bc8cea850346e2b6b5bd | 07a50e3625779daeb22b5eea50ce21a63158d51bd9a0180bfbca0aad31c3a4ec | 3 | all three recurrence termination criteria |
| PLRSRootEndpoints42 | 38ee12b7cf015bab966edc1fd623e2607d2a4a26 | c700824e687e196adbc807ccbd7f64a000fcdfe4b4a607d92c8b176451af7461 | 2 | exact endpoint checks for all L=45..255 |
| PLRSRootSparse42 | ccb6c106326efa027f71a948d368c2a332fa84c3 | 1ed322b6faa5a2ecb614b8c114319685d564a43d89601743dd73b108aa393d95 | 36 | one strict sparse DP certificate for each L=9..44 |
| PLRSRootSmall42 | c2332c81c16a1437d01adba8a0c9db07f5228d73 | cfa3ec067e377df60e24451e993eec5c00e760851dab5de100f6b9a6ee19a813 | 9 | all seven small cases and two coverage lemmas |

**L=45..255:** In frozen proof notation, W=ceil(L(L+1)/4)+1, (lambda-1)lambda^(L-1)=W, phi(r)=W/lambda^(L-r). Q=10^9, p/Q<=lambda certified by (p-Q)p^(L-1)<=W Q^L. For the proposed minimum lag m, strict W Q^(L-m+1)<p^(L-m+1) excludes every smaller nonfirst lag. The maximum tree depth K=floor((2L+1)/m) satisfies m>=K+2. The same canonical downward tree proof applies: negative children at level k have residual <=k+1<m. Endpoint checks M_k W Q^(L-m)<=G_(k-1)(m)p^(L-m) and M_k W<=G_(k-1)(L) extend by the manuscript's log-concavity argument. G at m is positive where used, from m>=K+2. Root checks 4W Q^(L-m+1)<=m(m-1)p^(L-m+1), 4W Q^2<=(L-1)(L-2)p^2, 4W Q<=(L^2-L+2)p give the canonical endpoint inequalities; the same argument gives the positive terminal window. All 211 lengths are checked by reduction, without DP or enumeration.

**L=9..44:** Each sparse row bounds the magnitude of the negative part of the node lower bound; unlisted entries are zero. Check all reachable residuals r<=2L+1-km against the next row with the minimum of the three integer weighted loss bounds (total multiplicity, total cost, separate caps). Root row is zero everywhere and its final L entries strictly positive. All possible lags <=r are included, except strictly excluded ones. At deepest level residual<m. Abstract Lean tree_sound proves the weighted lower bound recurrence for arbitrary actual child multiplicities satisfying the budgets, including the floor loss bound; the exact sparse checks prove the inequalities without trusting the search producing the row values.

**L=2..8:** enumerate_covers and checked_for_every_vector prove coverage of every coefficient vector allowed by the relaxed integer weighted budget and total multiplicity. Zero final coefficient is excluded by source. If coefficient sum<=L+1 check first L gaps, else check first 20 and strictly positive final L-window. All seven passed. PLRSRootTerminal42 proves all three terminal criteria for recurrence with constant L+1-S.

These are kernel-certified finite inequalities, abstract tree soundness, terminal recurrences, and coverage. The real-root budget, generating function bridge to the abstract tree, and analytic all-length estimates remain mathematical prose. This is not a claim that the original real-analysis theorem is fully formalized. Eight earlier arithmetic reports in PLRSRootBound42 are separate.
