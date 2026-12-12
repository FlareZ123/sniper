import Std
open Lean.Grind

/-- Lower half and excess half are exact disjoint layers of a min overlap. -/
def lowHalf (x : Rat) : Rat := min x (1/2)
def highHalf (x : Rat) : Rat := max (x-1/2) 0

theorem half_split (x : Rat) : lowHalf x + highHalf x = x := by
  unfold lowHalf highHalf
  by_cases h : x <= 1/2
  · rw [Rat.min_def, ite_eq_left h, Rat.max_def, ite_eq_left (by grind : x-1/2 <= 0)]
    grind
  · have h' : (1/2 : Rat) <= x := by grind
    rw [Rat.min_def, ite_eq_right h, Rat.max_def, ite_eq_right (by grind : ¬ x-1/2 <= 0)]
    grind

theorem min_split (x y : Rat) :
    min x y = min (lowHalf x) (lowHalf y) + min (highHalf x) (highHalf y) := by
  unfold lowHalf highHalf
  by_cases hx : x <= 1/2 <;> by_cases hy : y <= 1/2
  · have hx' : x-1/2 <= 0 := by grind
    have hy' : y-1/2 <= 0 := by grind
    simp only [Rat.min_def, Rat.max_def, ite_eq_left hx, ite_eq_left hy, ite_eq_left hx', ite_eq_left hy']
    split <;> grind
  · have hx' : x-1/2 <= 0 := by grind
    have hy' : ¬ y-1/2 <= 0 := by grind
    simp only [Rat.min_def, Rat.max_def, ite_eq_left hx, ite_eq_right hy, ite_eq_left hx', ite_eq_right hy']
    grind
  · have hx' : ¬ x-1/2 <= 0 := by grind
    have hy' : y-1/2 <= 0 := by grind
    simp only [Rat.min_def, Rat.max_def, ite_eq_right hx, ite_eq_left hy, ite_eq_right hx', ite_eq_left hy']
    grind
  · have hx' : ¬ x-1/2 <= 0 := by grind
    have hy' : ¬ y-1/2 <= 0 := by grind
    simp only [Rat.min_def, Rat.max_def, ite_eq_right hx, ite_eq_right hy, ite_eq_right hx', ite_eq_right hy']
    by_cases h : x <= y <;> grind

theorem half_product_bound (x y : Rat) (hx0 : 0 <= x) (hy0 : 0 <= y)
    (hx : x <= 1/2) (hy : y <= 1/2) : 2*x*y <= min x y := by
  by_cases h : x <= y
  · rw [Rat.min_def, ite_eq_left h]
    have h' : 0 <= x*(1-2*y) := Rat.mul_nonneg hx0 (by grind)
    grind
  · rw [Rat.min_def, ite_eq_right h]
    have h' : 0 <= y*(1-2*x) := Rat.mul_nonneg hy0 (by grind)
    grind

theorem layer_product_bound (x y : Rat) (hx0 : 0 <= x) (hy0 : 0 <= y)
    (hx : x <= 1) (hy : y <= 1) :
    2*(lowHalf x*lowHalf y+highHalf x*highHalf y) <= min x y := by
  have lx0 : 0 <= lowHalf x := by unfold lowHalf; rw [Rat.min_def]; split <;> grind
  have ly0 : 0 <= lowHalf y := by unfold lowHalf; rw [Rat.min_def]; split <;> grind
  have lx : lowHalf x <= 1/2 := by unfold lowHalf; rw [Rat.min_def]; split <;> grind
  have ly : lowHalf y <= 1/2 := by unfold lowHalf; rw [Rat.min_def]; split <;> grind
  have ux0 : 0 <= highHalf x := by unfold highHalf; rw [Rat.max_def]; split <;> grind
  have uy0 : 0 <= highHalf y := by unfold highHalf; rw [Rat.max_def]; split <;> grind
  have ux : highHalf x <= 1/2 := by unfold highHalf; rw [Rat.max_def]; split <;> grind
  have uy : highHalf y <= 1/2 := by unfold highHalf; rw [Rat.max_def]; split <;> grind
  have h1 := half_product_bound (lowHalf x) (lowHalf y) lx0 ly0 lx ly
  have h2 := half_product_bound (highHalf x) (highHalf y) ux0 uy0 ux uy
  rw [min_split]
  grind

theorem layer_square_bound (x : Rat) (hx0 : 0 <= x) (hx : x <= 1) :
    2*((lowHalf x)^2+(highHalf x)^2) <= x := by
  have h := layer_product_bound x x hx0 hx0 hx hx
  rw [Rat.min_def, ite_eq_left (by grind : x <= x)] at h
  grind

