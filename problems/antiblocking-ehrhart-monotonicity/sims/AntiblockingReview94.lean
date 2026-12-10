import Std

namespace AntiblockingReview94
set_option maxRecDepth 10000
set_option maxHeartbeats 0

-- Exact integer witnesses with the literal grid in the source.
def latticePoints (s : Nat) : Nat :=
  ((List.range (s+1)).flatMap fun a =>
    (List.range (s+1)).flatMap fun b =>
      (List.range (s+1)).flatMap fun c =>
        (List.range (s+1)).filterMap fun d =>
          if a+b+c+d <= 3*s then some () else none).length

theorem counts : latticePoints 1 = 15 ∧ latticePoints 2 = 76 ∧ latticePoints 3 = 241 := by decide

theorem consecutive_failure : latticePoints 1 * 3^4 < latticePoints 2 * 2^4 := by decide

theorem multiplicative_failure : latticePoints 1 * 4^4 < latticePoints 3 * 2^4 := by decide

-- Work with t=u+2 to make the difference a positive polynomial.
def numerator4 (t : Nat) := (t-1)*t*(t+1)*(t+2)

theorem numerator4_decreases (u : Nat) :
    numerator4 (u+3) * (u+2)^4 < numerator4 (u+2) * (u+3)^4 := by
  have h1 : u+3-1=u+2 := by omega
  have h2 : u+2-1=u+1 := by omega
  simp only [numerator4, h1, h2]
  have he :
    (u+1)*(u+2)*(u+2+1)*(u+2+2)*(u+3)^4 =
    (u+2)*(u+3)*(u+3+1)*(u+3+2)*(u+2)^4 +
    (2*u^6+28*u^5+155*u^4+426*u^3+587*u^2+338*u+24) := by grind
  rw [he]
  omega

-- Each extra positive factor (t+j)/t decreases as t increases.
theorem factor_decreases (t j : Nat) (hj : 0 < j) :
    (t+1+j)*t < (t+j)*(t+1) := by
  have he : (t+j)*(t+1) = (t+1+j)*t + j := by grind
  rw [he]
  omega

-- The numerator of d! times the omitted fraction for d=4+n.
def numerator : Nat → Nat → Nat
  | 0, t => numerator4 t
  | n+1, t => numerator n t * (t+n+3)

theorem omitted_decreases (n u : Nat) :
    numerator n (u+3) * (u+2)^(4+n) <
      numerator n (u+2) * (u+3)^(4+n) := by
  induction n with
  | zero => exact numerator4_decreases u
  | succ n ih =>
    have hp : 0 < (u+3+n+3)*(u+2) := Nat.mul_pos (by omega) (by omega)
    have hf : (u+3+n+3)*(u+2) < (u+2+n+3)*(u+3) := by
      have h := factor_decreases (u+2) (n+3) (by omega)
      have h1 : u+3 = u+2+1 := by omega
      rw [h1]
      simpa only [Nat.add_assoc] using h
    have H := Nat.lt_of_lt_of_le (Nat.mul_lt_mul_of_pos_right ih hp)
      (Nat.mul_le_mul_left (numerator n (u+2)*(u+3)^(4+n)) (Nat.le_of_lt hf))
    simpa only [numerator, Nat.add_succ, Nat.pow_succ,
      Nat.mul_assoc, Nat.mul_left_comm, Nat.mul_comm] using H

#print axioms factor_decreases
#print axioms omitted_decreases
#print axioms counts
#print axioms consecutive_failure
#print axioms multiplicative_failure
#print axioms numerator4_decreases
end AntiblockingReview94
