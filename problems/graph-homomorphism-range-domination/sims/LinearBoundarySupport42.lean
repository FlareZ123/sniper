import Std
namespace LinearBoundarySupport42

-- Numerators after clearing the positive denominators C^2(C+1)xy.
theorem minus_merge (C x y : Rat) (hC : 1 ≤ C) (hx : C ≤ x) (hy : C ≤ y) :
  C^2*(2*C*(x+y)-(C^2+1)) ≤ (3*C^2-1)*x*y := by
  have ha : 0 ≤ x-C := by grind
  have hb : 0 ≤ y-C := by grind
  have hc : 0 ≤ C-1 := by grind
  have hd : 0 ≤ C+1 := by grind
  have he : 0 ≤ C := by grind
  have hab := Rat.mul_nonneg ha hb
  have hC2 : 0 ≤ C^2 := Rat.pow_nonneg he
  have hCa := Rat.mul_nonneg hc hd
  have hCb := Rat.mul_nonneg he hCa
  have hCab := Rat.mul_nonneg hCb (Rat.add_nonneg ha hb)
  have hc2m := Rat.mul_nonneg (by grind : 0 ≤ C-1) (by grind : 0 ≤ C+1)
  have hcoef : 0 ≤ 3*C^2-1 := by grind
  have hprod := Rat.mul_nonneg hcoef hab
  grind

theorem plus_merge (C x y : Rat) (hC : 1 ≤ C) (hx : C^2 ≤ x) (hy : C^2 ≤ y) :
  2*C^3*(x+y-1) ≤ (3*C^2-1)*x*y := by
  have ha : 0 ≤ x-C^2 := by grind
  have hb : 0 ≤ y-C^2 := by grind
  have hc : 0 ≤ C-1 := by grind
  have h0 : 0 ≤ C := by grind
  have hC2 : 0 ≤ C^2 := Rat.pow_nonneg h0
  have hC3 : 0 ≤ C^3 := Rat.pow_nonneg h0
  have hC1 : 0 ≤ 3*C+1 := by grind
  have hC2' : 0 ≤ 3*C+2 := by grind
  have hc2m := Rat.mul_nonneg (by grind : 0 ≤ C-1) (by grind : 0 ≤ C+1)
  have hcoef : 0 ≤ 3*C^2-1 := by grind
  have hbase := Rat.mul_nonneg (Rat.mul_nonneg hC3 (Rat.pow_nonneg (n := 2) hc)) hC2'
  have hlin := Rat.mul_nonneg (Rat.mul_nonneg (Rat.mul_nonneg hC2 hc) hC1) (Rat.add_nonneg ha hb)
  have hquad := Rat.mul_nonneg hcoef (Rat.mul_nonneg ha hb)
  grind

theorem plus_single (C : Rat) (hC : 1 ≤ C) : 2*C^2 ≤ 3*C^2-1 := by
  have h := Rat.mul_nonneg (by grind : 0 ≤ C-1) (by grind : 0 ≤ C+1)
  grind

theorem support_gap (C : Rat) (hC : 1 < C) : 3*C^2-1 < 2*C^3 := by
  have h : 0 < (C-1)^2*(2*C+1) := Rat.mul_pos (Rat.pow_pos (by grind : 0 < C-1)) (by grind)
  grind

theorem one_boundary_margin (c : Rat) :
  (1-c^3)*(1+c^2)^2 - (1-c^2)*(1+2*c^2) - c^3*(1-c^2)*(2+c^2) = c^2*(1-c)^3 := by grind

theorem one_boundary_margin_pos (c : Rat) (h0 : 0 < c) (h1 : c < 1) :
  (1-c^3)*(1+c^2)^2 > (1-c^2)*(1+2*c^2) + c^3*(1-c^2)*(2+c^2) := by
  have h := one_boundary_margin c
  have hp : 0 < c^2*(1-c)^3 := Rat.mul_pos (Rat.pow_pos h0) (Rat.pow_pos (by grind))
  grind

#print axioms minus_merge
#print axioms plus_merge
#print axioms plus_single
#print axioms support_gap
#print axioms one_boundary_margin
#print axioms one_boundary_margin_pos
end LinearBoundarySupport42
