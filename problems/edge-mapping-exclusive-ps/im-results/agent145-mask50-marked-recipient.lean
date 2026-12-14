import Lean

def mask50Charge (x j0 j1 j2 : Nat) : Nat :=
  x + (if j0 = 0 then 1 else j0) + (if j1 = 0 then 1 else j1) + (if j2 = 0 then 1 else j2)

/-- The mask-50 marked recipient cannot be even. -/
theorem mask50_marked_recipient_u4
    (r u x j1 : Nat)
    (hr : r = 2 \/ r = 3)
    (hmark : 2 <= j1)
    (hcount : j1 + x <= u)
    (hA62 : u = 2 -> ((r = 2 -> 2 <= x) /\ (r = 3 -> 1 <= x)))
    (hcase3 : r = 3 -> x = 0)
    (hA35 : u = 2 \/ u = 4) : u = 4 := by
  have hnot2 : u != 2 := by
    intro hu
    have hx := hA62 hu
    rcases hr with hr2 | hr3
    · have hx2 := hx.1 hr2
      omega
    · have hx3 := hx.2 hr3
      have hx0 := hcase3 hr3
      omega
  rcases hA35 with hu2 | hu4
  · contradiction
  · exact hu4

/-- With A35's parity/equality rule, u=4 forces the marked recipient odd. -/
theorem mask50_marked_recipient_odd
    (odd : Prop) (u : Nat)
    (hA35 : (odd -> u = 4) /\ (not odd -> u = 2))
    (hu : u = 4) : odd := by
  by_contra h
  have hnot : not odd := by
    intro ho
    exact h ho
  have hu2 := hA35.2 hnot
  omega

/-- In the r=3 case, charge four is exactly the (1,2,1) tag split. -/
theorem mask50_charge4_iff
    (x j0 j1 j2 : Nat)
    (hx : x = 0)
    (hu : x + j0 + j1 + j2 = 4)
    (h1lo : 2 <= j1)
    (h1hi : j1 <= 3) :
    mask50Charge x j0 j1 j2 = 4 <-> j0 = 1 /\ j1 = 2 /\ j2 = 1 := by
  unfold mask50Charge
  by_cases h0 : j0 = 0 <;> by_cases h2 : j2 = 0 <;> simp [h0, h2] at * <;> omega
