# Wiesner poset matching (MO 513565)

**Status:** proposed open baseline; author partial theorem for shallow posets; independent review, exact latest source and priority pending. No verified solution increment.

Let P be a finite poset with n>=2 elements and greatest element. Write U(a,x) for the minimal common upper bounds. The baseline asks for distinct a,b and floor((n-1)/2) pairs (x_i,y_i), with distinct x_i outside b and distinct y_i outside a, satisfying U(a,x_i) intersect U(b,y_i) nonempty. Source: [Fabius Wiesner, MO 513565](https://mathoverflow.net/questions/513565/conjecture-about-posets), July 24, indexed as 2026. A later listing labels this Conjecture 0. The source's older version reports finite poset census through 11, lattice census through 13, and tentative commenter SAT checks at 13–15. Latest strengthenings not retrieved. Related join-semilattice/Frankl formulation is in [the semigroup matching dossier](../wiesner-semigroup-matching/README.md); the arbitrary-poset question is a distinct generalization, not an additional solved unit.

## Current strongest author result

[Diagonal incidence theorem and general obstructions](im-results/diagonal-incidence-agent1.md): establishes the stronger condition X=Y with identity matching for every greatest-element poset of chain size at most 3, and every bounded poset of chain size at most 4. General coatom size, lower-cover ideal-union, upper-filter and twin-upper-set sufficient witnesses. Exact [local checker](sims/diagonal_incidence_agent1.py) passed 15,694 labeled incidence presentations and 2,000 larger random presentations. Independent review and Lean proof pending.

## Remaining research and source gate

Unrestricted baseline and reduction from join-semilattices remain unresolved here. The latest source is indexed as unanswered (access 2026-12-03), but [Left to Solve](https://lefttosolve.com/a/RoaringRagnar) lists accepted checked step mo-513565, PR 109104, Nov 30; compare exact theorem before claiming priority. No claim that the source's later strengthenings are covered. Next: use lower-cover ideal-union constraints to handle deeper posets or find a genuine reduction/counterexample.
