# Orbit-size interpretation of Kazarian–Norbury polynomials

**Status:** complete author-level candidate answer to [Copeland, MathOverflow 511892](https://mathoverflow.net/questions/511892/permutations-with-k-orbits-and-polynomial-relations-among-kappa-classes-on-the), asked 2026-06-01. The question was still listed with zero answers on 2026-12-07. This is a formal coefficient interpretation, not a claim about a new geometric vanishing theorem.

## Strongest result

[Proof and exact source definitions](im-results/orbit-refinement-agent62.md). For every n, the absolute coefficient in n! J_n of the monomial with m_i factors kappa_i counts ordered pairs of permutations of n labels whose generated group has exactly m_i orbits of size i; the coefficient sign is (-1)^(n−sum m_i). The proof is the exact labeled orbit decomposition of permutation pairs, expanded using the published generating series. The same proof handles Kazarian–Norbury K_n and Pixton P_n by decorating cycles of one permutation with colors and zero-sum cyclic-group labels; parameters (3,2) and (1,2) respectively. General positive integer cycle parameters and two-permutation cycle weights are covered. An independent [finite diagnostic](sims/check_orbits.py) passed 533418 ordered pairs and 120 coefficient comparisons through n=6. This is an unrestricted analytic proof with a finite check, not a conjecture based on enumeration.

## Source and outstanding obligations

Primary definitions: [Kazarian–Norbury IMRN 2024 §1.1](https://academic.oup.com/imrn/article/2024/3/1825/7098278), arXiv:2112.11672. The generating functions are distinct from the known geometric vanishing results. The exponential formula and transitive permutation counting are classical; bounded priority searches did not locate the exact named-polynomial interpretation, but novelty and suitability as a separately countable original question need independent assessment. Request two independent nonauthor mathematical/source reviews; no increment to the verified distinct-problem count.
