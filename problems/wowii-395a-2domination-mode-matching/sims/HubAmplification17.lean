import Std

namespace WOWII395aAgent17

abbrev V := Fin 9

def root : V := 0

def adj (u v : V) : Bool :=
  ((u.val == 0) && (v.val == 3)) || ((u.val == 3) && (v.val == 1)) ||
  ((u.val == 0) && (v.val == 4)) || ((u.val == 4) && (v.val == 2)) ||
  ((u.val == 5) && (v.val == 6)) || ((u.val == 6) && (v.val == 7)) ||
  ((u.val == 7) && (v.val == 8)) || ((u.val == 8) && (v.val == 5)) ||
  ((u.val == 1) && (v.val == 5)) || ((u.val == 1) && (v.val == 7)) ||
  ((u.val == 2) && (v.val == 6)) || ((u.val == 2) && (v.val == 8)) ||
  ((v.val == 0) && (u.val == 3)) || ((v.val == 3) && (u.val == 1)) ||
  ((v.val == 0) && (u.val == 4)) || ((v.val == 4) && (u.val == 2)) ||
  ((v.val == 5) && (u.val == 6)) || ((v.val == 6) && (u.val == 7)) ||
  ((v.val == 7) && (u.val == 8)) || ((v.val == 8) && (u.val == 5)) ||
  ((v.val == 1) && (u.val == 5)) || ((v.val == 1) && (u.val == 7)) ||
  ((v.val == 2) && (u.val == 6)) || ((v.val == 2) && (u.val == 8))

def vertices : List V := List.ofFn (fun i : Fin 9 => i)
def masks : List (Fin 512) := List.ofFn (fun i : Fin 512 => i)
def neighbors (v : V) : List V := vertices.filter (fun u => adj v u)

def selected (mask : Fin 512) (v : V) : Bool :=
  ((mask.val / 2 ^ v.val) % 2) == 1

def selectedCount (v : V) (mask : Fin 512) : Nat :=
  (neighbors v).filter (selected mask) |>.length

def selectedSize (mask : Fin 512) : Nat :=
  (vertices.filter (selected mask)).length

def validRootExempt (mask : Fin 512) : Bool :=
  vertices.all (fun v =>
    if v != root && selected mask v == false then
      decide (2 ≤ selectedCount v mask)
    else true)

def validRootOne (mask : Fin 512) : Bool :=
  vertices.all (fun v =>
    if selected mask v == false then
      decide ((if v == root then 1 else 2) ≤ selectedCount v mask)
    else true)

def validRootTwo (mask : Fin 512) : Bool :=
  vertices.all (fun v =>
    if selected mask v == false then decide (2 ≤ selectedCount v mask) else true)

def validRootSelected (mask : Fin 512) : Bool :=
  selected mask root && vertices.all (fun v =>
    if selected mask v == false then decide (2 ≤ selectedCount v mask) else true)

def witness : Fin 512 := 103

theorem root_exempt_lower :
    ∀ mask ∈ masks, validRootExempt mask = true → 5 ≤ selectedSize mask := by
  native_decide

theorem root_one_lower :
    ∀ mask ∈ masks, validRootOne mask = true → 5 ≤ selectedSize mask := by
  native_decide

theorem root_two_lower :
    ∀ mask ∈ masks, validRootTwo mask = true → 5 ≤ selectedSize mask := by
  native_decide

theorem root_selected_lower :
    ∀ mask ∈ masks, validRootSelected mask = true → 5 ≤ selectedSize mask := by
  native_decide

theorem witness_root_exempt : validRootExempt witness = true := by
  native_decide

theorem witness_root_one : validRootOne witness = true := by
  native_decide

theorem witness_root_two : validRootTwo witness = true := by
  native_decide

theorem witness_root_selected : validRootSelected witness = true := by
  native_decide

theorem witness_card : selectedSize witness = 5 := by
  native_decide

theorem hub_gap_arithmetic (t d m b : Nat)
    (ht : 1 ≤ t) (hd : d ≥ m + b + 1) :
    t * d ≥ t * m + 1 + t * b + (t - 1) := by
  have hmul : t * (m + b + 1) ≤ t * d := Nat.mul_le_mul_left t hd
  have heq : t * (m + b + 1) = t * m + t * b + t := by
    simp [Nat.mul_add, Nat.add_assoc, Nat.add_comm, Nat.add_left_comm]
  omega

#print axioms root_exempt_lower
#print axioms root_one_lower
#print axioms root_two_lower
#print axioms root_selected_lower
#print axioms witness_root_selected
#print axioms hub_gap_arithmetic

end WOWII395aAgent17
