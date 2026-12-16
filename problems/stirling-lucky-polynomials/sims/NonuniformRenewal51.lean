import Std

namespace NonuniformRenewal51

def step (c : Nat → Nat) (color i : Nat) : Nat :=
  if color ≤ i then c i + 1 else c i - 1

theorem birth_at (c : Nat → Nat) (j : Nat) (hz : c j = 0) :
    step c j j = 1 := by simp [step, hz]

theorem lower_zero (c : Nat → Nat) (j i : Nat) (hi : i < j)
    (hz : c i = 0) : step c j i = 0 := by
  simp [step, Nat.not_le.mpr hi, hz]

theorem pending_up (c : Nat → Nat) (j : Nat) :
    step c j j = c j + 1 := by simp [step]

theorem pending_down (c : Nat → Nat) (j k : Nat) (hk : j < k) :
    step c k j = c j - 1 := by simp [step, Nat.not_le.mpr hk]

theorem next_birth_decreases (j k h : Nat) (hj : h + 1 = j)
    (hk : k ≤ h) : k < j := by omega

theorem tracked_short_return (u d t L : Nat) (ht : t = u + d)
    (hzero : 1 + u = d) (hmax : t < 2*L) :
    t + 1 ≤ 2*L ∧ ∃ k : Nat, t + 1 = 2*k := by
  constructor
  · omega
  · exact ⟨u+1, by omega⟩

theorem survival_requires_ups (u d t : Nat) (ht : t = u + d)
    (hpos : d < 1 + u) : (t+1)/2 ≤ u := by omega

theorem odd_horizon_requires_L (u d L : Nat) (hsteps : u+d+1=2*L)
    (hpos : d < 1+u) : L ≤ u := by omega

def decreasing : Nat → List Nat → Prop
  | _, [] => True
  | b, j::js => 0 < j ∧ j ≤ b ∧ decreasing (j-1) js

theorem decreasing_length (b : Nat) (js : List Nat) (h : decreasing b js) :
    js.length ≤ b := by
  induction js generalizing b with
  | nil => simp
  | cons j js ih =>
    rcases h with ⟨hj, hb, ht⟩
    have hp := ih (j-1) ht
    simp only [List.length_cons]
    omega

-- The shifted quadratic potential has numerator gap 2x+1.
theorem quadratic_gap (x : Nat) : (x+1)*(x+1) = x*x+(2*x+1) := by
  simp only [Nat.add_mul, Nat.mul_add, Nat.one_mul, Nat.mul_one]
  omega

theorem quadratic_gap_le (x : Nat) : 2*x+1 ≤ 2*(x+1) := by omega

theorem shifted_epsilon_small (x : Nat) (hx : 17 ≤ x) :
    8*(2*x+1) ≤ (x+1)*(x+1) := by
  have h : 16*(x+1) ≤ (x+1)*(x+1) :=
    Nat.mul_le_mul_right (x+1) (by omega)
  omega

end NonuniformRenewal51

#print axioms NonuniformRenewal51.birth_at
#print axioms NonuniformRenewal51.lower_zero
#print axioms NonuniformRenewal51.pending_up
#print axioms NonuniformRenewal51.pending_down
#print axioms NonuniformRenewal51.next_birth_decreases
#print axioms NonuniformRenewal51.tracked_short_return
#print axioms NonuniformRenewal51.survival_requires_ups
#print axioms NonuniformRenewal51.odd_horizon_requires_L
#print axioms NonuniformRenewal51.decreasing_length
#print axioms NonuniformRenewal51.quadratic_gap
#print axioms NonuniformRenewal51.quadratic_gap_le
#print axioms NonuniformRenewal51.shifted_epsilon_small
