import Std

namespace SquareProjection25

theorem good_identity (a b : Nat) :
    16 * (3*a+b)*a + (8*a*b+3*b*b) = 3*(4*a+b)*(4*a+b) := by
  grind

theorem good_diag (p q : Nat) (hp : p ≤ q) (hgood : 3*q ≤ 4*p) :
    16*p*(q-p) ≤ 3*q*q := by
  let a := q-p
  let b := p-3*a
  have ha : q = p+a := by omega
  have hb : p = 3*a+b := by omega
  have hq : q = 4*a+b := by omega
  calc
    16*p*(q-p) = 16*(3*a+b)*a := by rw [← show a = q-p from rfl, hb]
    _ ≤ 3*(4*a+b)*(4*a+b) := by
      have h := good_identity a b
      omega
    _ = 3*q*q := by rw [← hq]

theorem all_identity (a b : Nat) :
    4*a*(a+b)+b*b = (2*a+b)*(2*a+b) := by
  grind

theorem all_diag (p q : Nat) (hp : p ≤ q) :
    4*p*(q-p) ≤ q*q := by
  by_cases h : 2*p ≤ q
  · let b := q-2*p
    have hb : q = 2*p+b := by omega
    have hdiff : q-p = p+b := by omega
    rw [hdiff, hb]
    have he := all_identity p b
    omega
  · let a := q-p
    let b := p-a
    have hp' : p = a+b := by omega
    have hq : q = 2*a+b := by omega
    calc
      4*p*(q-p) = 4*a*(a+b) := by
        rw [← show a = q-p from rfl, hp']
        grind
      _ ≤ (2*a+b)*(2*a+b) := by
        have he := all_identity a b
        omega
      _ = q*q := by rw [← hq]

#print axioms good_identity
#print axioms good_diag
#print axioms all_identity
#print axioms all_diag

end SquareProjection25
