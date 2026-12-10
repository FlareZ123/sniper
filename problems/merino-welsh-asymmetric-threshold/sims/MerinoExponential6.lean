import Std
set_option maxHeartbeats 0
set_option maxRecDepth 100000
set_option linter.unusedSimpArgs false
namespace MerinoExponential6
theorem powTimesIndex (j : Nat) (hj : 1 <= j) : (j+1)*(j+1) <= 2^(j+1)*j := by
  induction j with
  | zero => omega
  | succ j ih =>
    by_cases h : j < 2
    · have h' : j=0 ∨ j=1 := by omega
      rcases h' with h0 | h1
      · subst j; decide
      · subst j; decide
    · have H := ih (by omega)
      rw [Nat.pow_succ]
      have H1 : 2 * ((j+1)*(j+1)) <= 2 * (2^(j+1)*j) := Nat.mul_le_mul_left 2 H
      have H2 : 2 * (2^(j+1)*j) <= (2^(j+1)*2)*(j+1) := by
        have H' := Nat.mul_le_mul_left (2 * 2^(j+1)) (show j <= j+1 by omega)
        simpa only [Nat.mul_assoc, Nat.mul_comm, Nat.mul_left_comm] using H'
      have H3 : (j+1+1)*(j+1+1) <= 2*((j+1)*(j+1)) := by
        obtain ⟨d,hd⟩ := Nat.exists_eq_add_of_le (show 2<=j by omega)
        subst j
        simp only [Nat.add_mul, Nat.mul_add, Nat.mul_one, Nat.one_mul]
        omega
      exact Nat.le_trans H3 (Nat.le_trans H1 H2)
theorem completeSquare (j w : Int) :
    4*(j+1)*(6-3*j*w+j*(j+1)*w*w) =
      j*(2*(j+1)*w-3)*(2*(j+1)*w-3)+15*j+24 := by
  grind
theorem exceptionalBound (t h : Nat) (ht : 1<=t) (hh : 1<=h) :
    (1+t*h)*(1+t*h) <= (t*h)*(t*h)+3*(t*h) := by
  have h1 : 1 <= t*h := Nat.mul_pos ht hh
  simp only [Nat.add_mul, Nat.mul_add, Nat.mul_one, Nat.one_mul]
  omega
theorem capSquarePositive (c : Nat) (hc : 1 <= c) : 5 < 3*c*c+6*c := by
  have h : 1<=c*c := Nat.mul_pos hc hc
  omega
theorem switchIdentity (p q : Int) : 16*(p-q)-9*p=7*p-16*q := by omega
#print axioms powTimesIndex
#print axioms completeSquare
#print axioms exceptionalBound
#print axioms capSquarePositive
#print axioms switchIdentity
end MerinoExponential6
