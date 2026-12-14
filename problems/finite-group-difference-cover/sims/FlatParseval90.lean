import Std
/- Lean 4.36.0-rc2, --trust=0 -DwarningAsError=true.
Only finite quotient-variance inequalities and the integer forbidden
occupancy thresholds are kernel-checked. The quotient Parseval bridge
and nonprincipal Fourier argument are analytic in manuscript.
-/
private def var (b q : Nat) : Nat := (b % q) * (q - b % q)
private def varianceGood (b q : Nat) : Bool :=
  4 * (q - 1) < var b q

theorem q32_variance :
  ([40,42,44,46,48,50,52] : List Nat).all (fun b =>
    varianceGood b 32) = true := by decide

theorem q64_variance :
  ([40,42,44,46,48,50,52] : List Nat).all (fun b =>
    varianceGood b 64) = true := by decide

private def forbidden (a e s : Nat) : Bool :=
  e < 4 * (2*s - a)

theorem split_40_52_strong :
  forbidden 40 32 25 && forbidden 52 32 31 = true := by decide

theorem split_42_50_strong :
  forbidden 42 52 28 && forbidden 50 52 32 = true := by decide

theorem split_44_48_strong :
  forbidden 44 64 31 && forbidden 48 64 33 = true := by decide

theorem split_46_46_strong :
  forbidden 46 68 32 && forbidden 46 68 32 = true := by decide

#print axioms q32_variance
#print axioms q64_variance
#print axioms split_40_52_strong
#print axioms split_42_50_strong
#print axioms split_44_48_strong
#print axioms split_46_46_strong
