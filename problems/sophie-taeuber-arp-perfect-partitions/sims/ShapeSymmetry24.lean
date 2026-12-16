import Std

namespace ShapeSymmetry24

-- The sorted short-side normal form. All quantities are integer lengths
-- and areas in unit triangles.
def thickness (b c t : Nat) : Nat := b + c + t

def area (a b c t : Nat) : Nat :=
  t*t + 2*t*(a+b+c) + 2*(a*b+b*c+c*a)

def base (b c t : Nat) : Nat := t*t + 2*t*(b+c) + 2*b*c

theorem area_decompose (a b c t : Nat) :
    area a b c t = 2*a*thickness b c t + base b c t := by
  simp [area, thickness, base, Nat.mul_add]
  grind

theorem thickness_long_side (a b c t : Nat) :
    2 * thickness b c t * (a+t) ≤ 3 * area a b c t := by
  rw [area_decompose]
  simp [thickness, base, Nat.mul_add, Nat.add_mul]
  grind

theorem triple_count_bound (h : Nat) (hh : 1 ≤ h) :
    (h+1)*(h+2) ≤ 6*h*h := by
  have h1 : h ≤ h*h := by
    simpa using Nat.mul_le_mul_right h hh
  have h2 : (h+1)*(h+2) = h*h+3*h+2 := by grind
  have h3 : 6*h*h = 6*(h*h) := by grind
  rw [h2, h3]
  omega

-- If the short-side triple is fixed, an increase of a by k costs 2hk.
theorem area_step (a b c t k : Nat) :
    area (a+k) b c t = area a b c t + 2*k*thickness b c t := by
  simp [area_decompose, Nat.mul_add, Nat.add_mul]
  grind

theorem trapezoid_factor (a t : Nat) : area a 0 0 t = t*(2*a+t) := by
  simp [area, Nat.mul_add]
  grind

theorem parallelogram_factor (a b : Nat) : area a b 0 0 = 2*a*b := by
  simp [area]
  grind

-- Scalar certificate for the rotation theorem. The analytic weighted
-- Lorentz energy and thin-shape count give the two input inequalities.
-- H is chosen to be 36D. Write G for the number of moved labels whose
-- two corresponding tiles are both thick. At most 2N are lost.
theorem thick_fraction (r m N G D : Nat) (_hr : 0 < r) (hD : 0 < D)
    (hm : r ≤ 2*m) (hg : m ≤ G + 2*N)
    (henergy : G*(36*D)*(36*D) ≤ 324*r*D*D) : r ≤ 8*N := by
  have hh : 0 < D*D := Nat.mul_pos hD hD
  have hrewrite : G*(36*D)*(36*D) = (1296*G)*(D*D) := by grind
  have hrewrite' : 324*r*D*D = (324*r)*(D*D) := by grind
  rw [hrewrite, hrewrite'] at henergy
  have hcancel : 1296*G ≤ 324*r := Nat.le_of_mul_le_mul_right henergy hh
  omega

theorem square_gate (r m D n : Nat) (hr : 0 < r) (hm : r ≤ 2*m)
    (henergy : 9*m*n*n ≤ 16*r*r*r*D*D) : n ≤ 2*r*D := by
  have h := Nat.mul_le_mul_right (9*n*n) hm
  have h1 : r*(9*n*n) ≤ (2*m)*(9*n*n) := h
  have h2 : (2*m)*(9*n*n) ≤ r*(32*r*r*D*D) := by
    calc
      (2*m)*(9*n*n) = 2*(9*m*n*n) := by grind
      _ ≤ 2*(16*r*r*r*D*D) := Nat.mul_le_mul_left 2 henergy
      _ = r*(32*r*r*D*D) := by grind
  have h3 : 9*n*n ≤ 32*r*r*D*D := Nat.le_of_mul_le_mul_left (Nat.le_trans h1 h2) hr
  by_cases hn : n ≤ 2*r*D
  · exact hn
  · exfalso
    have hgt : 2*r*D < n := by omega
    have hsq : (2*r*D)*(2*r*D) < n*n := by
      exact Nat.lt_of_le_of_lt (Nat.mul_le_mul_left _ (Nat.le_of_lt hgt)) (Nat.mul_lt_mul_of_pos_right hgt (by omega))
    have heq : (2*r*D)*(2*r*D) = 4*r*r*D*D := by grind
    rw [heq] at hsq
    have h4 : 32*r*r*D*D = 8*(4*r*r*D*D) := by grind
    have h5 : 9*n*n = 9*(n*n) := by grind
    rw [h4, h5] at h3
    omega

theorem rotation_scalar (r m N G D n : Nat) (hr : 0 < r) (hD : 0 < D)
    (hm : r ≤ 2*m) (hg : m ≤ G + 2*N)
    (hcount : N ≤ 5*(36*D)*(36*D)*(36*D))
    (hthick : G*(36*D)*(36*D) ≤ 324*r*D*D)
    (hbase : 9*m*n*n ≤ 16*r*r*r*D*D) : n ≤ 3732480*D*D*D*D := by
  have hn := thick_fraction r m N G D hr hD hm hg hthick
  have hrc : r ≤ 8*(5*(36*D)*(36*D)*(36*D)) := Nat.le_trans hn (Nat.mul_le_mul_left 8 hcount)
  have hs := square_gate r m D n hr hm hbase
  calc
    n ≤ 2*r*D := hs
    _ = (2*D)*r := by grind
    _ ≤ (2*D)*(8*(5*(36*D)*(36*D)*(36*D))) := Nat.mul_le_mul_left _ hrc
    _ = 3732480*D*D*D*D := by grind

#print axioms area_decompose
#print axioms thickness_long_side
#print axioms triple_count_bound
#print axioms area_step
#print axioms trapezoid_factor
#print axioms parallelogram_factor
#print axioms thick_fraction
#print axioms square_gate
#print axioms rotation_scalar

end ShapeSymmetry24
