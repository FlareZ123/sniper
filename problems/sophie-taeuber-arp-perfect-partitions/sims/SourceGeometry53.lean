import Lean

namespace SourceGeometry53

-- Six successive triangular-lattice direction counts.  The two
-- independent closure equations imply the alternating opposite differences.
theorem opposite_differences (m0 m1 m2 m3 m4 m5 : Int)
    (hx : m0+m1-m3-m4=0) (hy : m1+m2-m4-m5=0) :
    m0-m3=m2-m5 ∧ m0-m3=m4-m1 := by omega

-- Adjacent source directions 0,1. The two paths on their long gap
-- give the valley bounds and either the first-side comparison or
-- the opposite-end comparison below.
theorem adjacent_imbalance (m0 m1 m2 m3 m4 m5 t C : Int)
    (hC : 0 ≤ C)
    (h0 : m0-m3=t) (h1 : m4-m1=t) (h2 : m2-m5=t)
    (hv3 : m3 ≤ m2+3*C ∨ m3 ≤ m5+3*C)
    (hv4 : m4 ≤ m2+3*C ∨ m4 ≤ m5+3*C)
    (hl : m2 ≤ m1+C ∨ m2 ≤ m5+3*C)
    (hr : m5 ≤ m0+C ∨ m5 ≤ m2+3*C) :
    -4*C ≤ t ∧ t ≤ 4*C := by omega

theorem adjacent_spread (m0 m1 m2 m3 m4 m5 t C : Int)
    (_hC : 0 ≤ C) (h0 : m0-m3=t) (h1 : m4-m1=t) (h2 : m2-m5=t)
    (ht1 : -4*C ≤ t) (ht2 : t ≤ 4*C)
    (hm0 : 0 ≤ m0) (hm1 : 0 ≤ m1) (hm2 : 0 ≤ m2)
    (hm3 : 0 ≤ m3) (hm4 : 0 ≤ m4) (_hm5 : 0 ≤ m5)
    (hv3 : m3 ≤ m2+3*C ∨ m3 ≤ m5+3*C)
    (hv4 : m4 ≤ m2+3*C ∨ m4 ≤ m5+3*C)
    (hc : (m2 ≤ m1+C ∧ m5 ≤ m0+C) ∨ m2=0 ∨ m5=0 ∨
      (m2 ≤ m3+C ∧ m3 ≤ m4+C ∧ m4 ≤ m5+C) ∨
      (m5 ≤ m4+C ∧ m4 ≤ m3+C ∧ m3 ≤ m2+C)) :
    m2-12*C ≤ m0 ∧ m0 ≤ m2+12*C ∧
    m2-12*C ≤ m1 ∧ m1 ≤ m2+12*C ∧
    m2-12*C ≤ m3 ∧ m3 ≤ m2+12*C ∧
    m2-12*C ≤ m4 ∧ m4 ≤ m2+12*C ∧
    m2-12*C ≤ m5 ∧ m5 ≤ m2+12*C := by omega

-- Sources at directions 0 and 2, both long-gap paths nonempty.
theorem separated_sources (a b c t C : Int)
    (_hC : 0 ≤ C)
    (h : (b+c ≤ a+t+2*C ∧ a ≤ c+t+C) ∨
         (b+a ≤ c+t+2*C ∧ c ≤ a+t+C)) :
    b ≤ 2*t+3*C := by omega

-- Missing d0, neither neighboring corner a source.
theorem missing_middle_bounded (a b t C : Int)
    (h1 : a+t ≤ b+C) (h5 : b+t ≤ a+C) : t ≤ C := by omega

-- The exact reciprocal pentagon area (in elementary triangles).
def F (a b t : Int) := 2*a*b+2*t*(a+b)+t*t
def Q (a b t : Int) := t*t-(a-b)*(a-b)

theorem middle_gap_identity (a b t : Int) :
    6*F a b t - 36*Q a b t =
      (6*b-5*a+t)^2+11*(a-t)*(a+3*t)+2*t*t := by
  unfold F Q
  grind

-- A uniform strict gap, even with an additive full-side comparison error.
theorem middle_gap (a b t C : Int)
    (ha : 0 ≤ a) (_hb : 0 ≤ b) (ht : 0 ≤ t) (hC : 0 ≤ C)
    (hm : t ≤ a+C) :
    144*Q a b t ≤ 23*F a b t+44*C*(a+3*t) := by
  have hsq := Int.mul_nonneg (show 0 ≤ t by omega) ht
  have hdiff : 0 ≤ (a-b)*(a-b) := by
    have hh : (a-b)*(a-b)=(a-b)^2 := by grind
    rw [hh]
    exact Int.sq_nonneg (a-b)
  have hq : Q a b t ≤ t*t := by unfold Q; omega
  have hnon := Int.mul_nonneg hC (show 0 ≤ a+3*t by omega)
  have he : 0 ≤ 44*C*(a+3*t) := by
    have hh : 44*C*(a+3*t)=44*(C*(a+3*t)) := by grind
    omega
  by_cases h : 8*(t*t) ≤ F a b t
  · omega
  · have hs : 0 ≤ (6*b-5*a+t)^2 := Int.sq_nonneg (6*b-5*a+t)
    have hp := Int.mul_nonneg (show 0 ≤ a-t+C by omega)
      (show 0 ≤ a+3*t by omega)
    have hp' : (a-t+C)*(a+3*t)=(a-t)*(a+3*t)+C*(a+3*t) := by grind
    rw [hp'] at hp
    have hh : 6*F a b t-36*Q a b t =
      (6*b-5*a+t)^2+11*((a-t)*(a+3*t))+2*(t*t) := by
        have hi := middle_gap_identity a b t
        grind
    have he' : 44*C*(a+3*t)=44*(C*(a+3*t)) := by grind
    omega

-- Product bound for the two terminal counts in the middle-sink pattern.
theorem terminal_upper (a b t C u v : Int)
    (hu : 0 ≤ u) (hv : 0 ≤ v) (h1 : u ≤ a+t-b+C)
    (h2 : v ≤ b+t-a+C) :
    u*v ≤ Q a b t+2*C*t+C*C := by
  have h3 := Int.mul_le_mul_of_nonneg_right h1 hv
  have h4 := Int.mul_le_mul_of_nonneg_left h2 (show 0 ≤ a+t-b+C by omega)
  have he : (a+t-b+C)*(b+t-a+C)=Q a b t+2*C*t+C*C := by
    unfold Q
    grind
  omega

#print axioms opposite_differences
#print axioms adjacent_imbalance
#print axioms adjacent_spread
#print axioms separated_sources
#print axioms missing_middle_bounded
#print axioms middle_gap_identity
#print axioms middle_gap
#print axioms terminal_upper
end SourceGeometry53
