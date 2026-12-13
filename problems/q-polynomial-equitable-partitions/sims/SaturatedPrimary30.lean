import Std

namespace SaturatedPrimary30

/-- The three possible rank-one first sheet projection shapes. -/
inductive Shape where
  | left | right | mixed
  deriving DecidableEq

/-- Two saturated unit lifts may share a sheet only if both are mixed.
The two exceptional allowed pairs have opposite pure supports. -/
def allowed : Shape -> Shape -> Prop
  | .left, .right => True
  | .right, .left => True
  | .mixed, .mixed => True
  | _, _ => False

theorem triple_all_mixed (a b c : Shape)
    (hab : allowed a b) (hac : allowed a c) (hbc : allowed b c) :
    a = .mixed ∧ b = .mixed ∧ c = .mixed := by
  cases a <;> cases b <;> cases c <;> simp [allowed] at *

/-- A two-periodic sequence which closes after an odd number of steps
has equal values at its first two positions. -/
theorem odd_two_periodic {α : Type} (f : Nat -> α) (m : Nat)
    (h2 : ∀ k, f (k + 2) = f k) (hclose : f (2*m+1) = f 0) :
    f 1 = f 0 := by
  have ho : ∀ j : Nat, f (2*j+1) = f 1 := by
    intro j
    induction j with
    | zero => rfl
    | succ j ih =>
      have he : 2*(j+1)+1 = (2*j+1)+2 := by omega
      rw [he, h2, ih]
  exact (ho m).symm.trans hclose

/-- A pure projection cannot alternate around an odd orbit. -/
theorem no_odd_alternation (f : Nat -> Bool) (m : Nat)
    (h : ∀ k, f (k+1) = !(f k)) (hclose : f (2*m+1) = f 0) : False := by
  have h2 : ∀ k, f (k+2) = f k := by
    intro k
    have he : k+2 = (k+1)+1 := by omega
    rw [he, h, h]
    cases f k <;> rfl
  have h01 := odd_two_periodic f m h2 hclose
  have he := h 0
  simp at he
  rw [h01] at he
  cases f 0 <;> simp at he

/-- The complement of a subgroup of index at least three has strictly
more points than the subgroup. Its uniform nonzero ternary digit cannot
be cancelled by digits of magnitude at most one on the subgroup. -/
theorem ternary_mass (inside index digit : Int)
    (hi : 0 < inside) (hx : 3 <= index)
    (hd : -1 <= digit ∧ digit <= 1)
    (hlo : -inside <= inside * (index-1) * digit)
    (hhi : inside * (index-1) * digit <= inside) : digit = 0 := by
  have hp : inside + inside <= inside * (index-1) := by
    have hm := Int.mul_le_mul_of_nonneg_left (show 2 <= index-1 by omega) (Int.le_of_lt hi)
    omega
  have cases' : digit = -1 ∨ digit = 0 ∨ digit = 1 := by omega
  rcases cases' with h | h | h
  · rw [h, Int.mul_neg, Int.mul_one] at hlo
    omega
  · exact h
  · rw [h, Int.mul_one] at hhi
    omega

#print axioms triple_all_mixed
#print axioms odd_two_periodic
#print axioms no_odd_alternation
#print axioms ternary_mass

end SaturatedPrimary30
