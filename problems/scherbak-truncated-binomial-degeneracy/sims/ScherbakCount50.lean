import Lean

/- Arithmetic only. The Wronskian and asymptotic sieve arguments are in the note. -/
theorem even_param_divisor_identity (a p q A B : Int)
    (hA : p*A = a^2) (hB : q*B = (a+1)^2) :
    ((2*a)^2-4*(a^2-q*A))*(4*(p*B-a^2)+(2*a)^2) =
      (2*a)^2*(2*a+2)^2 := by
  calc
    _ = 16*(p*A)*(q*B) := by grind
    _ = (2*a)^2*(2*a+2)^2 := by rw [hA,hB]; grind

theorem even_param_run_equation (a p q A B : Int)
    (hA : p*A = a^2) (hB : q*B = (a+1)^2) :
    (2*a)^2*(p*B-a^2-2*a-1) =
      (a^2-q*A)*((2*a)^2+4*(p*B-a^2)) := by
  have h := even_param_divisor_identity a p q A B hA hB
  grind

theorem even_param_admissible (a p q A B : Int)
    (ha : 2 <= a) (hq : 1 <= q) (hAp : 1 <= A) (hBp : 1 <= B)
    (hpq : 2*q <= p) (hA : p*A = a^2) (hB : q*B = (a+1)^2) :
    1 <= a^2-q*A ∧ 2*a+(a^2-q*A)+2 <= p*B-a^2 := by
  have h1 := Int.mul_le_mul_of_nonneg_right hpq (by omega : 0 <= A)
  have h2 := Int.mul_le_mul_of_nonneg_right hpq (by omega : 0 <= B)
  have h3 : 0 < q*A := Int.mul_pos (by omega) (by omega)
  have h4 : 2*(q*A) <= a^2 := by rw [← hA]; simpa [Int.mul_assoc] using h1
  have h5 : 2*((a+1)^2) <= p*B := by rw [← hB]; simpa [Int.mul_assoc] using h2
  have h6 : (a+1)^2 = a^2+2*a+1 := by grind
  omega

theorem even_param_ratio_recovered (a p q A : Int)
    (hA : p*A = a^2) :
    p*(a^2-(a^2-q*A)) = q*a^2 := by grind

#print axioms even_param_divisor_identity
#print axioms even_param_run_equation
#print axioms even_param_admissible
#print axioms even_param_ratio_recovered
