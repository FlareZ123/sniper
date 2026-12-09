import Std

namespace NineMinimum41

-- Integer incidence consequences. e is the dual direction excess, W the
-- total normal weight, and D the sum of the two nonnegative defects.
theorem excessBound (e W D : Int) (he : 0 ≤ e) (hD : 0 ≤ D)
    (hW : W = 50 + 9*e) (hdef : D = 380 - 4*W) : e ≤ 5 := by omega

theorem zeroDirectionBudget (e T : Int) (he : e ≤ 4)
    (hT : T = 5 + 10*e) : T + 45 < 91 := by omega

theorem equalityNormalCount (W F : Int) (hW : W = 95)
    (hF : W = 5*F) : F = 19 := by omega

theorem fullNormalCount (e W F : Int) (he0 : 0 ≤ e) (he4 : e ≤ 4)
    (hW : W = 50 + 9*e) (hF : W = 5*F) : e = 0 ∧ F = 10 := by omega

theorem intermediateHasZero (e w : Int) (he : e ≤ 4) (hw : w ≤ 4) :
    e + w < 10 := by omega

theorem weightedPartnersImpossible (e n2 n3 D : Int)
    (he : e ≤ 4) (h2 : n2 ≥ 7-e) (h3 : n3 ≥ 8-e)
    (hD : D = 180-36*e) (hcost : D ≥ 24*n2 + 60*n3) : False := by omega

theorem smallSlice (a b c d : Nat) (ha : a > 0) (hb : b > 0)
    (hc : c > 0) (hs : a+b+c+d = 5) : a = 1 ∨ b = 1 ∨ c = 1 := by omega

theorem normalLineCount (n t : Int) (hn0 : 0 ≤ n) (hn10 : n ≤ 10)
    (ht : 0 ≤ t) (h : 5*n = 5 + 9*t) : n = 1 ∨ n = 10 := by omega

-- Explicit nine-element field. The algebraic proof in the manuscript
-- uses F_3[i] and not any assumption about integer multiplication mod 9.
def add (a b : Fin 9) : Fin 9 := ⟨(a.val%3+b.val%3)%3 +
  3*((a.val/3+b.val/3)%3), by omega⟩
def mul (a b : Fin 9) : Fin 9 := ⟨(a.val%3*(b.val%3)+2*(a.val/3)*(b.val/3))%3 +
  3*((a.val%3*(b.val/3)+(a.val/3)*(b.val%3))%3), by omega⟩
def sq (a : Fin 9) := mul a a
def four (a : Fin 9) := sq (sq a)
def two : Fin 9 := 2

def neg (a : Fin 9) : Fin 9 := mul two a
def sub (a b : Fin 9) := add a (neg b)

-- If the two high coefficients vanish, the punctured graph is quadratic
-- or affine plus a pure fourth power. The same coefficient equations
-- distinguish the two pencil wing forms.
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem coefficientDichotomy : ∀ a b c : Fin 9,
  mul b c = 0 → add (sq b) (mul two (mul a c)) = 0 →
  (c = 0 ∧ b = 0) ∨ (c ≠ 0 ∧ b = 0 ∧ a = 0) := by decide +kernel

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem quarticCollision : ∀ a b c : Fin 9,
  c = add a b → sub (add (sq a) (sq b)) (sq c) = 1 →
  sub (add (four a) (four b)) (four c) = 1 → a = b := by decide +kernel

#print axioms excessBound
#print axioms zeroDirectionBudget
#print axioms equalityNormalCount
#print axioms fullNormalCount
#print axioms intermediateHasZero
#print axioms weightedPartnersImpossible
#print axioms smallSlice
#print axioms normalLineCount
#print axioms coefficientDichotomy
#print axioms quarticCollision
end NineMinimum41
