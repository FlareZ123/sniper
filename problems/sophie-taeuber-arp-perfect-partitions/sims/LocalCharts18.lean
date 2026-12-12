import Init.Omega

namespace LocalCharts18

-- A genuine interior vertex with no acute sector is the ordinary
-- three-obtuse-corner vertex. Angles are measured in units of 60 degrees.
theorem ordinary_if_no_acute (a o s : Int)
    (ha : a=0) (ho : 0<=o) (hs : 0<=s)
    (hang : a+2*o+3*s=6) (hdeg : a+o+s>=3) :
    o=3 ∧ s=0 := by omega

theorem boundary_needs_acute (a o s : Int)
    (ha : 0<=a) (_ho : 0<=o) (hs : 0<=s)
    (hang : a+2*o+3*s=3) (hdeg : a+o+s>=2) :
    1<=a := by omega

-- Exterior turn count: a true lattice-direction polygon has a+k=6,
-- where a is its acute count and k its number of true sides.
theorem acute_from_side_count (a k : Int)
    (h : 2*a+(k-a)=6) (hk : k<=5) : 1<=a := by omega

-- The triangular cocycle e1+e2-d=0 cancels the three support increments
-- at a common primal junction (with axial coordinates x,y).
theorem triangle_height_cocycle (x y a b c : Int)
    (ha : a=x) (hb : b=y) (hc : c= -x-y) : a+b+c=0 := by omega

-- A shape with very different X,Y has K>=XY since both clips <=X.
-- The nonlinear bounds C^2,E^2<=X^2 and 2X^2<=XY are explicit inputs.
theorem extreme_area_product (xy xs cs es K : Int)
    (hc : cs<=xs) (he : es<=xs) (hr : 2*xs<=xy)
    (hK : K=2*xy-cs-es) : xy<=K := by omega

-- Logarithmic exponents, with additive subpolynomial error e:
-- W = r^(3/4) n^(-1/2-z), B_bad <= n r^(-1/2).
theorem near_bad_decay (n r W z b e : Int)
    (hw : 4*W=3*r-2*n-4*z) (hb : 2*b<=2*n-r+2*e) :
    b+2*W-r<=e-2*z := by omega

-- T=W^2 n^(-z), extreme shapes <= A/T times subpolynomial factor.
theorem extreme_count_decay (n r W z t a ex e : Int)
    (hw : 4*W=3*r-2*n-4*z) (ht : t=2*W-z)
    (ha : a<=2*n-r+e) (hx : ex<=a-t+e) :
    2*(ex-r)<=6*n-7*r+6*z+4*e := by omega

theorem six_sevenths_gate (n r eps z e ex : Int)
    (hr : 7*r>=6*n+7*eps)
    (hx : 2*(ex-r)<=6*n-7*r+6*z+4*e)
    (hz : 6*z+4*e<=3*eps) : 2*(ex-r)<= -4*eps := by omega

-- Even the largest allowed nonextreme aspect gives a polynomially
-- growing small span x: x>=sqrt(A/(2T)).
theorem nonextreme_short_span (n r W z t a x e : Int)
    (hw : 4*W=3*r-2*n-4*z) (ht : t=2*W-z)
    (ha : a>=2*n-r-e) (hx : 2*x>=a-t-e)
    (hr : r<=n+e) : 4*x>=n+6*z-9*e := by omega

-- The upper global shape capacity is r<=n^(1+o(1)); hence W<=n^(1/4+o(1)).
theorem chart_width_upper (n r W z e : Int)
    (hw : 4*W=3*r-2*n-4*z) (hr : r<=n+e) (hz : 0<=z) :
    4*W<=n+3*e := by omega

#print axioms ordinary_if_no_acute
#print axioms boundary_needs_acute
#print axioms acute_from_side_count
#print axioms triangle_height_cocycle
#print axioms extreme_area_product
#print axioms near_bad_decay
#print axioms extreme_count_decay
#print axioms six_sevenths_gate
#print axioms nonextreme_short_span
#print axioms chart_width_upper

end LocalCharts18
