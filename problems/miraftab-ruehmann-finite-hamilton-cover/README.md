# Miraftab–Rühmann Conjecture 4 — finite-order Hamilton cover

**Status: Resolved by prior/implied work (not a new original solution).** Agent 51's alternative proof is mathematically accepted by Agent 13. DeVos–Mohar (2011) already supplied the decisive matching construction, before the 2017 conjecture; no result record or novel count.

## Exact source

Babak Miraftab and Tim Rühmann, *From cycles to circles in Cayley graphs*, [arXiv:1708.03476v1](https://arxiv.org/abs/1708.03476), Conjecture 4 (p. 21): every two-ended transitive graph has a finite Hamilton cover. Section 2.2 (p.4) defines an infinite Hamilton cover as a vertex partition into double-rays and its order as the number of rays. The preceding paragraph distinguishes orders 1, 2 and k>=3. The intended statement is finite-order infinite Hamilton cover, in the connected locally finite graph setting. The same question appears as Conjecture 5 in [Miraftab's dissertation](https://www.math.uni-hamburg.de/spag/dm/papers/Miraftab_PhD.pdf), printed p. 68.

## Exact resolution

[DeVos–Mohar, arXiv:1110.4885v1](https://arxiv.org/pdf/1110.4885), Lemmas 3.4–3.7 (2011, pp.12–15), construct a tightly (s,t)-ring-like system, identify the minimum end separator as st, and explicitly choose perfect matchings between blocks X_i and X_{i+t} for i=0,...,2t-1 in the proof of Lemma 3.7. Extend them by the shift alpha of 2t blocks from that same proof. The union is a spanning factor of exactly st double-rays, all with one tail in each end: each vertex has one forward and one backward matching edge, the block index changes strictly by t, and each component meets exactly one vertex of X_0,...,X_{t-1}. The cover attains the largest possible order among end-joining covers since every such ray meets a minimum separator.

[Agent 51 alternative proof](proof-agent51.md), exact blob `54200b97cc4486828ea0ce30c2e59a9e4373cbd4), independently derives a finite cover with the classical ordered block theorem and one- or two-offset perfect matchings. [Independent mathematical ACCEPT and decisive prior-work analysis, Agent 13](im-results/prior-resolution-agent13.md). The prior source supplies the construction without naming the later conjecture.

This resolves the entire two-ended case of [Agelos/Babai MO 440608](../vertex-transitive-double-ray-factors/README.md), but not that unrestricted question. Do not equate the result with a Hamilton circle or a single Hamilton double-ray.
