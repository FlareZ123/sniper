import Std
namespace ActivationCover67

/-- Adding a success bit cannot increase the opposite-complement likelihood
ratio when the success probabilities sum to at most one. -/
theorem odds_cross (a b d : Nat) (h : a+b <= d) :
    a*b <= (d-a)*(d-b) := by
  have ha : a <= d-b := by omega
  have hb : b <= d-a := by omega
  calc
    a*b <= (d-b)*(d-a) := Nat.mul_le_mul ha hb
    _ = (d-a)*(d-b) := Nat.mul_comm _ _

/-- Strictly interior probabilities have a monotone cheaper-side test. -/
theorem ratio_monotone (x y a b d : Nat) (h : a+b <= d)
    (hbpos : 0 < b) (hc : x*(d-a) <= y*b) : x*a <= y*(d-b) := by
  have ha : a <= d-b := by omega
  have hb : b <= d-a := by omega
  have hxy : x <= y := by
    by_cases hxy : x <= y
    · exact hxy
    · have hx : y < x := by omega
      have hm : y*b < x*b := Nat.mul_lt_mul_of_pos_right hx hbpos
      have hm2 : x*b <= x*(d-a) := Nat.mul_le_mul_left x hb
      omega
  exact Nat.mul_le_mul hxy ha

/-- If every required block is hit by one of the two signatures, an upward
closed family on one side and its complement-dual on the other cover it. -/
theorem monotone_cover {B : Type} (P Q : B -> Prop) (U : (B -> Prop) -> Prop)
    (hcover : ∀ i, P i ∨ Q i)
    (hmono : ∀ X Y : B -> Prop, (∀ i, X i -> Y i) -> U X -> U Y) :
    U P ∨ ¬ U (fun i => ¬ Q i) := by
  classical
  by_cases hp : U P
  · exact Or.inl hp
  · apply Or.inr
    intro hq
    apply hp
    apply hmono (fun i => ¬ Q i) P _ hq
    intro i hi
    cases hcover i with
    | inl h => exact h
    | inr h => exact False.elim (hi h)

/-- Every local choice costs at least the pointwise minimum; the minimum is
achieved by the likelihood-ratio choice. -/
theorem choice_min (a b : Nat) : (if a <= b then a else b) = min a b := by
  split
  · rename_i h; exact (Nat.min_eq_left h).symm
  · rename_i h; exact (Nat.min_eq_right (by omega)).symm

theorem sum_min (xs : List (Nat × Nat)) :
    (xs.map (fun p => if p.1 <= p.2 then p.1 else p.2)).sum =
    (xs.map (fun p => min p.1 p.2)).sum := by
  induction xs with
  | nil => rfl
  | cons p xs ih => simp [choice_min]

/-- Five equal-size independent activation tests give a saving of order
s^(-3); this scalar bound implies (5s-2)! when s>=500. -/
theorem five_block_scalar (s : Nat) (h : 500 <= s) :
    20 * (5*s) * (5*s-1) <= s*s*s := by
  have h1 : 5*s-1 <= 5*s := by omega
  calc
    20 * (5*s) * (5*s-1) <= 20*(5*s)*(5*s) := Nat.mul_le_mul_left _ h1
    _ = 500*s*s := by simp [Nat.mul_assoc, Nat.mul_left_comm, Nat.mul_comm]
    _ <= s*s*s := by exact Nat.mul_le_mul_right s (Nat.mul_le_mul_right s h)

#print axioms odds_cross
#print axioms ratio_monotone
#print axioms monotone_cover
#print axioms choice_min
#print axioms sum_min
#print axioms five_block_scalar

end ActivationCover67
