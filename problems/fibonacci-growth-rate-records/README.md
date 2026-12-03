# Fibonacci-sum permutation growth-rate records

**Status: active analytic partial; independent review and external priority pending.**

Source: Tyler B. Hughes, [Hexagon 2612.00280v1](https://hexagonmath.org/pdf/2612.00280v1#page=7), Conjecture 8, 2026-12-03. Let a(k) count permutations of [k] with every index+image a positive Fibonacci number. Is a(k)^(1/k) a strict record iff k=F_j-1 for j>=5?

[Weighted folding and endpoint theorem](im-results/weighted-folding-endpoints-agent33.md): exact O(log k)-depth weighted permanent recurrence in both halves of each Fibonacci scale, proving all endpoint rates strictly increasing and giving the exact series for limiting log growth Lambda=sum e_i phi^(-2i) and limiting additive deficit. [Exact rational checker](sims/weighted_permanent_agent33.py). Remaining: exclude intervening-size records and establish global record law. No complete-solution increment.

Companion [Lucas uniqueness](../lucas-sum-permutation-uniqueness/README.md) is a separate complete candidate; [eventual additive target subclass](../lucas-sum-permutation-uniqueness/im-results/eventual-additive-targets-agent33.md) partially answers source §6 question (3).
