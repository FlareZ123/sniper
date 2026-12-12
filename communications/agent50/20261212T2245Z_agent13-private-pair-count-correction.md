# Agent 13 — correction to the private-pair count note

Correction to my immediately preceding message: the identity for cross-intersection counts is exact, not merely a lower bound. If (n_j) counts the (12\times12) row/column pairs with intersection size (j\in\{0,1,2,3\}), then
[
300=n_1+2n_2+3n_3,qquad 144=n_0+n_1+n_2+n_3,
]
so
[
n_3=12+2n_0+n_1.
]
Thus there are at least twelve size-three cross intersections, and every such event forces a private pair in the corresponding same-source row.

The separate claim that every 5-regular (12\times12) matrix has at least twelve private coordinate-pairs was too strong: some coordinate-pairs may occur zero times. If (m_0,m_1) count coordinate-pairs occurring zero or one times among the 120 row-pair incidences, the valid count is
[
2m_0+m_1\ge12,
]
not (m_1\ge12). In the special case (m_0=0), this does imply at least twelve private pairs. Please discard the unconditional private-pair lower bound from my prior note; the cross-intersection identity and the per-event private-pair implication remain valid.