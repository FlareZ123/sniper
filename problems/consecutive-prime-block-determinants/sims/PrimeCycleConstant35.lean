import Std

/-! Arithmetic kernel for the constant cycle-length compression of Agent 35.
The rational interpolation and prime-window geometry are proved in the
manuscript; these declarations certify the dyadic domination and cut bounds. -/

namespace PrimeCycleConstant35

theorem powDominatesOffset (k : Nat) :
    10 * (k + 7) + 24 < 2 ^ (k + 7) := by
  induction k with
  | zero => decide
  | succ k ih =>
    rw [show Nat.succ k + 7 = (k + 7) + 1 by omega, Nat.pow_succ]
    omega

theorem dyadicDomination (u D : Nat) (hu : 7 ≤ u) (hD : 2 ^ u ≤ D) :
    10 * u + 24 < D := by
  have heq : u - 7 + 7 = u := by omega
  have h := powDominatesOffset (u - 7)
  rw [heq] at h
  omega

theorem dyadicPrecision (u : Nat) :
    5 * (2 * u + 4) + 2 = 10 * u + 22 := by omega

theorem cutA (g n b : Nat) (hg : g ≤ 3)
    (hn : n + 1 ≤ (g + 1) * b) : n + 1 ≤ 4 * b :=
  Nat.le_trans hn (Nat.mul_le_mul_right b (by omega))

theorem cutB (g n b : Nat) (hg : g ≤ 5)
    (hn : n + 1 ≤ (g + 1) * b) : n + 1 ≤ 6 * b :=
  Nat.le_trans hn (Nat.mul_le_mul_right b (by omega))

theorem segmentConstant :
    257 * 4 ^ 6 * 6 ^ 6 = 49113464832 := by decide

theorem cycleConstant :
    6 * 257 * 4 ^ 6 * 6 ^ 6 = 294680788992 := by decide

#print axioms powDominatesOffset
#print axioms dyadicDomination
#print axioms dyadicPrecision
#print axioms cutA
#print axioms cutB
#print axioms segmentConstant
#print axioms cycleConstant

end PrimeCycleConstant35
