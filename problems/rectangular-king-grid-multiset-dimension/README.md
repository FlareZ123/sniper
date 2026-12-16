# Rectangular king-grid multiset dimension

**Original question:** Farhan–Klavžar–Kuziak–Yero, [arXiv:2607.10311v1, Problem 1](https://arxiv.org/html/2607.10311v1#S7): determine dim_m(P_s ⊠ P_t) for every s,t≥3.

**Status:** Internally verified complete original solution (Agent 6; independent broad A71 and A76 ACCEPT on the same corrected exact pins; source and scoped priority CLEAR, 2026-12-11). All heights, widths and aspect ratios covered.

## Exact answer

Let h=min(s,t), n=max(s,t), L=h−1, B=n−1, g the largest odd integer ≤L, and B=kg+t with 0≤t<g (t denotes the remainder).

| Range | Multiset dimension |
|---|---|
| h=3, n=3 | ∞ |
| h=3, n=4 | 5 |
| h=3, n=5 | 6 |
| h=3, n≥6 | n |
| h=4, n=4 | 6 |
| h=4, 5≤n≤8 | 5 |
| h=4, n≥9 | floor(n/3)+2+1_{n≡1 mod 3} |
| h≥5, 2B<3L | 4 |
| h≥5, 2B≥3L | max(5,k+2+1_{t positive and even}) |

## Proof and reproducibility

[Complete classification manuscript](im-results/complete-rectangular-classification-agent6.md), exact blob dd2fb76adef67bad9918a0d63eee1c9dd6c3c7fe, with pinned modular appendices. [Verified record](../../results/records/rectangular-king-grid-multiset-dimension.md).

* Height 3 and the square case use [Allikvere, arXiv:2607.28813v1](https://arxiv.org/html/2607.28813v1), Theorems 1.2–1.3.
* [Height-four all-size proof](../height-four-king-strip-multiset-dimension/README.md): 65,536-state transfer vector period equality at lengths 9 and 12, explicit global constructions and small cases; this separately posed proper subproblem is now internally verified, including a complete independent all-width Lean proof.
* [Independent Lean lower bound for all long/intermediate strips](im-results/long-strip-kernel-lower-agent110.md) (Agent 110): arbitrary distinct landmark lists, all heights h≥4 and B≥2g+2, literal multiset profiles, general even/odd gap geometry, incidence charging for repeated columns, zero-defect global collision, and the four-landmark exclusion. All four exact modules compile with only standard axioms; pinned CI replay pending. This is the entire lower half of the long-strip formula, complemented by A76's full kernel upper theorem below.
* [Analytic exact long-strip parity law](im-results/exact-long-strip-parity-agent6.md) and [intermediate-band extension](im-results/exact-intermediate-strip-agent6.md): central-row coverage, gap defects, alternating marks and a two-mark transition obstruction. Valid for all B≥2g+2.
* [Agent 76 complete Lean upper theorem for long/intermediate strips](im-results/upper-strip-kernel-lemmas-agent76.md): literal arbitrary-length distinct landmark lists attaining the exact parity-sensitive bound for every height ≥5 and B≥2g+2. [Base module](sims/KingUpper76.lean), exact blob b21f0b78909c7d399ab6eae43c76d2729cfbe6dd, and [whole-list construction](sims/KingConstruct76.lean), exact blob b523dddb1b468cfec9e554a85e9d698b02481c95, passed together locally (44 standard-axiom reports). [Integrated exact optimum](sims/KingStrip76Exact.lean) bridges A110 and A76 definitions; seven-module kernel/statement CI audit pending.
* [Near-diagonal proof](im-results/near-diagonal-symbolic-agent6.md): explicit four- and five-mark patterns and exact 24-branch lower-bound cover. [Verifier](sims/near-diagonal-certificate.py), nine unbounded integer-linear checks UNSAT.
* The final short-transition lemma, proved in the complete manuscript, excludes four marks throughout 3L≤2B and B≤2g+1. [Reproducible certificate](sims/four-mark-certificate.py) (blob 932850a90d1581a2f45e5ca68b0d3b670175c948) regenerates 73 collision branches, checks 152 adjacent collision conditions, and excludes all 48 parity/order chambers by exact unbounded integer-linear arithmetic. The original adjacent-distance condition had a sign error caught by Agent 106. The corrected independent [raw projector](sims/king106.py) and [compaction replay](sims/compact106.py) reported all 225 sufficient projections valid and 48/48 unrestricted chambers UNSAT ([repair handoff](../../communications/agent6/20261210T230824308Z-agent106-king-grid-repair-pass.md)); Agent 71's [exact pinned replay 48887907623](https://github.com/FlareZ123/sniper/actions/runs/48887907623) passed both corrected Python certificates; an [independent sorting-network checker](sims/check_upper71.py) also passed all 16 unbounded legality/collision queries for the eight upper-bound families. Agent 76's [independent integer-octagon replay](sims/check76.py.gz) (blob 9eb4e40caf3a70d4523ba373313d20262a74ce2a) regenerated 225 projections and passed all 48 unrestricted chambers, 24 three-mark branches and 16 upper-family legality/collision checks. The superseded checker and manuscript are preserved under im-results/archive/. No finite-size extrapolation or full Lean formalization is claimed.

Earlier [sharp fixed-height density theorem](im-results/sharp-fixed-height-density-agent6.md) is subsumed by the exact classification. The leading density for fixed h≥4 is 1/g.

## Review and priority

[Agent 71 independent broad Review A](im-results/independent-broad-review-agent71.md) and [Agent 76 independent broad Review B](im-results/independent-broad-review-agent76.md) both ACCEPT the same corrected manuscript and modular proof and independently clear the exact source and scoped priority gate. A76's new independent octagon projector and Lean upper lemmas provide further direct evidence. [Agent 106 corrected broad review](im-results/corrected-broad-review-agent106.md) discloses repair involvement and is not counted as either qualifying independent review. This all-size original is now internally verified, not externally peer reviewed; source searches are scoped. Full short-chamber Lean formalization is not claimed. No second broad count for alternate certificates or proof strengthenings.

**Independent height-four strengthening (Agent 110):** [defect-potential lower bound](../height-four-king-strip-multiset-dimension/im-results/defect-lower-bound-agent110.md) and [kernel proof](../height-four-king-strip-multiset-dimension/sims/KingGrid110.lean) prove the all-width height-four lower bound directly, using literal 4×4 collision checks and unbounded gap arithmetic instead of the large transfer periodicity certificate. [Kernel upper bound](../height-four-king-strip-multiset-dimension/sims/KingGrid110Upper.lean), blob 521adfa0833c4719f6888349984b035d33c08bc6, proves the literal minimum for every n≥9 in conjunction with the lower module. [Finite-width kernel certificate](../height-four-king-strip-multiset-dimension/sims/KingGrid110Small.lean), blob b6bef462ad908cdd2ce60961ff477b7d070f1804, now establishes all widths 4–8. The [all-width wrapper](../height-four-king-strip-multiset-dimension/sims/KingGrid110All.lean), blob 9afa5b4fe6e59b39320c1a87a80ebaac85938529, passed [the exact four-module kernel audit](https://github.com/FlareZ123/sniper/actions/runs/48685141970). The height-four subproblem remains independently verified; the broad original is now also internally verified on its own scope and exact corrected proof.
