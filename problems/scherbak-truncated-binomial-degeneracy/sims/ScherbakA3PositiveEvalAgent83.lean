import Std

def evalNatCoeffs : List Nat → Nat → Nat
  | [], _ => 0
  | c :: cs, x => c + x * evalNatCoeffs cs x

theorem evalNatCoeffs_pos_of_positive
    (cs : List Nat) (hne : cs ≠ [])
    (hpos : ∀ c ∈ cs, 0 < c) (x : Nat) :
    0 < evalNatCoeffs cs x := by
  cases cs with
  | nil => contradiction
  | cons c rest =>
      simp [evalNatCoeffs]
      have hc : 0 < c := hpos c (by simp)
      omega

theorem positive_horner_ne_zero
    (cs : List Nat) (hne : cs ≠ [])
    (hpos : ∀ c ∈ cs, 0 < c) (y : Nat) :
    evalNatCoeffs cs y ≠ 0 := by
  exact Nat.ne_of_gt (evalNatCoeffs_pos_of_positive cs hne hpos y)
