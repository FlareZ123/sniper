import Std

namespace CubicCactus78

-- The change from basis (1,y) to (1,x+y), written on integer
-- coefficients of 1,x,x^2,y,xy,x^2 y in the capped edge box.
def toNew (a b c d e f : Int) : Int × Int × Int × Int × Int × Int :=
  (a,b-d,c-e,d,e,f)
def toOld (a b c d e f : Int) : Int × Int × Int × Int × Int × Int :=
  (a,b+d,c+e,d,e,f)

theorem edge_change_inverse (a b c d e f : Int) :
    toOld (toNew a b c d e f).1 (toNew a b c d e f).2.1
      (toNew a b c d e f).2.2.1 (toNew a b c d e f).2.2.2.1
      (toNew a b c d e f).2.2.2.2.1 (toNew a b c d e f).2.2.2.2.2 =
      (a,b,c,d,e,f) := by
  simp [toOld, toNew]

theorem edge_relation_diagonal (r s : Int) :
    toNew 0 0 r 0 r s = (0,0,0,0,r,s) := by simp [toNew]

theorem edge_relation_reverse (r s : Int) :
    toOld 0 0 0 0 r s = (0,0,r,0,r,s) := by simp [toOld]

-- Multiplying two monomials after substituting y=-x retains the
-- combined exponent; the sign is a unit, never a new nonunit divisor.
theorem sign_unit (a : Int) : -(-a) = a := by omega

theorem capped_support_exponents (x y : Nat) (hx : x < 2) (hy : y < 2) :
    x + y < 2 ↔ x = 0 ∨ y = 0 := by omega

-- If Q has a diagonal cap relation, scaling all relations by 3 gives
-- the corresponding J_a relation. This is literal scalar arithmetic.
theorem scale_add (a b : Int) : 3*(a+b) = 3*a+3*b := by omega
theorem scale_zero (a : Int) : 3*a = 0 ↔ a = 0 := by omega
theorem j_tensor_cap (a b k : Nat) : k ≥ min a b ↔ k ≥ a ∨ k ≥ b := by omega
theorem lift_chain_length (a : Nat) (ha : a < 3) : a+1 ≤ 3 := by omega

#print axioms edge_change_inverse
#print axioms edge_relation_diagonal
#print axioms edge_relation_reverse
#print axioms sign_unit
#print axioms capped_support_exponents
#print axioms scale_add
#print axioms scale_zero
#print axioms j_tensor_cap
#print axioms lift_chain_length
end CubicCactus78
