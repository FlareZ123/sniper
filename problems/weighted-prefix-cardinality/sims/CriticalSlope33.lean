import Std
set_option warningAsError true
set_option maxHeartbeats 0
namespace CriticalSlope33

-- In unnormalized integer masses, binary Bernoulli expansion at p=2/3
-- is T(r)+2*T(r-1), with denominator multiplied by 3. An additive
-- tail error therefore multiplies by at most 3 per expansion.
theorem expansion_error (x y x' y' e : Nat) (hx : x ≤ x'+e)
    (hy : y ≤ y'+e) : x+2*y ≤ x'+2*y'+3*e := by omega

-- Fractional bottom trimming is the minimum of the surviving total
-- and the previous upper tail; it is 1-Lipschitz in the previous tail.
theorem trim_error (R t t' e : Nat) (h : t ≤ t'+e) :
    min R t ≤ min R t'+e := by omega

-- Removing the protected/excluded stock of mass E and allowing dyadic
-- rounding Q loses at most E+Q from the ideal retained upper tail.
theorem excluded_tail (R T Er K E Q : Nat)
    (h1 : T ≤ Er+E) (h2 : min (R-E) Er ≤ K+Q)
    (h3 : E ≤ R) : min R T ≤ K+E+Q := by omega

-- A tail-dominant untrimmed distribution remains dominant after
-- bottom trimming. All normalization denominators have been cleared.
theorem normalized_trim_dominance (U D M T R : Nat)
    (hUD : U ≤ D) (hRM : R ≤ M) (h : U*M ≤ T*D) :
    U*R ≤ min R T * D := by
  by_cases hRT : R ≤ T
  · rw [Nat.min_eq_left hRT, Nat.mul_comm R D]
    exact Nat.mul_le_mul_right R hUD
  · rw [Nat.min_eq_right (by omega : T ≤ R)]
    exact Nat.le_trans (Nat.mul_le_mul_left U hRM) h

-- Extension of a fixed-length header of floor(theta*l) a's to any
-- longer integer-rank common-slope source. The floor is specified by
-- its two exact multiplication inequalities.
theorem header_extension (r d l j a A : Nat)
    (hd : 0 < d) (hr : r ≤ d) (hl : l ≤ j)
    (ha : a*d ≤ r*l) (ha' : r*l < (a+1)*d)
    (hA : A*d = r*j) : a ≤ A ∧ A-a ≤ j-l := by
  have h1 : r*l ≤ r*j := Nat.mul_le_mul_left r hl
  have h2 : a*d ≤ A*d := by omega
  have haa : a ≤ A := by
    by_cases hn : a ≤ A
    · exact hn
    · have hlt : A*d < a*d := Nat.mul_lt_mul_of_pos_right (by omega) hd
      omega
  refine ⟨haa, ?_⟩
  have heq : r*j = r*l + r*(j-l) := by
    have hj : j = l+(j-l) := by omega
    calc
      r*j = r*(l+(j-l)) := congrArg (fun x => r*x) hj
      _ = r*l+r*(j-l) := Nat.mul_add _ _ _
  have hrd : r*(j-l) ≤ d*(j-l) := Nat.mul_le_mul_right _ hr
  have hhi : A*d < (a+1)*d+d*(j-l) := by omega
  by_cases hn : A-a ≤ j-l
  · exact hn
  · have hbad : a+1+(j-l) ≤ A := by omega
    have hbad' := Nat.mul_le_mul_right d hbad
    rw [Nat.add_mul, Nat.mul_comm (j-l) d] at hbad'
    omega

-- Exact count control when every selected denomination is at least M.
theorem count_le_mass (xs : List Nat) (M : Nat)
    (h : ∀ x ∈ xs, M ≤ x) : xs.length*M ≤ xs.sum := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    have hx : M ≤ x := h x (by simp)
    have hs : ∀ y ∈ xs, M ≤ y := by intro y hy; exact h y (by simp [hy])
    have hi := ih hs
    simp only [List.length_cons,List.sum_cons,Nat.add_mul,Nat.one_mul]
    omega

#print axioms expansion_error
#print axioms trim_error
#print axioms excluded_tail
#print axioms normalized_trim_dominance
#print axioms header_extension
#print axioms count_le_mass
end CriticalSlope33
