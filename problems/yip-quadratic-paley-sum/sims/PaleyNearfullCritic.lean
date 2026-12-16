import Std

set_option warningAsError true

namespace PaleyNearfullCritic

-- The integer saturation of the odd-part energy at size r-1, r=2*d-1.
-- Here 2*N >= d*(u-1) from the forbidden fibers, and
-- 2*N <= u*(u-1) because each pair collides in at most one direction.
theorem zeroContainingBalance (d u n delta : Int)
    (hu : 1 < u) (hdelta : 0 ≤ delta)
    (lower : d*(u-1) ≤ 2*n) (upper : 2*n ≤ u*(u-1))
    (energy : delta = (2*d-2)*u - 4*n) :
    u = d ∧ delta = 0 ∧ 2*n = u*(u-1) := by
  have hdu : d ≤ u := Int.le_of_mul_le_mul_right (Int.le_trans lower upper) (by omega)
  have en : delta = 2*(d*u) - 2*u - 4*n := by
    simpa [Int.sub_mul, Int.mul_assoc] using energy
  have lo : d*u-d ≤ 2*n := by simpa [Int.mul_sub] using lower
  have hud : u ≤ d := by omega
  have eq : u = d := by omega
  refine ⟨eq, by omega, ?_⟩
  rw [← eq] at lower
  exact Int.le_antisymm upper lower

-- The zero-free r-1 collision bound for u >= 4; outside u=0,2,
-- a small unpaired part cannot support enough forbidden-direction pairs.
theorem zeroFreeLarge (d u : Int) (hu : 4 ≤ u) (hd : 7 ≤ d)
    (pairs : d*(u-2) ≤ u*(u-1)) : d-1 ≤ u := by
  by_cases h : d-1 ≤ u
  · exact h
  · have hgap : u+2 ≤ d := by omega
    have hp : 0 ≤ u-2 := by omega
    have hmul := Int.mul_le_mul_of_nonneg_right hgap hp
    have hh : (u+2)*(u-2) ≤ u*(u-1) := Int.le_trans hmul pairs
    simp [Int.add_mul, Int.mul_sub] at hh
    have he : u = 4 := by omega
    subst u
    omega

-- Complement profile sizes in the balanced polynomial identity.
theorem balancedDegrees (d : Nat) (hd : 5 ≤ d) :
    (d-2)+(d+1) = 2*d-1 ∧ 1+(d-3) < d ∧ d-1 < d := by omega

#print axioms zeroContainingBalance
#print axioms zeroFreeLarge
#print axioms balancedDegrees

end PaleyNearfullCritic
