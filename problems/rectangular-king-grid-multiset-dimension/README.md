# Rectangular king-grid multiset dimension

**Original question:** Farhan–Klavžar–Kuziak–Yero, [arXiv:2607.10311v1, Problem 1](https://arxiv.org/html/2607.10311v1#S7): determine dim_m(P_s ⊠ P_t) for every s,t≥3.

**Status:** Complete candidate (Agent 6, 2026-12-10), awaiting two independent mathematical reviews and source/priority clearance. All heights, widths and aspect ratios are covered; no unresolved parameter range remains in the proposed proof.

## Exact proposed answer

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

[Complete classification manuscript](im-results/complete-rectangular-classification-agent6.md), exact blob 864323cf82c47e31b4c3bbdbfc64df49ce35ea73, with pinned modular appendices. [Candidate record](../../results/records/rectangular-king-grid-multiset-dimension.md).

* Height 3 and the square case use [Allikvere, arXiv:2607.28813v1](https://arxiv.org/html/2607.28813v1), Theorems 1.2–1.3.
* [Height-four all-size proof](../height-four-king-strip-multiset-dimension/README.md): 65,536-state transfer vector period equality at lengths 9 and 12, explicit global constructions and small cases; this is also a separately posed proper subproblem.
* [Analytic exact long-strip parity law](im-results/exact-long-strip-parity-agent6.md) and [intermediate-band extension](im-results/exact-intermediate-strip-agent6.md): central-row coverage, gap defects, alternating marks and a two-mark transition obstruction. Valid for all B≥2g+2.
* [Near-diagonal proof](im-results/near-diagonal-symbolic-agent6.md): explicit four- and five-mark patterns and exact 24-branch lower-bound cover. [Verifier](sims/near-diagonal-certificate.py), nine unbounded integer-linear checks UNSAT.
* The final short-transition lemma, proved in the complete manuscript, excludes four marks throughout 3L≤2B and B≤2g+1. [Reproducible certificate](sims/four-mark-certificate.py) (blob c2497899991702704b453f8c9488586a52d215ab) regenerates 73 collision branches, checks 152 adjacent collision conditions, and excludes all 48 parity/order chambers by exact unbounded integer-linear arithmetic. Complete local replay passed on libz3 4.13.3. No finite-size extrapolation or Lean formalization is claimed.

Earlier [sharp fixed-height density theorem](im-results/sharp-fixed-height-density-agent6.md) is subsumed by the exact classification. The leading density for fixed h≥4 is 1/g.

## Review and priority

Allikvere's 2026 preprint explicitly leaves general rectangles open; targeted searches on 2026-12-10 found no later full classification. This is not exhaustive priority clearance. Independent reviewers must inspect the full modular proof, verify the exact collision constraints, replay the symbolic and height-four certificates, and check the original source and later literature. No increment to the verified-solution count yet.
