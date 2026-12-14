import Std

namespace Compare115

def bit (b : Bool) : Int := if b then 1 else 0

def xor (a b : Bool) : Bool := a != b

theorem pairParity (a b : Bool) :
    2 * bit a * bit b = bit a + bit b - bit (xor a b) := by
  cases a <;> cases b <;> decide

theorem tripleParity (a b c : Bool) :
    4 * bit a * bit b * bit c = bit a + bit b + bit c -
      bit (xor a b) - bit (xor a c) - bit (xor b c) + bit (xor (xor a b) c) := by
  cases a <;> cases b <;> cases c <;> decide

theorem complementedColumn (w : Int) (a : Bool) :
    w * bit (!a) = w - w * bit a := by
  cases a <;> simp [bit]

-- The actual conditional tag identity uses powers of a common monomial.
theorem tagConditional (x : Int) :
    (x^2 + x^2)*(x^4+x^2) = (x^3+x)*(x^3+x^3) := by
  grind

theorem signedLocal (s : Bool) (x : Int) :
    1 - (if s then x else 1) = if s then 1-x else 0 := by
  cases s <;> simp

theorem pairCounts (a b : Int) : a*a+b*b-2*a*b=(a-b)*(a-b) := by
  grind

theorem markerUnique (n : Nat) :
    n < n+1 ∧ 4*(n+1) < 8*(n+1) ∧ n < 8*(n+1) := by omega

#print axioms pairParity
#print axioms tripleParity
#print axioms complementedColumn
#print axioms tagConditional
#print axioms signedLocal
#print axioms pairCounts
#print axioms markerUnique
end Compare115