/-- The gap between the two half layers is precisely the distance to {0,1}. -/
theorem rounding_gap (x : Rat) :
    lowHalf x - highHalf x = min x (1-x) := by
  unfold lowHalf highHalf
  by_cases h : x <= 1/2
  · rw [Rat.min_def, ite_eq_left h, Rat.max_def, ite_eq_left (by grind : x-1/2 <= 0), Rat.min_def, ite_eq_left (by grind : x <= 1-x)]
    grind
  · rw [Rat.min_def, ite_eq_right h, Rat.max_def, ite_eq_right (by grind : ¬x-1/2 <= 0), Rat.min_def, ite_eq_right (by grind : ¬x <= 1-x)]
    grind

theorem cap_optim_identity (l h : Rat) : (l+h)^2+(l-h)^2 = 2*(l^2+h^2) := by grind

theorem high_cap_tangent (l h : Rat) (hh : h <= 1/2)
    (hc : l^2+h^2 <= 1) :
    (l+h) <= 2131/1560 := by
  have sqL : 0 <= (l-13/15)*(l-13/15) := by
    by_cases z : 0 <= l-13/15
    · exact Rat.mul_nonneg z z
    · have z' : 0 <= -(l-13/15) := by grind
      have t := Rat.mul_nonneg z' z'
      grind
  have sqH : 0 <= (h-1/2)*(h-1/2) := by
    have z' : 0 <= -(h-1/2) := by grind
    have t := Rat.mul_nonneg z' z'
    grind
  grind

#print axioms half_split
#print axioms min_split
#print axioms half_product_bound
#print axioms layer_product_bound
#print axioms layer_square_bound
#print axioms rounding_gap
#print axioms cap_optim_identity
#print axioms high_cap_tangent

/-- General cutoff: both clipped pieces have their exact min decomposition. -/
def lowerAt (t x : Rat) : Rat := min x t
def upperAt (t x : Rat) : Rat := max (x-t) 0

theorem cutoff_min_split (t x y : Rat) :
    min x y = min (lowerAt t x) (lowerAt t y) + min (upperAt t x) (upperAt t y) := by
  unfold lowerAt upperAt
  by_cases hx : x <= t <;> by_cases hy : y <= t
  · have hx' : x-t <= 0 := by grind
    have hy' : y-t <= 0 := by grind
    simp only [Rat.min_def, Rat.max_def, ite_eq_left hx, ite_eq_left hy, ite_eq_left hx', ite_eq_left hy']
    split <;> grind
  · have hx' : x-t <= 0 := by grind
    have hy' : ¬ y-t <= 0 := by grind
    simp only [Rat.min_def, Rat.max_def, ite_eq_left hx, ite_eq_right hy, ite_eq_left hx', ite_eq_right hy']
    grind
  · have hx' : ¬ x-t <= 0 := by grind
    have hy' : y-t <= 0 := by grind
    simp only [Rat.min_def, Rat.max_def, ite_eq_right hx, ite_eq_left hy, ite_eq_right hx', ite_eq_left hy']
    grind
  · have hx' : ¬ x-t <= 0 := by grind
    have hy' : ¬ y-t <= 0 := by grind
    simp only [Rat.min_def, Rat.max_def, ite_eq_right hx, ite_eq_right hy, ite_eq_right hx', ite_eq_right hy']
    by_cases h : x <= y <;> grind

theorem bounded_product (t x y : Rat) (hx0 : 0 <= x) (hy0 : 0 <= y)
    (hx : x <= t) (hy : y <= t) : x*y <= t * min x y := by
  by_cases h : x <= y
  · rw [Rat.min_def, ite_eq_left h]
    have h' := Rat.mul_nonneg hx0 (by grind : 0 <= t-y)
    grind
  · rw [Rat.min_def, ite_eq_right h]
    have h' := Rat.mul_nonneg hy0 (by grind : 0 <= t-x)
    grind

