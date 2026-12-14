import Std.Tactic

-- The combinatorial input is the integer inequality
-- w*m*x >= n*n*(m-1)-n*x, x=m+n-4.
-- These lemmas certify its scalar consequences, not the incidence determinant
-- or graph lifting arguments.
set_option maxHeartbeats 2000000

theorem balanced_no_three_independent (n m : Nat) (hn : 5 <= n)
    (hm : n <= m) (hclose : m <= n + 3) :
    m + n - 4 < 2*n := by omega

theorem balanced_no_long_induced_cycle (n m l : Nat)
    (hn : 5 <= n) (hm : n <= m) (hclose : m <= n + 3)
    (hl : 5 <= l) : 2*(m+n-4) < (l-1)*n := by
  have h : 4 <= l-1 := by omega
  have h' := Nat.mul_le_mul_right n h
  omega

theorem run_multiplicity_scalar (n m w x : Int)
    (hn : 5 <= n) (hm : n <= m) (hx : x = m+n-4)
    (hmupper : 3*m < 5*n)
    (he : w*m*x >= n*n*(m-1)-n*x) : 3*n-8 < 8*w := by
  have hmpos : 0 < m := by omega
  have hxpos : 0 < x := by omega
  have hnpos : 0 < n := by omega
  have hxcap : 3*x < 8*n-12 := by omega
  have h1 := Int.mul_lt_mul_of_pos_left hxcap hmpos
  have h2 : 8*n < 12*m := by omega
  have h3 : 3*m*x < 8*n*(m-1) := by grind
  have h4 := Int.mul_lt_mul_of_pos_left h3 hnpos
  have h5 := Int.mul_le_mul_of_nonneg_left he (by omega : 0 <= (8:Int))
  have h6 := Int.mul_le_mul_of_nonneg_right hm (by omega : 0 <= x)
  have h7 : (3*n-8)*(m*x) < (8*w)*(m*x) := by grind
  have hpos : 0 < m*x := Int.mul_pos hmpos hxpos
  exact Int.lt_of_mul_lt_mul_right h7 (by omega : 0 <= m*x)

theorem run_multiplicity_scalar_strong (n m w x : Int)
    (hn : 5 <= n) (hm : n <= m) (hx : x = m+n-4)
    (hmupper : 8*m < 13*n)
    (he : w*m*x >= n*n*(m-1)-n*x) : 8*n-21 < 21*w := by
  have hmpos : 0 < m := by omega
  have hxpos : 0 < x := by omega
  have hnpos : 0 < n := by omega
  have hxcap : 8*x < 21*n-32 := by omega
  have h1 := Int.mul_lt_mul_of_pos_left hxcap hmpos
  have h2 : 21*n < 32*m := by omega
  have h3 : 8*m*x < 21*n*(m-1) := by grind
  have h4 := Int.mul_lt_mul_of_pos_left h3 hnpos
  have h5 := Int.mul_le_mul_of_nonneg_left he (by omega : 0 <= (21:Int))
  have h6 := Int.mul_le_mul_of_nonneg_right hm (by omega : 0 <= x)
  have h7 : (8*n-21)*(m*x) < (21*w)*(m*x) := by grind
  have hpos : 0 < m*x := Int.mul_pos hmpos hxpos
  exact Int.lt_of_mul_lt_mul_right h7 (by omega : 0 <= m*x)

theorem thirteen_run_minor_bound : ∀ w : Fin 13, 8 <= w.val → w.val * 2^(13-w.val) <= 256 := by decide

theorem thirteen_planar_four_relation_bounds : 176 < (257:Nat) ∧ 192 < (257:Nat) := by decide

#print axioms balanced_no_three_independent
#print axioms balanced_no_long_induced_cycle
#print axioms run_multiplicity_scalar
#print axioms run_multiplicity_scalar_strong
#print axioms thirteen_run_minor_bound
#print axioms thirteen_planar_four_relation_bounds
