import Std

/-- The internal parity sum of an r-vertex tournament, expressed as a residue. -/
def internalParity (r : Nat) : Nat := (r * (r-1) / 2) % 2

theorem internalParity_eq (r : Nat) : internalParity r = (r / 2) % 2 := by
  by_cases h0 : r = 0
  · simp [h0, internalParity]
  unfold internalParity
  by_cases h : r % 2 = 0
  · have hd : 2 ∣ r := Nat.dvd_of_mod_eq_zero h
    rw [Nat.mul_comm r (r-1), Nat.mul_div_assoc _ hd, Nat.mul_mod]
    have hp : (r-1) % 2 = 1 := by omega
    rw [hp, Nat.one_mul, Nat.mod_mod]
  · have hd : 2 ∣ r-1 := Nat.dvd_of_mod_eq_zero (by omega)
    rw [Nat.mul_div_assoc _ hd, Nat.mul_mod]
    have hp : r % 2 = 1 := by omega
    have heq : (r-1)/2 = r/2 := by omega
    rw [hp, Nat.one_mul, Nat.mod_mod, heq]

/-- Feasibility in a homogeneous module depends exactly on one residue mod 4. -/
theorem residue_criterion (r p d : Nat) :
    (r * (p + d)) % 2 = internalParity r ↔
    r % 4 = (if r % 2 = 0 then 0 else 1 + 2 * ((p+d) % 2)) := by
  rw [internalParity_eq, Nat.mul_mod]
  by_cases h : r % 2 = 0
  · simp [h]
    omega
  · have h1 : r % 2 = 1 := by omega
    simp [h1]
    omega

/-- The total modulo-four residue is forced by the parity of the number of
    odd modules and the sum of their quotient indegrees. -/
theorem total_residue (k p d : Nat) (hd : d = k*(k-1)/2)
    (hk : k % 2 = 1) : (k + 2*(k*p+d)) % 4 = (1+2*(p%2)) % 4 := by
  have h1 : d % 2 = (k/2)%2 := by
    subst d
    exact internalParity_eq k
  have h2 : (k*p) % 2 = p%2 := by
    rw [Nat.mul_mod, hk, Nat.one_mul, Nat.mod_mod]
  have h3 : (k*p+d) % 2 = ((p%2)+(d%2))%2 := by
    rw [Nat.add_mod, h2]
  omega

#print axioms internalParity_eq
#print axioms residue_criterion
#print axioms total_residue
