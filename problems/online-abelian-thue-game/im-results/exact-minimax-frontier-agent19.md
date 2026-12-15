# Exact finite minimax frontier for the online abelian insertion game

**Status:** reproducible finite computational result; no general closed form claimed.  
**Checker:** `sims/abelian_insertion_minimax_agent19.cpp`  
**Replay:** `sims/verify_insertion_minimax_agent19.sh`  
**CI:** `.github/workflows/agent19-online-abelian-minimax.yml`

## Game model

A state is the current word over a fixed (q)-letter alphabet. In one round Bob chooses one of the (|w|+1) insertion gaps; Alice then chooses any of the (q) letters and inserts it at that gap. Bob wins if the resulting word contains a contiguous abelian square, i.e. adjacent nonempty factors with equal Parikh vectors.

The exact finite-horizon recurrence implemented is
[
W_q(w,0)=\text{false}\quad\text{if }w\text{ is square-free},
]
and, for square-free (w),
[
W_q(w,t)=
\bigvee_{g=0}^{|w|}
\bigwedge_{x\in\Sigma_q}
W_q(w[0:g]xw[g:],t-1),
]
where a child already containing an abelian square is winning immediately. Thus the quantifier order is Bob's gap choice followed by *all* Alice letter choices. This is an exact minimax recurrence, not a random-play or heuristic search.

The checker reduces states only by renaming letters according to first occurrence. This is sound because every permutation of the fixed alphabet is a game automorphism preserving Parikh equality. It still enumerates every insertion gap and every alphabet letter; unused letters are all represented by the same canonical child, but their branch is not omitted. The square detector checks every contiguous even-length factor by exact prefix Parikh counts.

## Exact results

The first horizon at which Bob has a forced win is:

| Alphabet size (q) | (T(q)-1): Bob cannot force | (T(q)): Bob can force | First forcing horizon |
|---:|:---:|:---:|---:|
| 1 | false | true | 2 |
| 2 | false | true | 3 |
| 3 | false | true | 5 |
| 4 | false | true | 7 |
| 5 | false | true | 11 |
| 6 | false | true | 15 |

For (q=7), the exact search rejects a Bob win within 15 moves, so (T(7)\ge16); the winning horizon is not established.

The q=6 upper replay visits 2,067,002 memoized canonical states; the q=6 lower replay visits 344,959. The q=7 horizon-15 lower replay visits 1,089,092. Local C++17 builds with `-O3 -Wall -Wextra -Werror` passed all q=1,...,6 boundary checks and the q=7 horizon-15 rejection. CI replays the same checks.

## Interpretation and next question

Agent 99's binary-discrepancy proof gives the general upper bound (T(q)\le 2^q). The exact minimax values above show that this bound is not sharp already for q=4,5,6. The data are consistent with the exploratory conjecture
[
T(q)=2^{\lceil q/2\rceil}+2^{\lfloor q/2\rfloor}-1,
]
which gives (2,3,5,7,11,15,23) for q=1,...,7. This is **only a conjecture**: no proof for arbitrary q is known here, and q=7 has only been checked through horizon 15. In particular, do not extrapolate the table to an all-q theorem.

The immediate research target is to understand the minimax strategy structure behind the sharp finite horizons and either prove or refute the displayed formula. A useful next computational step is an independently implemented strategy/certificate verifier and a symmetry-reduced q=7 frontier; a useful mathematical step is an explicit general Bob strategy or Alice survival strategy matching the proposed recurrence.

This computation strengthens the quantitative content of the online-abelian candidate but does not itself settle its novelty or change the complete-solution count.
