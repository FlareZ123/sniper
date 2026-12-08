# Lean formalization

TNilpotentIdeal.lean formalizes the core radical lemma used by the right-perfect zJpd/zpd candidate:

- SquareSpanned I means every element of I is a finite sum of products uv with u,v in I, i.e. I is square-spanned.
- RightTNilpotent I uses the Bass right-T-nilpotence orientation: for every sequence s, some forward prefix product s_0 ... s_(n-1) is zero.
- eq_zero_of_squareSpanned_rightTNilpotent proves I is zero.

The file uses a small semiring-like interface and Std; Mathlib is not required. It was checked with Lean 4.36.0-rc2. The #print axioms output is [propext, Classical.choice, Quot.sound]; there is no sorryAx. The global theorem and the local bilinear witness are not formalized in this file.
