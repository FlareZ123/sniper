import Std

namespace ChainTerminal15

-- All masses are scaled nonnegative integers. The first row-pivot
-- consumes one unit, so matching a terminal column bounds the lost
-- off-diagonal mass by its diagonal-pivot column weight minus rho.
theorem terminal_loss (unit rho off matched anchor loss : Nat)
    (hoff : off + rho ≤ unit) (hcover : unit ≤ anchor + matched)
    (hsplit : off = matched + loss) : loss + rho ≤ anchor := by omega

-- The earlier cell must be covered by its diagonal pivot and the
-- prefix of the same off-diagonal mass. Combining with terminal_loss.
theorem anchor_interval (unit rho early pref terminalPrefix terminalAnchor loss : Nat)
    (hcover : unit ≤ early + pref)
    (hprefix : pref ≤ terminalPrefix + loss)
    (hloss : loss + rho ≤ terminalAnchor) :
    unit + rho ≤ early + terminalPrefix + terminalAnchor := by omega

-- Block average: if terminal mass in a previous block is at least
-- a-1, all preceding blocks contribute their summed lower bounds.
theorem block_budget (v r d a : Nat) (h : d + a ≤ v + r) :
    d + 2 + a ≤ v + r + 2 := by omega

-- A scaled version of the exact quadratic integral identity for
-- g(y)=2y. Here a is the interval increment and z its start.
theorem quadratic_integral (z a : Nat) (h : a ≤ z) :
    2 * z * a + (z-a)^2 = z^2 + a^2 := by
  obtain ⟨b, hb⟩ := Nat.exists_eq_add_of_le h
  rw [hb]
  simp only [Nat.add_sub_cancel_left, Nat.pow_two, Nat.add_mul, Nat.mul_add, Nat.two_mul]
  ac_rfl

-- Prefix extension uses a unit diagonal and an off-mass allocation
-- of delta, preserving the real row budget after integer scaling.
theorem prefix_budget (unit delta rho d : Nat)
    (h : delta + rho = unit) (hd : d + rho = 2*unit) :
    unit + delta = d := by omega

-- The lower-bound restriction deletes at least rho load per column;
-- its matching extension adds exactly rho at every far column.
theorem affine_squeeze (v n rho base : Nat)
    (hlo : base + n*rho ≤ v) (hhi : v ≤ base+n*rho) :
    v = base+n*rho := by omega

#print axioms terminal_loss
#print axioms anchor_interval
#print axioms block_budget
#print axioms quadratic_integral
#print axioms prefix_budget
#print axioms affine_squeeze

end ChainTerminal15
