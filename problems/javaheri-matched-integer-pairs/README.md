# Javaheri: matched integer pairs and the reversal pattern

## Original targets and current evidence

Mohammad Javaheri, [*R-harmonious groups*, arXiv:2512.08830v2](https://arxiv.org/abs/2512.08830v2), revised 10 November 2026, Definition 3.1, Theorem 3.4, Lemma 3.6 and §6. The paper's §6.5 conjecture asks for matched integer pairs at all odd lengths at least five; Question 6.6 asks for a stronger particular reversal witness at all odd lengths at least seven. These are distinct source statements. Theorem 3.4 handles odd orders prime to 3 and orders 9 or 21 modulo 36; the remaining families are explicitly open in v2.

**Conjecture 6.5 — complete candidate, independent checks pending.** Given any valid exact-integer pair of length d, concatenate odd-many translates of its full sequence by balanced multiples of d, and replace only its untranslated first block with the shorter sequence. The residue sets and exact multiset identity survive. Every odd n≥5 has a divisor d=9 or a prime d≥5, for which the source establishes existence. This is a uniform proof of the outstanding lengths, not a bounded census and not a claim beyond its original scope.

- [Manuscript with proof of all five conditions](results/odd-multiple-lift.md), blob `d3efb0e02e35349490d2753c2348ec197c0e6938`.
- [Reproducible constructor/checker](sims/matched_integer_lift.py), blob `f3b72282d079712ac7416da34f955c1a927b251a`.
- A separate Code Mode JavaScript translation exercised all 999 odd orders from 5 through 2001; independently replay the Python checker from the [push CI revision](https://github.com/FlareZ123/sniper/commit/3d0857637114e5b12a62fb4ec0a19e2f0e147415). CI outcome pending.
- Bounded author priority search on 2026-12-15 (author, title, source ID, exact conjecture phrasing) recovered the v2 open statement and no later full integer-pair proof. The group lifting lemma and cyclic group corollary are prior work; the candidate's specific conclusion is exact-integer multiplicative closure. Independent source and literature review pending.

**Question 6.6 — open in general.** Seek harmonious cyclic permutations of the residue group with zero between two entries u,v and another edge with endpoints v−u,u−v (in that orientation on the path from v to u). Such a witness lifts to matched integer representatives by Lemma 3.6; our construction resolves 6.5 without needing the stronger condition. Investigate multiplicative closure of reversal witnesses and parametric cyclic arrangements for primes.

No externally validated or internally verified count claimed. Two independent nonauthor mathematical reviews of the exact manuscript and independent source/priority checks are requested.
