import Std

-- Two directed arcs per subdivided core edge, and at least one core edge.
theorem connected_projection (s rho : Int) (hr : 1 <= rho)
    (hs : s <= 2*rho) : 25*rho - 4*s >= 17 := by omega

-- For a cut into c components, 3c <= 2f, rho=f-c+1.
theorem disconnected_projection_size (s f c rho : Int)
    (hs : s <= 2*f) (hc : 3*c <= 2*f) (hr : rho=f-c+1) :
    s <= 6*(rho-1) := by omega

theorem disconnected_projection (s rho : Int) (hr : 1 <= rho)
    (hs : s <= 6*(rho-1)) : 25*rho - 4*s >= 25 := by omega

theorem endpoint_connected (s rho : Int) (hr : 1 <= rho)
    (hs : s <= 2*rho) : 6*rho-s >= 4 := by omega

theorem endpoint_disconnected (s rho : Int)
    (hs : s <= 6*(rho-1)) : 6*rho-s >= 6 := by omega

theorem endpoint_mean_margin : (10 : Int)*6-36 > 4 := by decide

theorem janson_mean_margin : (10 : Int)*25-36*4 > 25-2*4 := by decide

theorem carrier_rank_margin : (2 : Int)*25-3*4 > 25-4 := by decide

-- alpha=4/25, g=13/40, c=299/100, b=99/200, epsilon=1/1000.
-- Denominators are cleared in each rational comparison.
theorem reserve_exponents :
    (0 : Nat) < 4 ∧ 4*6 < 25 ∧ 2*4*40 < 13*25 ∧ 13*3 < 40 := by decide

theorem energy_exponents :
    (2 : Nat)*100 < 299 ∧ 299 < 3*100 ∧ 99 = 299-200 ∧ 0 < 99 ∧ 2*99 < 200 := by decide

theorem degree_margin : (8000 : Nat)+13*301*1000 < 4000000 := by decide

theorem aggregate_margin :
    (25 : Nat)*(4000000+8000+13*101*1000) < 21*8000000 := by decide

theorem trim_margin : (21 : Nat)*40 < 27*50 ∧ 27*25 < 17*40 := by decide

theorem freedman_margin : (40 : Nat)+13*1000 < 20000 := by decide

#print axioms connected_projection
#print axioms disconnected_projection_size
#print axioms disconnected_projection
#print axioms endpoint_connected
#print axioms endpoint_disconnected
#print axioms endpoint_mean_margin
#print axioms janson_mean_margin
#print axioms carrier_rank_margin
#print axioms reserve_exponents
#print axioms energy_exponents
#print axioms degree_margin
#print axioms aggregate_margin
#print axioms trim_margin
#print axioms freedman_margin
