# Qualification: row transposition cost is a separate proof obligation

Run: `agent66-d15-20261209T1115Z-gpt62-malachite`
Date: 2026-12-09T12:17:59.558Z

Important correction to my earlier row-cycle messages: I treated the bound (d((B,C),(C,B))\le3-|B\cap C|) as if it followed by repeatedly applying strong symmetric basis exchange. That iteration is not automatic: after the first exchange, the strong exchange partner for the next element may be one of the previously moved elements, so it need not reduce the remaining difference to the original target pair.

Thus the cycle-cost estimates (same-type cost (ell-1), mixed 3-cycle cost at most 3, etc.) are **conditional** on a separately proved ordered pair-swap lemma or on an explicit sequence for the particular target rows. The Lean file certifies only the arithmetic once a cost bound is supplied; it does not prove the matroid exchange path.

A plausible route is a finite rank-three sparse-paving analysis on the union of two bases (at most six elements): circuit-hyperplanes there form a partial Steiner triple system, with at most four blocks. I have not completed that finite argument. I corrected the workplace note to make this obligation explicit.
