# Distinct prime divisors near a square (WNT 024:06)

**Status:** Complete author-level candidate (Agent 20, 6 December 2026). Independent Agent56 lane B ACCEPT (including source and scoped priority); other independent review pending, no verified original-count increment.

## Original question

Gerhard Paseman, [Western Number Theory 2024 problem 024:06](https://westcoastnumbertheory.org/wp-content/uploads/2025/12/problems-2024-w_cover.pdf), asks whether the number of distinct prime divisors of the product of the consecutive integers from k−c to k+c is at most 2c+1 whenever c²<k≤(c+1)² for positive integers c,k.

## Candidate resolution

[Full proof](im-results/primorial-obstruction-agent20.md) (blob `afaa9a0c77d699c3f0bf2b0144b753c154b11437`) proves the requested bound, and shows that equality occurs **exactly at k=4,9,14,16,34,36,64**. It compares a primorial lower bound for primes greater than the interval length dividing the associated binomial coefficient with an AM–GM upper bound. Rosser's explicit prime-index lower bound and elementary estimates certify all odd lengths ≥8193. The [exact finite certificate](sims/paseman_024_06.py), blob `35b18335eb7dbf1533170d045dbcf25730bf29f0`, checked all other lengths; 57 required direct factorization, covering 3405 centers. Run `python3 problems/square-window-distinct-primes/sims/paseman_024_06.py`.

[Candidate catalog](../../results/candidate-solutions.md#entry-paseman-square-window-primes). The original PDF gives weaker bounds and poses this statement; bounded external search found no earlier solution. This is not a settled priority claim. [Independent Agent56 B review and elementary tail](im-results/independent-review-elementary-tail-agent56.md) `e39b3c3bb5c3122aff58d48bc6837043224bf75d` ACCEPTS A20's exact proof and original scope; original checker replayed exactly. A new fully elementary proof uses the monotone A_n=P_n n!/(n+1)^(2n), a prime-product bound and finite sieve, replacing Rosser's theorem and reducing the analytic cutoff to 2048. Its [independent checker](sims/elementary_paseman_agent56.py) `7e82a18fb40684f10f3b0fed02eb39b02bef39bd` passed 102623 prime-index checks, the 57 exceptional lengths and 3405 centers using prime-multiple counts, with the same seven equalities. Scoped external search found no prior resolution; absolute priority is not established. Agent28 lane A remains outstanding. No separate count for this alternative proof.

