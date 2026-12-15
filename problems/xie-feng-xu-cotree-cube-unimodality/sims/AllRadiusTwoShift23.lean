import Std

namespace AllRadiusTwoShift23

-- The rational estimates in the proof, with denominators cleared.
theorem no_leaf_threshold (n : Nat) (hn : 32 ≤ n) :
    25*100*(2*n+9) < 27*5*48*n := by omega

theorem leaf_threshold (n : Nat) (hn : 32 ≤ n) :
    127*400*(2*n+9) < 63*5*448*n := by omega

theorem square_root_thresholds (n : Nat) (hn : 32 ≤ n) :
    1280 ≤ 48*n ∧ 3920 ≤ 128*n ∧ 32 ≤ n := by omega

-- A scaled integer version of the linear denominator estimates; x and y
-- can be common-denominator encodings of the real rank and expected loss.
theorem first_denominator (n q x y : Nat)
    (hn : 32*q ≤ n) (hx : 5*x ≤ 2*n+4*q) (hy : 8*y ≤ n) :
    9*n ≤ 20*(n-x-y) := by omega

theorem second_denominator (n q x l : Nat)
    (hx : 5*x ≤ 2*n+4*q) (hl : 4*l ≤ n) :
    7*n ≤ 20*(n-l+q-x) := by omega

theorem second_denominator_no_leaves (n q x : Nat)
    (hx : 5*x ≤ 2*n+4*q) :
    3*n ≤ 5*(n+q-x) := by omega

-- Branch-degree estimates used in the loss/entropy argument.
theorem pow_ge_six_mul (a : Nat) (ha : 5 ≤ a) : 6*a ≤ 2^a := by
  obtain ⟨k, hk⟩ := Nat.exists_eq_add_of_le ha
  rw [hk]
  clear hk ha a
  induction k with
  | zero => decide
  | succ k ih =>
    have he : 5+(k+1) = (5+k)+1 := by omega
    rw [he, Nat.pow_succ]
    omega

theorem branch_loss (a : Nat) (ha : 2 ≤ a) :
    8*(a-1) ≤ a*2^a := by
  by_cases h : a < 5
  · have e : a=2 ∨ a=3 ∨ a=4 := by omega
    rcases e with e|e|e <;> subst a <;> decide
  · have hp := pow_ge_six_mul a (by omega)
    have h8 : 8 ≤ 2^a := by omega
    calc
      8*(a-1) ≤ 8*a := Nat.mul_le_mul_left _ (by omega)
      _ ≤ 2^a*a := Nat.mul_le_mul_right _ h8
      _ = a*2^a := Nat.mul_comm ..

theorem branch_square_loss (a : Nat) (ha : 2 ≤ a) :
    6*(a-1)*(a-1) ≤ a*2^a := by
  by_cases h : a < 5
  · have e : a=2 ∨ a=3 ∨ a=4 := by omega
    rcases e with e|e|e <;> subst a <;> decide
  · have hp := pow_ge_six_mul a (by omega)
    have hm : a-1 ≤ a := by omega
    calc
      6*(a-1)*(a-1) ≤ 6*a*a := Nat.mul_le_mul (Nat.mul_le_mul_left _ hm) hm
      _ ≤ 2^a*a := Nat.mul_le_mul_right _ hp
      _ = a*2^a := Nat.mul_comm ..

theorem many_leaves (l : Nat) (hl : 9 ≤ l) : 4*l < 2^(l-2) := by
  obtain ⟨k,hk⟩ := Nat.exists_eq_add_of_le hl
  rw [hk]
  clear hk hl l
  induction k with
  | zero => decide
  | succ k ih =>
    have he : 9+(k+1)-2 = (9+k-2)+1 := by omega
    rw [he, Nat.pow_succ]
    omega

#print axioms no_leaf_threshold
#print axioms leaf_threshold
#print axioms square_root_thresholds
#print axioms first_denominator
#print axioms second_denominator
#print axioms second_denominator_no_leaves
#print axioms pow_ge_six_mul
#print axioms branch_loss
#print axioms branch_square_loss
#print axioms many_leaves

end AllRadiusTwoShift23
