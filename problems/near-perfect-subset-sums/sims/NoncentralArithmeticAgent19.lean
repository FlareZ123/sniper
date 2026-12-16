import Std

namespace NoncentralArithmeticAgent19

-- Integer versions of the numerical constants in the independent cutoff.
example : 5 * (316 + 40 * 159) < 3 * 40 * 316 := by decide
example : 2 * 636^6 > 5 * 539^6 := by decide
example : (List.range 6).all (fun u => 36*u*u+3 <= 160*(u+1)) = true := by decide

-- The exact final parity obstruction at (m,r)=(245,7).
def scaled (m : Int) (x : Int) : Nat → Int
  | 0 => 1
  | 1 => x
  | k+2 => x * scaled m x (k+1) - (Int.ofNat (k+1)) * (m-Int.ofNat k) * scaled m x k

example : (List.range 123).all (fun k => scaled 245 (2 * Int.ofNat k + 1) 7 != 0) = true := by decide
example : (List.range 123).all (fun k => scaled 245 (-(2 * Int.ofNat k + 1)) 7 != 0) = true := by decide

-- Give a kernel-checked universal statement rather than just an output list.
theorem final_positive (k : Nat) (hk : k < 123) : scaled 245 (2 * Int.ofNat k + 1) 7 ≠ 0 := by
  have h : (List.range 123).all (fun k => scaled 245 (2 * Int.ofNat k + 1) 7 != 0) = true := by decide
  have h' := (List.all_eq_true.mp h) k (List.mem_range.mpr hk)
  simpa using h'

theorem final_negative (k : Nat) (hk : k < 123) : scaled 245 (-(2 * Int.ofNat k + 1)) 7 ≠ 0 := by
  have h : (List.range 123).all (fun k => scaled 245 (-(2 * Int.ofNat k + 1)) 7 != 0) = true := by decide
  have h' := (List.all_eq_true.mp h) k (List.mem_range.mpr hk)
  simpa using h'

#print axioms final_positive
#print axioms final_negative
end NoncentralArithmeticAgent19
