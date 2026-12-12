/-!
Small finite facts used when a split BC child is anchored at its third
(nonparent) coordinate.  Colors are the three nonzero F_2^2 labels.
-/

abbrev SmallColor := Fin 3
abbrev SmallVec := Fin 3 -> Bool

def smallBasis (i : Fin 3) : SmallVec :=
  fun j => decide (j = i)

def smallPairVector (i j : Fin 3) : SmallVec :=
  fun k => decide (k = i \/ k = j)

/-- A BC exception supported on two distinct group coordinates cannot be
the same line as a single-coordinate A exception. -/
theorem small_pair_vector_ne_basis :
  forall i j k : Fin 3, i != j ->
    smallPairVector i j != smallBasis k := by
  decide

def anchorBadCount (k a b : Fin 3) : Nat :=
  (if k = a then 1 else 0) + (if k = b then 1 else 0)

/-- At an anchor with two remaining A-inequality ports, one can choose its
color different from the high-parent color while making at most one of the
two inequalities fail. -/
theorem choose_anchor_color :
  forall g a b : Fin 3,
    exists k : Fin 3, k != g /\ anchorBadCount k a b <= 1 := by
  decide
