import Std

/-- The high-phase potential decreases by exactly one on an A or local B. -/
theorem local_phase_step (b r : Nat) (hb : 1 ≤ b) :
    (b-1)+2*r+1 = b+2*r := by omega

/-- A remote pair deletion adds one high and uses one remaining remote step. -/
theorem remote_phase_step (b r : Nat) (hr : 1 ≤ r) :
    (b+1)+2*(r-1)+1 = b+2*r := by omega

/-- First crossing below a color gives the bound on total remote pairs. -/
theorem crossing_capacity (p v a r j : Nat)
    (ha : p+1 = v+a) (h : v+j+2*r ≤ p+1) : 2*r ≤ a := by omega

/-- The two-color factorization splits the total phase length exactly. -/
theorem two_color_length (b t r e : Nat) (ht : 2*t ≤ b) (he : e ≤ r) :
    (1+2*(t+e)) + ((b-2*t)+2*(r-e)) = b+1+2*r := by omega

/-- Remaining external offset is nonnegative and pays the remaining steps. -/
theorem remaining_offset (a r e : Nat) (ha : 2*r ≤ a) (he : e ≤ r) :
    2*(r-e) ≤ a-2*e := by omega

/-- All two-color kernel lookups are strictly smaller than the original. -/
theorem two_color_smaller (L b t r e : Nat) (ht : 2*t ≤ b) (he : e ≤ r)
    (h : b+1+2*r < L) :
    1+2*(t+e) < L ∧ (b-2*t)+2*(r-e) < L := by omega

/-- Offset capacities guarantee the auxiliary transfer's fixed dimension. -/
theorem matrix_dimension (a t k d : Nat) (ha : a ≤ 2*d+1)
    (h : 2*t+2*k ≤ a) : t+k ≤ d := by omega

/-- A distinct new color cannot increase slack; each allowed first slack
    determines its unique increment. -/
theorem new_group_slack (r a step : Nat) (hs : 1 ≤ step)
    (h : r+1 = a+step) : a ≤ r ∧ step = r+1-a := by omega

/-- For intermediate prefixes, every restored lower color is below the
    final append capacity, even after all remote deletions. -/
theorem lower_restore_capacity (p v a r x : Nat) (ha : p+1=v+a)
    (hr : 2*r ≤ a) (hx : x < v) : x+2*r ≤ p := by omega

#print axioms local_phase_step
#print axioms remote_phase_step
#print axioms crossing_capacity
#print axioms two_color_length
#print axioms remaining_offset
#print axioms two_color_smaller
#print axioms matrix_dimension
#print axioms new_group_slack
#print axioms lower_restore_capacity
