import Std
set_option maxRecDepth 10000
set_option maxHeartbeats 0
namespace RRNegative12
theorem two_roots : (57117273628 : Nat) * 1 < 2 * 30315078125 := by decide
theorem one_critical : (328682095536 : Nat) * 1 < 3 * 151372890625 := by decide
theorem critical_local : (20077115111976 : Nat) * 10 < 3 * 95120634765625 := by decide
theorem critical_value_rouche : (103198464031823 : Nat) * 100 < 23 * 1522588281250000 := by decide
theorem critical_tight : (48673665918982917 : Nat) * 5 < 1 * 390390097187500000 := by decide
theorem critical_value_tight : (13595318162980849 : Nat) * 200 < 7 * 390429247656250000 := by decide
theorem critical_sign : (57 : Nat) * 10 < 3 * 200 := by decide
theorem ray_radius : (1881368064 : Nat) * 100 < 7 * 30315078125 := by decide
theorem ray_real : (1629602942403295451 : Nat) * 20000 < 17949 * 2375721923828125000 := by decide
theorem cut_local : (769093501199233 : Nat) * 4 < 1 * 3997035197500000 := by decide
theorem cut_realpart : (13575282271959309 : Nat) * 20 < 7 * 39964422370000000 := by decide
theorem cut_angle_margin : (9 : Nat) * 400 < 39 * 100 := by decide
theorem cut_second_derivative : (10744655317657319 : Nat) * 1 < 3 * 3995552796250000 := by decide
theorem cut_imagpart : (3 : Nat) * 200 < 7 * 200 := by decide
theorem cut_mass : (1 : Nat) * 48828125 < 72 * 1000000 := by decide
theorem outer_root_lower : (150294359925309 : Nat) * 25 < 12 * 381090039062500 := by decide
theorem outer_bound : (512 : Nat) * 1 < 5 * 125 := by decide
theorem tail_42 : (5 : Nat) * 855682800585826588830095637534769902557289390625 < 5846006549323611672814739330865132078623730171904 * 1 := by decide
#print axioms two_roots
#print axioms one_critical
#print axioms critical_local
#print axioms critical_value_rouche
#print axioms critical_tight
#print axioms critical_value_tight
#print axioms critical_sign
#print axioms ray_radius
#print axioms ray_real
#print axioms cut_local
#print axioms cut_realpart
#print axioms cut_angle_margin
#print axioms cut_second_derivative
#print axioms cut_imagpart
#print axioms cut_mass
#print axioms outer_root_lower
#print axioms outer_bound
#print axioms tail_42
end RRNegative12
