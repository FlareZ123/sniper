import Std

namespace SignedCatalan136

-- The integer indices of even denominator factors in the two factorial ratios.
theorem even_interval (B C e i : Int) :
    B+2*e-1 ≤ 2*i ∧ 2*i ≤ 2*C+2*e-2 ↔
    B/2+e ≤ i ∧ i ≤ C+e-1 := by omega

theorem reciprocal_cover (B C H i : Int) (hH : H≥1)
    (hi : B/2 ≤ i) (hj : i≤C-1) :
    (1≤i ∧ i≤C) ∨ (B-H≤i ∧ i≤C-1) := by omega

theorem direct_cover (B C H i : Int) (hH : H≥1)
    (hi : B/2+1 ≤ i) (hj : i≤C) :
    (1≤i ∧ i≤C) ∨ (B-H+2≤i ∧ i≤C+1) := by omega

-- The two cancellation destinations are chosen by disjoint sign cases.
theorem left_reciprocal (B H i : Int) (hH : 1≤H) (hi : B/2≤i) (hz : i≤0) : B-H≤i := by omega
theorem left_direct (B H i : Int) (hH : 1≤H) (hi : B/2+1≤i) (hz : i≤0) : B-H+2≤i := by omega

-- After cancellation, the unmatched factors of 2 and factorial multiplicities
-- cost at most C-floor(B/2)+H-1.
theorem strict_budget (W C B H V : Int)
    (hw : 2*W≥2*C-B+2*H) (hv : V≤H-1) :
    W-(C-B/2)-V≥1 := by omega

theorem nonpositive_exponent (W D n e s : Int) (he : e=0 ∨ e=1)
    (hw : W≥D) (hn : n+2*e≤D) (hs : s≤n+e) : W≥s := by omega

-- Sufficient local odd-index estimates, with triangular cost t.
theorem odd_small (a s t w : Int) (ha : a≥2) (hs : s≥3) (ht : t≥s)
    (hw : w≥a*t-a-s+3) : 2*w≥2*t-s+2 := by
  have h := Int.mul_nonneg (show a-2≥0 by omega) (show t-1≥0 by omega)
  rw [Int.sub_mul, Int.mul_sub, Int.mul_sub] at h
  omega

theorem odd_large (a s t w d : Int) (hw : w≥a*t-s+2-d)
    (hd : 2*d≤2*(a-1)*t-s+2) : 2*w≥2*t-s+2 := by
  rw [Int.mul_sub, Int.sub_mul, Int.mul_assoc] at hd
  omega

theorem negative_budget (a i t w : Int) (ha : a≥2) (hi : i≥2) (ht : t≥i+1)
    (hw : w≥a*t) : w≥t+i+1 ∧ 2*w≥2*t+i+2 := by
  have h := Int.mul_nonneg (show a-2≥0 by omega) (show t≥0 by omega)
  rw [Int.sub_mul] at h
  omega

theorem even_large (a i t w d : Int) (hw : w≥a*(t+i)-i-d+1)
    (hd : d≤(a-1)*t+(a-2)*i) : w≥t+i+1 := by
  rw [Int.mul_add] at hw
  rw [Int.sub_mul,Int.sub_mul] at hd
  omega

theorem even_small (a i t w : Int) (ha : a≥2) (hi : i≥1) (ht : t≥0)
    (hw : w≥a*(t+i)-i+1) : w≥t+i+1 := by
  have h := Int.mul_nonneg (show a-2≥0 by omega) (show t+i≥0 by omega)
  rw [Int.sub_mul] at h
  omega

theorem even_positive_label (a i t w : Int) (ha : a≥2) (hi : i≥3)
    (ht : t≥2*i) (hw : w≥a*(t-i)) :
    w≥t-i ∧ 2*w≥2*t-i+1 := by
  have h := Int.mul_nonneg (show a-2≥0 by omega) (show t-i≥0 by omega)
  rw [Int.sub_mul] at h
  omega

-- The exceptional single label 3 in the leading-root direct series:
-- the two uncanceled factors cannot both be odd.
theorem one_three_parity (b : Nat) : (b+1)%2=0 ∨ (b+4)%2=0 := by omega

#print axioms reciprocal_cover
#print axioms direct_cover
#print axioms strict_budget
#print axioms odd_small
#print axioms even_large
#print axioms one_three_parity
end SignedCatalan136
