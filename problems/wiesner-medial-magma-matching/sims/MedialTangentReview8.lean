import Std
import Std.Tactic
set_option maxHeartbeats 1000000
theorem four_forces_x_gt (x : Rat) (hx : 2 ≤ x) (h : 4 ≤ x*x-x) :
    (5:Rat)/2 < x := by
  by_cases hn : (5:Rat)/2 < x
  · exact hn
  · have ha : x ≤ 5/2 := by grind
    have hnon : 0 ≤ (5/2:Rat)-x := by grind
    have hp : 0 ≤ x+3/2 := by grind
    have hm := Rat.mul_nonneg hnon hp
    have hmul : ((5/2:Rat)-x)*(x+3/2) = 15/4 - (x*x-x) := by grind
    rw [hmul] at hm
    grind
theorem nonpositive_v_lower (D x v : Rat)
    (hD : D = x*x) (hx : 2 ≤ x) (hD8 : D < 8)
    (hv : 4 ≤ v*D) (hn : v*x ≤ x-1) :
    (5:Rat)/2 < x ∧ (1:Rat)/2 < v := by
  have hx0 : 0 ≤ x := by grind
  have hh := Rat.mul_le_mul_of_nonneg_right hn hx0
  have hp : v*x*x = v*D := by grind
  have hq : (x-1)*x = x*x-x := by grind
  rw [hp,hq] at hh
  have h1 := four_forces_x_gt x hx (by grind)
  have h2 : (1:Rat)/2 < v := by
    by_cases hn : (1:Rat)/2 < v
    · exact hn
    · have hh2 : v ≤ 1/2 := by grind
      have hDn : 0 ≤ D := by
        rw [hD]
        exact Rat.mul_nonneg hx0 hx0
      have h3 := Rat.mul_le_mul_of_nonneg_right hh2 hDn
      have h4 : D/2 < 4 := by grind
      grind
  exact ⟨h1,h2⟩
theorem pava_reward (A B w v p q : Rat)
    (hA : 0 ≤ A) (hB : 0 ≤ B)
    (hw : v*A ≤ w*B) (hp : p ≤ q) :
    (A+B)*(w*p+v*q) ≤ (w+v)*(A*p+B*q) := by
  have ha : 0 ≤ w*B-v*A := by grind
  have hb : 0 ≤ q-p := by grind
  have hc := Rat.mul_nonneg ha hb
  have id : (w*B-v*A)*(q-p) =
      (w+v)*(A*p+B*q) - (A+B)*(w*p+v*q) := by grind
  rw [id] at hc
  grind
theorem pava_energy (A B p q : Rat)
    (hA : 0 ≤ A) (hB : 0 ≤ B) :
    (A*p+B*q)^2 ≤ (A+B)*(A*p*p+B*q*q) := by
  have hab := Rat.mul_nonneg hA hB
  have hsq : 0 ≤ (p-q)*(p-q) := by
    by_cases h : 0 ≤ p-q
    · exact Rat.mul_nonneg h h
    · have h' : 0 ≤ -(p-q) := by grind
      have hh := Rat.mul_nonneg h' h'
      have hi : (-(p-q))*(-(p-q))=(p-q)*(p-q) := by grind
      rw [hi] at hh
      exact hh
  have hc := Rat.mul_nonneg hab hsq
  have id : (A*B)*((p-q)*(p-q)) =
      (A+B)*(A*p*p+B*q*q)-(A*p+B*q)^2 := by grind
  rw [id] at hc
  grind
theorem integer_floor_arithmetic :
    (25:Rat)/4 - 5/2 < 4 ∧
    (2:Rat)*(1-2*((1/4:Rat)^2+(1/4:Rat)^2/3)) = 5/3 ∧
    (5/2:Rat)^2-(5/2:Rat) = 15/4 := by decide +kernel
#print axioms four_forces_x_gt
#print axioms nonpositive_v_lower
#print axioms pava_reward
#print axioms pava_energy
#print axioms integer_floor_arithmetic
