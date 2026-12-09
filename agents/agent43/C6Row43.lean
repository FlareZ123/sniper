import Std
set_option maxHeartbeats 0
set_option maxRecDepth 10000
namespace C6Row43
-- Fin 3 has ordinary addition and multiplication modulo three.
abbrev F3 := Fin 3

def tri (z0 b0 z1 b1 z2 b2 : F3) : F3 :=
  z0*z1*b2 + z0*z2*b1 + z1*z2*b0

def sum4 (a b c d : F3) : F3 := a+b+c+d

-- Literal arithmetic correspondence: no alternate or abstract field is used.
theorem addLiteral : ∀ a b : F3, (a+b).val = (a.val+b.val)%3 := by decide
theorem mulLiteral : ∀ a b : F3, (a*b).val = (a.val*b.val)%3 := by decide

-- Exactly the four within-row cubic polarization constraints.
theorem rank3RowSums : ∀ (z0 z1 z2 z3 b0 b1 b2 b3 : F3),
    tri z0 b0 z1 b1 z2 b2 = 1 →
    tri z0 b0 z1 b1 z3 b3 = 1 →
    tri z0 b0 z2 b2 z3 b3 = 1 →
    tri z1 b1 z2 b2 z3 b3 = 1 →
    sum4 z0 z1 z2 z3 = 0 ∧ sum4 b0 b1 b2 b3 = 2 := by decide

-- The full row is a proper binary-zero subset, so its scalar equations forbid
-- the forced values. This theorem checks all scalar inputs in the kernel.
theorem rank3RowContradiction (z0 z1 z2 z3 b0 b1 b2 b3 : F3)
    (h012 : tri z0 b0 z1 b1 z2 b2 = 1)
    (h013 : tri z0 b0 z1 b1 z3 b3 = 1)
    (h023 : tri z0 b0 z2 b2 z3 b3 = 1)
    (h123 : tri z1 b1 z2 b2 z3 b3 = 1)
    (hrow : sum4 z0 z1 z2 z3 = 0 → sum4 b0 b1 b2 b3 = 1) : False := by
  obtain ⟨hz, hb⟩ := rank3RowSums z0 z1 z2 z3 b0 b1 b2 b3 h012 h013 h023 h123
  have h := hrow hz
  rw [hb] at h
  contradiction
#print axioms addLiteral
#print axioms mulLiteral
#print axioms rank3RowSums
#print axioms rank3RowContradiction
end C6Row43
