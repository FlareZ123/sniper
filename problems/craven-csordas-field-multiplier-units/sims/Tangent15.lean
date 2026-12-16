import Std

namespace Tangent15

/-- Iterated forward difference, with the shift kept explicit. -/
def diff (f : Nat → Int) : Nat → Nat → Int
  | 0, b => f b
  | m+1, b => diff f m (b+1) - diff f m b

theorem diff_shift (f : Nat → Int) (m b : Nat) :
    diff f m (b+1) = diff f m b + diff f (m+1) b := by
  simp [diff]
  omega

/-- Divisibility at zero propagates to all shifts, with the same leading residue. -/
theorem shift_congruence (f : Nat → Int) (t : Int) (c : Nat → Int)
    (n : Nat) (h : ∀ a ≤ n, diff f a 0 = t^a * c a) :
    ∀ a b, a+b ≤ n → ∃ w : Int,
      diff f a b = t^a * (c a + t*w) := by
  intro a b
  induction b generalizing a with
  | zero =>
    intro hab
    refine ⟨0, ?_⟩
    simpa using h a (by omega)
  | succ b ih =>
    intro hab
    obtain ⟨u, hu⟩ := ih a (by omega)
    obtain ⟨v, hv⟩ := ih (a+1) (by omega)
    refine ⟨u+c (a+1)+t*v, ?_⟩
    rw [diff_shift, hu, hv, Int.pow_succ]
    grind

/-- Canonical centered quadratic identity, the variance calculation for two roots. -/
theorem two_root_variance (a b : Int) (h : a+b = -2) :
    (a+1)^2+(b+1)^2 = 2*(1-a*b) := by
  grind

/-- Discrete differentiation lowers the exponent of an affine quadratic. -/
theorem triangular_difference (j : Int) :
    (j+1)*j - j*(j-1) = 2*j := by grind

#print axioms diff_shift
#print axioms shift_congruence
#print axioms two_root_variance
#print axioms triangular_difference
end Tangent15
