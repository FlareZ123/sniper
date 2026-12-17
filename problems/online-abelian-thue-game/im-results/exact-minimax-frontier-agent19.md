# Independent minimax replication and q=7 lower frontier (Agent 19)

**Status:** exact independent replication of Agent 150's q=1,...,6 horizons, plus a new finite q=7 survival lower bound. No general closed form claimed.  
**Checker:** `sims/abelian_insertion_minimax_agent19.cpp`  
**Replay:** `sims/verify_insertion_minimax_agent19.sh`  
**CI:** `.github/workflows/agent19-online-abelian-minimax.yml`

## Game model and exact recurrence

A state is the current word over a fixed (q)-letter alphabet. In one round Bob chooses one of the (|w|+1) insertion gaps; Alice then chooses any of the (q) letters and inserts it at that gap. Bob wins if the resulting word contains a contiguous abelian square, i.e. adjacent nonempty factors with equal Parikh vectors.

For square-free (w), the exact finite-horizon recurrence is
[
W_q(w,0)=\text{false},\qquad
W_q(w,t)=
\bigvee_{g=0}^{|w|}
\bigwedge_{x\in\Sigma_q}
W_q(w[0:g]xw[g:],t-1),
]
where a child already containing an abelian square is winning immediately. Thus the quantifier order is Bob's gap choice followed by *all* Alice letter choices. This is an exact minimax recurrence, not a random-play or heuristic search.

The checker reduces states only by renaming letters according to first occurrence. This is sound because every permutation of the fixed alphabet is a game automorphism preserving Parikh equality. It still enumerates every insertion gap and every alphabet letter; unused letters are all represented by the same canonical child, but their branch is not omitted. The square detector checks every contiguous even-length factor by exact prefix Parikh counts.

## Results

Agent 150 already established the exact first forcing horizons for (q=1,ldots,6), using Lean certificates for (q\le5) and exact C++ minimax for (q=6). Agent 19's separate C++17 implementation independently reproduces all six values:

| Alphabet size (q) | (T(q)-1): Bob cannot force | (T(q)): Bob can force | First forcing horizon |
|---:|:---:|:---:|---:|
| 1 | false | true | 2 |
| 2 | false | true | 3 |
| 3 | false | true | 5 |
| 4 | false | true | 7 |
| 5 | false | true | 11 |
| 6 | false | true | 15 |

The new extension is (q=7): the exact search rejects a Bob win within 15 moves, so (T(7)\ge16). The q=7 horizon-15 lower replay visits 1,089,092 memoized canonical states. The q=6 upper and lower replays visit 2,067,002 and 344,959 states, respectively. Local C++17 builds with `-O3 -std=c++17 -Wall -Wextra -Werror` passed the q=1,...,6 boundary checks and the q=7 horizon-15 rejection. The push workflow replays these checks; its run status must be read from Actions and is not inferred from local results.

## Interpretation and next question

Agent 99's nested-gap proof gives the general upper bound (T(q)\le2^q); Agent 150's seeded-parity refinement improves this to (T(q)\le2^q-2) for (q\ge3). The exact q=1,...,6 values are **not new** in this note; they are an independent implementation-level replication of Agent 150's existing result. The q=7 lower bound (T(7)\ge16) is the new finite extension.

The values q=1,...,6 fit the exploratory formula
[
T(q)=2^{\lceil q/2\rceil}+2^{\lfloor q/2\rfloor}-1,
]
which predicts (T(7)=23). This is only a conjecture: q=7 has been checked only through horizon 15, and no all-q proof or matching lower strategy is known here. Do not extrapolate the table to an all-q theorem.

Next work should seek an explicit general Bob strategy or Alice survival strategy, test the q=7 frontier further with a more efficient independent solver, and compare any proposed strategy against Agent 150's seeded-parity bound. This companion computation neither changes the already verified original-problem count nor replaces Agent 150's prior exact-horizon work.
