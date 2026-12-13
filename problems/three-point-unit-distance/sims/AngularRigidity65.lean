import Std

-- Angular radius relation at a putative nonparallel circle.
theorem angular65_circle_gap (k L r0 : Rat)
    (hr : 16*L*r0 = k) :
    16*L*k*r0 + 16*(1-k)*L^2 - 16*L*k*(1/2-L) = (k-4*L)^2 := by
  grind

theorem angular65_circle_poly (k L r0 : Rat)
    (hr : 16*L*r0 = k) :
    256*L^2*(r0^2-(1/2-L)*r0+(1-k)/16) = (k-4*L)^2 := by
  grind

theorem angular65_circle_midpoint (k L r0 : Rat)
    (hr : 16*L*r0 = k) :
    16*L*(r0-(1/2-L)/2) = k - 4*L*(1-L) + 4*L^2 := by
  grind

-- Algebra for the explicit tangent support sphere, with denominators cleared.
theorem angular65_support_radius (k L u p2 : Rat)
    (hp : 16*(1-k)*p2 = k*(1-k-4*u^2)) :
    4*k^2*u^2*(u-L+1/2)+16*k*(1-k)*u*p2+16*L*(1-k)^2*p2 =
      k*(1-k+2*u)*(L*(1-k-2*u)+k*u) := by
  grind

theorem angular65_radius_half (k L u : Rat) :
    4*(L*(1-k-2*u)+k*u)-k*(1-k+2*u) =
      (k-4*L)*(k+2*u-1) := by grind

theorem angular65_radius_injective (k L u v : Rat) :
    (L*(1-k-2*u)+k*u)*(1-k+2*v) -
      (L*(1-k-2*v)+k*v)*(1-k+2*u) =
      (1-k)*(k-4*L)*(u-v) := by grind

-- Proper Segre section has degree 70, constant class contributes >=16.
theorem angular65_caps : ((5*6*7*8)/(1*2*3*4):Nat) = 70 ∧ 2^4 = (16:Nat) ∧
    (70-16)/2 = (27:Nat) ∧ 2*6 = (12:Nat) ∧ 4 <= (27:Nat) := by decide

#print axioms angular65_circle_gap
#print axioms angular65_circle_poly
#print axioms angular65_circle_midpoint
#print axioms angular65_support_radius
#print axioms angular65_radius_half
#print axioms angular65_radius_injective
#print axioms angular65_caps
