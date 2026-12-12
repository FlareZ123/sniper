import Std

namespace SignedPathSwitch8

/-- A positive path in a two-path exchange cube is mixed if its subset of
    odd exchange directions is nonempty and proper.  No such zero phase
    subset, and total phase 3, force the two possible cube profiles. -/
theorem cube_profile (k e : Nat) (ht : (k + 2*e) % 4 = 3)
    (hn : ∀ j ≤ k, ∀ h ≤ e, (j+2*h)%4=0 → j=0 ∨ j=k) :
    (k=3 ∧ e=0) ∨ (k=1 ∧ e%2=1) := by
  have hk : k%2=1 := by omega
  by_cases he : e=0
  · left
    have hb : ¬ 4 < k := by
      intro h
      have hh := hn 4 (by omega) 0 (by omega) (by decide)
      omega
    omega
  · right
    have hb : ¬ 2 < k := by
      intro h
      have hh := hn 2 (by omega) 1 (by omega) (by decide)
      omega
    omega

/-- In a cube of three +i exchanges, exactly three binary choices have
    phase 2 and exactly one has phase 0. -/
def cube3 : List Nat := [0,1,1,2,1,2,2,3]

theorem cube_three_count : cube3.count 2 = 3 ∧ cube3.count 0 = 1 := by decide

/-- Toggling one exchange of phase 2 interchanges phases 0 and 2. -/
theorem toggle_two (r : Nat) : (r%4=0 ↔ (r+2)%4=2) ∧
    (r%4=2 ↔ (r+2)%4=0) := by omega

/-- An odd exchange with some selected and some unselected +i directions
    provides both kinds of imaginary neighbor. -/
theorem mixed_neighbors (j h : Nat) (hz : (j+2*h)%4=0) (hj : 0<j) :
    (j+1+2*h)%4=1 ∧ (j-1+2*h)%4=3 := by omega

/-- At imaginary cancellation, either of the coefficientwise inequalities
    rules out positive real transfer in the corresponding one-polarity case. -/
theorem single_polarity (N R I J : Int) (h : I=J) (hi : 0<I)
    (hineq : R*J ≤ N*I) : ¬ N<R := by
  intro hn
  have hm := Int.mul_lt_mul_of_pos_right hn hi
  rw [← h] at hineq
  omega

/-- The two-factor mixed-polarity obstruction has strictly negative real
    transfer at imaginary cancellation.  This version clears the positive
    denominator d. -/
theorem two_factor_obstruction (a d u v : Int) (ha : 0<a) (hd : 0<d)
    (h : u*d=a*v) : d*(-a*d-u*v) < 0 := by
  have hd2 : 0<d*d := Int.mul_pos hd hd
  have ha2 : 0<a*(d*d) := Int.mul_pos ha hd2
  have hv : 0≤v*v := by
    by_cases h : 0≤v
    · exact Int.mul_nonneg h h
    · exact Int.mul_nonneg_of_nonpos_of_nonpos (by omega) (by omega)
  have hav : 0≤a*(v*v) := Int.mul_nonneg (Int.le_of_lt ha) hv
  have h1 : d*(-a*d-u*v) = -(a*(d*d)) - (u*d)*v := by
    simp only [Int.mul_sub, Int.neg_mul, Int.mul_neg, Int.mul_assoc]
    rw [Int.mul_left_comm d a d, Int.mul_left_comm d u v]
  rw [h1,h,Int.mul_assoc]
  omega

#print axioms cube_profile
#print axioms cube_three_count
#print axioms toggle_two
#print axioms mixed_neighbors
#print axioms single_polarity
#print axioms two_factor_obstruction

end SignedPathSwitch8
