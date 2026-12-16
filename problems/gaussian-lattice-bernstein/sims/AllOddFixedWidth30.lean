import Lean
open Lean Elab Tactic

-- Three macroscopic slopes with vanishing second elementary symmetric function.
theorem triple (x T : Int) : (x-3*T)*(x-6*T)*(x+2*T) = x^3-7*T*x^2+36*T^3 := by grind

-- Q(x) is the triple times x times an even polynomial in x.
theorem q_parts (x T P : Int) :
  x*P*((x-3*T)*(x-6*T)*(x+2*T)) = x^4*P-7*T*x^3*P+36*T^3*x*P := by
  rw [triple]; grind

-- If B/A = p/q in lowest terms, T = q U clears all denominators.
def far (p q U : Int) : Int := -7*q*U+36*p*q^2*U^3

theorem far_poly (p q U : Int) : q*far p q U = -7*q*(q*U)+36*p*(q*U)^3 := by
  simp [far]; grind

theorem count (k : Nat) (hk : k >= 2) : 1 + 2*(k-2) + 3 + 1 + 1 = (2*k+1)+1 := by omega

theorem amplification (k : Nat) (hk : k >= 2) : (2*k-2)+3 = 2*k+1 := by omega

theorem local_integrability (k : Nat) (hk : k >= 2) : (2*k-2)+1 < 2*k+2 := by omega

#print axioms triple
#print axioms q_parts
#print axioms far_poly
#print axioms count
#print axioms amplification
#print axioms local_integrability
