import Std

/-! Scalar certificate for the uniform weak-triangle replacement (Agent 22). -/

def deficit (s a u b : Int) : Int :=
  -(b*b)+(2*(s+1)*u-1)*b-(s+1)*a*u*(u+1)+2*a

theorem quadratic_concavity (b lo hi c d : Int)
    (hl : lo ≤ b) (hh : b ≤ hi)
    (h1 : -(lo*lo)+c*lo+d > 0) (h2 : -(hi*hi)+c*hi+d > 0) :
    -(b*b)+c*b+d > 0 := by
  by_cases hc : b+lo ≤ c
  · have hm := Int.mul_nonneg (show 0 ≤ b-lo by omega) (show 0 ≤ c-b-lo by omega)
    simp only [Int.sub_mul, Int.mul_sub] at hm
    rw [Int.mul_comm b c, Int.mul_comm lo b, Int.mul_comm lo c] at hm
    omega
  · have hm := Int.mul_nonneg (show 0 ≤ hi-b by omega) (show 0 ≤ b+hi-c by omega)
    simp only [Int.sub_mul, Int.mul_sub, Int.mul_add] at hm
    rw [Int.mul_comm hi b, Int.mul_comm hi c, Int.mul_comm b c] at hm
    omega

theorem deficit_interval (s a u b lo hi : Int) (hl : lo ≤ b) (hh : b ≤ hi)
    (h1 : deficit s a u lo > 0) (h2 : deficit s a u hi > 0) :
    deficit s a u b > 0 := by
  unfold deficit at *
  have h := quadratic_concavity b lo hi (2*(s+1)*u-1) (-((s+1)*a*u*(u+1))+2*a) hl hh
  -- Arithmetic associativity and the sign of the fixed term.
  have h' := h (by omega) (by omega)
  omega

-- All small intervals in the weak-triangle argument, including the two
-- exceptional-pair lower-support exclusions.
theorem small_intervals :
    (deficit 8 6 3 29 > 0 ∧ deficit 8 6 3 34 > 0 ∧ deficit 8 6 4 35 > 0) ∧
    (deficit 8 6 3 23 > 0 ∧ deficit 8 6 3 29 > 0) ∧
    (deficit 9 7 3 24 > 0 ∧ deficit 9 7 3 36 > 0) ∧
    (deficit 10 8 3 30 > 0 ∧ deficit 10 8 3 32 > 0) ∧
    (deficit 10 8 4 34 > 0 ∧ deficit 10 8 4 46 > 0) ∧
    (deficit 11 9 4 37 > 0 ∧ deficit 11 9 4 55 > 0) ∧
    (deficit 9 6 3 23 > 0 ∧ deficit 9 6 3 29 > 0) ∧
    (deficit 10 7 3 29 > 0 ∧ deficit 10 7 3 36 > 0) := by decide

theorem same_even_1 (t : Int) (ht : 0 ≤ t) :
    deficit (2*t + 10) (2*t + 8) (t + 4) (2*(t*t) + 19*t + 46) > 0 := by
  have he : deficit (2*t + 10) (2*t + 8) (t + 4) (2*(t*t) + 19*t + 46) = 2*(t*t*t) + 25*(t*t) + 105*t + 142 := by
    unfold deficit
    grind
  rw [he]
  have hs : 0 ≤ t*t := Int.mul_nonneg ht ht
  have hc : 0 ≤ t*t*t := Int.mul_nonneg hs ht
  omega

theorem same_even_2 (t : Int) (ht : 0 ≤ t) :
    deficit (2*t + 10) (2*t + 8) (t + 4) (2*(t*t) + 21*t + 54) > 0 := by
  have he : deficit (2*t + 10) (2*t + 8) (t + 4) (2*(t*t) + 21*t + 54) = 2*(t*t*t) + 21*(t*t) + 63*t + 38 := by
    unfold deficit
    grind
  rw [he]
  have hs : 0 ≤ t*t := Int.mul_nonneg ht ht
  have hc : 0 ≤ t*t*t := Int.mul_nonneg hs ht
  omega

theorem same_odd_1 (t : Int) (ht : 0 ≤ t) :
    deficit (2*t + 7) (2*t + 5) (t + 3) (2*(t*t) + 13*t + 22) > 0 := by
  have he : deficit (2*t + 7) (2*t + 5) (t + 3) (2*(t*t) + 13*t + 22) = 2*(t*t*t) + 19*(t*t) + 67*t + 80 := by
    unfold deficit
    grind
  rw [he]
  have hs : 0 ≤ t*t := Int.mul_nonneg ht ht
  have hc : 0 ≤ t*t*t := Int.mul_nonneg hs ht
  omega

