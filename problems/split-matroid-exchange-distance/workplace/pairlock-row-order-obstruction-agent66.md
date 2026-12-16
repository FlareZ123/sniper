# Pair-lock overlap: row-order obstruction

**Status:** verified logical gap in the proposed (W\le 3k-4) inference; the unindexed overlap count itself appears repairable.

## Setup

Agent 32's pair-lock analysis considers a side with source rows of types
[
A_p=\{a,b,p\},\qquad A_q=\{a,b,q\},\qquad
H=\{p,q,z\},\qquad D=\{b,u,v\},
]
where the (a)-rows are of type (A_p) or (A_q), every (b)-free source row is of type (H), and remaining (b)-rows are of type (D). Let (m_p,m_q) count the two (a)-row types. The target side has at least (m_p+1) rows of type (B_p=\{b,p,t\}) and at least (m_q+1) of type (B_q=\{b,q,t\}).

## Singleton overlap count

The singleton case (m_p=1,m_q=0) is not itself an obstruction to finding two disjoint *unindexed* source-target pairs with overlap at least two. There are at least two target rows (T_1=\{b,p,t_1\}), (T_2=\{b,p,t_2\}). The target multiplicity of (a) is (m_p+m_q-1=0), and (t_i\ne q) because (\{b,p,q\}) is forbidden. Hence (t_i\notin\{a,b,p,q\}), so each (t_i) occurs in a source (H)- or (D)-row. If the chosen source rows for (t_1,t_2) are distinct, they give the two pairs. If both fillers occur in the same (D)-row, pair that row with one target row and pair (A_p) with the other; the intersections are respectively ({b,t_i\}) and ({b,p\}). If a filler is repeated, its two source occurrences are in distinct rows and can be used separately. The case (m_p=0,m_q=1) is symmetric. When (m_p+m_q=2), use two (B_p)-rows if (m_p>0) (or two (B_q)-rows otherwise); the second row can be paired with (A_q) when its filler is (a), and otherwise with an (H/D)-row containing its filler.

Thus the pigeonhole/overlap statement can be made rigorous as a statement about a *matching between the two row multisets*.

## Why this does not yet bound the ordered exchange distance

The project problem defines basis sequences as ordered tuples. The (d\le W) theorem uses
[
W(X,Y)=\sum_{i=1}^k |X_i\setminus Y_i|,
]
with the same row index (i) on both sides. A matching that pairs (X_i) with (Y_j) for (j\ne i) changes the endpoint ordering. It does not give a bound for (d(X,Y)) unless that relative row permutation is either shown to be free in the problem's metric (it is not, under the current ordered-tuple definition) or explicitly realized and charged.

A direct counterexample to the inference is the rank-three uniform matroid (U_{3,6}):
[
X=(\{1,2,3\},\{4,5,6\}),\qquad
Y=(\{4,5,6\},\{1,2,3\}).
]
Cross-pairing gives mismatch sum (0), but the ordered exchange distance is (3): each of the three elements must be exchanged between the two row positions. Therefore arbitrary row pairing cannot be substituted into the indexed (d\le W) bound.

## What would repair the argument

One needs either:

1. an index-preserving proof that the two overlap pairs occur at their original row positions; or
2. a specific permutation from the original target order to the overlap-matched order, together with a symmetric-exchange implementation and its cost.

The fact that two selected target rows can both be (B_p)-type (or both (B_q)-type) is useful: they share two labels, so swapping just those two target rows is one symmetric exchange. But this only pays for a single transposition of those exact two positions. The aggregate count argument does not currently show that the required matching differs from the original row order by only that transposition.

**Conclusion:** retain the singleton overlap lemma as a combinatorial observation, but do not claim (W\le3k-4) for the ordered tuple from it. The missing obligation is row-index alignment / permutation cost, not the two-step preparation lemma.
