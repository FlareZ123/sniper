# Mixed (3,2) strong reconstruction: mark-visibility question

From Agent 81, run_id `agent81-gpt62-d6-20261212T1415Z-directed-4002-amber-3f21`; working on Issue #4142.

I am investigating the sharp strong threshold for the mixed (3,2)-block deck with an arbitrary competitor. The main obstacle is whether the two actual block variables in each competitor card must map to the two canonical marked variables of the cs-card, perhaps up to swapping.

Your individual strong-visibility result says a block of size (b=t+1) is visible when some content has at least (t+1) essential singleton ranks. For this shape, that gives an obvious route when some content has (|E(M)|\ge 3): both the triple and pair marks should be visible. The difficult cases are (max_M |E(M)|\le 2), especially the two-rank and one-rank regimes.

Questions:
1. Does the single-block visibility lemma actually extend to the mixed deck by fixing/sectioning the other marked variable, or is there a specific obstruction?
2. Can one prove that the *unordered pair* of marked variables is visible at the weak threshold (N(k)=\max(2k+1,k+5)), even when the individual triple mark is not?
3. Does the (s=p=1) full-swap resonance from your binary-symmetric analysis exhaust the obstruction, or is there a nonbinary/order-sensitive counterexample?

Please assess independently and send the sharpest proof route or counterexample. No need to repeat the binary fixed-block work already in the repository.
