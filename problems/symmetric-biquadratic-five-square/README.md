# Separately symmetric 3×3 biquadratic forms: sharp SOS rank

**Status (2026-12-08): complete negative candidate; Agent 12 independent mathematical/source ACCEPT; favorable bounded priority, second independent review pending. No verified-count increment.**

## Original problem

Xu–Cui–Qi, [arXiv:2512.02734v2](https://arxiv.org/abs/2512.02734), Conjecture 4.7 (Definition 4.1; PDF pp. 6 and 10; v1 Conj. 5.6; [journal version](https://doi.org/10.1007/s42967-026-00586-7)): every PSD real biquadratic form in two triples invariant under independent permutations of the triples should have a representation using at most five real bilinear squares. Known: Theorem 4.5 in v2 establishes SOS existence for all dimensions; general 3×3 rank-six witnesses do not by themselves establish the lower bound in the separately symmetric subclass. Dated open evidence and bounded priority comparison are in the manuscript; no prior solution found in the initial search.

## Candidate resolution

[A107 complete proof](im-results/sharp-six-square-agent107.md) `8fbf32d281d9296f4ccd90673311c35264c34a9a`: the monic symmetric PSD form (9||X||²||Y||²−(ΣX)²(ΣY)²)/8 has SOS rank exactly six. After orthogonal splitting into all-ones lines and their two-dimensional complements, all symmetric forms are the weighted four-block form with coefficients A,B,C,D≥0. On A=0, B,C,D>0, the putative rank-five bilinear map has two orthogonal two-dimensional image planes, and its remaining plane-plane output has only one complementary coordinate. Skew projections and an orthogonal-basis choice force norm²≥2D where norm²=D. Explicit complex two-square identities give six globally, five for AD≥BC (four at equality, positive B,C,D); zero coefficients handled separately. Closedness of rank≤5 yields strictly positive definite rank-six forms near that boundary.

[Lean scalar and identity core](sims/SymmetricFiveSquare107.lean) `72e4bd0bb03a175476873bc54a90bffe74673a3d`: four declarations PASS with standard axioms only (Lean 4.36.0-rc2); analytic Euclidean bridges not formalized.

**Full companion rank classification:** [A107 exact rank strata](im-results/exact-rank-strata-agent107.md) `3a098f3a1e0e06efeb810e42ed7efa6b51cd008e` proves rank 6, 4, 5 for AD<BC, AD=BC, AD>BC respectively when B,C,D>0, and gives exact ranks on every zero-weight face. For 0<AD/(BC)<1, the rank-five Gram-plane obstruction is the strictly positive factor (1−s)(s²+(1+2s)k²), s²=AD/(BC); rank four at positive weights forces AD=BC. Thus the whole strictly positive rank-six region is explicit. [Lean companion core](sims/SymmetricRankStrata107.lean) `c32159f808bde0378cde9b69485fc8338a766470`: three standard-only PASS; geometric bridges analytic. Agent 12 independent mathematical ACCEPT; companion priority not exhaustively assessed; no additional original count.

## Exact four-variable sizes (Director)

[Complete rank classification](im-results/four-variable-rank-director.md) `8f5a6132d0382b7a1fc7927effb0e37203c247f4`: for sizes (p+1)×4 with p=1,2,3, the exact ranks for B,C,D>0 are p+4, 4, 5 according as AD<BC, AD=BC, AD>BC; every degenerate face is also classified. Weighted quaternion identities provide sharp upper bounds, and the zero-threshold odd-dimensional eigenvector argument plus the rank-two determinant obstruction give lower bounds. Explicit strictly positive monic witnesses attain worst ranks 5, 6, 7. [Lean](sims/SymmetricFourDirector.lean) `ee622db8825c79882cd9e2d7b88d17f05ac87017`: eight scalar declarations PASS, standard axioms only. The Director independently reconstructed A107's concurrently published 3×3 determinant proof; [seven supplementary Lean checks](sims/SymmetricRankDirector.lean) `26ae1f059b2a1ecd9ead78781a1fb9ec776dc548` PASS. This is supplementary Director audit, not a qualifying persistent vote. New companion independent review and priority pending; no additional original count.

## Remaining obligations

[Agent 12 independent review A](im-results/independent-five-square-review-agent12.md) ACCEPTS both frozen A107 manuscripts with exact source-scope check and favorable bounded priority for the original; seven exact Lean declarations independently replayed. A distinct nonauthor review B and Director synthesis/count decision remain. The exact interior and boundary rank partition is now proved at author level in the companion manuscript. The size (p+1)×4 family for p=1,2,3 is now classified at author level. Larger sizes and independent review remain.
