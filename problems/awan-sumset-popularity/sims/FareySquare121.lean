import Std
namespace FareySquare121

theorem sq_nonnegative (a : Rat) : 0 ≤ a*a := by
  rcases Rat.le_total (a := 0) (b := a) with h|h
  · exact Rat.mul_nonneg h h
  · have hn : 0 ≤ -a := by grind
    have hm := Rat.mul_nonneg hn hn
    grind

theorem sq_positive (a : Rat) (h : a ≠ 0) : 0 < a*a := by
  have hn := sq_nonnegative a
  have hz : a*a ≠ 0 := by
    intro hh
    rcases Rat.mul_eq_zero.mp hh with hh|hh <;> exact h hh
  grind

theorem midpoint_step (x y t A B C : Rat) (hs : x+y=2*t)
    (hc : 0 ≤ (x-y)*(A-B)) (hm : t*(2*C) ≤ t*(A+B)) :
    2*(C*t) ≤ A*x+B*y := by
  have h1 : 2*(A*x+B*y)-2*t*(A+B)=(x-y)*(A-B) := by grind
  grind

theorem sum_step (u v A B C : Rat)
    (h1 : (A+B)*(u+v) ≤ C*(u+v))
    (h2 : 0 ≤ A*v) (h3 : 0 ≤ B*u) : A*u+B*v ≤ C*(u+v) := by
  have h : (A+B)*(u+v)=A*u+B*v+A*v+B*u := by grind
  grind

theorem sum_step_strict (u v A B C : Rat)
    (h1 : (A+B)*(u+v) ≤ C*(u+v))
    (h2 : 0 < A*v) (h3 : 0 < B*u) : A*u+B*v < C*(u+v) := by
  have h : (A+B)*(u+v)=A*u+B*v+A*v+B*u := by grind
  grind

theorem power_monotone (x y : Rat) (hx : 0 ≤ x) (hxy : x ≤ y) (m : Nat) : x^m ≤ y^m := by
  have hy : 0 ≤ y := by grind
  induction m with
  | zero => simp [Rat.pow_zero]
  | succ m ih =>
    rw [Rat.pow_succ, Rat.pow_succ]
    have h1 := Rat.mul_le_mul_of_nonneg_right ih hx
    have h2 := Rat.mul_le_mul_of_nonneg_left hxy (Rat.pow_nonneg (n := m) hy)
    grind

theorem midpoint_power (x y t : Rat) (hx : 0 ≤ x) (hy : 0 ≤ y)
    (ht : 0 ≤ t) (hs : x+y=2*t) (m : Nat) : 2*t^m ≤ x^m+y^m := by
  induction m with
  | zero => simp only [Rat.pow_zero]; grind
  | succ m ih =>
    have hCheb : 0 ≤ (x-y)*(x^m-y^m) := by
      rcases Rat.le_total (a := x) (b := y) with h|h
      · have hp := power_monotone x y hx h m
        have ha : 0 ≤ y-x := by grind
        have hb : 0 ≤ y^m-x^m := by grind
        have hm := Rat.mul_nonneg ha hb
        grind
      · have hp := power_monotone y x hy h m
        exact Rat.mul_nonneg (by grind) (by grind)
    have hm := Rat.mul_le_mul_of_nonneg_left ih ht
    simp only [Rat.pow_succ]
    exact midpoint_step x y t (x^m) (y^m) (t^m) hs hCheb hm

theorem power_sum (u v : Rat) (hu : 0 ≤ u) (hv : 0 ≤ v) (m : Nat) : u^(m+1)+v^(m+1) ≤ (u+v)^(m+1) := by
  induction m with
  | zero => simp [Rat.pow_succ, Rat.pow_zero]
  | succ m ih =>
    have ht : 0 ≤ u+v := by grind
    have h1 := Rat.mul_le_mul_of_nonneg_right ih ht
    have h2 := Rat.mul_nonneg (Rat.pow_nonneg (n := m+1) hu) hv
    have h3 := Rat.mul_nonneg (Rat.pow_nonneg (n := m+1) hv) hu
    rw [Rat.pow_succ u (m+1), Rat.pow_succ v (m+1), Rat.pow_succ (u+v) (m+1)]
    exact sum_step u v (u^(m+1)) (v^(m+1)) ((u+v)^(m+1)) h1 h2 h3

