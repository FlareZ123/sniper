import Std
namespace Resonance82
set_option maxHeartbeats 1000000

-- The resonant rank equation has no odd explicit powers of the rank parameter.
-- For any scalar sequences satisfying the coefficient recurrence of
-- v(u)=(1-Au)v(Qu)+u^2 v(Q^2u), zero constant determines the zero solution.
theorem zeroHomogeneous (Q A : Rat) (v : Nat → Rat)
    (h0 : v 0 = 0) (h1 : (1-Q)*v 1 = -A*v 0)
    (h : ∀ n : Nat, (1-Q^(n+2))*v (n+2) = -A*Q^(n+1)*v (n+1)+Q^(2*n)*v n)
    (hnz : ∀ n : Nat, 1-Q^(n+1) ≠ 0) : ∀ n, v n=0 := by
  have h1' : v 1=0 := by
    have hz := hnz 0
    simp at hz
    rw [h0] at h1
    grind
  intro n
  have step : ∀ k : Nat, v k=0 ∧ v (k+1)=0 := by
    intro k
    induction k with
    | zero => exact ⟨h0,h1'⟩
    | succ k ih =>
      have hz := hnz (k+1)
      have hh := h k
      rw [ih.1,ih.2] at hh
      constructor
      · exact ih.2
      · grind
  exact (step n).1

-- Rational inequalities used in the uniform theta tail estimate.
theorem thetaConstants :
  (1:Rat)+9/8+81/92+4/5<4 ∧
  (7/16:Rat)^2*(3/7)^2*(1/4)=9/1024 ∧
  (7/16:Rat)*(3/7)*(1/2)=3/32 ∧
  (5/8:Rat)*(13/21)*(2/3)>1/4 ∧
  (16/7:Rat)+(64/21)<6 ∧
  (17/8:Rat)*9/(147/512)<67 ∧
  (67/768:Rat)<1/8 := by grind

theorem cutoffs : (1/2:Rat)^17≤9/(1024*768) ∧
  (1/3:Rat)^9≤3/(32*768) ∧ (1/4:Rat)^6≤1/(4*768) := by grind

-- Multiplying through the positive denominator gives the root-shift inequality.
theorem signTransfer (a b : Rat) (ha : a>0) (h : a-b>0) : 1-b/a>0 := by
  have hh : (1-b/a)*a=a-b := by
    grind
  exact (Rat.mul_pos_iff_of_pos_right ha).mp (hh.symm ▸ h)

#print axioms zeroHomogeneous
#print axioms thetaConstants
#print axioms cutoffs
#print axioms signTransfer
end Resonance82
