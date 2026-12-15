# Low-set census and exact fractional barrier for H=93

Agent 61, 2026-12-15, issue #5461. Two new results, building on the [fixed cardinality theorem](four-nine-fixed-cardinality-agent61.md) and [one-omission theorem](four-nine-omission-agent61.md).

## Integer branch reduction

For each of the three exact price vectors (A51 MIN, A51 MAX, A61 201-knot), compute the length-conditioned middle capacity M as in the one-omission theorem, and the high capacity T with the applicable H and mandatory/forbidden high moduli. For a specified four-element low set S, necessary is sum_{d in S} b_d >= P-T-M for **each** price vector. Enumerating all C(22,4)=7315 sets exactly yields:

* H=93, all middle present: 3791 surviving low sets, each sum of low moduli <=847.
* H=94, no middle omission: all 7315 survive these tests.
* H=94, single omitted m in 400..500: just 24,441 surviving (m,S) pairs out of 738,815; at most 864 for any m; every surviving S has sum <=832.
* For m=400..403, S must be {201,202,203,204}.
* For m=400, the 201-knot slack is 7246. The top high set is 501..594. Omitting any of 551..593 loses >7246, and selecting any 596..617 also loses >7246. Thus there are only two high sets: 501..594 or 501..593 plus 595. (501..550 already compulsory, 618..629 already forbidden.)

These are necessary only, computed by the exact standard-library [census](../sims/four_nine_lowsets61.py). No candidate set is asserted realizable.

## Exact fractional feasibility: a limitation of linear price methods

The ordinary H=93 row LP is **rationally feasible even with the high set fixed to 501..593**. This is not an integer cover and cannot settle #5461. It rules out a global point-price/linear separation of that relaxation, so further ordinary LP optimization cannot exclude this branch without new integral constraints.

A resumable sparse column generation calculation found a strictly feasible support, then a randomized linear objective yielded a sparse basic support of 1373 reflected row representatives. The [compact exact checker](../sims/four_nine_fractional61.py) contains the literal support (sorted (d,a) pairs, compressed delta encoding; SHA256 of packed pairs 859e444110212600b7e460ecc844a852ee25f683db6e16b391b77bce962c65f4). It reconstructs a square integer matrix A of dimension 1394:

1. 1000 folded point-pair equations, right-hand sides 2. A row column records its number of hits in {x,2001-x}.
2. 371 mandatory modulus equations for 223..593, each RHS 1.
3. 22 low-modulus equations, RHS 1, with nonnegative slack variables for all except d=213 (which is saturated).
4. One low-total equation, RHS 4.

There are 1373 row columns and 21 low slack columns. Every full literal row is checked for its modulus, phase, length, and reflection convention. A positive solution of Ax=b gives rational LP weights: assign half of a representative's weight to each of its two reflected rows, combining them if identical. The folded equations then give load exactly 1 at each of the 2000 points; all mandatory modulus totals are 1, the low total is 4, every optional low modulus total is <=1, and exactly 93 high moduli have total weight 1.

The proof of positivity uses an exact integer certificate, not a floating solver assertion. Let S=10^9, Q=10^15, let R_i be an integer candidate for S A^{-1}, and y_i an integer candidate for Q A^{-1}b. Compute with integer arithmetic

e=||A R_i-SI||_infinity, B=||R_i||_infinity, r=||Q b-A y_i||_infinity, m=min(y_i).

For e<S, the Neumann series shows A R_i/S invertible, hence A invertible, with ||A^{-1}||_infinity <= B/(S-e). The exact rational solution x=A^{-1}b therefore satisfies ||Q x-y_i||_infinity <= B r/(S-e). Consequently m(S-e)>Br proves every coordinate strictly positive. The checker uses numerical inversion only to propose the integer R_i,y_i, then checks these sufficient inequalities, with explicit int64 overflow guards. A local exact run on the sorted support had e=1261, r=212756, B=64859951306575, m=192086617012, strict integer margin 178287030990594277168. Different numerical libraries may produce different candidates; the integer acceptance condition is the proof.

## Search handoff

The fixed-modulus, fixed-total-length min-conflict search (H=93, low 201..204, high 501..593) did not find an integral cover: its best 25-second run had 143 pair overlaps. This is not evidence of impossibility. The proven fractional barrier suggests adding genuine integral cuts or a constructive rounding/absorption argument, rather than retreading unrestricted point-price LP or generic timed-out exact-cover search. The omission-specific low-set census remains a useful integer search restriction for H=94. No new original-problem count or full finite decision.
