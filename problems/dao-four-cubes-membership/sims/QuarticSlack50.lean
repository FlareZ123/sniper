import Std

/-- Scalar consequences of the geometric lane analysis. -/
def Lane (d l w : Nat) : Prop :=
  l + 2*d = 16+w ∧
  (d = 0 ∨ (2 ≤ w ∧ (w = 2 → d = 3 ∧ l = 12) ∧
    (w = 3 → l ≤ 8 → 8 ≤ d)))

/-- The three partitions exhaust the residual Jacobian budget. -/
theorem quartic_slack_exhaustion
    (d1 d2 d3 l1 l2 l3 w1 w2 w3 : Nat)
    (h1 : Lane d1 l1 w1) (h2 : Lane d2 l2 w2) (h3 : Lane d3 l3 w3)
    (hd : d1+d2+d3 ≤ 16) (hl : l1+l2+l3 ≤ 24) :
    d1+d2+d3 = 16 := by
  unfold Lane at h1 h2 h3
  omega

/-- Arithmetic genus bound rules out degrees two through seven in the
all-double, slack-three lane. No geometric premise is formalized here. -/
theorem genus_small_lane : ∀ d : Fin 8,
    2 ≤ d.val → 2*(4*d.val-6) > d.val*(d.val-1) := by decide

#print axioms quartic_slack_exhaustion
#print axioms genus_small_lane
