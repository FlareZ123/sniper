import Std

namespace Wiener58

def mooreDistanceSum (n : Nat) : Nat := 5 * n - 83
def mooreWienerBound (n : Nat) : Nat := n * mooreDistanceSum n / 2
def geodesicWienerBound (n : Nat) : Nat := mooreWienerBound n + 6

theorem moore_distance_sum_56 : mooreDistanceSum 56 = 197 := by decide
theorem moore_wiener_bound_56 : mooreWienerBound 56 = 5516 := by decide
theorem geodesic_wiener_bound_56 : geodesicWienerBound 56 = 5522 := by decide

theorem moore_distance_sum_58 : mooreDistanceSum 58 = 207 := by decide
theorem moore_wiener_bound_58 : mooreWienerBound 58 = 6003 := by decide
theorem geodesic_wiener_bound_58 : geodesicWienerBound 58 = 6009 := by decide

end Wiener58
