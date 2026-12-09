import Std
set_option linter.unusedVariables false

/- Integer lemmas for arbitrary-maximal elimination, including uncovered rows.
   Q=K+C, A=alpha_y, B=beta_y, a=alpha_x, b=beta_x.
   The eliminated weight v=A-B is nonnegative after reflection. -/
namespace NCIPrincipalIdealAgent3

theorem overlap_bounds (K C A B a b r : Int)
    (hK : 0 ≤ K) (hC : 0 ≤ C)
    (hA : 0 ≤ A ∧ A ≤ K) (hB : 0 ≤ B ∧ B ≤ C)
    (hAB : B ≤ A) (ha : -1 ≤ a ∧ a ≤ K) (hb : -1 ≤ b ∧ b ≤ C)
    (hjoin : (0 ≤ r ∧ r ≤ a ∧ r ≤ b ∧ r ≤ A ∧ r ≤ B ∧
                 a + A ≤ K + r ∧ b + B ≤ C + r) ∨
             (a + A ≤ K ∧ b + B ≤ C)) :
    a ≤ K + C - A ∧ b ≤ K + C - A ∧
    a - b ≤ K + C - A - B + 1 ∧
    b - a ≤ K + C - A - B + 1 ∧
    a + b + A - B ≤ K + C := by
  rcases hjoin with hj | hj <;> omega

theorem compatible_bridge (Q A B a b s t : Int)
    (hAB : B ≤ A) (hband : A + B ≤ Q)
    (hstep : t = s + a - b)
    (ha : a ≤ Q - A) (hb : b ≤ Q - A)
    (hj1 : a - b ≤ Q - A - B + 1)
    (hj2 : b - a ≤ Q - A - B + 1)
    (hwidth : a + b + A - B ≤ Q)
    (hs : min a b ≤ s ∧ s ≤ Q + A - B - min a b)
    (ht : min a b ≤ t ∧ t ≤ Q + A - B - min a b) :
    -- Present y: both endpoints in original x-band and neither forced absent.
    (s ≤ Q - min a b ∧ t ≤ Q - min a b ∧ s ≤ Q - B ∧ t ≤ Q - B) ∨
    -- Absent y: shift both endpoints by -(A-B), and neither forced present.
    (min a b + A - B ≤ s ∧ min a b + A - B ≤ t ∧ A ≤ s ∧ A ≤ t) := by
  by_cases hab : a ≤ b
  · simp [Int.min_eq_left hab] at hs ht ⊢
    omega
  · have hba : b ≤ a := by omega
    simp [Int.min_eq_right hba] at hs ht ⊢
    omega

theorem switch_band (Q A B s : Int) (hAB : B ≤ A) :
    (A ≤ s ∧ s ≤ Q-B) ↔
    (B ≤ s-(A-B) ∧ s-(A-B) ≤ Q-B ∧ B ≤ s ∧ s ≤ Q-B) := by omega

theorem endpoint_compatibility (K C A B : Int)
    (hA : 0 ≤ A ∧ A ≤ K) (hB : 0 ≤ B ∧ B ≤ C) (hAB : B ≤ A) :
    A ≤ C+A-B ∧ K ≤ K+C-B := by omega

theorem band_guard (Q a b t : Int) :
    (b ≤ t ∧ t ≤ Q-a) ↔
    (min a b ≤ t ∧ t ≤ Q-min a b ∧
     min a b ≤ t+a-b ∧ t+a-b ≤ Q-min a b) := by
  by_cases hab : a ≤ b
  · simp [Int.min_eq_left hab]
    omega
  · have hba : b ≤ a := by omega
    simp [Int.min_eq_right hba]
    omega

#print axioms overlap_bounds
#print axioms compatible_bridge
#print axioms switch_band
#print axioms endpoint_compatibility
#print axioms band_guard
end NCIPrincipalIdealAgent3
