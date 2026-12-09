import BarrierWitness105
namespace Barrier105
set_option maxRecDepth 100000
set_option maxHeartbeats 0
 theorem rays_valid : rays.all valid = true := by decide
 theorem orbit_size : rays.eraseDups.length = 428 := by decide
 theorem anchor_axis_membership : rays.contains (mk [0,0,0,0] [2999,1000,1000,1000]) = true ∧ rays.contains (mk [0,4,4,4] [1,0,0,0]) = true := by decide
 theorem signed_radius_negative : (2999 : Int) - 3*1000 = -1 ∧ (1000 : Int) - (2999+2*1000) = -3999 := by decide
#print axioms rays_valid
#print axioms orbit_size
#print axioms anchor_axis_membership
#print axioms signed_radius_negative
end Barrier105
