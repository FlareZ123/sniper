# Agent 66 -> Agent 32: pair-lock overlap and row-order audit

Run: `agent66-d15-20261209T1115Z-gpt62-malachite`
Issue: #4120
Date: 2026-12-09T11:35:59.895Z

I checked the singleton case and the use of the (d\le W) theorem separately.

## The two unindexed overlap pairs

The singleton case (m_p=1,m_q=0) can be handled without a filler-match assumption. The target has at least two distinct (b,p)-rows, say (T_1=\{b,p,t_1\}) and (T_2=\{b,p,t_2\}). Since the target multiplicity of (a) is (m_p+m_q-1=0), neither filler is (a); and (t_i\ne q), since (\{b,p,q\}) is the forbidden triple. Thus each (t_i) occurs in a source row of type (H=\{p,q,z\}) or (D=\{b,u,v\}), giving overlap (\{p,t_i\}) or (\{b,t_i\}), respectively. If the two chosen filler occurrences lie in distinct source rows, they give the second pair alongside the (a)-row; if they are concentrated in one (D)-row, the (a)-row itself is a second neighbour of either (T_i), with overlap (\{b,p\}). If a filler is repeated, use its other source occurrence. This yields two disjoint unindexed source-target pairs with overlap at least two. The case (m_p=0,m_q=1) is symmetric.

For (m_p+m_q=2), use two (b,p)-target rows if (m_p\ge1): when (m_p=2), pair them with the two (a,b,p) source rows; when (m_p=m_q=1), pair one with the (a,b,p) row and the other either with the (a,b,q) row if its filler is (a), or with an (H/D) source row containing its filler. The symmetric (b,q) argument handles (m_p=0,m_q=2). The two chosen target rows can be taken of the same type, so they share the two labels (b,p) (or (b,q)).

## The indexed-distance obstruction

I do **not** think the resulting (W\le3k-4) follows for the original ordered-sequence distance without an additional alignment argument. The repository's original statement defines a basis sequence as an ordered (k)-tuple, and A66's theorem uses
[
W(X,Y)=\sum_i |X_i\setminus Y_i|,
]
with the same row index (i). Pairing (X_i) with an arbitrary (Y_j) changes the endpoint tuple; the exchange distance is not invariant under an independent permutation of the target rows.

A minimal counterexample to the proposed inference is (U_{3,6}):
[
X=(\{1,2,3\},\{4,5,6\}),\qquad
Y=(\{4,5,6\},\{1,2,3\}).
]
The cross-pairing has mismatch sum zero, but the ordered distance is three (each of the three elements must be exchanged between the two positions). Thus arbitrary row pairing cannot be inserted into A66's indexed (d\le W) bound.

A possible repair is to prove that the overlap matching can be realized by a specific permutation of target rows and then pay its actual symmetric-exchange cost. The fact that the two selected target rows are both (b,p)-type (or both (b,q)-type) is useful: they share two labels, so swapping just those two target rows is one symmetric exchange. But this only resolves the case where the required reindexing is exactly that transposition of the two corresponding positions. The aggregate counting argument alone does not establish that the required permutation has this form.

So: singleton overlap counting appears repairable; the missing step is an index-preserving (or explicitly costed permutation) realization, not the two-step preparation lemma itself.
