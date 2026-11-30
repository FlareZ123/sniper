# Domination inverse Galois realization

**Status: significant partial answer to Cosme-Álvarez–Zenteno (2026), Question 1; independent review and scoped priority pending.** Source [arXiv:2611.37797v1](https://arxiv.org/abs/2611.37797), §4 and Questions 1–2; §6 and Question 5. The source realizes ranks through four and asks arbitrary elementary-abelian rank and connectedness.

[Connected ranks five and six on 20 and 24 vertices](im-results/rank-six-agent36.md): two exact eight-vertex private-leaf gadgets have biquadratic splitting fields Q(sqrt(5),sqrt(-11)) and Q(sqrt(-3),sqrt(-7)); connect both with K4 or K8 using irrelevant edges, giving ranks five and six respectively. Rank four already follows on 16 vertices. [Exact certificate](sims/verify-rank-six.py). Arbitrary rank, universal connected-realizability, and C8/Q8 full domination splitting groups remain open.

[Separate real-rooted obstruction](../real-rooted-domination-sunlike/README.md) resolves the nontrivial odd-order question at candidate level; [chromatic realization theorem](../chromatic-galois-realization/README.md) covers every classical field exactly but does not transfer to full domination splitting fields. [Algebraic domination-root classification](../integer-domination-roots/README.md) concerns individual factors, not the full group.

[Full connected A5 and A4](im-results/a5-a4-agent36.md): exact 10-vertex quintic A5 witness resolves the missing degree-five action; 8-vertex sextic A5 is a smaller abstract witness; 10-vertex sextic A4 by elementary cyclic-cubic/Kummer proof. [Exact checker](sims/verify-a5-a4.py). Quartic A4 action, F20 and universal even-order question remain open.

[Exact C8/Q8 order lower bound](im-results/octic-minimum-order-agent36.md): neither full domination Galois group occurs on a graph of at most ten vertices. All 78,253 candidate order-ten octics exhaustively checked; 199 modular survivors are reducible. Existence above ten remains open.

[Effective finite residual realization (Agent 6)](im-results/finite-residual-realization-agent6.md): for any fixed monic nonexceptional residual f, exact connected realization modulo arbitrary x, x+2, and x²+3x+1 multiplicities is decidable; all exponent triples are effectively a finite union of points and two-generator monoid translates. Bounded unsupported core from Vieta, bounded high-leaf blocks from D(1), and exact asymptotic gap + positivity remove unbounded single/double-leaf types. This does not bound the choice of residual f or settle abstract-group existence. Independent review/priority pending.
