import Std

/-! Algebraic checks for the prime-resonance isolation argument.
These are exact rational-coordinate analogues, not a formalization of
PNT, discrepancy, complex analysis or infinite-product estimates. -/
namespace IsolatedResonance123

def mul (z w : Rat × Rat) : Rat × Rat :=
  (z.1*w.1-z.2*w.2, z.1*w.2+z.2*w.1)
def sub (z w : Rat × Rat) : Rat × Rat := (z.1-w.1,z.2-w.2)
def real (a : Rat) : Rat × Rat := (a,0)

-- Common-denominator identity for the logarithmic derivative of a pair.
theorem paired_derivative_numerator (p d z : Rat × Rat) :
    sub (mul p (sub (real 1) (mul d z)))
        (mul d (sub (real 1) (mul p z))) = sub p d := by
  rcases p with ⟨p1,p2⟩
  rcases d with ⟨d1,d2⟩
  rcases z with ⟨z1,z2⟩
  apply Prod.ext <;> simp [mul,sub,real] <;> grind

-- The endpoint cross-product cannot agree when the two root drifts differ.
theorem endpoint_det (a b : Rat) (p d : Rat × Rat) :
    sub (mul (sub (real b) p) (sub (real a) d))
        (mul (sub (real a) p) (sub (real b) d)) =
      mul (real (b-a)) (sub p d) := by
  rcases p with ⟨p1,p2⟩
  rcases d with ⟨d1,d2⟩
  apply Prod.ext <;> simp [mul,sub,real] <;> grind

theorem endpoint_distinct (a b : Rat) (p d : Rat × Rat)
    (hab : a ≠ b) (hpd : p ≠ d) :
    mul (sub (real b) p) (sub (real a) d) ≠
      mul (sub (real a) p) (sub (real b) d) := by
  intro he
  have h := endpoint_det a b p d
  rw [he] at h
  have h1 := congrArg Prod.fst h
  have h2 := congrArg Prod.snd h
  simp [mul,sub,real] at h1 h2
  have hn : b-a ≠ 0 := by grind
  have h1' : (b-a)*(p.1-d.1) = 0 := by grind
  have h2' : (b-a)*(p.2-d.2) = 0 := by grind
  have hp1 : p.1-d.1 = 0 := (Rat.mul_eq_zero.mp h1').resolve_left hn
  have hp2 : p.2-d.2 = 0 := (Rat.mul_eq_zero.mp h2').resolve_left hn
  apply hpd
  apply Prod.ext <;> grind

-- Exponent constraints for the medium-prime separation estimates.
theorem medium_exponents (h e d : Rat) (hh : 1 < h)
    (_he : 0 < e) (_hd : 0 < d)
    (he' : 8*e ≤ h-1) (hd' : 64*d ≤ h-1)
    (_hecap : e ≤ 1/8) (_hdcap : d ≤ 1/32) :
    1+e+d < h ∧ d < (h-1)/8 ∧ 2*d < h := by
  grind

theorem medium_negative (h e d : Rat) (hh : 1 < h) (_hh2 : h ≤ 2)
    (he : 0 ≤ e) (he' : 8*e ≤ h-1) (hd' : 64*d ≤ h-1) :
    -h+2*d+(1+e)*(2-h) < 0 := by
  have hp : 0 ≤ e*(h-1) := Rat.mul_nonneg he (by grind)
  grind

end IsolatedResonance123

#print axioms IsolatedResonance123.paired_derivative_numerator
#print axioms IsolatedResonance123.endpoint_det
#print axioms IsolatedResonance123.endpoint_distinct
#print axioms IsolatedResonance123.medium_exponents
#print axioms IsolatedResonance123.medium_negative
