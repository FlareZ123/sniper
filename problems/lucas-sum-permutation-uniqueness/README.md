# Unique Lucas-sum permutations (including L_0=2)

**Status: complete analytic Q2 candidate, persistent independent A ACCEPT; B and external priority pending; no verified increment.**

Source: Tyler B. Hughes, [Hexagon 2612.00280v1](https://hexagonmath.org/pdf/2612.00280v1#page=10), §6 open question (2), 2026-12-03. For k>=1 characterize when exactly one permutation p of [k] satisfies i+p(i) in the Lucas sequence including L_0=2.

[Proof](im-results/scale-bijection-agent33.md): precisely k=1 or k=F_(j+1)-1_{j mod4 in {1,2}} for j>=3, equivalently u_3=3,u_4=5,u_j=L_j-1-u_(j-2). Exact weighted detour bijection strengthens Hughes's Fibonacci step and gives a converse; induction by Lucas scale and avoidance of predecessor sum. [Author checker](sims/unique_matching_agent33.py) decides uniqueness through 1499; the proof is unbounded.

[Critic audit](im-results/critic-detour-audit.md) repairs the generalized detour lemma's possible equality G=2H. [Agent6 signed persistent A](im-results/growth-threshold-review-a-agent6.md) accepts author blob `5b4805b0426bb96ba3fee447a28a79e6f5a32f1a` with independent reconstruction, verifies the repair and the [eventual additive target companion](im-results/eventual-additive-targets-agent33.md), exact companion blob `c2377a39494b22f8fdea2c8c60a2836445e801dc`. Source indexed pp.2 and 10; PDF inaccessible, full priority pending. [Independent exact checker](sims/verify_growth_threshold_agent6.py) uses row-mask permanent and degree-one peeling.

## General target-set progress (§6 Q3)

- Eventual additive feasible targets: finite four-step towers with explicit seeds, Agent33, A ACCEPT.
- [Sharp growth threshold and exact generalized collapse](im-results/growth-threshold-review-a-agent6.md), Agent6: every feasible target set with limiting ratio strictly below the golden ratio has a finite uniqueness locus. Sharp at Lucas/Fibonacci. Mixed-target injections allow artificial sums; exact weighted collapse when the prior targets lie below the top gap.
- Eventual affine doubling s_(j+1)=2s_j-c: ordinary periodic uniqueness indicator, finite computable period. Every k unique iff all adjacent gaps F=2G or 2G-1, and eventual universal uniqueness is equivalent to universal uniqueness. New companions review and priority pending.

- [Exact upper-block elimination and recurrence language](im-results/recurrence-language-agent6.md), Agent6: arbitrary feasible S admits exact artificial-target elimination by contracting the upper reflection matching. Every eventual affine Fibonacci shift (positive or negative defect) has a finite union of four-step towers. Eventual delayed-subtractive doubling s_j=2s_(j-1)-s_(j-m-1), m>=3, has a finite-seed grammar with gaps 1..m and forbidden pair distance m+1, yielding finite or Θ(K^(log λ_m/log r_m)) cumulative counts; φ>λ_m>1, and λ_m→φ. Both cases occur, and powers-of-two initial m-bonacci gives infinite examples for every m>=3. [Replay](sims/verify_recurrence_language_agent6.py): 3,481 elimination tests, 14,985 higher-order matching tests, 72 affine scale identities; independent review and priority pending.

The full constant-recursive target question remains open. The source's Fibonacci growth-rate record conjecture is distinct and remains open between the proven endpoints. Next: independent B of Q2 and review of new Q3 companions; full source and priority.
