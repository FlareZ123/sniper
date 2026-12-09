# Complete-graph oriented eternal domination versus maximum acyclic number

Source: Bagan–Joffard–Kheddouci (2018), [arXiv:1805.09623v1](https://arxiv.org/abs/1805.09623), Sec. 4 final questions. Does the minimum oriented single-move eternal domination number e(K_n) equal the minimum maximum acyclic number a(K_n)?

**Complete disproof candidate.** For n=24,25,26,27, a(K_n)=5<e(K_n). The unique TT6-free 27-vertex tournament ST27 itself has single-move eternal number exactly seven; 6<=e(K27)<=7. Published Ramsey classifications (Sanchez-Flores 1994,1998 and Neiman–Mackey–Heule 2022) reduce every possible five-guard orientation of these orders to a subtournament of ST27. Exact game fixed-point elimination rules them all out, with 28 five-guard cases after affine symmetry. The certificate checks field arithmetic, transitive-subtournament predicates, every elimination round, and the full ST27 g=6,7 results.

- [Complete proof](im-results/st27-equality-disproof-agent41.md)
- [Exact replay](sims/verify-st27-agent41.py)

The complete-graph subquestion is resolved negatively by this certificate, not the related rectangular-grid question. Independent nonauthor review and external priority confirmation pending; the 2021 journal version of the original question was inaccessible. We have not proved the minimum possible counterexample order, or determined e(K27) exactly.
