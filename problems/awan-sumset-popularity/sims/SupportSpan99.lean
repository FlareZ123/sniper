import Std
theorem triple_join (a b : Int) :
    max 0 (max a (max b (a+b))) = max 0 a + max 0 b := by omega
theorem retained_negative_parent (a b : Int) (ha : 0 < a) (hb : b < 0)
    (hr : 0 < a+b) :
    max 0 (max a (a+b)) = a ∧ max 0 (max b (a+b)) = a+b := by omega
theorem intercept_nonzero (N p q r : Nat) (hr : r < N) :
    (N : Int) - p - q + r ≠ 0 ∨ (r : Int) - q ≠ 0 ∨ (r : Int) - p ≠ 0 := by omega
theorem support_annihilator (a b c : Int) (ha : a+c=0) (hb : b+c=0) :
    a=b ∧ (a+c)+(b+c)=0 ∧ b = -(-a) := by omega
theorem sliding_annihilator (a b c d : Int) (h1 : a+b=0)
    (h2 : b+c=0) (h3 : c+d=0) : a=c ∧ b=d ∧ b= -a := by omega
theorem quartic_positive (a b : Nat) (h : a+b>0) : a^4+b^4>0 := by
  rcases Nat.eq_zero_or_pos a with ha | ha
  · have hb : b>0 := by omega
    simp [ha, Nat.pow_pos hb]
  · have hp : a^4>0 := Nat.pow_pos ha
    omega
#print axioms triple_join
#print axioms retained_negative_parent
#print axioms intercept_nonzero
#print axioms support_annihilator
#print axioms sliding_annihilator
#print axioms quartic_positive
