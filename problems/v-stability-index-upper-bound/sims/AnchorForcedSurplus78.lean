import Std

theorem paid_gap (a x y z : Int) (ha : 0 < a) (hm : x+z=2*y+2) :
    0 <= 2*(y/a) - x/a - z/a + 2 := by
  have hl := Int.ediv_mul_le x (by omega : a ≠ 0)
  have hr := Int.ediv_mul_le z (by omega : a ≠ 0)
  have hy : y < (y/a+1)*a := (Int.ediv_lt_iff_lt_mul ha).mp (by omega)
  rw [Int.add_mul, Int.one_mul] at hy
  have hscaled : (x/a+z/a)*a <= (2*(y/a)+2)*a := by
    simp only [Int.add_mul, Int.mul_assoc]
    omega
  by_cases h : 0 <= 2*(y/a) - x/a - z/a + 2
  · exact h
  · exfalso
    have hn : (2*(y/a)+3)*a <= (x/a+z/a)*a :=
      Int.mul_le_mul_of_nonneg_right (by omega) (by omega)
    simp only [Int.add_mul, Int.mul_assoc] at hn hscaled
    omega

theorem first_paid_gap (a m : Int) (ha : 0 < a) :
    1 <= 2*(m/a) - (2*m+1)/a + 2 := by
  have hm : m < (m/a+1)*a := (Int.ediv_lt_iff_lt_mul ha).mp (by omega)
  rw [Int.add_mul, Int.one_mul] at hm
  have h : 2*m+1 < (2*(m/a)+2)*a := by
    simp only [Int.add_mul, Int.mul_assoc]
    omega
  have h' := Int.ediv_lt_of_lt_mul ha h
  omega

theorem low_parity_no_hit (g c1 c2 : Int) (hg : g <= 2)
    (hc1 : 0 <= c1) (hc2 : 1 <= c2) (h2 : g=2 -> 1 <= c1) :
    1+g-c1-c2 <= 1 := by
  by_cases h : g=2
  · have hh := h2 h; omega
  · omega

theorem high_parity_no_hit (g c1 c2 : Int) (hg : g <= 2)
    (hc1 : 1 <= c1) (hc2 : 1 <= c2) (h2 : g=2 -> 2 <= c2) :
    1+g-c1-c2+1 <= 1 := by
  by_cases h : g=2
  · have hh := h2 h; omega
  · omega

theorem forced_second_cap (d a h p t : Int)
    (hp : d-2*a <= p) (ht : h+2*a <= t) :
    d < p+t-h+1 := by omega

#print axioms paid_gap
#print axioms first_paid_gap
#print axioms low_parity_no_hit
#print axioms high_parity_no_hit
#print axioms forced_second_cap
