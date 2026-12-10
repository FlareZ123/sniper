import Std

set_option warningAsError true

namespace AlgebraicBeam42

/-- Each commutator of an order-e constant coefficient operator transfers
    at least one, at most e, derivatives to the coefficient. -/
inductive Pattern (e : Nat) : Nat → Nat → Nat → Prop where
  | zero : Pattern e 0 0 0
  | step {r b d v : Nat} : Pattern e r b d → 1 ≤ v → v ≤ e →
      Pattern e (r+1) (b+v) (d+(e-v))

theorem pattern_bounds {e r b d : Nat} (h : Pattern e r b d) :
    r ≤ b ∧ b+d = e*r := by
  induction h with
  | zero => simp
  | step hp hv1 hv2 ih =>
    rw [Nat.mul_succ]
    omega

/-- Each conversion using a nonhomogeneous polynomial identity lowers
    the moment index by a gap between h0 and e. -/
inductive Gaps (h0 e : Nat) : Nat → Nat → Prop where
  | zero : Gaps h0 e 0 0
  | step {m h v : Nat} : Gaps h0 e m h → h0 ≤ v → v ≤ e →
      Gaps h0 e (m+1) (h+v)

theorem gap_bounds {h0 e m h : Nat} (p : Gaps h0 e m h) :
    h0*m ≤ h ∧ h ≤ e*m := by
  induction p with
  | zero => simp
  | step p hv1 hv2 ih =>
    rw [Nat.mul_succ, Nat.mul_succ]
    omega

/-- Exact derivative conservation after converting k-r operator factors
    to lower moment grades and splitting remaining derivatives between
    radial coefficients and a harmonic argument. -/
theorem derivative_conservation {e k r b d g h c u : Nat}
    (hr : r ≤ k) (hd : b+d = e*r) (hg : g+h = e*(k-r))
    (hc : c+u = d+g) : b+c+u+h = e*k := by
  have hsum : e*r+e*(k-r) = e*k := by
    rw [← Nat.mul_add]
    congr 1
    omega
  omega

/-- A surviving term with a radial factors must differentiate all of
    them, and enough derivatives must hit the first radial coefficient.
    Together with gap conservation this forces a total degree drop ≥ k. -/
theorem surviving_grade {k r b j t c u h D : Nat}
    (hr : r ≤ k) (hb : r ≤ b) (hj : b ≤ 2*j)
    (ha : j+t ≤ b+c) (hh : k-r ≤ h)
    (hD : b+c+u+h = D) :
    r ≤ 2*(j+t) ∧ k ≤ 2*(j+t)+h ∧
      j+t+h ≤ D ∧ u+j+t+h ≤ D := by
  omega

/-- At simple null roots, beta=1/4: the exponent of k/l remaining after
    substituting R≤(k/l)^beta is nonnegative. Scaled by two. -/
theorem simple_homogeneous_exponent {r a : Nat} :
    r ≤ a+2*(r-a) := by omega

/-- At multiplicity nu≥2, beta=(nu-1)/2 suffices. The exact scaled
    inequality handles both ranges a≤r and a≥r. -/
theorem multiple_homogeneous_exponent {nu r a : Nat}
    (hnu : 2 ≤ nu) (ha : r ≤ 2*a) :
    nu*r ≤ 2*(nu-1)*a+2*(r-a) := by
  let m := nu-2
  have hn : nu = m+2 := by omega
  have hn1 : m+2-1 = m+1 := by omega
  have hm := Nat.mul_le_mul_left m ha
  have hs : 2*r ≤ 2*a+2*(r-a) := by omega
  have hm' : m*r ≤ 2*(m*a) := by
    calc
      m*r ≤ m*(2*a) := hm
      _ = 2*(m*a) := by ac_rfl
  have heq : 2*(m+1)*a = 2*(m*a)+2*a := by
    rw [Nat.mul_assoc, Nat.add_mul, Nat.one_mul, Nat.mul_add]
  rw [hn, hn1, Nat.add_mul, heq]
  omega

/-- Combine the homogeneous contribution of r operator factors with the
    lower-grade contribution of k-r factors, with beta=B/S. Both
    inequalities are written after multiplying exponents by 2S. -/
theorem combine_exponents {k r a h nu B S : Nat}
    (hr : r ≤ k)
    (hhom : nu*S*r ≤ 4*B*a+2*S*(r-a))
    (hlow : nu*S*(k-r) ≤ 2*B*h) :
    nu*S*k ≤ 2*B*(2*a+h)+2*S*(r-a) := by
  have hk : r+(k-r)=k := by omega
  have hsum : nu*S*r+nu*S*(k-r)=nu*S*k := by
    rw [← Nat.mul_add, hk]
  have heq : 4*B*a+2*S*(r-a)+2*B*h =
      2*B*(2*a+h)+2*S*(r-a) := by
    simp only [Nat.mul_add, Nat.mul_assoc]
    have heq' : 4*(B*a) = 2*(B*(2*a)) := by
      calc
        4*(B*a) = (2*2)*(B*a) := by rfl
        _ = 2*(B*(2*a)) := by ac_rfl
    rw [heq']
    omega
  omega

/-- Uniform small-radius attenuation can be charged at least k powers
    of the radius; here the exponent is scaled by a natural B. -/
theorem attenuation {k a h B : Nat} (hk : k ≤ 2*a+h) :
    B*k ≤ B*(2*a+h) := Nat.mul_le_mul_left B hk

end AlgebraicBeam42

#print axioms AlgebraicBeam42.pattern_bounds
#print axioms AlgebraicBeam42.gap_bounds
#print axioms AlgebraicBeam42.derivative_conservation
#print axioms AlgebraicBeam42.surviving_grade
#print axioms AlgebraicBeam42.simple_homogeneous_exponent
#print axioms AlgebraicBeam42.multiple_homogeneous_exponent
#print axioms AlgebraicBeam42.combine_exponents
#print axioms AlgebraicBeam42.attenuation
