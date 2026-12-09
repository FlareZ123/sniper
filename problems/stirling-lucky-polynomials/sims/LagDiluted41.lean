import Std

namespace LagDiluted41

/-- The unclipped reserve bound. -/
def raw (d q r x : Nat) : Nat := x + (d*x/q - r)

/-- D is a fixed time lag, R the initial reserve, r the current reserve. -/
def clipped (D R m r x : Nat) : Nat := min m (raw (D+R) (m-D) r x)

theorem raw_mono (d q r x y : Nat) (h : x ≤ y) :
    raw d q r x ≤ raw d q r y := by
  have hd : d*x/q ≤ d*y/q := Nat.div_le_div_right (Nat.mul_le_mul_left d h)
  unfold raw
  omega

theorem clipped_mono (D R m r x y : Nat) (h : x ≤ y) :
    clipped D R m r x ≤ clipped D R m r y := by
  unfold clipped
  have hh := raw_mono (D+R) (m-D) r x y h
  omega

theorem clipped_ge (D R m r x : Nat) (hx : x ≤ m) :
    x ≤ clipped D R m r x := by
  unfold clipped raw
  omega

theorem clipped_spend (D R m r x : Nat) :
    clipped D R m r x ≤ clipped D R m (r-1) x := by
  unfold clipped raw
  omega

-- At and above the lag denominator the upper bound saturates exactly at m.
theorem saturate (D R m r x : Nat) (hD : D < m) (hr : r ≤ R)
    (hx : m-D ≤ x) : clipped D R m r x = m := by
  have hq : 0 < m-D := by omega
  have h : (D+R) * (m-D) ≤ (D+R)*x := Nat.mul_le_mul_left _ hx
  have hdiv : D+R ≤ (D+R)*x/(m-D) := (Nat.le_div_iff_mul_le hq).2 h
  unfold clipped raw
  omega

-- The underlying shift works whenever x is no larger than q.
theorem raw_shift (d q r x : Nat) (hq : 0 < q) (hx : x ≤ q) :
    raw d q r x + 1 ≤ raw d (q+1) r (x+1) := by
  have hp : x*(q+1) ≤ (x+1)*q := by
    rw [Nat.mul_add, Nat.add_mul, Nat.mul_one, Nat.one_mul]
    omega
  have hh := Nat.mul_le_mul_left d hp
  rw [← Nat.mul_assoc, ← Nat.mul_assoc] at hh
  have hdiv := Nat.div_mul_le_self (d*x) q
  have hprod := Nat.mul_le_mul_right (q+1) hdiv
  have hc : (d*x/q)*(q+1)*q ≤ d*(x+1)*q := by
    rw [Nat.mul_right_comm (d*x/q) (q+1) q]
    exact Nat.le_trans hprod hh
  have hc' : (d*x/q)*(q+1) ≤ d*(x+1) := Nat.le_of_mul_le_mul_right hc hq
  have hd : d*x/q ≤ d*(x+1)/(q+1) := (Nat.le_div_iff_mul_le (by omega)).2 hc'
  unfold raw
  omega

-- The lag-dependent clipped relation survives every shift, not only x≤m-D.
theorem clipped_shift (D R m r x : Nat) (hD : D < m) (hr : r ≤ R) :
    clipped D R m r x + 1 ≤ clipped D R (m+1) r (x+1) := by
  by_cases hx : x ≤ m-D
  · have hh := raw_shift (D+R) (m-D) r x (by omega) hx
    have he : m+1-D = m-D+1 := by omega
    unfold clipped
    rw [he]
    omega
  · have h1 := saturate D R m r x hD hr (by omega)
    have h2 := saturate D R (m+1) r (x+1) (by omega) hr (by omega)
    rw [h1,h2]
    exact Nat.le_refl _

-- The cap is monotone and can only reduce the source row count.
-- Thus the existing exact tail-Hall lemma for raw bounds applies.
theorem source_rows_raw (D R m r X Z : Nat) (hD : D < m) (hr : r ≤ R)
    (hz : Z ≤ clipped D R m r X) :
    Z+1 ≤ raw (D+R) (m+1-D) r (X+1) := by
  have h := clipped_shift D R m r X hD hr
  have hZ := Nat.add_le_add_right hz 1
  have hh := Nat.le_trans hZ h
  unfold clipped at hh
  exact Nat.le_trans hh (Nat.min_le_right _ _)

-- Exact stage capacity numerator: q+d = s+R.
theorem capacity_num (D R s : Nat) (hD : D < s) :
    (s-D)+(D+R)=s+R := by omega

-- At a flip, the lag q0=t-D is positive and all eligible A gaps saturate.
theorem initial_saturates (t q0 r y : Nat) (hq : 0 < q0) (ht : q0 ≤ t)
    (hy : q0 ≤ y) : clipped (t-q0) r t r y = t := by
  apply saturate
  · omega
  · omega
  · omega

#print axioms raw_mono
#print axioms clipped_mono
#print axioms clipped_ge
#print axioms clipped_spend
#print axioms saturate
#print axioms raw_shift
#print axioms clipped_shift
#print axioms source_rows_raw
#print axioms capacity_num
#print axioms initial_saturates

end LagDiluted41
