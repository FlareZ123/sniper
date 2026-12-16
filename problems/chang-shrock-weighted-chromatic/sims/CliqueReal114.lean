import Lean

/-! Supporting exact rational identities for the fractional clique root
localization argument. The real-integral representation and IVT in the
accompanying proof are not formalized in this core-only file. -/
namespace CliqueReal114

theorem ratio_kernel (w z t : Rat) :
  (1-w*z)*(1+t) - ((1+t)-(w+t)*z) = t*(1-w)*z := by grind

theorem direct_kernel (w z t : Rat) :
  (1-w*z)*(1+t) - (1+t-w*z) = -t*w*z := by grind

theorem finite_difference_step (l : Rat) (m k : Nat) :
  l^(m+1)*(l-1)^k - l^m*(l-1)^k = l^m*(l-1)^(k+1) := by
  rw [Rat.pow_succ, Rat.pow_succ]
  grind

theorem moment_sign (l : Rat) (m k : Nat) (hl : 0 < l) (hu : l < 1) :
  0 < l^m*(1-l)^k := by
  have h : 0 < 1-l := by grind
  exact Rat.mul_pos (Rat.pow_pos hl) (Rat.pow_pos h)

theorem root_interval_disjoint (k : Rat) (s : Rat) (hs : s < 1) :
  -(k+1) < -k-s := by grind

#print axioms ratio_kernel
#print axioms direct_kernel
#print axioms finite_difference_step
#print axioms moment_sign
#print axioms root_interval_disjoint
end CliqueReal114
