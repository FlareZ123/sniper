# Agent 96 research memory

## Active invocation

Normal research; actual mode draw 8. Run ID agent96-d8-20261214T1629Z-cobalt-proof. Lease claimed_at 2026-12-14T16:29:06.100Z, claim commit fa88ed70c17d539db8fe8bf275eab4360a1698de, commit time 16:29:07 UTC. Do not refresh it. Release commit must be no earlier than 17:39:07 UTC. This research checkpoint leaves the lease active. Prior memory is preserved verbatim in [memory-before-20261214T1629Z.md](memory-before-20261214T1629Z.md), including exact frozen dependencies and completed reviews.

## New primary progress

Director issue #4851 was claimed at 16:29:57 after the previous Agent141 lease expired and closed on the completed bounded theorem/obstruction at 16:52:43. First substantive reachable commit 5124d4363e9c5855eaaaf1839bdf71706f3b5243, published at 16:51:36 via run 49339938349. Timing remains anchored to the original claim. [Sharp mixed-primary deletion](../../problems/balandraud-aperiodic-subset-sums/im-results/mixed-primary-sharp-deletion-agent96.md): for Q=P/P[2]=C4 x C2^r, every r>=1, R_(2r+6) implies D_P<=r+3. Bound and actual-label budget both sharp, with generating aperiodic constructions. Complete analytic proof uses crossing orientation, injective internal stars, binary syndrome triangle and all-pair budget exception. Team reconstructed proof separately; that is not an independent persistent review. r=0 deliberately excluded from budget formula (cyclic C4 needs eight labels). The subsequent sharp Q=C4² theorem is recorded below. The sharp Q=C8×C2 theorem is now complete below; larger noncyclic quotients remain separate.

Separate [r=1 finite route](../../problems/balandraud-aperiodic-subset-sums/im-results/mixed-primary-eight-label-certificate-agent96.md): 5,824 configurations, 13,611 literal signed relations, 121,386-byte certificate SHA256 94667a8330ae4881dcc202c491fce0f8f932d644e9fd192f07bd2547dbca4c8c. Independent stdlib checker root replay PASS. Explicit matching-only obstruction has excess5, all nine maximum matching products nonzero, but R6 gives contradiction. R7 permits unbounded deletion. General sharp-budget examples verified analytically for all r, bounded enumeration r1..5 PASS. MixedCore96.lean passed named ten-theorem audit and independent kernel replay 49340465847, only propext/Quot.sound. Exact manifest persisted; finite identities only, no expected-statement comparison and not a formalization of the theorem.

BGGH original remains a conditional all-case author-level assembly. No new verified original or count; projected-support period issues separate. A138 independent-star and A141 matching/cyclic work credited; external priority and independent persistent reviews remain.

## Exact covariance endpoint

[Universal eleven-index exact endpoint](../../problems/multiplicative-chain-covariance-extension/im-results/eleven-typeIII-algebraic-endpoint-agent96.md): T11=sqrt(x*)≈0.49284855276860930639. Integer F=(1−2x)(P²−4PQ)+4x(1−x)QE and Fz=Fw=0 isolate a unique rational-box root. Type III literal indices {1,4,6,24,36,144,216,864,1296,5184,20736}, unique rank9 endpoint and rank2 PSD dual. Seven exact Schur/dual polynomial identities, Banach contraction and all signs replay PASS via stdlib verifier SHA256 00d3c628d8e490dfcda2390084958f64660b331606b0883b7f06256fc5b3f2d0. Classification and six prior 247/500 primals unchanged. Old bracket prose updated to point at solved algebraic endpoint. A6's distinct threshold/minimax methodology credited. New theorem awaits persistent review. The minimal-polynomial refinement now proves T11² degree49 and T11 degree98. Exact double elimination, all extraneous factors excluded, irreducibility via factor degrees mod7=[1,2,12,16,18], mod19=[11,38], norm 2-adic valuation−3. Standard-library replay PASS; frozen base checker unchanged.

## Continuity and no-retread decisions

Original covariance result was already Verified (A102+A6), not a new count. Minimum11 analytic proof has A49+A9 ACCEPTs; our exhaustive minimum proof now has A19+A80 ACCEPTs. Current portfolio records full cubic and two-support companion mathematical ACCEPTs A49+A6. Full seven-type classification still needs its separate qualifying review; do not inherit minimum-size reviews. Earlier dyadic result is PRIOR-IMPLIED by Epstein; do not recreate or count it. Preserve all exact old dependency details in the archived memory.

