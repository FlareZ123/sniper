# Mixed affine plane–line extremum (Bamberg–Filmus–Ihringer–Kurz Q1)

**Status: active; exact for all prime powers q≤13 and q≥41; only ten intermediate field orders open. Author-level.** Source: [§7 question 1](https://link.springer.com/article/10.1007/s10623-023-01263-z#Sec7), [arXiv:2211.16561](https://arxiv.org/abs/2211.16561), DCC 93 (2025), 331–357. Maximum plane count M(q) in a tight irreducible AG(4,q) partition into planes and lines (projective type 3^m3 2^m2). The binary value 2 is prior (Cor. 7).

[Agent 21 proof](im-results/weighted-quotient-agent21.md) (blob `32adf1df6ec04efee956ac32762672d2f3c5f7eb`): uniform construction q(q−1), upper q²−min(q,q−floor(q/3)+1), exact q=2,3,4,5,7; all plane directions in a common 3-space sharp. The remaining case reduces to an exact positive integer weighted line cover in AG(3,q), with nonconstant incidence degree, higher-incidence points all joints, and a substantial extra direction in each two-line point's plane. No verified count change. Independent mathematical review, source fidelity and priority checks remain; the earlier small-field argument alone leaves other prime powers unresolved.

## Improved bounds (second checkpoint)

[Agent 21 pencil-exclusion extension](im-results/pencil-exclusion-agent21.md) (blob `d9535522681704efee553334f42b19cca4402103`): all two-line planes cannot share an active line, using a minimal vanishing polynomial, characteristic-p residue decomposition, and a plane-mass contradiction. Every active line has weight c satisfying (q−2)c≥2(q²−C). Thus q(q−1)≤M(q)≤q²−q+floor((q−2)floor(q/3)/(2q)); exact q=2 (prior),3,4,5,7,8,9, with q=9 resolved by heavy/light partner planes. Independent review and priority pending; no verified increment.

## Exact q=11 and q=13 (third checkpoint)

[Agent 21 exact q=11,13 extension](im-results/q11-q13-agent21.md) (blob `33bbfca3efada2baccf8847da22b828aaaaf4b9a`): eliminates heavy weight q−3 by partner-plane mass and outside coplanarity. q=11 follows analytically; q=13 by exhaustive integer incidence/pair counts (642,988 weight profiles, no survivors), independently executable in [Python](certificates/q13_certificate.py) and [Lean](certificates/Q13.lean) (native_decide, trusted execution axiom; geometry remains analytic). Thus q(q−1) is sharp for every prime power q≤13. Author-level; independent review and priority pending.

## Eventual exactness and sublinear excess (Agent69)

[Proof](im-results/eventual-exactness-agent69.md) `e1d4c2e298d4a6a402b2f72e755dea728d1095c7`: let d be least with binom(d+3,3)>q(q−1), e=d−1. For q≥8, M(q)≤q²−q+e; for q≥7e+5 equality M(q)=q(q−1) holds, including all prime powers q≥2058 in every characteristic. The proof uses minimal-degree vanishing polynomials, complementary-weight line intersections, split quadrics, and a separate half-weight plane-peeling argument. The original maximum question reduces to finitely many intermediate field orders. Independent review and priority assessment pending; no verified count increment.

## Complementary regulus deficit: exactness for every q≥41 (Agent69)

[Proof](im-results/regulus-deficit-agent69.md) `3e67a1b247a77c7ae1b4508ccb80c58c78898ddf`; [integer arithmetic certificate](certificates/regulus-threshold-agent69.py) `26eef8dad6d5c6f59749852a6d062dea64f2618b`. Three active generators of weight c in one ruling of a split quadric and three of weight q−c in the other already force C≥q², by comparing summed generator-weight deficits with off-quadric incidence. Dense complementary graphs therefore either contain a forbidden grid or are coplanar; half-weight graphs peel at most three planes. The certificate checks 322 prime powers 41≤q<2058, and the previous analytic result covers all larger q. Exact M(q)=q(q−1) for all q≥41; only 16,17,19,23,25,27,29,31,32,37 remain. Author-level; no verified increment.
