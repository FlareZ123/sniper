import Std
namespace QConnPaving23

-- Pure dimension/polarity arithmetic used independently of the field.
theorem pairing_symmetry (a b i j : Nat)
    (hi : i ≤ b) (_hj : j ≤ a)
    (hd : a + i = b + j) : b - i = a - j := by omega

-- Distinct b-dimensional flats with intersections at most r-2 in an ambient
-- (b+r)-space give b≤2r-2.
theorem max_flat_dimension (b r k : Nat) (hr : 2 ≤ r)
    (inter : k ≤ r-2) (ambient : b+b ≤ b+r+k) : b ≤ 2*r-2 := by omega

-- The graph family of size q^(r(r-1)) cannot have disjoint r-dimensional
-- orthogonal complements in dimension b+r when b≤2r-2 and r≥3.
theorem paving_packing_obstruction (q r b : Nat)
    (hq : 2 ≤ q) (hr : 3 ≤ r) (hb : b ≤ 2*r-2) :
    q^(b+r) - 1 < q^(r*(r-1)) * (q^r-1) := by
  have hqr : 2 ≤ q^r := by
    have h := Nat.pow_le_pow_right (by omega : 0 < q) (by omega : 1 ≤ r)
    exact Nat.le_trans hq (by simpa using h)
  have h1 : b+1 ≤ r*(r-1) := by
    have h2 : r*2 ≤ r*(r-1) := Nat.mul_le_mul_left r (by omega)
    omega
  have h2 : q^(b+1) ≤ q^(r*(r-1)) := Nat.pow_le_pow_right (by omega) h1
  have h3 : q^b * 2 ≤ q^(r*(r-1)) := by
    rw [Nat.pow_succ] at h2
    exact Nat.le_trans (Nat.mul_le_mul_left _ hq) h2
  have h4 : 2*(q^r-1) ≥ q^r := by omega
  have h5 := Nat.mul_le_mul_right (q^r-1) h3
  have h6 := Nat.mul_le_mul_left (q^b) h4
  rw [Nat.mul_assoc] at h5
  rw [Nat.pow_add]
  have h7 : 0 < q^b*q^r := Nat.mul_pos (Nat.pow_pos (by omega)) (Nat.pow_pos (by omega))
  omega

#print axioms pairing_symmetry
#print axioms max_flat_dimension
#print axioms paving_packing_obstruction
end QConnPaving23
