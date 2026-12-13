import Std

/- Arithmetic certificate for the four-branch obstruction. All variables
   are integer lifts of a common-denominator rational model; the analytic
   proof uses the corresponding ordered-real inequalities. -/
theorem four_branch_interval (D r0 r1 r2 r3 : Int)
    (h0 : 3*D < 8*r0) (h0' : 8*r0 < 5*D)
    (h1 : 3*D < 8*r1) (h1' : 8*r1 < 5*D)
    (h2 : 3*D < 8*r2) (h2' : 8*r2 < 5*D)
    (h3 : 3*D < 8*r3) (h3' : 8*r3 < 5*D) :
    -D < 2*(r0+r2-r1-r3) ∧ 2*(r0+r2-r1-r3) < D := by
  omega

theorem odd_multiple_outside (D k v : Int) (hD : 0 < D)
    (hv : v = (2*k+1)*D) : v ≤ -D ∨ D ≤ v := by
  by_cases hk : 0 ≤ k
  · right
    have h : (1 : Int) ≤ 2*k+1 := by omega
    have hh := Int.mul_le_mul_of_nonneg_right h (Int.le_of_lt hD)
    simpa [hv] using hh
  · left
    have h : 2*k+1 ≤ (-1 : Int) := by omega
    have hh := Int.mul_le_mul_of_nonneg_right h (Int.le_of_lt hD)
    simpa [hv] using hh

theorem four_branch_impossible (D k r0 r1 r2 r3 : Int) (hD : 0 < D)
    (h0 : 3*D < 8*r0) (h0' : 8*r0 < 5*D)
    (h1 : 3*D < 8*r1) (h1' : 8*r1 < 5*D)
    (h2 : 3*D < 8*r2) (h2' : 8*r2 < 5*D)
    (h3 : 3*D < 8*r3) (h3' : 8*r3 < 5*D)
    (he : 2*(r0+r2-r1-r3) = (2*k+1)*D) : False := by
  obtain ⟨hl,hu⟩ := four_branch_interval D r0 r1 r2 r3 h0 h0' h1 h1' h2 h2' h3 h3'
  rcases odd_multiple_outside D k _ hD he with hh | hh <;> omega

theorem sqrt_five_range_square : (2 : Nat)^2 < 5 ∧ 9*5 < 8^2 := by decide

#print axioms four_branch_interval
#print axioms odd_multiple_outside
#print axioms four_branch_impossible
#print axioms sqrt_five_range_square
