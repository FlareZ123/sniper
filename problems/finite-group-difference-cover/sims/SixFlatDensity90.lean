import Std
/- Lean 4.36.0-rc2, --trust=0 -DwarningAsError=true.
Only the four small integer rows and the exact peak/threshold arithmetic
of the analytic collision-budget theorem are kernel-checked here.
The graph/collision counting and integer convexity bridge are analytic.
-/
private def peakTest (e m : Nat) : Bool :=
  (m + ((m+1)*m)/2 ≤ e) && (e < m+1 + ((m+2)*(m+1))/2)

private def energy (e m : Nat) : Nat :=
  e + (e/m)*m*m+(e%m)*(e%m)

private def quotientPairs (b q : Nat) : Nat :=
  let k := b / q
  let rho := b % q
  q*k*(k-1)+2*rho*k

private def bound (s : Nat) (D Cmax : Nat) : Bool :=
  ((2*s-64) * D > Cmax)

theorem split_40_52 :
  peakTest 32 6 && energy 32 6 == 216 &&
  quotientPairs 52 32 == 40 &&
  quotientPairs 40 32 == 16 &&
  bound 35 40 216 && bound 39 16 216 = true := by decide

theorem split_42_50 :
  peakTest 52 8 && energy 52 8 == 452 &&
  quotientPairs 50 32 == 36 &&
  quotientPairs 42 32 == 20 &&
  bound 39 36 452 && bound 44 20 452 = true := by decide

theorem split_44_48 :
  peakTest 64 9 && energy 64 9 == 632 &&
  quotientPairs 48 32 == 32 &&
  quotientPairs 44 32 == 24 &&
  bound 42 32 632 && bound 46 24 632 = true := by decide

theorem split_46_46 :
  peakTest 68 10 && energy 68 10 == 732 &&
  quotientPairs 46 32 == 28 &&
  bound 46 28 732 = true := by decide

#print axioms split_40_52
#print axioms split_42_50
#print axioms split_44_48
#print axioms split_46_46
