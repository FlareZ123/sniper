import Std
/- Lean 4.36.0-rc2, --trust=0 -DwarningAsError=true.
Strict kernel arithmetic for rank-sensitive quotient Fourier occupancy
caps, NOT an end-to-end Fourier or binary-cover formalization.
All #print axioms yield no axioms.
-/
private def variance (q b : Nat) : Nat := (b % q) * (q - b % q)
private def highCount (q b : Nat) : Nat :=
  let surplus := variance q b - 4 * (q-1)
  (surplus+11)/12
private def profileCap (m r tau : Nat) : Nat :=
  2 ^ (m-r) * (1 + (if tau ≥ 1 then r else 0) +
    (if tau ≥ 2 then r*(r-1)/2 else 0))

theorem variance64_rows :
  ([40,42,44,46,48,50,52] : List Nat).map (variance 64) =
   [960,924,880,828,768,700,624] := by decide

theorem high64_rows :
  ([40,42,44,46,48,50,52] : List Nat).map (highCount 64) =
   [59,56,53,48,43,38,31] := by decide

theorem variance32_rows :
  ([40,42,44,46,48,50,52] : List Nat).map (variance 32) =
   [192,220,240,252,256,252,240] := by decide

theorem high32_rows :
  ([40,42,44,46,48,50,52] : List Nat).map (highCount 32) =
   [6,8,10,11,11,11,10] := by decide

theorem profile_finite_arithmetic :
  profileCap 6 4 1 = 20 ∧
  profileCap 6 2 1 = 48 ∧
  profileCap 6 3 1 = 32 ∧
  profileCap 6 4 2 = 44 ∧
  profileCap 5 5 1 = 6 ∧
  profileCap 5 2 0 = 8 ∧
  profileCap 5 4 1 = 10 ∧
  profileCap 5 3 1 = 16 := by decide

theorem odd_budget_arithmetic :
  598 < 982 ∧ 494 < 974 ∧ 714 < 978 ∧
  4 < 84 ∧ 144 < 464 := by decide

#print axioms high64_rows
#print axioms high32_rows
#print axioms profile_finite_arithmetic
#print axioms odd_budget_arithmetic
