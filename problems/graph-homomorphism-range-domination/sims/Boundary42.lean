import Std

namespace Boundary42

-- All natural-number inequalities are cleared of probability denominators.
theorem diamond_even_scalar (b j0 j1 j2 : Nat)
    (hb : b ≤ j0) (hj : 2*j0 ≤ j2) :
    8*b ≤ 4*j0 + 2*j1 + 3*j2 := by omega

theorem bundle_scalar (q j0 j1 : Nat) (hq : 2 ≤ q) (hj : j0 ≤ j1) :
    q*(2*q*j0 + 2*j1) ≤ (q+2)*(q*j0 + (q-1)*j1) := by
  obtain ⟨x, hx⟩ : ∃ x : Nat, q = x+2 := ⟨q-2, by omega⟩
  obtain ⟨y, hy⟩ : ∃ y : Nat, j1 = j0+y := ⟨j1-j0, by omega⟩
  subst q
  subst j1
  have he : x+2-1 = x+1 := by omega
  rw [he]
  simp only [Nat.add_mul, Nat.mul_add]
  -- The residual is x*j0 + x*(x+3)*y.
  grind

def hinge (k t : Nat) : Nat := t-k
def twiceRounded (k t : Nat) : Nat := hinge k t + hinge k (t-1)

theorem unequal_stoploss (k u v : Nat) (_h : v ≤ u) :
    2*twiceRounded k u ≤ twiceRounded k (u+v) + twiceRounded k (u-v) := by
  unfold twiceRounded hinge
  omega

theorem equal_stoploss (k t : Nat) :
    3*hinge k t + hinge k (t-1) ≤ hinge k (2*t) + hinge k (2*t-1) := by
  unfold hinge
  omega

#print axioms diamond_even_scalar
#print axioms bundle_scalar
#print axioms unequal_stoploss
#print axioms equal_stoploss
end Boundary42
