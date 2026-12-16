import Std

/-- The nonnegative identity used in each midpoint certificate. -/
theorem midpoint_identity (m u v : Int) (hm : 0 ≤ m) :
    0 ≤ m*u*u + m*v*v - 2*m*u*v := by
  have h : m*u*u + m*v*v - 2*m*u*v = m*(u-v)^2 := by grind
  rw [h]
  exact Int.mul_nonneg hm (Int.sq_nonneg (u-v))

/-- A common power factor times the two complementary squares gives
    exactly the three monomials in one midpoint certificate. -/
theorem monomial_factor_identity (x : Int) (m u v : Nat) :
    x^(m+2*u) + x^(m+2*v) - 2*x^(m+u+v) =
      x^m * (x^u-x^v)^2 := by
  have hu : 2*u = u+u := by omega
  have hv : 2*v = v+v := by omega
  rw [hu,hv]
  simp only [Int.pow_add]
  grind

def rising : Nat → Int → Int
  | 0, _ => 1
  | n+1, x => x * rising n (x+1)

theorem rising_last (n : Nat) (x : Int) :
    rising (n+1) x = rising n x * (x+(n:Int)) := by
  induction n generalizing x with
  | zero => simp [rising]
  | succ n ih =>
    change x * rising (n+1) (x+1) = (x * rising n (x+1)) * (x+((n+1:Nat):Int))
    rw [ih (x+1)]
    simp only [Int.natCast_succ]
    grind

theorem rising_difference (n : Nat) (x : Int) :
    rising (n+1) (x+1) - rising (n+1) x = ((n:Int)+1) * rising n (x+1) := by
  rw [rising_last n (x+1)]
  change rising n (x+1) * ((x+1)+(n:Int)) - x * rising n (x+1) = _
  grind

/-- The local negative-term cancellation remains valid with a
    nonnegative residue and a nonnegative certificate multiplier. -/
theorem weighted_midpoint (m u v q r : Int) (hm : 0 ≤ m) (hq : 0 ≤ q) (hr : 0 ≤ r) :
    0 ≤ r + q*(m*u*u + m*v*v - 2*m*u*v) :=
  Int.add_nonneg hr (Int.mul_nonneg hq (midpoint_identity m u v hm))

#print axioms midpoint_identity
#print axioms monomial_factor_identity
#print axioms rising_last
#print axioms rising_difference
#print axioms weighted_midpoint
