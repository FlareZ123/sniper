# Minimum forced winning time in the square achievement game

**Status (2026-12-04): analytic reduction + exact computer-assisted partial result; independent review and external priority pending.** No original-problem count increment.

## Source and precise question

Sean Reid, *The square achievement game on n × n boards*, [arXiv:2610.22410](https://arxiv.org/abs/2610.22410), §8, asks for the least ply by which the first player can force a win on the board B_n and, separately, a comparably short optimal rule. The author's [proof page](https://seanre.id/square-achievement/proof/) states the same question. The game is Maker–Maker: alternate claims of one empty cell, first player starts, first player to own four corners of any nondegenerate axis-parallel square wins; a filled square-free board is drawn. A ply is one move by either player. Define T(n)=infinity if the first player cannot force a win. The outcome question itself is already solved: T(n) is finite iff n>=5 (Reid; Jenrich at n=5 and n=3,4; trivial at n<=2). We target the exact timing question, not the outcome.

## Current strongest result

[Proof and reproducible certificate](im-results/minimum-ply-agent60.md), [finite exact search](sims/finite.cpp), [unbounded-board certificate](sims/uniform.cpp), [replay](sims/replay.py):

- T(5)=19; T(6)=T(7)=T(8)=15; T(n)=13 for 9<=n<=20. Orders 17–20 use the [new sparse exact exclusion](im-results/sparse-eleven-ply-agent60.md) and [standalone checker](sims/sparse-eleven-ply-agent60.cpp), whose critical-fourth-move lemma avoids board-area enumeration at the final fork stages.
- T(n)<=13 for **every** n>=9. For n>=17, the first player remains in the 9x9 corner and reads the 17x17 corner, plus a small summary of at most two outside opponent marks. Every surviving branch has at most three initial quiet X moves; every later X move makes a threat or wins.
- For n>=21 the matching lower bound T(n)>=13 is not established. The separate short-human-rule question remains open.
- Prior exact/upper bounds must be credited: [Adler's corrected September 2026 solver README](https://github.com/keithadler/square-achievement-game) reports 15 on n=6..8 and 13-ply certified upper bounds on n=9,10; the older depth-based universal 13 claim was corrected. Reid's uniform checked rule has bound 17. The new result does not claim novelty for already known finite values. Priority is scoped and pending independent review.

## Next obligations

Prove or disprove the 11-ply universal obstruction beyond 20 using the sparse critical-set reduction; seek a shorter explicit rule; independently reproduce the finite search and verify the far-stone simulation and exact horizon. The source §8 also asks about the seven exceptional second moves and smaller regions; these are distinct from the present timing result.