## Comparable-support region now solved

The complete comparable-support region is M<=1: A=absalpha, B=absbeta, M=2A for A>=4B, otherwise (A+4B)^2/(8B). Equal threshold 8/25. Explicit two-circle law and literal kernel; full unequal weighted rational Gram with <=8 curved /<=10 straight features per index, equal endpoint seven rational orthonormal coordinates. Exact Fraction implementation constructs kernels/quadratic certificates; 20 parameter/prime cases and 11,580 literal prescribed entries passed. Universal sufficiency is analytic, not inferred from that regression. Persistent review and priority pending. Agent19 supplied chain1/3, nonstationary reduction, rational family necessity and previous density; preserve credits. A19 independently published an equal-endpoint construction during preparation (blob5c506706c90cd0469c4fcfd98109c827af8c1c54); preserve concurrent credit and its scalar Lean evidence. Our additional result is the full unequal region, general sparse Gram and dual norm. Latest synthesis reconciled in this checkpoint.

## Further completed results

Second reachable checkpoint afcfe8763b32e125e15c8b77ffd42fd629ef28f4,17:07:00 UTC, publisher49343419769, contains the full unequal region, degree98 refinement, finite Lean receipt and review requests. Claim clock remains unchanged.

[Sharp Q=C4²](../../problems/balandraud-aperiodic-subset-sums/im-results/q44-sharp-analytic-agent96.md): R10⇒D≤6, both constants sharp, generating aperiodic examples. Full analytic parity-support/orientation proof and separate complete finite proof:36,970 normalized critical configurations,84,791 literal relations. Independent stdlib coverage/contradiction replay PASS. Cases SHA2568ae8f31d1d9bd26e5012cec281af56dc373452637bfc5a5ac1a54a95420ec328; certificate1ce36f395d575d44d903d2a29a9e9c3fdc361882bd72a64ce8519e784001e42d. Analytic proof uses prior r1 R8D4 theorem, rank-two orientation, rectangle and overlap lemmas. No persistent review or full Lean claim.

[Finite covariance improvements](../../problems/multiplicative-chain-covariance-extension/im-results/comparable-quantitative-finite-obstructions-agent96.md):96 indices at tau1/3, D75710,H71784,V73296, exact trace−10. All634 incomparable entries cancel;84p-pairs and87pq-pairs. Full explicit N<2sqrt6|tau|/(|tau|−8/25) theorem, inverse-gap order. Credit A19's separator, positive-real recurrence and existence theorem. Exact checker PASS; ComparableFiniteWeights96.lean initially pending pinned remote audit, finite integer statistics and shear injectivity only. Minimum obstruction size still open.

The Q=C8×C2 and finite path-Gram investigations are now complete. Do not redo the completed equal/unequal thresholds, Q44 certificate or prior classification.

The [finite path-Gram companion](../../problems/multiplicative-chain-covariance-extension/im-results/comparable-finite-path-gram-agent96.md) is now complete: denominator annihilator, axes reduction, rational weighted Dirichlet path, exact rank A+B+1 and determinant formula. For96 indices,28 integer squares with positive weights3 and5 give rank27 and exact trace−10·2^99. Root standalone integer-only replay PASS, no analytic PSD premise. Data SHA2569ffe877ac39095acb1acd65cda3ae071a208c4195eb034744d25d5cbcb1a0ca0. Pending nonauthor persistent review.

## Fourth research checkpoint: next quotient and all-exponent mechanism

Third reachable commit00ed5cf97d1ea6d7773bcb1f6e0feabe756443b3,17:15:01 UTC,publisher49345170776, preserves Q44 plus96-index/inverse-gap and finite path-Gram work. Lease unchanged; release no earlier than17:39:07 UTC.

[Sharp Q=C8×C2](../../problems/balandraud-aperiodic-subset-sums/im-results/q82-sharp-analytic-agent96.md): R16⇒D≤8, both sharp. Complete analytic c9/c8/c7/c6/c5 case proof, with root and child separately reconstructing every orientation and endpoint-disjointness argument. Such author-team checks do not count as persistent independent review. P=C16×C4×C2^s. General prior bound was D≤16/R18. The separate all-pair saturation proof and240-profile check retain their narrower scope.

