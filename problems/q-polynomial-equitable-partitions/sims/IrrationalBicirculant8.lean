import Std

namespace IrrationalBicirculant8

-- The smaller-than-p coefficient at a primitive frequency cannot
-- equal a nonzero coefficient at a higher valuation.
theorem quadratic_coefficient_separation (q a b : Int)
    (hq : 3 ≤ q) (ha : -2 ≤ a ∧ a ≤ 2) (ha0 : a ≠ 0) :
    a ≠ q*b := by
  intro h
  by_cases hb0 : b = 0
  · subst b; simp at h; exact ha0 h
  by_cases hb : 0 < b
  · have h1 : q ≤ q*b := by
      calc
        q = q*1 := by simp
        _ ≤ q*b := Int.mul_le_mul_of_nonneg_left (by omega) (by omega)
    omega
  · have h1 : q*b ≤ -q := by
      calc
        q*b ≤ q*(-1) := Int.mul_le_mul_of_nonneg_left (by omega) (by omega)
        _ = -q := by simp
    omega

-- A bad set of half of H must map into two nontrivial cubic roots.
-- The order d of the character restricted to H is consequently 3.
theorem character_order_gate (h d : Nat) (hh : 0 < h)
    (hd : 3 ∣ d) (hd0 : 0 < d) (hcount : h*d ≤ h*4) : d = 3 := by
  have hdle : d ≤ 4 := Nat.le_of_mul_le_mul_left hcount hh
  rcases hd with ⟨k, hk⟩
  omega

-- The Jacobi-sum estimate forces p≤25; this exact factorization
-- shows that (p-5)^2>16p when p>25.
theorem jacobi_numeric_gate (p : Int) (hp : 25 < p) :
    0 < (p-1)*(p-25) := Int.mul_pos (by omega) (by omega)

-- If the Galois action cycles the first, third and fourth spaces,
-- symmetry of the real trilinear product contradicts the support gate.
theorem cubic_orbit_impossible (R : Nat → Nat → Nat → Prop)
    (sym : ∀ i j k, R i j k → R k j i)
    (h123 : R 1 2 3)
    (gate : ∀ k, R 3 2 k → k = 3 ∨ k = 2 ∨ k = 4) : False := by
  have h321 := sym 1 2 3 h123
  have h := gate 1 h321
  omega

#print axioms quadratic_coefficient_separation
#print axioms character_order_gate
#print axioms jacobi_numeric_gate
#print axioms cubic_orbit_impossible
end IrrationalBicirculant8
