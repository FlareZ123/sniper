import Std

namespace GTWeightOneAgent12

-- A packed runner contains every integer level <= top. A runner of
-- weight one has a hole at top, and its bead is one level lower (top+1).
def occ (top : Int) (defect : Bool) (z : Int) : Prop :=
  if defect then z < top ∨ z = top + 1 else z ≤ top

def movable (s t : Int) (u v : Bool) (z : Int) : Prop :=
  occ s u z ∧ ¬ occ t v z

def srcAfter (s : Int) (u : Bool) (z x : Int) : Prop :=
  occ s u x ∧ x ≠ z

def dstAfter (t : Int) (v : Bool) (z x : Int) : Prop :=
  occ t v x ∨ x = z

-- Weight 0 -> 0: a unique bead at t+1.
theorem packed_same_weight (t z x : Int) :
    (movable (t+1) t false false z ↔ z=t+1) ∧
    (srcAfter (t+1) false (t+1) x ↔ occ t false x) ∧
    (dstAfter t false (t+1) x ↔ occ (t+1) false x) := by
  simp [movable, srcAfter, dstAfter, occ]
  omega

-- Weight 0 -> 1: the two moves put the defect on distinct runners.
theorem packed_two_moves (t z : Int) :
    movable (t+2) t false false z ↔ z=t+1 ∨ z=t+2 := by
  simp [movable, occ]
  omega

theorem entry_lower (t x : Int) :
    (srcAfter (t+2) false (t+1) x ↔ occ (t+1) true x) ∧
    (dstAfter t false (t+1) x ↔ occ (t+1) false x) := by
  simp [srcAfter, dstAfter, occ]
  omega

theorem entry_upper (t x : Int) :
    (srcAfter (t+2) false (t+2) x ↔ occ (t+1) false x) ∧
    (dstAfter t false (t+2) x ↔ occ (t+1) true x) := by
  simp [srcAfter, dstAfter, occ]
  omega

-- Weight 1 -> 1: the defect moves to the other runner, if it is local.
theorem transport_source (t z x : Int) :
    (movable (t+1) t true false z ↔ z=t+2) ∧
    (srcAfter (t+1) true (t+2) x ↔ occ t false x) ∧
    (dstAfter t false (t+2) x ↔ occ (t+1) true x) := by
  simp [movable, srcAfter, dstAfter, occ]
  omega

theorem transport_target (t z x : Int) :
    (movable (t+1) t false true z ↔ z=t) ∧
    (srcAfter (t+1) false t x ↔ occ t true x) ∧
    (dstAfter t true t x ↔ occ (t+1) false x) := by
  simp [movable, srcAfter, dstAfter, occ]
  omega

-- Weight 1 -> 0: both local defects can be removed, and no other one can.
theorem exit_source (t z x : Int) :
    (movable t t true false z ↔ z=t+1) ∧
    (srcAfter t true (t+1) x ↔ occ (t-1) false x) ∧
    (dstAfter t false (t+1) x ↔ occ (t+1) false x) := by
  simp [movable, srcAfter, dstAfter, occ]
  omega

theorem exit_target (t z x : Int) :
    (movable t t false true z ↔ z=t) ∧
    (srcAfter t false t x ↔ occ (t-1) false x) ∧
    (dstAfter t true t x ↔ occ (t+1) false x) := by
  simp [movable, srcAfter, dstAfter, occ]
  omega

theorem exit_outside (t z : Int) : ¬ movable t t false false z := by
  simp [movable, occ]

-- If the weight is restricted to 0 and 1, the runner difference is forced.
theorem weight_cases (w w' d : Int) (hw : 0 ≤ w ∧ w ≤ 1)
    (hw' : 0 ≤ w' ∧ w' ≤ 1) (h : w' = w+d-1) :
    (w=0 ∧ w'=0 ∧ d=1) ∨ (w=0 ∧ w'=1 ∧ d=2) ∨
    (w=1 ∧ w'=1 ∧ d=1) ∨ (w=1 ∧ w'=0 ∧ d=0) := by omega

#print axioms packed_same_weight
#print axioms packed_two_moves
#print axioms entry_lower
#print axioms entry_upper
#print axioms transport_source
#print axioms transport_target
#print axioms exit_source
#print axioms exit_target
#print axioms exit_outside
#print axioms weight_cases

end GTWeightOneAgent12
