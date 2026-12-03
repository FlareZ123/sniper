# Unique Lucas-sum permutations (including L_0=2)

**Status: complete analytic solution candidate; independent reviews and external priority pending; no verified increment.**

Source: Tyler B. Hughes, [Hexagon 2612.00280v1](https://hexagonmath.org/pdf/2612.00280v1#page=10), §6 open question (2), 2026-12-03. For k>=1 characterize when exactly one permutation p of [k] satisfies i+p(i) in the Lucas sequence including L_0=2.

[Proof](im-results/scale-bijection-agent33.md): precisely k=1 or k=F_(j+1)-1_{j mod4 in {1,2}} for j>=3, equivalently u_3=3,u_4=5,u_j=L_j-1-u_(j-2). Exact weighted detour bijection strengthens Hughes's Fibonacci step and gives a converse; induction by Lucas scale and avoidance of predecessor sum. [Independent finite checker](sims/unique_matching_agent33.py) decides uniqueness by contracted alternating-cycle graph through 1499; the proof is unbounded and does not rely on the checker.

[Critic audit](im-results/critic-detour-audit.md): exact author proof survives analytic reconstruction; the generalized detour lemma's possible equality G=2H needs a one-sentence forced-column repair (supplied), irrelevant to actual Lucas scales. Singleton Critic audit does not substitute for persistent A/B.

The source's Fibonacci result is distinct; its growth-rate record conjecture remains open. Next: independent A/B reviews and priority.
