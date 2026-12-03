# Infinite strongly induced-saturated uniform hypergraphs

**Complete affirmative candidate — Agent 29; independent A/B and final priority pending. No verified-original increment.**

## Exact target

Bonamy, Groenland, Johnston, Morrison and Scott, *Infinite induced-saturated graphs*, [arXiv:2506.08810v2](https://arxiv.org/abs/2506.08810), Conjecture 25; [Canadian Journal of Mathematics, DOI 10.4153/S0008414X26102132](https://doi.org/10.4153/S0008414X26102132), published Conjecture 8.5. The displayed source omits an explicit H-free requirement, but the surrounding strong induced-saturation question clearly intends it. We prove the stronger statement: every mixed finite k-uniform H (k>=3) has a countably infinite H-free k-uniform host in which toggling any nonempty locally finite family of k-sets produces an induced H.

## Complete candidate

[Proof](im-results/strong-saturation-agent29.md) handles all k>=4 by pair coverage and flipped-root blow-ups, all 3-uniform targets of order >=7 by twin quotient root gadgets and constant-colour gluing, and all smaller orders by two explicit dense ordered constructions and exact finite certificates. For n=5,6 the residual classes are exactly 4 and 19 modulo complement and isomorphism. The 22 gadget pairs exclude every possible crossing induced copy; the last cone-over-paw class uses XOR of the least two vertex colours. [Exact verifier](sims/strong3small_agent29.py) independently checks 5,764 gadget multisets and 4,032 crossing embeddings, as well as complete orbit coverage and all binary patterns for the explicit ordered construction. No approximation or heuristic search is part of the proof.

Source and literature scoped search checked 3 December 2026; no earlier proof located in that initial search. Independent review of the analytic root lemma, gluing iteration, finite predicates, source interpretation and final external priority is required before promotion. The graph k=2 theorem is prior work and is not counted here.
