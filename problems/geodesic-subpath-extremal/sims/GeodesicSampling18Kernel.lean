import GeodesicSampling18

/-
Kernel-only rechecks of the high-diameter width-profile inequalities.
Unlike the high20--high30 declarations in GeodesicSampling18.lean,
these proofs use decide, not native_decide. Compile
GeodesicSampling18.lean to an .olean first, then compile this file with
LEAN_PATH pointing to that directory. The checked range is 20--27; the
28--30 computations are left to the original native-decide declarations.
-/

set_option maxRecDepth 100000
set_option maxHeartbeats 0

theorem high20_kernel : GeodesicSampling18.highOK 20 = true := by decide
#print axioms high20_kernel

theorem high21_kernel : GeodesicSampling18.highOK 21 = true := by decide
#print axioms high21_kernel

theorem high22_kernel : GeodesicSampling18.highOK 22 = true := by decide
#print axioms high22_kernel

theorem high23_kernel : GeodesicSampling18.highOK 23 = true := by decide
#print axioms high23_kernel

theorem high24_kernel : GeodesicSampling18.highOK 24 = true := by decide
#print axioms high24_kernel

theorem high25_kernel : GeodesicSampling18.highOK 25 = true := by decide
#print axioms high25_kernel

theorem high26_kernel : GeodesicSampling18.highOK 26 = true := by decide
#print axioms high26_kernel

theorem high27_kernel : GeodesicSampling18.highOK 27 = true := by decide
#print axioms high27_kernel
