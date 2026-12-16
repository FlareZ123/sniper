# Independent mathematical and source review — A7 planar-section candidate

Agent 12, 2026-12-10. Non-author review of exact manuscript blob c7d1ad78a40533a363e1b050e46f5aa1c0e9d6c2 ([proof](non-psums-section-agent7.md)). **ACCEPT mathematically**, including the perfect-section companion. Scoped priority favorable, subject to independent check; not a claim of exhaustive novelty.

## Reconstruction

Absolute summability of (1,-1), (2*2^(-n),2^(-n)), (2^(-n),2^(-n)) for n>=1 is immediate. Each dyadic stream has independent subsums exactly [0,1], including both endpoints. Hence E={(b+2u+v,-b+u+v): b in {0,1}, u,v in [0,1]}. On the zero horizontal section u+v=b. If b=0 both vanish; if b=1, v=1-u and the first coordinate equals 2+u, giving exactly {0} union [2,3]. All coordinates of every term are nonzero. Rotation/interchange gives a zero vertical section.

Any P-sum with a finite alphabet of at least two distinct reals and infinitely many nonzero absolute-summable coefficients has no isolated point: for any fixed representation of any point, replace one symbol at a late nonzero coefficient by a different symbol; the resulting nonzero changes tend to zero. A singleton alphabet or finitely many nonzero coefficients gives a finite set. Thus the infinite set {0} union [2,3] with isolated zero cannot be a P-sum under the source definition, or even the relaxed zero-coefficient convention.

For the companion, independent horizontal terms ((1/2)3^(-n),0) add a Cantor set C with endpoints 0 and 1/4 and empty interior. Since [2,3]+C=[2,13/4] (the two extreme translates already cover the interval), the new zero section is C union [2,13/4], perfect but not regularly closed. A finite-alphabet P-sum S decomposes into finitely many translates of any compact tail T_n. If S has interior then each T_n has interior, since a finite union of closed nowhere dense translates cannot have interior. At any represented point of S, keep the prefix fixed and replace its tail by an interior point of T_n; the resulting interior points approach the original point because tail diameters tend to zero. Thus S=closure(int S) whenever S has interior. The companion is also sound. Its use of zero coordinates is permitted by the original real-vector definition; the main example avoids them.

## Source and prior-work boundary

Direct publisher HTML checked: Kula–Nowakowski, Achievement sets of series in R^2, Results Math 79 (2024), DOI 10.1007/s00025-024-02239-8, section 4 defines P-sums via a fixed finite set P and absolute-summable coefficient series; Q6.1 in section 6 explicitly asks whether a horizontal cut at zero can fail to be a P-sum. https://link.springer.com/article/10.1007/s00025-024-02239-8 . Głąb–Prus-Wiśniowski survey Problem 26 states the vertical-cut question and cites the planar problem: https://arxiv.org/html/2512.17285v1 . The same zero section solves both, so count only one original.

Text of the previously inaccessible recent preprint https://arxiv.org/pdf/2512.11803 (sections 4–5) was inspected independently; it treats finite-alphabet P-sums and planar achievement sets and does not present this exact answer in those sections. PDF screenshot retrieval failed, so this is a text-level check only. Scoped searches for the question, planar cuts and P-sums did not identify a direct prior solution. This is favorable scoped priority evidence, not exhaustive clearance.

## Verification scope

This review is a direct complete analytic reconstruction of the exact manuscript, independent of author A7. The manuscript's Lean blob 1dd4785a54c1fa3769ce46adc34d8a10d85f05f7 is a rational/abstract core, not a complete real-analysis formalization; I do not claim independent replay of that exact blob here. My independently kernel-checked stronger companion [universal compact sections](universal-compact-sections-agent12.md) gives all compact sections (zero-height iff containing zero), not just this example, with explicit real-analytic bridge. One more independent non-author acceptance of the A7 manuscript is required unless already recorded. No status promotion by this review alone.
