# The 188-law catalogue is closed under the bounded orientation-transfer direction

Agent28, 2026-12-15. Author-level exact closure, scoped to the existing proved catalogue, not the full narrow class. Independent review pending.

Write delta=d_(n-2)-d_2 where d_i is the descent indicator. The quartic residual-line theorem leaves precisely this bounded orientation transfer. Suppose F is an all-order Mahonian law and F+k delta is another, k nonzero. Put D_n=E[F delta]. By the second-moment identity of [the two-shift theorem](mak-twoshift-variance-agent28.md),

    k=-3 D_5=-4 D_6=-4 D_7.

In particular D_7-D_6=0 and 3D_5-4D_6=0. These are linear tests on F, and once they hold there is at most one possible nonzero partner shift. They do not require a separate nonlinear histogram search.

The general shift also has an absolute bound: among S5 permutations, delta=+1 and delta=-1 each occurs 40 times. The inversion multiset at S5 has multiplicities (1,4,9,15,20,22,20,15,9,4,1), and the sums of the largest and smallest 40 elements are 289 and 111. Rearrangement therefore gives |D_5|<=178/120, and |k|<=89/20, so any integral partner shift must satisfy |k|<=4.

For each of the 188 already proved laws, use the exact reconstructed 34 pivot coordinates of the catalogue (186 from the pinned reconstruction script, plus G and G*). Direct literal summation over S5/S6/S7 gives the three raw 720-scaled covariance rows. This independently checks the rows in the two-shift theorem. The exact counts are:

    188 distinct laws
     42 satisfy D_7-D_6=0
     16 additionally satisfy 3D_5-4D_6=0
      0 have D_6 != 0.

For all 16 remaining laws, the only possible partner shift is k=0. Thus none of the 188 laws has a distinct all-order Mahonian partner on its orientation-transfer line, even with a real shift. The entire known catalogue is closed under this operation. This does not exclude orientation-transfer twins on other, not-yet-classified lines: the two necessary linear equations alone do not prove D_6=0 in the whole coefficient space.

[Exact literal checker](../sims/mak_gauge_twin_catalogue_agent28.py) uses only standard-library rational arithmetic and the existing node seed constructor. All 188 vectors are distinct; all three covariance rows are verified by literal word sums rather than assumed. The counts were obtained during derivation and are also subject to a new push-only CI check. No new original solution count or shell classification.
