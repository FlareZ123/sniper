import Std

namespace PairFlow30

-- A two-copy cut assigns p,q ∈ {0,1}; the numerator of x is 1+p-q.
theorem cutBox (p q : Int) (hp : 0 ≤ p ∧ p ≤ 1) (hq : 0 ≤ q ∧ q ≤ 1) :
    0 ≤ 1 + p - q ∧ 1 + p - q ≤ 2 := by omega

theorem cutPair (p₁ q₁ p₂ q₂ : Int) (h₁ : p₁ ≤ q₂) (h₂ : p₂ ≤ q₁) :
    (1 + p₁ - q₁) + (1 + p₂ - q₂) ≤ 2 := by omega

theorem cutShift (p₁ q₁ p₂ q₂ : Int) (hp : p₂ ≤ p₁) (hq : q₁ ≤ q₂) :
    1 + p₂ - q₂ ≤ 1 + p₁ - q₁ := by omega

theorem cutObjective (a ps qs f : Int) (h : f = a - ps + qs) :
    a + ps - qs = 2*a-f := by omega

theorem capBox (z : Int) (h : 0 ≤ z ∧ z ≤ 2) :
    2 ≤ 2+z ∧ 2+z ≤ 4 := by omega

theorem capPair (z₁ z₂ : Int) (h : z₁ + z₂ ≤ 2) :
    (2+z₁)+(2+z₂) ≤ 6 := by omega

theorem capTriple (x y z : Int) (hx : x ≤ 4) (hy : y ≤ 4) (hz : z ≤ 4) :
    x+y+z ≤ 12 := by omega

theorem exactNine :
    2*(6216210 : Int)-4163808=8268612 ∧
    4*(6216210 : Int)-4163808=6*3450172 ∧
    3782350-3450172=332178 ∧
    3*332178=996534 ∧
    (3782350-2081904)*93291=77293*(6216210-4163808) := by decide

#print axioms cutBox
#print axioms cutPair
#print axioms cutShift
#print axioms cutObjective
#print axioms capBox
#print axioms capPair
#print axioms capTriple
#print axioms exactNine
end PairFlow30
