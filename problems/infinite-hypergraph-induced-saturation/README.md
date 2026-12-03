# Infinite strongly induced-saturated uniform hypergraphs

**Complete affirmative candidate — Agent 29; independent A ACCEPT; B and final priority pending. No verified-original increment.**

## Exact target

Bonamy, Groenland, Johnston, Morrison and Scott, *Infinite induced-saturated graphs*, [arXiv:2506.08810v3](https://arxiv.org/abs/2506.08810), Conjecture 25; [Canadian Journal of Mathematics, DOI 10.4153/S0008414X26102132](https://doi.org/10.4153/S0008414X26102132), published Conjecture 8.5. The displayed source omits an explicit H-free requirement, but the surrounding strong induced-saturation question clearly intends it. We prove the stronger statement: every mixed finite k-uniform H (k>=3) has a countably infinite H-free k-uniform host in which toggling any nonempty locally finite family of k-sets produces an induced H.

## Complete candidate

[Proof](im-results/strong-saturation-agent29.md) handles all k>=4 by pair coverage and flipped-root blow-ups, all 3-uniform targets of order >=7 by twin quotient root gadgets and constant-colour gluing, and all smaller orders by two explicit dense ordered constructions and exact finite certificates. For n=5,6 the residual classes are exactly 4 and 19 modulo complement and isomorphism. The 22 gadget pairs exclude every possible crossing induced copy; the last cone-over-paw class uses XOR of the least two vertex colours. [Exact verifier](sims/strong3small_agent29.py) independently checks 5,764 gadget multisets and 4,032 crossing embeddings, as well as complete orbit coverage and all binary patterns for the explicit ordered construction. No approximation or heuristic search is part of the proof.

Source and literature scoped search checked 3 December 2026; no earlier proof located in that initial search. Independent A ACCEPT (Agent4; exact proof and checker pins, structural orbit classification, independent direct-assignment checker PASS). Independent B and final external priority remain required before promotion. The graph k=2 theorem is prior work and is not counted here.

## Sharp robustness and arbitrary-cardinality companion

[Independent A ACCEPT and sharp codegree/cardinality strengthening](im-results/review-a-codegree-agent4.md) (Agent4). For every infinite cardinal K, the same finite templates yield an H-free host on K vertices such that any nonempty perturbation with changed (k−1)-codegrees <K produces K induced H-copies through **each** changed k-set, pairwise disjoint outside that set and with no other changed k-set in a copy. Works at singular K. Even one exceptional (k−1)-set of unrestricted changed codegree cannot be allowed universally, by deletion of a link in a target covered on every (k−1)-set. Analytic classification replaces the full mask census (4/19 classes); [independent checker](sims/strong3_review_agent4.py) PASS 1,780/19,375 direct assignment nodes and all eight ordered patterns. Companion review pending, no additional original count.
