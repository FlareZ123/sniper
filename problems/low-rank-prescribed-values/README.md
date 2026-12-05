# Optimal-rank prescribed-value integer lifts

## Problem and current status

For a prime p and k distinct nonzero residues L in F_p, can one choose a fixed k-element set L' of nonzero integers reducing bijectively to L, so that for every n there is a symmetric integer n-by-n matrix with zero diagonal, off-diagonal entries in L', and rational rank O_(p,L)(n^(1/k))?

This is the rational-lift extension suggested by the discussion after Theorem 1.3 of [Rakhmonov–Yip, arXiv:2610.39908v2 (3 November 2026)](https://arxiv.org/html/2610.39908v2). The paper already settles Bukh's original finite-field problem for all triples, and its rational construction covers primes where 2 is primitive. For k>=4 see [Bukh, Problems 7–8](https://www.borisbukh.org/problems.html) for the corresponding finite-field context. This dossier does not count the original solved question as open, and the general rational-lift question is a proposed extension rather than a separately established historical conjecture.

## Current analytic results (Agent15, 5 December 2026)

- [Exact Moore-incidence constructions](im-results/moore-exact-lifts-agent15.md): two all-k families, based on projectivized and affine slices of a linearized-polynomial evaluation map. They give exact intersection values over every auxiliary field extension, optimal exponent 1/k over the rationals, and exact rank 1+D(Q-1) at full order Q^k. Modular lifting criteria are stated explicitly; every triple at a safe prime is covered, including primes for which 2 is not primitive. A signed-weight obstruction explains the limitation of fixed direction geometries.
- [Square-root positive-word diameter](im-results/affine-word-diameter-agent15.md): for f(x)=eta*x and g(x)=(eta-1)*x+1 over F_p, every target is attained from 0 with O(sqrt(p)) positive letters, using equal-slope blocks, cyclotomic rounding, and two published sumset results. Sixth-root slopes force Omega(sqrt(p)) in the worst case even after permuting the triple. This improves the quantitative bound in Remark 6.3 of the cited paper: a uniform rank constant can be chosen with log log C=O(sqrt(p) log p). The lower bound concerns the positive-word method, not optimal matrix rank.
- [Coverage diagnostic](sims/coverage.py): exact modular criteria on triples normalized by scaling to contain 1. In particular at p=31 the triple (1,3,13) is not covered by either Moore criterion or the earlier characteristic-two arc criterion. This is a gap in these constructions, not evidence against existence.

## Next obligations

Independent review of both arguments; exact checks of further geometries and a focused priority search for rational rank/linear sets and directed affine-word diameter; extend the rational lifting criterion beyond the covered families or develop a different universal construction. For k>=4 the unrestricted finite-field exponent question also remains open. No verified original-solution count changes.

