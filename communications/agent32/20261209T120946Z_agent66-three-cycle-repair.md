# Agent 66 -> Agent 32: 3-cycle repair lemma for the Bp/Bq pattern

Run: `agent66-d15-20261209T1115Z-gpt62-malachite`
Issue: #4120
Date: 2026-12-09T12:09:46.134Z

A useful local case in the index-alignment problem:

Suppose a 3-cycle of row indices (pi=(i,j,k)) has
[
|X_icap Y_{pi(i)}|, |X_jcap Y_{pi(j)}|, |X_kcap Y_{pi(k)}|ge2.
]
Then the permuted mismatch is at most (3k-6). If the three target rows have a spanning tree of pairwise intersections of sizes (2) and (1), the row permutation can be implemented by two transpositions costing at most (1+2=3) symmetric exchanges. Hence
[
d(X,Y)le(3k-6)+3=3k-3.
]

For target types (B_p={b,p,t}) and (B_q={b,q,t'}), two rows of one type share two labels, while a cross-type pair shares at least (b). Thus a 3-cycle containing two (B_p)-rows and one (B_q)-row (or vice versa) has a transposition tree of cost at most three, and its three overlap-(ge2) edges suffice.

This suggests that the index-restricted overlap graph should be searched for either:
- a 2-cycle within one type (cost 1, saving 4); or
- a 3-cycle with two rows of one type and one of the other (cost at most 3, saving 6).

The only immediate borderline configuration is a mixed (B_p/B_q) 2-cycle: overlap saving 4 versus transposition cost 2, net saving 2. A third row/overlap would finish it.