theorem power_sum_strict (u v : Rat) (hu : 0 < u) (hv : 0 < v) (m : Nat) : u^(m+2)+v^(m+2) < (u+v)^(m+2) := by
  have h1 := power_sum u v (Rat.le_of_lt hu) (Rat.le_of_lt hv) m
  have ht : 0 ≤ u+v := by grind
  have h2 := Rat.mul_le_mul_of_nonneg_right h1 ht
  have h3 := Rat.mul_pos (Rat.pow_pos (n := m+1) hu) hv
  have h4 := Rat.mul_pos (Rat.pow_pos (n := m+1) hv) hu
  rw [Rat.pow_succ u (m+1), Rat.pow_succ v (m+1), Rat.pow_succ (u+v) (m+1)]
  exact sum_step_strict u v (u^(m+1)) (v^(m+1)) ((u+v)^(m+1)) h2 h3 h4

theorem parallelogram_nonnegative (a b : Rat) (m : Nat) :
    2*((a*a)^(m+1)+(b*b)^(m+1)) ≤ ((a+b)*(a+b))^(m+1)+((a-b)*(a-b))^(m+1) := by
  have ha : 0 ≤ a*a := sq_nonnegative a
  have hb : 0 ≤ b*b := sq_nonnegative b
  have hx : 0 ≤ (a+b)*(a+b) := sq_nonnegative (a+b)
  have hy : 0 ≤ (a-b)*(a-b) := sq_nonnegative (a-b)
  have ht : 0 ≤ a*a+b*b := by grind
  have hs : (a+b)*(a+b)+(a-b)*(a-b)=2*(a*a+b*b) := by grind
  have h1 := power_sum (a*a) (b*b) ha hb m
  have h2 := midpoint_power ((a+b)*(a+b)) ((a-b)*(a-b)) (a*a+b*b) hx hy ht hs (m+1)
  grind

theorem parallelogram_positive (a b : Rat) (ha : a ≠ 0) (hb : b ≠ 0) (m : Nat) :
    2*((a*a)^(m+2)+(b*b)^(m+2)) < ((a+b)*(a+b))^(m+2)+((a-b)*(a-b))^(m+2) := by
  have ha' : 0 < a*a := sq_positive a ha
  have hb' : 0 < b*b := sq_positive b hb
  have hx : 0 ≤ (a+b)*(a+b) := sq_nonnegative (a+b)
  have hy : 0 ≤ (a-b)*(a-b) := sq_nonnegative (a-b)
  have ht : 0 ≤ a*a+b*b := by grind
  have hs : (a+b)*(a+b)+(a-b)*(a-b)=2*(a*a+b*b) := by grind
  have h1 := power_sum_strict (a*a) (b*b) ha' hb' m
  have h2 := midpoint_power ((a+b)*(a+b)) ((a-b)*(a-b)) (a*a+b*b) hx hy ht hs (m+2)
  grind

-- One internal-edge telescope step, abstracting away the even powers.
theorem edge_telescope (old fixed new previous current : Rat)
    (hprev : previous=old+fixed) (hcurr : current=new+fixed) :
    (old+new)-previous-current = -2*fixed := by grind

-- A positive sum of terms with positive coefficients cannot be nonpositive.
theorem weighted_deficit (tip1 tip2 total weighted : Rat)
    (h1 : total < tip1+tip2) (h2 : weighted ≤ total) :
    0 < tip1+tip2-weighted := by grind

#print axioms power_monotone
#print axioms midpoint_power
#print axioms power_sum
#print axioms power_sum_strict
#print axioms parallelogram_nonnegative
#print axioms parallelogram_positive
#print axioms edge_telescope
#print axioms weighted_deficit
end FareySquare121