theorem cutoff_product_bound (t x y : Rat) (ht0 : 0 <= t) (ht1 : t <= 1)
    (hx0 : 0 <= x) (hy0 : 0 <= y) (hx1 : x <= 1) (hy1 : y <= 1) :
    (1-t)*lowerAt t x*lowerAt t y + t*upperAt t x*upperAt t y <=
      t*(1-t)*min x y := by
  have lx0 : 0 <= lowerAt t x := by unfold lowerAt; rw [Rat.min_def]; split <;> grind
  have ly0 : 0 <= lowerAt t y := by unfold lowerAt; rw [Rat.min_def]; split <;> grind
  have lx : lowerAt t x <= t := by unfold lowerAt; rw [Rat.min_def]; split <;> grind
  have ly : lowerAt t y <= t := by unfold lowerAt; rw [Rat.min_def]; split <;> grind
  have ux0 : 0 <= upperAt t x := by unfold upperAt; rw [Rat.max_def]; split <;> grind
  have uy0 : 0 <= upperAt t y := by unfold upperAt; rw [Rat.max_def]; split <;> grind
  have ux : upperAt t x <= 1-t := by unfold upperAt; rw [Rat.max_def]; split <;> grind
  have uy : upperAt t y <= 1-t := by unfold upperAt; rw [Rat.max_def]; split <;> grind
  have hL := bounded_product t (lowerAt t x) (lowerAt t y) lx0 ly0 lx ly
  have hU := bounded_product (1-t) (upperAt t x) (upperAt t y) ux0 uy0 ux uy
  have pL := Rat.mul_nonneg (by grind : 0 <= 1-t) (by grind : 0 <= t*min (lowerAt t x) (lowerAt t y)-lowerAt t x*lowerAt t y)
  have pU := Rat.mul_nonneg ht0 (by grind : 0 <= (1-t)*min (upperAt t x) (upperAt t y)-upperAt t x*upperAt t y)
  rw [cutoff_min_split t x y]
  grind

theorem refined_crossing : (2 : Rat)*(44906/100000)^2 < (1560/2131)*(1-44906/100000) := by decide +kernel
theorem refined_margin : (24033/10000 : Rat) < 2+2*(44906/100000)^2 := by decide +kernel

theorem seven_label_margin : (2394/1000 : Rat) < 7*(99/100)*(393/1000) := by decide +kernel
theorem safe_anchor_margin : (2394/1000 : Rat) < 1/2+5*(99/100)*(393/1000) := by decide +kernel

#print axioms cutoff_min_split
#print axioms bounded_product
#print axioms cutoff_product_bound
#print axioms refined_crossing
#print axioms refined_margin
#print axioms seven_label_margin
#print axioms safe_anchor_margin

namespace AdditivePlane
variable {K : Type} [Field K] [IsCharP K 3]

def Q (u c v x : K) := u*x+c*v*x*x*x

theorem additive (u c v x y : K) : Q u c v (x+y)=Q u c v x+Q u c v y := by
  simp [Q]; grind

/-- The nonzero determinant for two independent directions over F3. -/
theorem moore_det (h k : K) (hh : h ≠ 0) (hk : k ≠ 0) (hkp : k ≠ h) (hkm : k ≠ -h) :
    h*k*k*k-k*h*h*h ≠ 0 := by
  have ih := Field.mul_inv_cancel hh
  have ik := Field.mul_inv_cancel hk
  have ip := Field.mul_inv_cancel (by grind : k-h ≠ 0)
  have im := Field.mul_inv_cancel (by grind : k+h ≠ 0)
  grind

/-- A zero cubic coefficient forces equality of the two scalar slopes. -/
theorem zero_v_same_slope (u c v h k lh lk : K) (hv : v=0)
    (h1 : Q u c v h=lh) (h2 : Q u c v k=lk) : lh*k=lk*h := by
  simp [Q, hv] at h1 h2
  grind

/-- Solve the interpolation at the two independent directions explicitly. -/
theorem interpolate (c h k lh lk : K) (hc : c ≠ 0)
    (hd : h*k*k*k-k*h*h*h ≠ 0) :
    let v := (h*lk-k*lh)/(c*(h*k*k*k-k*h*h*h))
    let u := (lh*k*k*k-lk*h*h*h)/(h*k*k*k-k*h*h*h)
    Q u c v h=lh ∧ Q u c v k=lk := by
  have ic := Field.mul_inv_cancel hc
  have id := Field.mul_inv_cancel hd
  have hcd : c*(h*k*k*k-k*h*h*h) ≠ 0 := by grind
  have icd := Field.mul_inv_cancel hcd
  dsimp [Q]
  grind

/-- Once linear and cubic increments match on two directions, additive
    interpolation on their affine translates follows. -/
theorem affine_extend (u c v x y a b lx ly lsum : K)
    (h0 : a+Q u c v x=lx+b) (h1 : Q u c v y=ly)
    (h2 : lsum=lx+ly) : a+Q u c v (x+y)=lsum+b := by
  rw [additive, h1, h2]
  grind

#print axioms additive
#print axioms moore_det
#print axioms zero_v_same_slope
#print axioms interpolate
#print axioms affine_extend
end AdditivePlane
