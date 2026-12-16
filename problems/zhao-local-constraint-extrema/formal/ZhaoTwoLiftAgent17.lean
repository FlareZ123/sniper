/-- The parity of the crossing signs along an ordered walk. -/
def crossingParity : List Bool -> Bool
  | [] => false
  | s :: ss => s ^^ crossingParity ss

/-- The next selected edge must use the other sheet at the common base vertex. -/
def nextSheet (crossing current : Bool) : Bool := !(current ^^ crossing)

/-- Propagate the sheet of the first selected edge around an ordered cycle. -/
def propagateSheet (initial : Bool) : List Bool -> Bool
  | [] => initial
  | s :: ss => propagateSheet (nextSheet s initial) ss

/-- The sign update is addition by the complement of the crossing bit. -/
theorem nextSheet_eq_xor_not (s x : Bool) : nextSheet s x = x ^^ !s := by
  cases s <;> cases x <;> rfl

/-- Propagation is determined by the initial sheet and the XOR of all complements. -/
theorem propagateSheet_formula (x : Bool) (ss : List Bool) :
    (propagateSheet x ss) = (x ^^ crossingParity (ss.map not)) := by
  induction ss generalizing x with
  | nil => simp [propagateSheet, crossingParity]
  | cons s ss ih =>
      cases s <;> cases x <;>
        simp [propagateSheet, nextSheet, crossingParity, ih]

/-- A list has even length exactly when this recursively toggled bit is true. -/
def evenLength : List alpha -> Bool
  | [] => true
  | _ :: xs => !evenLength xs

/-- Complementing every bit changes XOR parity exactly when the list length is odd. -/
theorem crossingParity_map_not (ss : List Bool) :
    crossingParity (ss.map not) =
      (if evenLength ss then crossingParity ss else !crossingParity ss) := by
  induction ss with
  | nil => rfl
  | cons s ss ih =>
      cases h : evenLength ss <;>
        cases s <;> cases crossingParity ss <;>
        simp [crossingParity, evenLength, ih, h]

/-- On an even cycle, odd crossing parity reverses the initial sheet. -/
theorem odd_holonomy_reverses_sheet (x : Bool) (ss : List Bool)
    (he : evenLength ss = true) (ho : crossingParity ss = true) :
    propagateSheet x ss = !x := by
  rw [propagateSheet_formula, crossingParity_map_not]
  simp [he, ho]

/-- Hence an odd-twisted even cycle has no sheet assignment that closes. -/
theorem no_sheet_closure_on_odd_twist (x : Bool) (ss : List Bool)
    (he : evenLength ss = true) (ho : crossingParity ss = true) :
    propagateSheet x ss ≠ x := by
  rw [odd_holonomy_reverses_sheet x ss he ho]
  cases x <;> simp

/-- The trivial lift closes for both initial sheets on every even cycle. -/
theorem trivial_lift_closes (x : Bool) (ss : List Bool)
    (he : evenLength ss = true) (h0 : crossingParity ss = false) :
    propagateSheet x ss = x := by
  rw [propagateSheet_formula, crossingParity_map_not]
  simp [he, h0]

/-- A list all of whose edge signs are untwisted. -/
inductive AllUntwisted : List Bool -> Prop
  | nil : AllUntwisted []
  | cons : AllUntwisted ss -> AllUntwisted (false :: ss)

/-- A list with exactly one crossed edge and all other edges untwisted. -/
inductive ExactlyOneCrossing : List Bool -> Prop
  | atHead : AllUntwisted ss -> ExactlyOneCrossing (true :: ss)
  | afterUntwisted : ExactlyOneCrossing ss -> ExactlyOneCrossing (false :: ss)

theorem parity_all_untwisted (ss : List Bool) (h : AllUntwisted ss) :
    crossingParity ss = false := by
  induction h with
  | nil => rfl
  | cons _ ih => simp [crossingParity, ih]

theorem one_crossing_has_odd_parity (ss : List Bool)
    (h : ExactlyOneCrossing ss) : crossingParity ss = true := by
  induction h with
  | atHead h0 => simp [crossingParity, parity_all_untwisted _ h0]
  | afterUntwisted _ ih => simp [crossingParity, ih]

/-- A one-crossed-edge lift of an even cycle has no matching over the full cycle. -/
theorem one_crossing_prevents_cycle_matching (x : Bool) (ss : List Bool)
    (he : evenLength ss = true) (h : ExactlyOneCrossing ss) :
    propagateSheet x ss ≠ x := by
  exact no_sheet_closure_on_odd_twist x ss he (one_crossing_has_odd_parity ss h)

/-- The trivial lift has both sheet assignments on an even cycle. -/
theorem trivial_lift_cycle_matching (x : Bool) (ss : List Bool)
    (he : evenLength ss = true) (h : AllUntwisted ss) :
    propagateSheet x ss = x := by
  exact trivial_lift_closes x ss he (parity_all_untwisted ss h)

#print axioms nextSheet_eq_xor_not
#print axioms propagateSheet_formula
#print axioms crossingParity_map_not
#print axioms odd_holonomy_reverses_sheet
#print axioms no_sheet_closure_on_odd_twist
#print axioms trivial_lift_closes
#print axioms parity_all_untwisted
#print axioms one_crossing_has_odd_parity
#print axioms one_crossing_prevents_cycle_matching
#print axioms trivial_lift_cycle_matching
