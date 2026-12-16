import Lean

namespace Overlap107

-- The exact cross-product comparison A_h(j+1)/A_h(j) >= (alpha+j)/(j+1).
-- Write s=h+1+q, u=h+d; alpha=s+d.
theorem lower_growth_identity (h q d j : Nat) :
    (h+1+q+j)*(h+d+j+1) = (h+1+q+d+j)*(h+j+1)+d*q := by
  grind

-- The upper growth comparison B_l(k+1)/B_l(k) <= (Z+k)/(k+1),
-- with w=l+d and Z=z*(w+1). All operations are natural-number exact.
theorem upper_growth (z l d k : Nat) (hz : 1 ≤ z) :
    (z+k)*(l+d+k+1) ≤ (z*(l+d+1)+k)*(l+k+1) := by
  have h1 : d ≤ z*(l+d) := by
    calc d ≤ l+d := by omega
      _ = 1*(l+d) := by simp
      _ ≤ z*(l+d) := Nat.mul_le_mul_right _ hz
  have h2 : z*d ≤ z*(l+d)*(l+k+1) := by
    calc z*d ≤ z*(l+d) := Nat.mul_le_mul_left _ (by omega)
      _ = z*(l+d)*1 := by simp
      _ ≤ z*(l+d)*(l+k+1) := Nat.mul_le_mul_left _ (by omega)
  have h3 : k*d ≤ z*(l+d)*k := by
    calc k*d = d*k := Nat.mul_comm ..
      _ ≤ z*(l+d)*k := Nat.mul_le_mul_right _ h1
  have h4 : z*d+k*d ≤ z*(l+d)*(l+k+1) := by
    calc z*d+k*d ≤ z*(l+d)+z*(l+d)*k := Nat.add_le_add (Nat.mul_le_mul_left _ (by omega)) h3
      _ = z*(l+d)*(1+k) := by simp [Nat.mul_add]
      _ ≤ z*(l+d)*(l+k+1) := Nat.mul_le_mul_left _ (by omega)
  grind

-- In the relevant range h<min(s,u), alpha-1=s+u-h-1 >= max(s,u).
theorem factor_bound (s u h : Nat) (hs : h < s) (hu : h < u) :
    (s-h)*(u-h) ≤ min s u * (s+u-h-1) := by
  rcases Nat.le_total s u with hsu | hus
  · rw [Nat.min_eq_left hsu]
    exact Nat.mul_le_mul (by omega) (by omega)
  · rw [Nat.min_eq_right hus]
    calc (s-h)*(u-h) = (u-h)*(s-h) := Nat.mul_comm ..
      _ ≤ u*(s+u-h-1) := Nat.mul_le_mul (by omega) (by omega)

-- (b+r+1)/(r+1) <= b+1, the uniform alternating coefficient bound.
theorem simple_ratio (b r : Nat) : b+r+1 ≤ (b+1)*(r+1) := by
  grind

-- A common positive denominator scales the beta-integral coefficients to integers.
-- Strictly decreasing positive terms give positive alternating sum.
def alt : List Nat → Int
  | [] => 0
  | x :: xs => (x : Int) - alt xs

def dec : List Nat → Prop
  | [] => True
  | [x] => 0 < x
  | x::y::xs => y < x ∧ dec (y::xs)

theorem alt_pos (xs : List Nat) (hne : xs ≠ []) (hd : dec xs) : 0 < alt xs := by
  match xs with
  | [] => contradiction
  | [x] => simp [dec, alt] at *; omega
  | [x,y] => simp [dec, alt] at *; omega
  | x::y::z::zs =>
    have hp : 0 < alt (z::zs) := alt_pos (z::zs) (by simp) (by simpa [dec] using hd.2.2)
    have hxy : y < x := hd.1
    change 0 < (x : Int) - ((y : Int) - alt (z::zs))
    omega
termination_by xs.length

#print axioms lower_growth_identity
#print axioms upper_growth
#print axioms factor_bound
#print axioms simple_ratio
#print axioms alt_pos
end Overlap107
