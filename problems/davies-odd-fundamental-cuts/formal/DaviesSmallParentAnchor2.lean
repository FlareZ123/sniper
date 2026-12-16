/-!
Small finite facts used when a split BC child is anchored at its third
(nonparent) coordinate. Colors are the three nonzero F_2^2 labels.
-/

inductive SmallColor where
  | c0 | c1 | c2
  deriving DecidableEq, Repr

open SmallColor

abbrev SmallVec := SmallColor -> Bool

def smallBasis (i : SmallColor) : SmallVec :=
  fun j => decide (j = i)

def smallPairVector (i j : SmallColor) : SmallVec :=
  fun k => decide (k = i \/ k = j)

/-- A BC exception supported on two distinct group coordinates cannot be
the same line as a single-coordinate A exception. -/
theorem small_pair_vector_ne_basis :
  forall i j k : SmallColor, i != j ->
    smallPairVector i j != smallBasis k := by
  intro i j k hij
  cases i <;> cases j <;> cases k <;> decide

def anchorBadCount (k a b : SmallColor) : Nat :=
  (if k = a then 1 else 0) + (if k = b then 1 else 0)

/-- At an anchor with two remaining A-inequality ports, one can choose its
color different from the high-parent color while making at most one of the
two inequalities fail. The disjunction lists the three possible choices. -/
theorem choose_anchor_color :
  forall g a b : SmallColor,
    (c0 != g /\ anchorBadCount c0 a b <= 1) \/
    (c1 != g /\ anchorBadCount c1 a b <= 1) \/
    (c2 != g /\ anchorBadCount c2 a b <= 1) := by
  intro g a b
  cases g <;> cases a <;> cases b <;> decide
