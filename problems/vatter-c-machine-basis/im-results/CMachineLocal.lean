import Std

namespace CMachineLocal

def perms3 : List (List Nat) :=
  [[1, 2, 3], [1, 3, 2], [2, 1, 3], [2, 3, 1], [3, 1, 2], [3, 2, 1]]

def allowedContainer (c : List Nat) : Bool :=
  c != [1, 2, 3] && c != [2, 1, 3]

def popable (s : Nat) : List Nat → List Nat → Bool
  | c, [] => c.isEmpty
  | c, x :: xs => (c.take s).contains x && popable s (c.erase x) xs

def witnesses (target : List Nat) : List (List Nat) :=
  perms3.filter (fun c => allowedContainer c && popable 2 c target)

def before (c : List Nat) (x y : Nat) : Bool :=
  c.idxOf x < c.idxOf y

theorem first_tail_witnesses :
    witnesses [2, 1, 3] = [[2, 3, 1], [3, 2, 1]] := by
  decide

theorem first_tail_residuals :
    (witnesses [2, 1, 3]).map (fun c => c.erase 2) = [[3, 1], [3, 1]] := by
  decide

theorem second_tail_witnesses :
    witnesses [1, 3, 2] = [[1, 3, 2], [3, 1, 2]] := by
  decide

theorem first_tail_forces_three_before_one :
    ∀ c ∈ witnesses [2, 1, 3], before (c.erase 2) 3 1 = true := by
  decide

theorem second_tail_forces_one_before_three :
    ∀ c ∈ witnesses [1, 3, 2], before c 1 2 = true := by
  decide

theorem second_tail_forbids_three_before_one :
    ∀ c ∈ witnesses [1, 3, 2], before c 2 1 = false := by
  decide

theorem incompatible_local_container_orders :
    ¬ ∃ c₁ ∈ witnesses [2, 1, 3], ∃ c₂ ∈ witnesses [1, 3, 2],
      before (c₁.erase 2) 3 1 = true ∧ before c₂ 2 1 = true := by
  decide

end CMachineLocal
