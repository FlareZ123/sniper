import Std
namespace FourChainMatching113
def gap (N s d : Int) : Int :=
  s * ((s-N)^2-3*N^2) - (N-1)*d*N^3
def strongGap (N s d : Int) : Int :=
  gap N s d * N^2*(d-1)^2 + (s-N)^2*(d-2)*(d*N-s)^2
theorem t21 : gap 41 420 20 > 0 := by decide
theorem t20d18 : gap 39 378 18 > 0 := by decide
theorem t20d19pruned : gap 38 378 19 > 0 := by decide
theorem t20d19core : strongGap 39 380 19 > 0 := by decide
theorem t20d17pruned : gap 39 378 17 > 0 := by decide
theorem t20d17core : strongGap 40 380 17 > 0 := by decide
theorem initial21 : gap 42 420 19 > 0 := by decide
theorem initial20 : gap 40 380 16 > 0 := by decide
end FourChainMatching113
#print axioms FourChainMatching113.t21
#print axioms FourChainMatching113.t20d18
#print axioms FourChainMatching113.t20d19pruned
#print axioms FourChainMatching113.t20d19core
#print axioms FourChainMatching113.t20d17pruned
#print axioms FourChainMatching113.t20d17core
#print axioms FourChainMatching113.initial21
#print axioms FourChainMatching113.initial20
