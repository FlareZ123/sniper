import Std

namespace AUOrbit38

-- The two Frobenius-conjugate slope equations, after distributing:
-- b + x*(a-b) = 1 = b + y*(a-b).
-- The cancellation hypotheses are the ordinary field laws in this application.
theorem two_slope (K : Type) (add sub mul : K → K → K)
    (zero one a b x y : K)
    (hxy : x ≠ y)
    (hadd : ∀ u v w, add u v = add u w → v = w)
    (hmul : ∀ u v w, u ≠ v → mul u w = mul v w → w = zero)
    (hsub : ∀ u v, sub u v = zero → u = v)
    (hsubself : ∀ u, sub u u = zero)
    (hmulzero : ∀ u, mul u zero = zero)
    (haddzero : ∀ u, add u zero = u)
    (h1 : add b (mul x (sub a b)) = one)
    (h2 : add b (mul y (sub a b)) = one) : a = one ∧ b = one := by
  have h3 := hadd b _ _ (h1.trans h2.symm)
  have h4 := hsub a b (hmul x y _ hxy h3)
  subst a
  rw [hsubself, hmulzero, haddzero] at h1
  exact ⟨h1,h1⟩

-- If row maps share one transport, any normalized row map commutes with it.
theorem normalized_commutes (V : Type) (m g1 g2 r : V → V)
    (surj : ∀ y, ∃ x, g1 x = y)
    (h1 : ∀ x, g1 (m x) = m (g1 x))
    (h2 : ∀ x, g2 (m x) = m (g2 x))
    (hr : ∀ x, r (g1 x) = g2 x) : ∀ y, r (m y) = m (r y) := by
  intro y
  obtain ⟨x,hx⟩ := surj y
  rw [← hx, ← h1, hr, h2, hr]

-- Each 3-factor multiset from q+1 projective linear factors gives a point.
-- The exact comparison with the number of points of a 3-space.
theorem cubic_component (q : Nat) (hq : 0 < q) :
    (q+1)*(q+2)*(q+3) > 6*(q*q+q+1) := by
  grind

-- If a line transport has a repeated-root scalar recurrence, a projective
-- return with a common multiplier identifies the first increment.  Expressed
-- at the field-equation interface so characteristic is not assumed by Lean.
theorem common_increment (K : Type) (add mul : K → K → K)
    (u v a b c : K)
    (hc : ∀ x y, mul c x = mul c y → x = y)
    (h : add (mul a u) (mul c v) = mul b u)
    (w : K) (hw : add (mul a u) (mul c w) = mul b u)
    (ha : ∀ x y z, add x y = add x z → y = z) : v = w := by
  exact hc v w (ha _ _ _ (h.trans hw.symm))

#print axioms two_slope
#print axioms normalized_commutes
#print axioms cubic_component
#print axioms common_increment
end AUOrbit38
