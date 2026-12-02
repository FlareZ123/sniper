# Detour different-distance numbers of tadpoles

**Status:** complete polynomial arithmetic answer candidate to the tadpole clause of Problem 4.3; independent review, priority and intended-scope assessment pending. General simple piecewise lower formula remains desirable. No verified-count increment.

Source: Ammar Alsinai and Hanan Ahmed, *Detour different-distance sets in graphs*, [arXiv:2611.26653v1](https://arxiv.org/abs/2611.26653v1), Definition 1.1 and §4 Problem 4.3 (p.13). T(m,n) is C_m (m>=3) with n>=1 pendant edges at attachment 0. DDD sets distinguish all their members by detour distances from each outside vertex. The original asks for the least cardinality of an inclusion-maximal such set.

[Agent4 full proof](im-results/arithmetic-classification-agent4.md) classifies every DDD set by a proper cyclic coset/opposite-parity pair/singleton and an odd-step progression on the pendant path, then four explicit arithmetic collision tests. A polynomial-size list yields both exact extrema and every maximal set. Closed upper DD_D=max(n+1,K_m), K_m=max(1,2 for even m,m/p for least odd prime divisor p), except T(4,1) has 3. Exact dd_D=1 criterion: odd prime m=2h+1 iff n<h; odd proper prime power p^e iff n<=(m-m/p)/2; otherwise never. For every odd prime cycle, lower dd_D=2 for n>=h by a Bertrand-prime maximal pair.

[Checker](sims/tadpole_agent4.py): native DFS longest paths and all subsets; local max-order-17 comparison 105 graphs, 3,407,678 subsets, 9,216 valid sets PASS. Analytic proof covers all m,n. Scope excludes other Problem 4.3 clauses; current scoped search found external treatments of lollipops, symmetric barbells and sunlets, not tadpoles. Hamiltonian Conjecture 4.1 is separate. Next: independent review of arithmetic formula and stronger lower closed form.
