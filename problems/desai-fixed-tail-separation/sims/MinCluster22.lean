import Std

/-! Arithmetic core of the weighted minimum-cluster obstruction.
The prime localization and beta integration arguments are in the manuscript. -/
namespace MinCluster22

-- The root budget after clearing the denominator R-1.
theorem small_side_excluded (r a b : Nat) (hr : 3 ≤ r)
    (ha : a ≤ r - 2) (hb : b ≤ r)
    (h : (r-1)*(r-1) ≤ (a-1)*(r-1)+b) : False := by
  have hr' : r = (r-3)+3 := by omega
  have ha' : a-1 ≤ r-3 := by omega
  have hm := Nat.mul_le_mul_right (r-1) ha'
  have he : (r-1)*(r-1) = (r-3)*(r-1)+2*(r-1) := by
    have h' : r-1 = (r-3)+2 := by omega
    calc
      (r-1)*(r-1) = ((r-3)+2)*(r-1) := by rw [← h']
      _ = _ := by rw [Nat.add_mul]
  omega

-- If exactly R-1 minimal-slope parts are on the smallest-length side,
-- strictness of the limiting ratio forces all R parts on the other side.
theorem one_missing_forces_other_full (r b : Nat) (hr : 3 ≤ r)
    (hb : b ≤ r)
    (h : (r-1)*(r-1) < (r-2)*(r-1)+b) : b = r := by
  have he : (r-1)*(r-1) = (r-2)*(r-1)+(r-1) := by
    have h' : r-1 = (r-2)+1 := by omega
    calc
      (r-1)*(r-1) = ((r-2)+1)*(r-1) := by rw [← h']
      _ = _ := by rw [Nat.add_mul, Nat.one_mul]
  omega

-- At least two exceptional offsets cannot be paid for by the competing
-- population when R >= 4.
theorem at_most_one_defect (r d b : Nat) (hr : 4 ≤ r)
    (hb : b ≤ r)
    (h : d*r*(r-2) ≤ b*(r-1)) : d ≤ 1 := by
  by_cases hn : d ≤ 1
  · exact hn
  have hd : 2 ≤ d := by omega
  have hl := Nat.mul_le_mul_right (r-2) (Nat.mul_le_mul_right r hd)
  have hu := Nat.mul_le_mul_right (r-1) hb
  have hc : 2*r*(r-2) = r*(r-1)+r*(r-3) := by
    calc
      2*r*(r-2) = r*(2*(r-2)) := by ac_rfl
      _ = r*((r-1)+(r-3)) := by congr 1; omega
      _ = _ := by rw [Nat.mul_add]
  have hp : 0 < r*(r-3) := Nat.mul_pos (by omega) (by omega)
  omega

-- Unequal same-parity counts leave a gap of at least two; then no defect
-- is affordable, even for R=3.
theorem unequal_counts_pure (r d b : Nat) (hr : 3 ≤ r)
    (hb : b ≤ r-2)
    (h : d*r*(r-2) ≤ b*(r-1)) : d = 0 := by
  by_cases hn : d = 0
  · exact hn
  have hd : 1 ≤ d := by omega
  have hl := Nat.mul_le_mul_right (r-2) (Nat.mul_le_mul_right r hd)
  simp at hl
  have hu := Nat.mul_le_mul_right (r-1) hb
  have hc : r*(r-2) = (r-2)*(r-1)+(r-2) := by
    calc
      r*(r-2) = ((r-1)+1)*(r-2) := by congr 1; omega
      _ = (r-1)*(r-2)+(r-2) := by rw [Nat.add_mul, Nat.one_mul]
      _ = _ := by rw [Nat.mul_comm (r-1) (r-2)]
  omega

-- R=3 boundary: two defects require all three opposing parts at their
-- best even offsets (the analytic equality case identifies these offsets).
theorem triple_two_defects_boundary (d b : Nat) (hb : b ≤ 3)
    (hd : 2 ≤ d) (h : d*3*(3-2) ≤ b*(3-1)) : d = 2 ∧ b = 3 := by
  omega

-- A bounded offset weight t^j is at most t, or at most t^2 / t^3
-- when j is at least 2 / 3. This is the scalar domination behind the
-- signed minimum-cluster budget.
theorem pow_le_of_ge (t : Rat) (h0 : 0 ≤ t) (h1 : t ≤ 1)
    (j k : Nat) (hjk : k ≤ j) : t^j ≤ t^k := by
  obtain ⟨l, hl⟩ := Nat.exists_eq_add_of_le hjk
  subst j
  clear hjk
  induction l with
  | zero => simp
  | succ l ih =>
    rw [Nat.add_succ, Rat.pow_succ]
    have hp : 0 ≤ t^(k+l) := Rat.pow_nonneg h0
    have hm := Rat.mul_le_mul_of_nonneg_left h1 hp
    rw [Rat.mul_one] at hm
    exact Rat.le_trans hm ih

-- Clearing the ratio upper bound yields a finite integer budget. This
-- statement includes multiplicity q at the minimum, not only q=1.
theorem finite_budget (N L K q : Nat) (hL : L < N)
    (hq : q ≤ K)
    (h : (q : Rat) < (K-q : Nat) * ((L+1 : Nat) : Rat) / ((N-L : Nat) : Rat)) :
    q*(N+1) < K*(L+1) := by
  have hp : (0 : Rat) < ((N-L : Nat) : Rat) := by
    change ((0 : Nat) : Rat) < ((N-L : Nat) : Rat)
    exact Rat.natCast_lt_natCast.mpr (by omega)
  have hh := (Rat.lt_div_iff hp).mp h
  -- Convert cast products to natural arithmetic and distribute q.
  have hh' : q*(N-L) < (K-q)*(L+1) := by
    exact Rat.natCast_lt_natCast.mp (by simpa only [Rat.natCast_mul] using hh)
  have he1 : q*(N+1) = q*(N-L)+q*(L+1) := by
    rw [← Nat.mul_add]; congr 1; omega
  have he2 : K*(L+1) = (K-q)*(L+1)+q*(L+1) := by
    rw [← Nat.add_mul]; congr 1; omega
  omega

-- The root budget cannot accommodate two copies of the least part.
theorem min_multiplicity_one (r a b q : Nat) (hr : 3 ≤ r)
    (ha : a ≤ r) (hb : b ≤ r) (hq : 1 ≤ q) (hqa : q ≤ a)
    (h : q*(r-1)*(r-1) ≤ (a-q)*(r-1)+b) : q = 1 := by
  by_cases hn : q = 1
  · exact hn
  have hq2 : 2 ≤ q := by omega
  have hl := Nat.mul_le_mul_right (r-1) (Nat.mul_le_mul_right (r-1) hq2)
  have hu := Nat.mul_le_mul_right (r-1) (show a-q ≤ r-2 by omega)
  have he : (r-1)*(r-1) = (r-2)*(r-1)+(r-1) := by
    have h' : r-1 = (r-2)+1 := by omega
    calc
      (r-1)*(r-1) = ((r-2)+1)*(r-1) := by rw [← h']
      _ = _ := by rw [Nat.add_mul, Nat.one_mul]
  have hh : 2*(r-1)*(r-1) = (r-1)*(r-1)+(r-1)*(r-1) := by
    calc
      2*(r-1)*(r-1) = 2*((r-1)*(r-1)) := by ac_rfl
      _ = _ := by omega
  have hp := Nat.mul_le_mul_right (r-1) (show 2 ≤ r-1 by omega)
  omega

-- The exponent gap in the five-versus-three frontier is strictly between
-- one and two: 3 log(3/2) < log 4 < 4 log(3/2).
theorem five_cluster_exponent_bounds : (3 : Nat)^3 < 4*2^3 ∧ 4*2^4 < 3^4 := by
  decide

-- A rational grid numerator of absolute value strictly below one vanishes.
theorem integer_grid_zero (a : Int) (hlo : -1 < a) (hhi : a < 1) : a = 0 := by
  omega

#print axioms min_multiplicity_one
#print axioms five_cluster_exponent_bounds
#print axioms integer_grid_zero
#print axioms small_side_excluded
#print axioms one_missing_forces_other_full
#print axioms at_most_one_defect
#print axioms unequal_counts_pure
#print axioms triple_two_defects_boundary
#print axioms pow_le_of_ge
#print axioms finite_budget
end MinCluster22
