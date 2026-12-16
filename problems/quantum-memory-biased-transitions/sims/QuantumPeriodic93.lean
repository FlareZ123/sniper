import Std

/-! Arithmetic kernels of the finite-state periodic quantum-memory obstruction.
The pure-frame, finite residual automaton, and linear-algebraic steps are analytic. -/
namespace QuantumPeriodic93

def advance {S : Type} (f : S → S) : Nat → S → S
  | 0, s => s
  | n+1, s => advance f n (f s)

/-- The probability equation with weights 1/3 and 2/3 preserves numerator
parity along the minority edge, after multiplying by a common denominator. -/
theorem minority_parity (a b c : Int) (h : 3*a = b+2*c) :
    a % 2 = b % 2 := by omega

theorem path_parity {S : Type} (a : S → Int) (minority dominant : S → S)
    (h : ∀ s, 3*a s = a (minority s) + 2*a (dominant s))
    (n : Nat) (s : S) : a (advance minority n s) % 2 = a s % 2 := by
  induction n generalizing s with
  | zero => rfl
  | succ n ih =>
    simp only [advance]
    rw [ih]
    exact (minority_parity _ _ _ (h s)).symm

/-- If every deterministic minority path reaches an even numerator,
all numerators are even. This rules out an even minimal common denominator. -/
theorem absorbing_even {S : Type} (a : S → Int) (minority dominant : S → S)
    (h : ∀ s, 3*a s = a (minority s) + 2*a (dominant s))
    (reach : ∀ s, ∃ n, a (advance minority n s) % 2 = 0) :
    ∀ s, a s % 2 = 0 := by
  intro s
  obtain ⟨n, hn⟩ := reach s
  rw [← path_parity a minority dominant h n s]
  exact hn

/-- Deterministic paths also compute the parity of the probability of
any selected terminal class. -/
theorem absorbing_residue {S : Type} (a : S → Int) (minority dominant : S → S)
    (h : ∀ s, 3*a s = a (minority s) + 2*a (dominant s))
    (s : S) (n : Nat) (b d : Int) (hb : b = 0 ∨ b = 1)
    (hd : d % 2 = 1) (hend : a (advance minority n s) = d*b) :
    a s % 2 = b := by
  rw [← path_parity a minority dominant h n s, hend]
  rcases hb with rfl | rfl <;> simp [hd]

/-- A two-pair stationary system whose pair sums are even has a nonsingular
coefficient matrix: after clearing a common odd denominator d, its determinant
is odd. -/
theorem paired_determinant_odd (d a b c e : Int) (hd : d % 2 = 1) :
    ((d-2*a)*(d-2*e)-4*b*c) % 2 = 1 := by
  simp [Int.sub_emod, Int.mul_emod, hd]

theorem paired_determinant_nonzero (d a b c e : Int) (hd : d % 2 = 1) :
    (d-2*a)*(d-2*e)-4*b*c ≠ 0 := by
  have h := paired_determinant_odd d a b c e hd
  intro hz
  rw [hz] at h
  omega

/-- Rich-plane equation 1-v=2(r+s*v): with common odd denominator d,
v=(d-2*a)/(d+2*b) has both numerator and denominator odd. -/
theorem rich_plane_odd (d a b : Int) (hd : d % 2 = 1) :
    (d-2*a) % 2 = 1 ∧ (d+2*b) % 2 = 1 := by omega

/-- If the smaller cone mass is 4*a/d with d odd, the complementary
kernel mass (2*d-12*a)/(3*(d-4*a)) has numerator exactly 2 mod 4
and denominator odd. -/
theorem complementary_mass_v2_one (d a : Int) (hd : d % 2 = 1) :
    (2*d-12*a) % 4 = 2 ∧ (3*(d-4*a)) % 2 = 1 := by omega

/-- A finite antipodal pair with total mass one half cannot be stationary
modulo 2 when the two states collapse under the all-minority return. -/
theorem collapsed_half_pair (d a b c : Int) (hd : d % 2 = 1)
    (hab : (a+b) % 2 = 0) : d ≠ a+b+2*c := by omega

end QuantumPeriodic93

#print axioms QuantumPeriodic93.minority_parity
#print axioms QuantumPeriodic93.path_parity
#print axioms QuantumPeriodic93.absorbing_even
#print axioms QuantumPeriodic93.absorbing_residue
#print axioms QuantumPeriodic93.paired_determinant_odd
#print axioms QuantumPeriodic93.paired_determinant_nonzero
#print axioms QuantumPeriodic93.rich_plane_odd
#print axioms QuantumPeriodic93.complementary_mass_v2_one
#print axioms QuantumPeriodic93.collapsed_half_pair
