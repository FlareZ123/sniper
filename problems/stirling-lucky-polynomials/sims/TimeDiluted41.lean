import Std

namespace TimeDiluted41

/-- At time q, reserve r, extra allowance is floor(d*x/q) minus r, clipped at zero. -/
def bound (d q r x : Nat) : Nat := x + (d*x/q - r)

theorem bound_ge (d q r x : Nat) : x ≤ bound d q r x := by simp [bound]

theorem bound_mono (d q r x y : Nat) (h : x ≤ y) :
    bound d q r x ≤ bound d q r y := by
  have hd : d*x/q ≤ d*y/q := Nat.div_le_div_right (Nat.mul_le_mul_left d h)
  unfold bound
  omega

theorem bound_spend (d q r x : Nat) : bound d q r x ≤ bound d q (r-1) x := by
  unfold bound
  omega

-- Growing the time denominator is safe on every shifted old coordinate x≤m.
theorem scale_shift (d m r x : Nat) (hm : 0 < m) (hx : x ≤ m) :
    bound d m r x + 1 ≤ bound d (m+1) r (x+1) := by
  have hp : x*(m+1) ≤ (x+1)*m := by
    rw [Nat.mul_add, Nat.add_mul, Nat.mul_one, Nat.one_mul]
    omega
  have hh := Nat.mul_le_mul_left d hp
  rw [← Nat.mul_assoc, ← Nat.mul_assoc] at hh
  have hdiv := Nat.div_mul_le_self (d*x) m
  have hprod := Nat.mul_le_mul_right (m+1) hdiv
  have hc : (d*x/m)*(m+1)*m ≤ d*(x+1)*m := by
    rw [Nat.mul_right_comm (d*x/m) (m+1) m]
    exact Nat.le_trans hprod hh
  have hc' : (d*x/m)*(m+1) ≤ d*(x+1) := Nat.le_of_mul_le_mul_right hc hm
  have hd : d*x/m ≤ d*(x+1)/(m+1) := (Nat.le_div_iff_mul_le (by omega)).2 hc'
  unfold bound
  omega

-- The new target column count X already includes the extra A insertion.
-- N is the number of source A rows after applying scale_shift.
theorem exact_tail_capacity (d q r X N a : Nat) (hq : 0 < q)
    (hr : 0 < r) (ha : a ≤ X) (hn : N ≤ bound d q r X) :
    q*(N - bound d q (r-1) a) ≤ (q+d)*(X-a) := by
  have hmono : d*a/q ≤ d*X/q := Nat.div_le_div_right (Nat.mul_le_mul_left d ha)
  have hX : q*(d*X/q) ≤ d*X := by
    rw [Nat.mul_comm q (d*X/q)]; exact Nat.div_mul_le_self _ _
  have hA := Nat.mod_add_div (d*a) q
  have hmod := Nat.mod_lt (d*a) hq
  have hsplit : d*X = d*a + d*(X-a) := by
    rw [← Nat.mul_add]; congr 1; omega
  rw [Nat.add_mul]
  by_cases hc : r ≤ d*a/q
  · have hh : N - bound d q (r-1) a ≤ (X-a)+(d*X/q-d*a/q)-1 := by
      unfold bound at *
      omega
    have hmul := Nat.mul_le_mul_left q hh
    rw [Nat.mul_sub_left_distrib q ((X-a)+(d*X/q-d*a/q)) 1,
      Nat.mul_add, Nat.mul_one,
      Nat.mul_sub_left_distrib q (d*X/q) (d*a/q)] at hmul
    omega
  · have hsmall : bound d q (r-1) a = a := by
      unfold bound; omega
    have hqa : d*a < r*q := (Nat.div_lt_iff_lt_mul hq).1 (by omega)
    have he : q*(d*X/q-r) ≤ d*(X-a) := by
      rw [Nat.mul_sub_left_distrib, Nat.mul_comm q r]
      omega
    have hh : N-a ≤ (X-a)+(d*X/q-r) := by
      unfold bound at hn
      omega
    rw [hsmall]
    have hmul := Nat.mul_le_mul_left q hh
    rw [Nat.mul_add] at hmul
    omega

-- Initial-flip bound with q equal to its stage, d the time-dilution parameter.
theorem flip_bound (d q r t y : Nat) (hq : 0 < q)
    (h : q*(t+r) ≤ (q+d)*y) : t ≤ bound d q r y := by
  have hdiv := (Nat.le_div_iff_mul_le hq).2 (show (t+r)*q ≤ (q+d)*y by
    rw [Nat.mul_comm (t+r) q]; exact h)
  have he : (q+d)*y/q = y + d*y/q := by
    rw [Nat.add_mul, Nat.mul_add_div hq]
  rw [he] at hdiv
  unfold bound
  omega

-- For a good dyadic bin, the largest required initial A-gap coordinate
-- is at most ceil(T / (8*(A+1))). Cross-multiplied scalar implication.
theorem bin_flip_bound (T A t r y : Nat)
    (ht : t ≤ 2*T) (hr : r ≤ T) (hy : T ≤ 8*(A+1)*y) :
    t*(t+r) ≤ (t+48*(A+1)*T)*y := by
  have ht1 : t+r ≤ 3*T := by omega
  have h1 := Nat.mul_le_mul ht ht1
  have h2 := Nat.mul_le_mul_left (6*T) hy
  have e1 : (2*T)*(3*T) = (6*T)*T := by ac_rfl
  have e2 : (6*T)*(8*(A+1)*y) = (48*(A+1)*T)*y := by
    calc
      _ = (6*8)*((A+1)*T*y) := by ac_rfl
      _ = _ := by rw [show 6*8=48 by decide]; ac_rfl
  rw [e1] at h1
  rw [e2] at h2
  rw [Nat.add_mul]
  omega

#print axioms bound_ge
#print axioms bound_mono
#print axioms bound_spend
#print axioms scale_shift
#print axioms exact_tail_capacity
#print axioms flip_bound
#print axioms bin_flip_bound

end TimeDiluted41
