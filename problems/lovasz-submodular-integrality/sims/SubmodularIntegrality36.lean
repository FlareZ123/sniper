import Std

namespace SubmodularIntegrality36

/-- The Boolean algebra on three atoms. -/
abbrev S := Bool × Bool × Bool

abbrev emp : S := (false,false,false)
abbrev full : S := (true,true,true)
abbrev mid : S := (false,true,false)
abbrev first : S := (true,false,false)
abbrev firstTwo : S := (true,true,false)
abbrev supS (a b : S) : S := (a.1 || b.1,a.2.1 || b.2.1,a.2.2 || b.2.2)
abbrev infS (a b : S) : S := (a.1 && b.1,a.2.1 && b.2.1,a.2.2 && b.2.2)
abbrev compl (a : S) : S := (!a.1,!a.2.1,!a.2.2)
abbrev diff (a b : S) : S := infS a (compl b)
abbrev subset (a b : S) : Prop := infS a b = a

abbrev bit (b : Bool) : Rat := if b then 1 else 0
abbrev size (a : S) : Nat := a.1.toNat + a.2.1.toNat + a.2.2.toNat
abbrev phi (a : S) : Rat := match size a with
  | 0 => 0
  | 1 => 3
  | 2 => 5
  | _ => 6

abbrev charge (x y z : Rat) (a : S) : Rat := x * bit a.1 + y * bit a.2.1 + z * bit a.2.2
abbrev alpha : S → Rat := charge 3 2 1
abbrev slack (a : S) : Rat := phi a - alpha a

def Minor (x y z : Rat) : Prop := ∀ a, charge x y z a ≤ phi a


theorem phi_normalized : phi emp = 0 := by decide +kernel

theorem phi_increasing (a b : S) (h : subset a b) : phi a ≤ phi b := by
  rcases a with ⟨a₁,a₂,a₃⟩
  rcases b with ⟨b₁,b₂,b₃⟩
  cases a₁ <;> cases a₂ <;> cases a₃ <;> cases b₁ <;> cases b₂ <;> cases b₃ <;>
    first | decide +kernel | (simp [subset, infS] at h)

theorem phi_submodular (a b : S) : phi (supS a b) + phi (infS a b) ≤ phi a + phi b := by
  rcases a with ⟨a₁,a₂,a₃⟩
  rcases b with ⟨b₁,b₂,b₃⟩
  cases a₁ <;> cases a₂ <;> cases a₃ <;> cases b₁ <;> cases b₂ <;> cases b₃ <;> decide +kernel

theorem alpha_modular (a b : S) : alpha (supS a b) + alpha (infS a b) = alpha a + alpha b := by
  rcases a with ⟨a₁,a₂,a₃⟩
  rcases b with ⟨b₁,b₂,b₃⟩
  cases a₁ <;> cases a₂ <;> cases a₃ <;> cases b₁ <;> cases b₂ <;> cases b₃ <;> decide +kernel

theorem alpha_positive (a : S) : 0 ≤ alpha a := by
  rcases a with ⟨a₁,a₂,a₃⟩
  cases a₁ <;> cases a₂ <;> cases a₃ <;> decide +kernel

theorem alpha_minorizing : Minor 3 2 1 := by
  intro a
  rcases a with ⟨a₁,a₂,a₃⟩
  cases a₁ <;> cases a₂ <;> cases a₃ <;> decide +kernel

theorem alpha_basic : alpha full = phi full := by decide +kernel

theorem tight_first : alpha first = phi first := by decide +kernel

theorem tight_firstTwo : alpha firstTwo = phi firstTwo := by decide +kernel

/-- The full chain of three tight inequalities forces rational extremality.
The argument uses only ordered-field linear arithmetic, hence the identical
analytic proof establishes extremality over the reals. -/
theorem alpha_extreme_midpoint (x y z u v w : Rat)
    (hb : Minor x y z) (hc : Minor u v w)
    (hx : x + u = 6) (hy : y + v = 4) (hz : z + w = 2) :
    x = 3 ∧ y = 2 ∧ z = 1 ∧ u = 3 ∧ v = 2 ∧ w = 1 := by
  have b1 := hb first
  have c1 := hc first
  have b2 := hb firstTwo
  have c2 := hc firstTwo
  have b3 := hb full
  have c3 := hc full
  simp [charge, bit, phi, size] at b1 c1 b2 c2 b3 c3
  grind

/-- All allowable splits of {2} have cost at least one, not zero. -/
theorem mid_split_lower (a : S) (h : subset a mid) :
    1 ≤ slack a + slack (compl (diff mid a)) := by
  rcases a with ⟨a₁,a₂,a₃⟩
  cases a₁ <;> cases a₂ <;> cases a₃ <;> first | decide +kernel | (simp [subset, infS] at h)

theorem mid_split_attained : slack emp + slack (compl (diff mid emp)) = 1 := by decide +kernel

theorem mid_meet_nonzero :
    (∃ a : S, subset a mid ∧ slack a + slack (compl (diff mid a)) = 1) ∧
    (∀ a : S, subset a mid → 1 ≤ slack a + slack (compl (diff mid a))) := by
  exact ⟨⟨emp, by decide +kernel, mid_split_attained⟩, mid_split_lower⟩

/-- Upper tight sets are closed under union and intersection by uncrossing. -/
theorem upper_uncross (xA xB xU xI fA fB fU fI : Rat)
    (hm : xA + xB = xU + xI) (hs : fU + fI ≤ fA + fB)
    (hU : xU ≤ fU) (hI : xI ≤ fI) (hA : xA = fA) (hB : xB = fB) :
    xU = fU ∧ xI = fI := by grind

/-- The corresponding statement for supermodular lower constraints. -/
theorem lower_uncross (xA xB xU xI gA gB gU gI : Rat)
    (hm : xA + xB = xU + xI) (hs : gA + gB ≤ gU + gI)
    (hU : gU ≤ xU) (hI : gI ≤ xI) (hA : xA = gA) (hB : xB = gB) :
    xU = gU ∧ xI = gI := by grind

/-- Coordinatewise block test used for maximal chains in a tight lattice. -/
theorem intermediate_block (s t u : Bool) (hst : s = true → t = true) :
    ((s || (u && t)) && t) = (s || (u && t)) ∧
    (s && (s || (u && t))) = s := by
  cases s <;> cases t <;> cases u <;> simp_all

/-- Complement yields a lower bound from an upper constraint and total. -/
theorem complement_bound (b x xc fxc : Rat) (h : x + xc = b) (hu : xc ≤ fxc) : b - fxc ≤ x := by grind

/-- Rational arithmetic for the atomless middle-interval obstruction,
written after multiplying all inequalities by a common denominator. -/
theorem interval_slack_lower (y z iy iz p q : Rat)
    (hs : 3*(y+z) = 1)
    (hiy : 2*y + 6*p ≤ 6*iy)
    (hiz : 2*z + 6*q ≤ 6*iz) :
    1 ≤ 9*((iy-p) + (iz-q)) := by grind

#print axioms phi_normalized
#print axioms phi_increasing
#print axioms phi_submodular
#print axioms alpha_modular
#print axioms alpha_positive
#print axioms alpha_minorizing
#print axioms alpha_basic
#print axioms tight_first
#print axioms tight_firstTwo
#print axioms alpha_extreme_midpoint
#print axioms mid_meet_nonzero
#print axioms upper_uncross
#print axioms lower_uncross
#print axioms intermediate_block
#print axioms complement_bound
#print axioms interval_slack_lower

end SubmodularIntegrality36
