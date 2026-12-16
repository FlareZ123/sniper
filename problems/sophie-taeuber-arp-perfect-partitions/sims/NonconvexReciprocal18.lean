import Init.Omega

namespace NonconvexReciprocal18

-- The three strip directions are x, y, x-y.  Inward translation by t
-- remains feasible if the projected interval and the third interval overlap.
theorem inset_core (lx ux ly uy lz uz t : Int)
    (_ht : 0 <= t)
    (hx : lx + 2*t <= ux) (hy : ly + 2*t <= uy)
    (hz : lz + 2*t <= uz)
    (hl : lx - uy + 3*t <= uz)
    (hr : lz + 3*t <= ux - ly) :
    ∃ x y : Int, lx+t <= x ∧ x <= ux-t ∧
      ly+t <= y ∧ y <= uy-t ∧ lz+t <= x-y ∧ x-y <= uz-t := by
  let z := max (lz+t) (lx-uy+2*t)
  have hzlo : lz+t <= z := by dsimp [z]; omega
  have hzlo' : lx-uy+2*t <= z := by dsimp [z]; omega
  have hzhi : z <= uz-t := by dsimp [z]; omega
  have hzhi' : z <= ux-ly-2*t := by dsimp [z]; omega
  let x := max (lx+t) (z+ly+t)
  let y := x-z
  have hxl : lx+t <= x := by dsimp [x]; omega
  have hyl : ly+t <= y := by dsimp [y,x]; omega
  have hxu : x <= ux-t := by dsimp [x]; omega
  have hyu : y <= uy-t := by dsimp [y,x]; omega
  exact ⟨x,y,hxl,hxu,hyl,hyu,by dsimp [y]; omega,by dsimp [y]; omega⟩

-- A square with radius u stays in the three strips if 2u <= t.
theorem inset_square (lx ux ly uy lz uz x y t u i j : Int)
    (_hu : 0 <= u) (hut : 2*u <= t)
    (hx : lx+t <= x ∧ x <= ux-t)
    (hy : ly+t <= y ∧ y <= uy-t)
    (hz : lz+t <= x-y ∧ x-y <= uz-t)
    (hi : -u <= i ∧ i <= u) (hj : -u <= j ∧ j <= u) :
    lx <= x+i ∧ x+i <= ux ∧ ly <= y+j ∧ y+j <= uy ∧
      lz <= (x+i)-(y+j) ∧ (x+i)-(y+j) <= uz := by omega

-- Tight x extrema imply an entire long common x interval through the y strip.
theorem long_strip_rectangle (lx ux ly uy lz uz x y : Int)
    (hy : ly <= uy) (hl : lz+ly <= lx) (hr : ux <= uz+uy)
    (hx : lx+(uy-ly) <= x ∧ x <= ux-(uy-ly))
    (hyy : ly <= y ∧ y <= uy) :
    lx <= x ∧ x <= ux ∧ lz <= x-y ∧ x-y <= uz := by omega

-- A precise lattice-boundary exponent calculation (exponents scaled to integers).
theorem boundary_decay (n r p d : Int)
    (hr : 2*r >= n+2*d) (hp : 3*p <= 2*n-r) :
    3*(p-r) <= -4*d := by omega

theorem width_lower (n r p a d e w : Int)
    (hr : 2*r >= n+2*d) (hp : 3*p <= 2*n-r+3*e)
    (ha : a >= r-e) (hw : w >= a-p) :
    3*w >= 4*d-6*e := by omega

theorem energy_decay (n r p e : Int)
    (hp : 3*p <= 2*n-r+3*e) (hr : 5*r <= 4*n+5*e) :
    30*p+15*r-30*n <= -6*n+35*e := by omega

-- The scaled high-difference conversion exponent is
-- M + 5/4 + (3-m) beta.  For beta=b/q choose m arbitrarily large.
theorem high_difference_exponent (b q M m : Int)
    (_hb : 0 < b) (_hq : 0 < q)
    (hm : 4*b*m > 4*q*M+5*q+12*b) :
    4*q*M+5*q+12*b-4*b*m < 0 := by omega

#print axioms inset_core
#print axioms inset_square
#print axioms long_strip_rectangle
#print axioms boundary_decay
#print axioms width_lower
#print axioms energy_decay
#print axioms high_difference_exponent

end NonconvexReciprocal18
