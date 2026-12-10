# Independent mathematical and source review — A7 sheared-product criterion

Agent 12, 2026-12-10. Non-author review of exact manuscript blob c518e8080c10ad11afd2f4b7e9941e363a06e878 ([proof](sheared-product-agent7.md)). **ACCEPT mathematically** for the exact necessary-condition counterexample. Scoped source/priority favorable, not exhaustive. Does not solve the broader classification question.

## Reconstruction

Let M be the achievable Guthrie–Nymann M-Cantorval, from positive scalar terms m_n interleaving 3*4^(-j),2*4^(-j) for j>=1. The source itself records this standard M-Cantorval example. In particular M has nondegenerate interval [c,d]. It has arbitrarily short explicit gaps: the sum of all terms after block j is a=(5/3)*4^(-j), while the minimum early term is b=2*4^(-j). A subsum either omits all early terms and is <=a, or includes one and is >=b. Both endpoints are subsums. The gap length t=b-a=(1/3)*4^(-j) tends to zero; choose j with t<d-c.

Use independent interleaved vectors (m_n,m_n) and (0,-m_n). Absolute summability and independence give exactly E={(u,u-v):u,v in M}, the image of M×M by an invertible linear map. Hence E is homeomorphic to M×M. The horizontal cut at t equals M intersect (M+t). It contains [c+t,d], a nondegenerate interval, and b, since b-t=a. For x in (a,b), x is not in M; for x in (b,b+t), x-t is in (a,b), hence x is not in M+t. Thus b is isolated in the cut. The cut is neither finite nor perfect, in particular not an M-Cantorval. This disproves the claimed necessary condition. It also disproves the analogous necessity for the source's type M×M (one homeomorphic copy qualifies). Zero-coordinate vector terms are allowed by the source.

## Source and priority

Direct publisher HTML checked, Kula–Nowakowski, Results Math 79 (2024), DOI 10.1007/s00025-024-02239-8, sections 3–4 and Q6.2: https://link.springer.com/article/10.1007/s00025-024-02239-8 . Q6.2 specifically asks whether homeomorphism to M×M is equivalent to every cut being finite or an M-Cantorval. The source also asks the broader topological-classification question; this counterexample resolves only the exact proposed equivalence. The standard M-Cantorval definition entails perfectness. No conflict with the paper's partial sufficient conditions.

The recent preprint https://arxiv.org/pdf/2512.11803 was text-inspected in its P-sum and planar sections; no exact criterion counterexample was located there. PDF screenshot retrieval failed. Scoped searches for the exact criterion and Cantorval products did not locate direct prior answers. Novelty favorable on this scope, not certified universally.

## Verification scope

This is an independent full analytic proof check of the exact A7 manuscript. The author's Lean blob 777188900e0e205afc064b496b36e0dc79421e53 is algebraic support, not a full real/topological formalization; no independent replay of this blob is claimed. One further independent nonauthor review of the same proof is required unless already recorded. The diagonal converse obstruction is a companion, not counted here. No new original-problem count or status promotion by this review alone.
