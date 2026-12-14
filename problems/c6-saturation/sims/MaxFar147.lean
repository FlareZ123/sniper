import Std

namespace MaxFar147

-- All variables refer to the arithmetic quantities after the analytic graph reduction.
theorem charge_gap (b r h w f e rL : Int)
    (hf : f = 2*b-2+2*r) (he : e = b+2*r-2+w)
    (hr : rL = r+h) : f-e-rL = b-r-h-w := by omega

theorem connected_payment (b r h w : Int)
    (hh : h >= b-1) (hrw : r+w >= 1) : b-r-h-w <= 0 := by omega

theorem two_component_payment (b r h w : Int)
    (hh : h >= b-2) (hrw : r+w >= 2) : b-r-h-w <= 0 := by omega

theorem two_component_residual (b r h w : Int)
    (hh : h >= b-2) (hr : r >= 1) (hw : w >= 0)
    (hbad : b-r-h-w > 0) : r = 1 ∧ w = 0 ∧ h = b-2 := by omega

theorem square_payment (k p h w e rL : Int)
    (hk : k >= 8) (hh : h >= 2) (hp : p <= k-h-4)
    (hw : w = 2*(k-4)-p) (he : e = 4+w) (hr : rL = 1+h) :
    e+rL-8 >= 5 := by omega

theorem edge_payment (k p w e rL : Int)
    (hk : k >= 4) (hp : p <= k-2) (hw : w=2*(k-2)-p)
    (he : e=w) (hr : rL >= 0) : e+rL >= 2 := by omega

theorem tree_two_vertex_exception (w e : Int) (he : e=w) (hbad : 2 > e) : w <= 1 := by omega

theorem mixed_excess_payment (ej en em ei fbad rbad cap : Int)
    (hupper : fbad-rbad <= en) (hlower : fbad-rbad >= ej+em-cap)
    (hcap : cap <= ei+3) : ej-en+(em-ei) <= 3 := by omega

theorem all_nonL_equality (f rho ej em rbad en : Int)
    (hnegative : f >= rho+ej+em) (hpay : f <= en+rbad)
    (hr : rbad <= rho) (he : en <= ej) (hm : em >= 0) :
    em = 0 ∧ en = ej ∧ rbad = rho ∧ f = en+rbad := by omega

end MaxFar147

#print axioms MaxFar147.charge_gap
#print axioms MaxFar147.connected_payment
#print axioms MaxFar147.two_component_payment
#print axioms MaxFar147.two_component_residual
#print axioms MaxFar147.square_payment
#print axioms MaxFar147.edge_payment
#print axioms MaxFar147.tree_two_vertex_exception
#print axioms MaxFar147.mixed_excess_payment
#print axioms MaxFar147.all_nonL_equality
