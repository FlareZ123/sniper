import Std
set_option warningAsError true
namespace EncodingRank53

-- Signed digits, including negative coefficients, have an exact zero test.
def evalBase (p : Int) : List Int → Int
  | [] => 0
  | a :: xs => a + p * evalBase p xs

theorem small_dvd_zero (p a : Int) (_hp : 0 < p)
    (hl : -p < a) (hu : a < p) (hd : p ∣ a) : a = 0 := by
  by_cases ha : 0 < a
  · have h := Int.le_of_dvd ha hd
    omega
  · by_cases hn : a < 0
    · have hdiv : p ∣ -a := by
        obtain ⟨c,hc⟩ := hd
        exact ⟨-c, by rw [Int.mul_neg,hc]⟩
      have h := Int.le_of_dvd (show 0 < -a by omega) hdiv
      omega
    · omega

theorem signed_base_unique (p : Int) (_hp : 0 < p) (xs : List Int)
    (hb : ∀ a ∈ xs, -p < a ∧ a < p)
    (hz : evalBase p xs = 0) : ∀ a ∈ xs, a = 0 := by
  induction xs with
  | nil => simp
  | cons a xs ih =>
    have he : a + p * evalBase p xs = 0 := hz
    have hd : p ∣ a := ⟨-evalBase p xs, by rw [Int.mul_neg]; omega⟩
    have hba := hb a (by simp)
    have ha := small_dvd_zero p a _hp hba.1 hba.2 hd
    have hm : p * evalBase p xs = 0 := by omega
    have ht : evalBase p xs = 0 := (Int.mul_eq_zero.mp hm).resolve_left (by omega)
    have hr : ∀ b ∈ xs, -p < b ∧ b < p := by
      intro b h; exact hb b (List.mem_cons_of_mem _ h)
    intro b h
    rcases List.mem_cons.mp h with h | h
    · exact h.trans ha
    · exact ih hr ht b h

-- The arithmetic jump cancellation in the kernel-decoding proof, coordinatewise.
theorem jump_cancel (rawBefore rawAfter decodedBefore decodedAfter delta : Int)
    (hr : rawAfter - rawBefore = -delta)
    (hd : decodedAfter - decodedBefore = -delta) :
    rawAfter - decodedAfter = rawBefore - decodedBefore := by omega

-- An exact telescoping formulation (time is rescaled by a common denominator).
def drift (slope : Int) : List Int → Int
  | [] => 0
  | t :: ts => slope*t + drift slope ts

theorem drift_sum (slope : Int) (ts : List Int) :
    drift slope ts = slope * ts.sum := by
  induction ts with
  | nil => simp [drift]
  | cons t ts ih => simp [drift,ih,Int.mul_add]

theorem closed_path_slope_zero (slope : Int) (ts : List Int)
    (ht : 0 < ts.sum) (h : drift slope ts = 0) : slope = 0 := by
  rw [drift_sum] at h
  exact (Int.mul_eq_zero.mp h).resolve_right (by omega)

-- If each coordinate is represented as a nonnegative rational-grade lift,
-- the integer-lattice extension by multiples L cannot appear below its bound.
theorem sparse_coordinate_zero (L z q : Int) (hL : 0 < L)
    (hz : z = L*q) (hlo : -L < z) (hhi : z < L) : z = 0 :=
  small_dvd_zero L z hL hlo hhi ⟨q,hz⟩

-- A nonnegative factorization's support rule, proved without algebraic axioms.
theorem nonneg_dot_zero (xs : List (Nat × Nat)) :
    (xs.map (fun p => p.1*p.2)).sum = 0 ↔
    ∀ p ∈ xs, p.1 = 0 ∨ p.2 = 0 := by
  induction xs with
  | nil => simp
  | cons p xs ih =>
    simp only [List.map_cons, List.sum_cons, Nat.add_eq_zero_iff, Nat.mul_eq_zero, ih, List.mem_cons]
    constructor
    · rintro ⟨hp,hs⟩ q (rfl | hq)
      · exact hp
      · exact hs q hq
    · intro h
      exact ⟨h p (Or.inl rfl), fun q hq => h q (Or.inr hq)⟩

-- A row excluding two crossed witnesses cannot have a positive target
-- on either when the crossed entry is zero. Integer form; rational row
-- coefficients clear denominators, and the same inequality holds over R.
theorem crossed_impossible (D L a b : Int) (hD : 0 < D)
    (hL : D*D < L) (hb : 0 < b)
    (h1 : L*b < D*a) (h2 : a < D*b) : False := by
  have h3 := Int.mul_lt_mul_of_pos_left h2 hD
  have h4 := Int.mul_lt_mul_of_pos_right hL hb
  rw [Int.mul_assoc] at h4
  omega

-- Polynomial base bound for d-dimensional cubes.
theorem cube_threshold (d : Int) : d*(d*d+1)+d+1 = d*d*d+2*d+1 := by
  simp [Int.mul_add,Int.mul_assoc,Int.add_assoc,Int.two_mul]

#print axioms crossed_impossible
#print axioms cube_threshold
#print axioms small_dvd_zero
#print axioms signed_base_unique
#print axioms jump_cancel
#print axioms drift_sum
#print axioms closed_path_slope_zero
#print axioms sparse_coordinate_zero
#print axioms nonneg_dot_zero
end EncodingRank53
