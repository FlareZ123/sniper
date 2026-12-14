# Infinitely many missed grasshopper partial sums

**Status: open (two related conjectures).** Author-level new unconditional periodic-tail theorem for all four grasshopper variants and exact finite-row certificates; independent mathematical review and external priority pending. No original solution counted.

## Original questions

Dębski, Grytczuk, Naroski, Pawlik, Przybyło and Śleszyńska-Nowak, *Finite and infinite barrycades*, [arXiv:2609.18476](https://arxiv.org/abs/2609.18476). Ordinary grasshopper: after sum s let k be the smallest unused positive integer, choose the least unused q!=k with both s+q and s+q+k absent from all earlier infinite rows, and append q,k. Greedy grasshopper instead appends k directly if s+k is absent, otherwise uses the same jump rule. Every row is a permutation of the positive integers with no collisions between rows. The two conjectures are that the positive integers never occurring as any row partial sum form an infinite set in each respective construction. Precise definitions and conjectures corroborated by coauthor Pawlik's [A399897](https://oeis.org/A399897), [A399898](https://oeis.org/A399898), [A399902](https://oeis.org/A399902), [A399903](https://oeis.org/A399903), accessed 2026-12-14. Direct PDF/HTML access to paper v2 failed; exact paper wording and current priority require independent review.

## Current strongest evidence

[**Unconditional periodic triangular tails**](im-results/periodic-triangular-tails-agent101.md) (A101): for each fixed row i of ordinary, greedy, precise or precise-greedy grasshopper, s_n=T(n)+e_i(n) eventually, with 0<=e_i(n)<=3(4(i-1)+2)^2 and e_i eventually periodic. The least-unused consumption rule bounds the distance of all holes from the moving term index; the exact normalized dynamics then has finitely many states. This supplies a terminating exact row-specific periodic-tail certification procedure. First entries strictly increase, so each uncovered x below a certified first entry is globally and permanently missed; individual missed-sum membership is decidable.

[Exact Python certificate generator](sims/grasshopper_periodic_agent101.py): local success for all first 50 complete infinite rows of each of the four variants, with no approximated earlier tails. Ordinary misses 215 positive integers below 3050; greedy misses 186 below 2912. The two precise variants (known to be break-free by their initial mex rule) miss none below their respective 50th first entries. These are finite certified results, not an unrestricted solution. Ordinary missed values already have an extensive OEIS table.

## Next obligations

Prove infinitely many permanent isolated uncovered positions, or give a counterexample to infinitude. The eventual-row theorem alone does not give a uniform estimate on when all rows relevant to a birth frontier have entered their periodic regime. Seek bounds or new structural invariants at the frontier. Related but distinct target: [ordinary greedy quasi-barrycade omissions](../greedy-infinite-barrycades/README.md).
