import Std

/-- The arithmetic contribution of one complete parity core. -/
theorem compressed_core_bound (d ell L q D s m w b : Nat)
    (hell : ell <= 3*d+1) (hL : L+5*w <= 5*(d+1))
    (hq : q+w <= d+1) (hD : D <= d+1) (hs : s <= 3*d+1)
    (hm : m <= d)
    (hb : 2*b+2 <= (ell+L)*m + 3*ell + 4*L + q + D + 2*s*d + 6*d + 2*w) :
    2*b <= 14*d*d+45*d+23 := by
  have ha : (ell+L)*m <= (ell+L)*d := Nat.mul_le_mul_left _ hm
  have h1 : ell*d <= (3*d+1)*d := Nat.mul_le_mul_right _ hell
  have h2 : (L+5*w)*d <= (5*(d+1))*d := Nat.mul_le_mul_right _ hL
  have h3 : s*d <= (3*d+1)*d := Nat.mul_le_mul_right _ hs
  simp only [Nat.add_mul, Nat.mul_add, Nat.mul_assoc] at *
  omega

/-- A parity deficit of the same parity as the support cannot attain d+1
    at support size 3d+2. -/
theorem compressed_bucket_count (d s : Nat)
    (H : forall u, u <= s -> exists delta, delta <= d+1 ∧ u <= 3*delta ∧ delta % 2 = u % 2) :
    s <= 3*d+1 := by
  by_cases hs : s <= 3*d+1
  · exact hs
  · have hu : 3*d+2 <= s := by omega
    obtain ⟨delta, hd, hc, hp⟩ := H (3*d+2) hu
    omega

/-- If an integer alternating numerator has positive constant part and
    bounded disturbance, division by two preserves nonnegativity. -/
theorem odd_cycle_nonnegative (M dev : Int) (h : -M <= dev) :
    0 <= (M+dev)/2 := by omega

/-- Maximal parity deficit, with unit-Lipschitz and opposite parity. -/
theorem maximal_neighbor (D delta : Nat) (hmax : delta <= D)
    (hstep : D <= delta+1) (hpar : delta % 2 ≠ D % 2) :
    delta+1 = D := by
  have hne : delta ≠ D := fun he => hpar (congrArg (fun x : Nat => x % 2) he)
  omega

/-- Literal degree-to-intercept transfer. -/
theorem witness_mass (mass deficit labels w t b : Nat)
    (ht : 2*t+deficit = mass+2) (hb : b+t <= mass+labels+w) :
    2*b+2 <= mass+deficit+2*labels+2*w := by omega

#print axioms compressed_core_bound
#print axioms compressed_bucket_count
#print axioms odd_cycle_nonnegative
#print axioms maximal_neighbor
#print axioms witness_mass
