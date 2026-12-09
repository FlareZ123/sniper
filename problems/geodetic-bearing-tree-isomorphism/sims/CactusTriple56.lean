import Std
namespace CactusTriple56

/-- The selected common arm contributes at least b*e to the full dot product. -/
theorem score_mul (a b c e dot : Nat) (h : b * e <= dot) :
    (a + b) * (c + e) <= a * c + dot + (c * b + a * e) := by
  calc
    (a + b) * (c + e) = a * c + b * e + (c * b + a * e) := by
      simp only [Nat.add_mul, Nat.mul_add]
      ac_rfl
    _ <= a * c + dot + (c * b + a * e) :=
      Nat.add_le_add_right (Nat.add_le_add_left h _) _

/-- Product of the three pairwise scores. -/
theorem triple_product (x y z : Nat) :
    (x*y)*(x*z)*(y*z) = (x*y*z)^2 := by
  simp only [Nat.pow_succ, Nat.pow_zero, Nat.one_mul]
  ac_rfl

/-- Mass n+1 is additive under binary merging, so total mass doubles. -/
theorem mass_double (x y z : Nat) : (x+y)+(x+z)+(y+z) = 2*(x+y+z) := by omega

theorem seed_product : (12+12)*(16+16)*(68+64) = (101376 : Nat) := by decide

theorem seed_mass : (10+1)+(11+1)+(16+1) = (40 : Nat) := by decide

theorem strict_four_thirds : 4^40 < (101376 : Nat)*3^40 := by decide

#print axioms score_mul
#print axioms triple_product
#print axioms mass_double
#print axioms seed_product
#print axioms seed_mass
#print axioms strict_four_thirds
end CactusTriple56
