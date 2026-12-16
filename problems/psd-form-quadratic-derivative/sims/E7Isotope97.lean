import Std

namespace E7Isotope97

def bracket (a : Int) (xs : List Int) : Int :=
  4*a*(a-1) + 8*(xs.map (fun x => x*(x-1))).sum - 18 - (xs.map (fun x => (3 : Int)^x.toNat)).sum

theorem center_six : 32 * bracket 6 [0,0,0,0,0,0] = 4 * (768 : Int) := by decide
theorem center_four_two : 32 * bracket 4 [2,0,0,0,0,0] = 4 * (256 : Int) := by decide
theorem center_two_four : bracket 2 [4,0,0,0,0,0] = 0 := by decide
theorem center_two_two_two : bracket 2 [2,2,0,0,0,0] = 0 := by decide
theorem perp_six : 32 * bracket 0 [6,0,0,0,0,0] = 4 * (-4096 : Int) := by decide
theorem perp_four_two : bracket 0 [4,2,0,0,0,0] = 0 := by decide
theorem perp_two_two_two : bracket 0 [2,2,2,0,0,0] = 0 := by decide
theorem full_odd : -18*(-32 : Int) - 32*18 = 0 := by decide
theorem aggregate (x : Int) (h : 4*x = -4*x) : x = 0 := by omega

end E7Isotope97
