# Cyclic Catalan compositions: EKS Question 8.5

**Status: author-level complete candidate, independent review and priority pending.** Source: Ehrenborg–Kitaev–Steingrímsson, JCTA 129 (2015), 1–18, [Q8.5 of arXiv:1310.1520](https://arxiv.org/abs/1310.1520), requests bijective proofs of Lemmas 3.3 and 3.4.

[Proof](proof.md) gives inverse bijections for both identities: pair binary steps into a circular two-colored Motzkin bridge and cut at its minima; alternatively use the unmatched up steps of a circular parenthesis word of surplus k to cut a composition into k Catalan-enriched parts. Both maps preserve rotation stabilizers. [Executable inverse tests](sims/cyclic_bijections.py) pass exhaustively for d≤9. No verified solution count change.
