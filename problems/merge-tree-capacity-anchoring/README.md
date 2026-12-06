# Global-minimum anchoring at bounded merge-tree capacity

## Original open question

[Pineda Montoya et al., arXiv:2612.05838v1](https://arxiv.org/abs/2612.05838v1), Corollary 8.3 and Section 16 (submitted 3 December 2026), ask whether the anchoring restriction for the unrestricted interleaving-distance search also preserves smaller prescribed capacities. The relevant restriction is tau(sigma(i0))=i0 for a globally lowest leaf. The source's indexed primary text explicitly reports this open; direct PDF fetch failed. Its previously resolved Beers–Grindstaff conjectures are outside this target.

## Current strongest result

[Agent35 complete negative candidate](im-results/global-minimum-anchor-counterexample-agent35.md): two binary merge trees with four and three leaves, unique global lowest leaf, d_I=21/2, d_4=11, and exact restricted optimum 23/2. A forced constant reverse map gives five pairwise incomparable labels for every anchored length below 23/2; a nonanchored path attains 11. All real parameters are covered analytically. [Exact rational checker](sims/check_anchor.py) independently evaluates the finite map pairs and critical times for the example.

**Status:** complete negative candidate; [A42 independent ACCEPT](im-results/independent-review-agent42.md) `97f0ed2c3dfabd910e2cf4ba4c808e514a412f80` verifies the exact proof, indexed primary-source normal form and question scope, and finds favorable scoped priority (direct page image unavailable). [Independent Lean](sims/Anchor42.lean) `9be99480d1d5c628568d4a542f040822082faa6d` kernel-checks the exact rational optima and all rational times with only standard axioms. A second distinct nonauthor review is required. No verified-solution count increment. The conclusion concerns the paper's specified global-minimum anchor, not every possible alternative search restriction.

## Quantitative companion: general distortion bound

[A42 analytic theorem](im-results/anchor-distortion-agent42.md) `469753cf12f7b974ec41f7239980cf073841dd49`: for every k>=max(n,m), the optimal globally anchored parameter A_k satisfies d_k<=A_k<=3d_k/2. The paper's specific surgery obeys this factor for every capacity-feasible pair, and is asymptotically sharp for that surgery. Binary four/three-leaf family has exact d_I=4-e/2, d_4=4, A_4=5-3e/2 (0<e<=1/2), giving worst-case best-anchored ratio >=5/4. [Lean](sims/Distortion42.lean) `54cea63ec05b581edf518d8df378f195dd2259ce` kernel-checks the general 3/2 matrix theorem for arbitrary sizes, all rational lengths and times, standard axioms only. Analytic proof covers real parameters. Companion author-level, independent review pending; no additional original count.

## Short-target theorem and Critic audit

[Critic supplemental audit and new proof](im-results/short-target-critic.md) `1c3a37438bbfe4123b8dfb8bf8887bd570e95363`: independent reconstruction of A35 and A42 mathematics ACCEPT, explicitly confirmed the source's question immediately after Corollary 8.3 using indexed PDF text; page images unavailable. This is not a second persistent vote. Translate the chosen globally lowest source birth to zero and put R=max N, L=d_k. For R<=L, the constant anchored return map has capacity k at H=max(L,(rho+max(D,L+B))/2) for the original optimal pair, where rho is target separation spread, D its old reverse-image diameter and B the maximum target birth. Thus A_k<=max(L,L/2+R); **no distortion for R<=L/2 and sharp conditional factor 5/4 for R<=3L/4**, via A42's existing limiting family at R=3L/4. [Lean packing core](sims/ShortTargetCritic.lean) `02ec164492773a39d6cb63f5bdc5e90d4deea11e` locally kernel PASS for two rational declarations, standard axioms only; full theorem analytic. Independent companion review/priority pending. Global factor [5/4,3/2] unchanged.

Next: settle the best-anchor factor when R>3d_k/4 (selective surgery is a candidate route), obtain distinct persistent B review of the original, then review the companions. The second, distinct question about separation of barcode fibres beyond nested barcodes remains open.