theorem same_odd_2 (t : Int) (ht : 0 ≤ t) :
    deficit (2*t + 7) (2*t + 5) (t + 3) (2*(t*t) + 15*t + 27) > 0 := by
  have he : deficit (2*t + 7) (2*t + 5) (t + 3) (2*(t*t) + 15*t + 27) = 2*(t*t*t) + 19*(t*t) + 63*t + 70 := by
    unfold deficit
    grind
  rw [he]
  have hs : 0 ≤ t*t := Int.mul_nonneg ht ht
  have hc : 0 ≤ t*t*t := Int.mul_nonneg hs ht
  omega

theorem next_odd_1 (t : Int) (ht : 0 ≤ t) :
    deficit (2*t + 13) (2*t + 11) (t + 5) (2*(t*t) + 21*t + 55) > 0 := by
  have he : deficit (2*t + 13) (2*t + 11) (t + 5) (2*(t*t) + 21*t + 55) = 2*(t*t*t) + 21*(t*t) + 59*t + 22 := by
    unfold deficit
    grind
  rw [he]
  have hs : 0 ≤ t*t := Int.mul_nonneg ht ht
  have hc : 0 ≤ t*t*t := Int.mul_nonneg hs ht
  omega

theorem next_odd_2 (t : Int) (ht : 0 ≤ t) :
    deficit (2*t + 13) (2*t + 11) (t + 5) (2*(t*t) + 25*t + 79) > 0 := by
  have he : deficit (2*t + 13) (2*t + 11) (t + 5) (2*(t*t) + 25*t + 79) = 2*(t*t*t) + 29*(t*t) + 127*t + 142 := by
    unfold deficit
    grind
  rw [he]
  have hs : 0 ≤ t*t := Int.mul_nonneg ht ht
  have hc : 0 ≤ t*t*t := Int.mul_nonneg hs ht
  omega

theorem next_even_low_1 (t : Int) (ht : 0 ≤ t) :
    deficit (2*t + 12) (2*t + 10) (t + 4) (2*(t*t) + 19*t + 45) > 0 := by
  have he : deficit (2*t + 12) (2*t + 10) (t + 4) (2*(t*t) + 19*t + 45) = 2*(t*t*t) + 19*(t*t) + 51*t + 30 := by
    unfold deficit
    grind
  rw [he]
  have hs : 0 ≤ t*t := Int.mul_nonneg ht ht
  have hc : 0 ≤ t*t*t := Int.mul_nonneg hs ht
  omega

theorem next_even_low_2 (t : Int) (ht : 0 ≤ t) :
    deficit (2*t + 12) (2*t + 10) (t + 4) (2*(t*t) + 21*t + 53) > 0 := by
  have he : deficit (2*t + 12) (2*t + 10) (t + 4) (2*(t*t) + 21*t + 53) = 2*(t*t*t) + 23*(t*t) + 77*t + 70 := by
    unfold deficit
    grind
  rw [he]
  have hs : 0 ≤ t*t := Int.mul_nonneg ht ht
  have hc : 0 ≤ t*t*t := Int.mul_nonneg hs ht
  omega

theorem next_even_high_1 (t : Int) (ht : 0 ≤ t) :
    deficit (2*t + 12) (2*t + 10) (t + 5) (2*(t*t) + 21*t + 53) > 0 := by
  have he : deficit (2*t + 12) (2*t + 10) (t + 5) (2*(t*t) + 21*t + 53) = 2*(t*t*t) + 27*(t*t) + 115*t + 148 := by
    unfold deficit
    grind
  rw [he]
  have hs : 0 ≤ t*t := Int.mul_nonneg ht ht
  have hc : 0 ≤ t*t*t := Int.mul_nonneg hs ht
  omega

theorem next_even_high_2 (t : Int) (ht : 0 ≤ t) :
    deficit (2*t + 12) (2*t + 10) (t + 5) (2*(t*t) + 23*t + 67) > 0 := by
  have he : deficit (2*t + 12) (2*t + 10) (t + 5) (2*(t*t) + 23*t + 67) = 2*(t*t*t) + 31*(t*t) + 161*t + 274 := by
    unfold deficit
    grind
  rw [he]
  have hs : 0 ≤ t*t := Int.mul_nonneg ht ht
  have hc : 0 ≤ t*t*t := Int.mul_nonneg hs ht
  omega

#print axioms quadratic_concavity
#print axioms deficit_interval
#print axioms small_intervals
#print axioms same_even_1
#print axioms same_even_2
#print axioms same_odd_1
#print axioms same_odd_2
#print axioms next_odd_1
#print axioms next_odd_2
#print axioms next_even_low_1
#print axioms next_even_low_2
#print axioms next_even_high_1
#print axioms next_even_high_2
