import Std
namespace AxisMask121

def pos (x : Int) : Int := max 0 x

-- A row that does not change sign across the unit step has the predicted slope.
theorem stable_step (v u : Int) (h : (0 < v ∧ 0 < v-u) ∨ (v < 0 ∧ v-u < 0)) :
    pos (v-u)-pos v = -(if 0 < v then u else 0) := by
  rcases h with ⟨hv, hw⟩ | ⟨hv, hw⟩
  · simp [pos, Int.max_eq_right (Int.le_of_lt hv), Int.max_eq_right (Int.le_of_lt hw), hv]
    omega
  · have hnv : ¬ 0 < v := by omega
    simp [pos, Int.max_eq_left (Int.le_of_lt hv), Int.max_eq_left (Int.le_of_lt hw), hnv]

-- If the short-direction row crosses between a and a+p, the subsequent
-- full slope differs from the preceding full slope by |p|.
theorem upward_jump (a p : Int) (ha : a < 0) (hb : 0 < a+p) (_hp : 0 < p) :
    (pos (a+2*p)-pos (a+p))-(pos a-pos (a-p)) = p := by
  have h1 : 0 ≤ a+2*p := by omega
  have h2 : a-p ≤ 0 := by omega
  simp [pos, Int.max_eq_right h1, Int.max_eq_right (Int.le_of_lt hb), Int.max_eq_left (Int.le_of_lt ha), Int.max_eq_left h2]
  omega

theorem downward_jump (a p : Int) (ha : 0 < a) (hb : a+p < 0) (_hp : p < 0) :
    (pos (a+2*p)-pos (a+p))-(pos a-pos (a-p)) = -p := by
  have h1 : a+2*p ≤ 0 := by omega
  have h2 : 0 ≤ a-p := by omega
  simp [pos, Int.max_eq_left h1, Int.max_eq_left (Int.le_of_lt hb), Int.max_eq_right (Int.le_of_lt ha), Int.max_eq_right h2]
  omega

-- Floor relation used for stable chains; q's are the integer parts and r's
-- are the remainders after division by the same positive slope d.
theorem floor_band (q0 q1 q2 q3 r0 r1 r2 r3 d : Int)
    (hd : 0 < d)
    (h0 : 0 ≤ r0 ∧ r0 < d) (h1 : 0 ≤ r1 ∧ r1 < d)
    (h2 : 0 ≤ r2 ∧ r2 < d) (h3 : 0 ≤ r3 ∧ r3 < d)
    (he : d*q1+r1+d*q2+r2 = d*q0+r0+d*q3+r3) :
    -1 ≤ q1+q2-q0-q3 ∧ q1+q2-q0-q3 ≤ 1 := by
  have he' : d*(q1+q2-q0-q3) = r0+r3-r1-r2 := by grind
  constructor
  · by_cases h : -1 ≤ q1+q2-q0-q3
    · exact h
    · have hs : q1+q2-q0-q3 ≤ -2 := by omega
      have hmul := Int.mul_le_mul_of_nonneg_left hs (Int.le_of_lt hd)
      omega
  · by_cases h : q1+q2-q0-q3 ≤ 1
    · exact h
    · have hs : 2 ≤ q1+q2-q0-q3 := by omega
      have hmul := Int.mul_le_mul_of_nonneg_left hs (Int.le_of_lt hd)
      omega

-- A nonempty tail has total increment strictly smaller than the short weight.
theorem cutoff_tail (h U w0 wr : Int) (ha : h < U+w0) (hb : wr ≤ h) :
    wr-w0 < U := by omega

-- A prescribed deficit strictly between 0 and G cannot equal c*G at origin.
theorem origin_nonzero (c G D : Int) (hG : 0 < G) (hD : 0 < D ∧ D < G) :
    c*G-D ≠ 0 := by
  intro he
  by_cases hc : c ≤ 0
  · have hm := Int.mul_nonpos_of_nonpos_of_nonneg hc (Int.le_of_lt hG)
    omega
  · have hc' : 1 ≤ c := by omega
    have hm := Int.mul_le_mul_of_nonneg_right hc' (Int.le_of_lt hG)
    omega

#print axioms stable_step
#print axioms upward_jump
#print axioms downward_jump
#print axioms floor_band
#print axioms cutoff_tail
#print axioms origin_nonzero
end AxisMask121