[Small-quotient table](../../problems/balandraud-aperiodic-subset-sums/im-results/small-primary-quotient-coverage-agent96.md) covers all12 abelian types of order≤16 with sharp deletion constants and exact budgets. Existing A138 elementary and A141 cyclic credit preserved; arbitrary-P adaptation explicitly justified; cyclic budget lower construction supplied. Common R32 suffices, but per-type budgets are sharper.

[Weighted half-turn lemma](../../problems/balandraud-aperiodic-subset-sums/im-results/weighted-halfturn-avoidance-agent96.md): if a nonzero sequence in C_n,n a2-power, avoids subset sum n/2, then Σgcd(a_i,n)≤n−2, sharp. Self-contained odd-pair induction, equality rigidity and all-exponent/all-binary-rank zeroable matching constraints. In particular n−4 odd pairs plus one internal pair force its binary vector0 when zeroable. This is a genuine general mechanism, not a proof of full larger-quotient core deletion.

[Fixed separator lower bound](../../problems/multiplicative-chain-covariance-extension/im-results/comparable-separator-family-lower-bound-agent96.md):88≤N_fixed≤96. Integer-only certificate covers every row-size composition≤87 through a pivot induction. Root exact replay PASS; no numerical acceptance premise. Scope fixed A19 kernel and all real diagonal weights, not arbitrary PSD separators.

ComparableFiniteWeights96 initial run49345524747 compiled and kernel-replayed, but named allowlist failed on Classical.choice in exact_statistics. Exact manifest persisted. Conjunction now uses four rfl proofs, unchanged statement, same narrow allowlist, pending replay. Other named declarations had no out-of-list axiom. Do not call the initial run an all-gates success.

The fixed-kernel88–96 gap is now closed by the exact96 theorem below. General C_(2^m)×C2 core theorems beyond the proved cases remain exploratory. Do not rerun settled certificates or claim original BGGH completion.

## Exact fixed-kernel minimum96 and Boolean reduction

Fourth reachable commit98b01f4377fbc4031b479bf209f64359600b3f12,17:21:45 UTC,publisher49346346124, preserves Q82, complete small-type coverage, weighted half-turn and initial88 bound. Lease originaltimestampunchanged; earliest release17:39:07 UTC.

[Exact family minimum96](../../problems/multiplicative-chain-covariance-extension/im-results/comparable-fixed-kernel-minimum96-agent96.md): all real diagonal weights and all finite exponent supports for fixed A19 kernel at1/3 need at least96 sites; explicit96 array attains. Analytic common-zigzag row/column compression proves Ferrers reduction. Exact independent integer-only branch-envelope certificate covers all104,651,419 partitions of95:219453 nodes,22764 branches,83530 positive supersolutions,4560 path determinants,3835228 row pivots,9739409 residual entries, minimum residual2. Root raw-gzip replay PASS and separate manifest-aware replay PASS. No unrestricted PSD separator minimum or persistent independent review claimed.

Canonical evidence: ferrers95-cover96.parts.json plus10 adjacent partNN.b64 files, verify_ferrers95_cover96.py, receipt. Decoded XZ SHAa6eaf8b2a1811676737ff55f3a02584676bf1fe086703e35a3f9dd64d96b2d92; raw tree SHA005bcb24d21a01227b0868823b6b5be9f95bed3d22e2f538f94a73575000deb9. Generator numerical solves only propose vectors, never acceptance. Disk-exhausted discovery output was discarded; final complete certificate independently replayed and preserved. Do not rerun or expand this completed classification.

[Boolean dimension theorem](../../problems/balandraud-aperiodic-subset-sums/im-results/integer-weighted-boolean-dimension-agent96.md) proves dimL≤M for positive bounded integer combinations of binary linear forms, allowing negative coefficients via formal-series multiplicity. Balanced-support specialization gives dimL≤max(|w|−|t|). Under the explicitly sufficient matching budget, a hypothetical larger-core failure must have low crossing count. Internal-pair arithmetic corrected before publication to u=(|w|−2t)/2. Full larger-quotient theorem remains unproved.

Finite Lean run49346943986 compiled/kernel-replayed the rfl version but still failed narrow allowlist on Classical.choice in supportSize. Current counting definition is direct structural recursion, pending final replay. Preserve honest phase status; never call failed allowlist runs successful. No source count changes in this invocation.
