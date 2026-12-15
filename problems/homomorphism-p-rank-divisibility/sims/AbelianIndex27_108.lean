import Lean

set_option maxRecDepth 10000
set_option maxHeartbeats 0

theorem mixed_jacobi_det :
    ∀ b c r0 r1 r2 : Fin 3,
      r0 + r1 + r2 = 0 →
      b*c + r2 = r1 →
      r1*(r1-b*c)-r0*(r2-b*c) = 0 - (r1-r2)*(r1-r2) := by
  decide

theorem mixed_jacobi_nonzero :
    ∀ b c r0 r1 r2 : Fin 3,
      r0+r1+r2=0 →
      b*c+r2=r1 →
      r1*(r1-b*c)-r0*(r2-b*c) ≠ 0 →
      b ≠ 0 ∧ c ≠ 0 := by
  decide

#print axioms mixed_jacobi_det
#print axioms mixed_jacobi_nonzero
