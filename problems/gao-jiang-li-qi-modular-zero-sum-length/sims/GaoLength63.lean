import Std

namespace GaoLength63

-- A closed rectangle contains the triangle spanned by 0, p, q.
theorem triangle_coordinate (D a b p q x H : Int)
    (hD : 0 < D) (ha : 0 <= a) (hb : 0 <= b) (hab : a+b <= D)
    (hp : 0 <= p) (hpH : p <= H) (hq : 0 <= q) (hqH : q <= H)
    (hx : D*x = a*p+b*q) : 0 <= x ∧ x <= H := by
  have h1 : 0 <= a*p := Int.mul_nonneg ha hp
  have h2 : 0 <= b*q := Int.mul_nonneg hb hq
  have h3 : a*p <= a*H := Int.mul_le_mul_of_nonneg_left hpH ha
  have h4 : b*q <= b*H := Int.mul_le_mul_of_nonneg_left hqH hb
  have hH : 0 <= H := by omega
  have h5 : (a+b)*H <= D*H := Int.mul_le_mul_of_nonneg_right hab hH
  have h6 : (a+b)*H = a*H+b*H := Int.add_mul a b H
  have h7 : 0 <= D*x := by omega
  have h8 : D*x <= D*H := by omega
  constructor
  · by_cases hn : 0 <= x
    · exact hn
    · have := Int.mul_neg_of_pos_of_neg hD (by omega : x < 0)
      omega
  · by_cases hn : x <= H
    · exact hn
    · have := Int.mul_lt_mul_of_pos_left (by omega : H < x) hD
      omega

-- Both the remainder and its reflected partner have the same forbidden
-- nonzero length residue up to sign, provided p and q have length 0 mod k.
theorem residue_preserved (k a b u v x : Int)
    (ha : k ∣ a) (hb : k ∣ b) (hx : ¬ k ∣ x) :
    ¬ k ∣ x - u*a - v*b := by
  intro h
  have h1 : k ∣ u*a := Int.dvd_mul_of_dvd_right ha
  have h2 : k ∣ v*b := Int.dvd_mul_of_dvd_right hb
  have h3 := Int.dvd_add (Int.dvd_add h h2) h1
  apply hx
  have he : x-u*a-v*b+v*b+u*a=x := by omega
  simpa only [he] using h3

theorem reflected_residue (k a b x : Int)
    (ha : k ∣ a) (hb : k ∣ b) (hx : ¬ k ∣ x) : ¬ k ∣ a+b-x := by
  intro h
  have h1 := Int.dvd_sub (Int.dvd_add ha hb) h
  have he : a+b-(a+b-x)=x := by omega
  apply hx
  simpa only [he] using h1

-- Cramer's rule, verified without any real arithmetic or geometry library.
theorem cramer (p₁ p₂ q₁ q₂ x y : Int) :
    (p₁*q₂-p₂*q₁)*x = (x*q₂-y*q₁)*p₁+(p₁*y-p₂*x)*q₁ ∧
    (p₁*q₂-p₂*q₁)*y = (x*q₂-y*q₁)*p₂+(p₁*y-p₂*x)*q₂ := by
  constructor <;> grind

-- Positive primitive relation of total length ell has rs >= ell-1.
theorem product_lower (r s : Int) (hr : 1 <= r) (hs : 1 <= s) : r+s-1 <= r*s := by
  have h := Int.mul_nonneg (by omega : 0 <= r-1) (by omega : 0 <= s-1)
  grind

-- Scaled version of the two-side bound; no division involved.
theorem scaled_bound (r s u v m : Int)
    (hr : 1 <= r) (hs : 1 <= s)
    (h1 : r*(v-s+1) <= m-s) (h2 : s*(u-r+1) <= m-r) :
    r*s*(u+v-(r+s)) <= (r+s)*(m-(r+s)) := by
  have h1' := Int.mul_le_mul_of_nonneg_left h1 (by omega : 0 <= s)
  have h2' := Int.mul_le_mul_of_nonneg_left h2 (by omega : 0 <= r)
  grind

-- The arithmetic conclusion of the rank-one rectangle argument.
theorem sharp_bound (r s u v m k : Int)
    (hr : 1 <= r) (hs : 1 <= s) (hk : 2 <= k)
    (hkell : k <= r+s) (hellm : r+s <= m)
    (h1 : r*(v-s+1) <= m-s) (h2 : s*(u-r+1) <= m-r) :
    (k-1)*(u+v) <= k*(m-1) := by
  have hscl := scaled_bound r s u v m hr hs h1 h2
  have hprod := product_lower r s hr hs
  by_cases h : u+v <= r+s
  · have hA := Int.mul_le_mul_of_nonneg_left (by omega : u+v <= m) (by omega : 0 <= k-1)
    have hB : (k-1)*m <= k*(m-1) := by grind
    omega
  · have hA := Int.mul_le_mul_of_nonneg_right hprod (by omega : 0 <= u+v-(r+s))
    have hB : (r+s-1)*(u+v) <= (r+s)*(m-1) := by grind
    by_cases hD : u+v <= m-1
    · have hE := Int.mul_le_mul_of_nonneg_left hD (by omega : 0 <= k-1)
      have hF := Int.mul_le_mul_of_nonneg_right (by omega : k-1 <= k) (by omega : 0 <= m-1)
      omega
    · have hC := Int.mul_le_mul_of_nonneg_right (by omega : k-1 <= r+s-1) (by omega : 0 <= u+v-(m-1))
      grind

end GaoLength63

#print axioms GaoLength63.triangle_coordinate
#print axioms GaoLength63.residue_preserved
#print axioms GaoLength63.reflected_residue
#print axioms GaoLength63.cramer
#print axioms GaoLength63.product_lower
#print axioms GaoLength63.scaled_bound
#print axioms GaoLength63.sharp_bound
