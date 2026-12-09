import Std
namespace DesaiSingletonMergeAgent50

-- A rational core for the primitive comparison, independently of integration.
theorem subPower (a b : Rat) (hb : 0 ≤ b) (ha : b ≤ a) (n : Nat) (hn : 1 ≤ n) :
    (a-b)^n ≤ a^n-b^n := by
  have ha0 : 0 ≤ a := by grind
  have hab : 0 ≤ a-b := by grind
  induction n with
  | zero => omega
  | succ n ih =>
    cases n with
    | zero => simp [Rat.pow_one]
    | succ k =>
      have hi := ih (by omega)
      have h := Rat.mul_le_mul_of_nonneg_right hi hab
      have hp := Rat.pow_nonneg (n:=k+1) hb
      have hd : 0 ≤ a^(k+1)-b^(k+1) := by
        have hs := Rat.pow_nonneg (n:=k+1) hab
        grind
      have h1 := Rat.mul_nonneg hb hd
      have h2 := Rat.mul_nonneg hab hp
      rw [Rat.pow_succ (a-b) (k+1), Rat.pow_succ a (k+1), Rat.pow_succ b (k+1)]
      grind

theorem addPower (a b : Rat) (ha : 0 ≤ a) (hb : 0 ≤ b) (n : Nat) (hn : 1 ≤ n) :
    a^n+b^n ≤ (a+b)^n := by
  have hab : 0 ≤ a+b := by grind
  induction n with
  | zero => omega
  | succ n ih =>
    cases n with
    | zero => simp [Rat.pow_one]
    | succ k =>
      have hi := ih (by omega)
      have h := Rat.mul_le_mul_of_nonneg_right hi hab
      have h1 := Rat.mul_nonneg (Rat.pow_nonneg (n:=k+1) ha) hb
      have h2 := Rat.mul_nonneg (Rat.pow_nonneg (n:=k+1) hb) ha
      rw [Rat.pow_succ (a+b) (k+1), Rat.pow_succ a (k+1), Rat.pow_succ b (k+1)]
      grind

theorem subPowerStrict (a b : Rat) (hb : 0 < b) (ha : b < a) (n : Nat) (hn : 2 ≤ n) :
    (a-b)^n < a^n-b^n := by
  cases n with
  | zero => omega
  | succ k =>
    have hk : 1 ≤ k := by omega
    have hb0 : 0 ≤ b := by grind
    have ha0 : b ≤ a := by grind
    have hab : 0 < a-b := by grind
    have hi := subPower a b hb0 ha0 k hk
    have h := Rat.mul_le_mul_of_nonneg_right hi (by grind : 0 ≤ a-b)
    have h1 : 0 ≤ b*(a^k-b^k) := by
      apply Rat.mul_nonneg hb0
      have hp := Rat.pow_nonneg (n:=k) (by grind : 0 ≤ a-b)
      grind
    have h2 := Rat.mul_pos hab (Rat.pow_pos (n:=k) hb)
    simp only [Rat.pow_succ]
    grind

theorem addPowerStrict (a b : Rat) (ha : 0 < a) (hb : 0 < b) (n : Nat) (hn : 2 ≤ n) :
    a^n+b^n < (a+b)^n := by
  cases n with
  | zero => omega
  | succ k =>
    have hk : 1 ≤ k := by omega
    have hi := addPower a b (by grind) (by grind) k hk
    have h := Rat.mul_le_mul_of_nonneg_right hi (by grind : 0 ≤ a+b)
    have h1 := Rat.mul_pos (Rat.pow_pos (n:=k) ha) hb
    have h2 := Rat.mul_pos (Rat.pow_pos (n:=k) hb) ha
    simp only [Rat.pow_succ]
    grind

-- Merge a repeated extremal factor into one opposite-sign factor.
theorem positiveMerge (x z : Rat) (h : z ≤ x) :
    1-x*z ≤ (1+x)*(1-z) := by grind

theorem negativeMerge (x z : Rat) (h : z ≤ x) (hx : 0 ≤ x) (hz : 0 ≤ z) :
    (1-x)*(1+z) ≤ 1+x*z := by
  have hp := Rat.mul_nonneg hx hz
  grind

end DesaiSingletonMergeAgent50
#print axioms DesaiSingletonMergeAgent50.subPower
#print axioms DesaiSingletonMergeAgent50.addPower
#print axioms DesaiSingletonMergeAgent50.subPowerStrict
#print axioms DesaiSingletonMergeAgent50.addPowerStrict
#print axioms DesaiSingletonMergeAgent50.positiveMerge
#print axioms DesaiSingletonMergeAgent50.negativeMerge
