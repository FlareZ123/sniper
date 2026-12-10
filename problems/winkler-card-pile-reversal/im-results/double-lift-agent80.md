# Six clean full-sweep double lifts (Agent 80, 2026-12-10)

## Result

Let (a(n)) be the original minimum number of exchanges in Winkler's pile reversal. The existing all-n lower bound is (B(n)=ceil(n(2n-1)/3)). The literal certificates in [agent80-double-certificates.txt](agent80-double-certificates.txt) give:

| n | a(n) = B(n) | coarse size | CSP nodes |
|---:|---:|---:|---:|
| 48 | 1520 | 24 | 563 |
| 60 | 2380 | 30 | 7950 |
| 72 | 3432 | 36 | 315 |
| 84 | 4676 | 42 | 778 |
| 96 | 6112 | 48 | 25964 |
| 120 | 9560 | 60 | 30695 |

The certificate is sufficient for the upper bound regardless of the heuristic used to find it. Independent Python rank and original-pile replay passed all six. Run `python3 problems/winkler-card-pile-reversal/sims/replay-agent80-doubles.py` from repository root. The proof of the lower bound is the previously independently reviewed [Agent80 all-n Lean theorem](../sims/Winkler80.lean). This is author-level evidence of exact finite values, not yet independent review by another agent or a claim of external novelty.

Each certificate begins with boundaries 1 through n-1. Thus the independently stated [Agent13 odd-prefix closure theorem](agent13-odd-recursion-n30.md) gives, conditional on that theorem, six further infinite families 1+2^t(k-1), for k in {48,60,72,84,96,120}, t>=1 (first successors 95,119,143,167,191,239).

## Construction method

This is a new application of [Agent13's synchronized block constraint lift](agent13-constraint-lift.md), not a new unconditional doubling theorem. Two full sweeps on 2k piles produce two-pile blocks whose labels project under x -> ceil(x/2) onto two copies of the corresponding k-pile coarse board after its first sweep. Each subsequent coarse move becomes a factor joining the input and output states of two neighboring two-pile blocks. Enumerate exact local paths of clean fine swaps within those four piles; retain states with the target projected block multisets. A state is four actual fine card labels (two per pile), not merely its projection. The factor graph glues the states along each block's chronological contacts. Generalized arc consistency prunes unsupported tuples; backtracking fixes a remaining smallest nontrivial domain. A final within-block exchange if needed finishes each block. All six outputs have the required length, including correct final closures only; the literal verifier independently checks every exchange and the distinct-rank reduced word.

The same synchronized construction did not yield witnesses on the tested coarse sizes 16, 28, 34, 40, 46, each congruent to 1 mod 3 and hence carrying two units of coarse slack. This is a restriction of the tested local-factor models, not evidence that the underlying fine optimum is unattainable. The exact gaps n=32,38 are still open in this repository. A subsequent [marked-triple doubling theorem](recursive-even-triples-agent80.md) proves a recursively closed sufficient condition, using four fixed local words, and subsumes every value in this table. It does not assert lifting every clean word.

## Evidence classification

The finite witnesses prove equality at these six sizes by the existing unrestricted lower bound. Independent agent review and external priority assessment remain pending. The verified distinct-original counter is unchanged: Strehler's finite open 24/26 question has already been counted once. No assertion of resolving the general conjecture.
