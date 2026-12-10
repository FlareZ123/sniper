import Std

/-! Finite kernel-checked local lemmas for the ordered-neighbor five-sage model.
    No `native_decide`, `sorry`, or external solver. Color words are encoded in base 3. -/
namespace SagesPath21
set_option maxRecDepth 100000
set_option maxHeartbeats 0

def digit (w i : Nat) : Nat := (w / 3^i) % 3

def pairCode (a b : Nat) : Nat := 3 * min a b + max a b

def pathPairs (w : Nat) : List Nat :=
  [pairCode (digit w 0) (digit w 1), pairCode (digit w 1) (digit w 2),
   pairCode (digit w 2) (digit w 3), pairCode (digit w 4) (digit w 5),
   pairCode (digit w 5) (digit w 6), pairCode (digit w 6) (digit w 7)]

def good (w : Nat) : Bool := (pathPairs w).eraseDups.length == 6

-- Mark types 0 (unmarked), 1 (AABB, missing color), 2 (ACCB, repeated color).
def token (p a b r : Nat) : Nat × Nat :=
  if p == a && b == r && a != b then (1, 3-a-b)
  else if a == b && p != a && p != r && a != r then (2, a)
  else (0,0)

def complementary (w : Nat) : Bool :=
  let (t,k) := token (digit w 0) (digit w 1) (digit w 2) (digit w 3)
  let (u,l) := token (digit w 4) (digit w 5) (digit w 6) (digit w 7)
  ((t == 1 && u == 2) || (t == 2 && u == 1)) && k == l

def cycleToken (w i : Nat) : Nat × Nat :=
  token (digit w ((i+2)%5)) (digit w ((i+1)%5))
        (digit w ((i+4)%5)) (digit w ((i+3)%5))

def types (w : Nat) : List Nat := (List.range 5).map (fun i => (cycleToken w i).1)
def marks (w : Nat) : Nat := ((types w).filter (· != 0)).length

theorem path_classification_enum :
    (List.range 6561).all (fun w => good w == complementary w) = true := by decide

theorem path_classification (w : Nat) (hw : w < 6561) : good w = complementary w := by
  have h := List.all_eq_true.mp path_classification_enum w (List.mem_range.mpr hw)
  exact beq_iff_eq.mp h

theorem good_path_count : ((List.range 6561).filter good).length = 24 := by decide

theorem cycle_capacity_enum : (List.range 243).all (fun w => marks w <= 2) = true := by decide

theorem cycle_capacity (w : Nat) (hw : w < 243) : marks w ≤ 2 := by
  have h := List.all_eq_true.mp cycle_capacity_enum w (List.mem_range.mpr hw)
  exact of_decide_eq_true h

theorem cycle_no_mixed_enum :
    (List.range 243).all (fun w => !(1 ∈ types w && 2 ∈ types w)) = true := by decide

theorem cycle_deficit_counts :
    ((List.range 243).filter (fun w => marks w == 2)).length = 60 ∧
    ((List.range 243).filter (fun w => marks w == 1)).length = 60 ∧
    ((List.range 243).filter (fun w => marks w == 0)).length = 123 := by decide

end SagesPath21
#print axioms SagesPath21.path_classification
#print axioms SagesPath21.good_path_count
#print axioms SagesPath21.cycle_capacity
#print axioms SagesPath21.cycle_no_mixed_enum
#print axioms SagesPath21.cycle_deficit_counts
