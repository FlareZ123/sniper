/-! Lean-core formalization of F3 diagonal-switching and pressing equivariance. -/

import Lean

abbrev F3 := Fin 3

def zero3 : F3 := ⟨0, by decide⟩
def one3 : F3 := ⟨1, by decide⟩
def mul3 (x y : F3) : F3 := ⟨(x.val * y.val) % 3, Nat.mod_lt _ (by decide)⟩
def sub3 (x y : F3) : F3 := ⟨(x.val + 3 - y.val) % 3, Nat.mod_lt _ (by decide)⟩
def sign3 (b : Bool) : F3 := if b then ⟨2, by decide⟩ else one3

theorem sign3_diag (b : Bool) (x : F3) :
    mul3 (mul3 (sign3 b) x) (sign3 b) = x := by
  decide

theorem mul3_zero_left (x : F3) : mul3 zero3 x = zero3 := by
  decide

theorem mul3_zero_right (x : F3) : mul3 x zero3 = zero3 := by
  decide

theorem switch_press_entry (a b c : F3) (sx sy sv : Bool) :
    sub3 (mul3 (mul3 (sign3 sx) a) (sign3 sy))
      (mul3 (mul3 (mul3 (sign3 sx) b) (sign3 sv))
        (mul3 (mul3 (sign3 sv) c) (sign3 sy)))
    = mul3 (mul3 (sign3 sx) (sub3 a (mul3 b c))) (sign3 sy) := by
  decide

abbrev Mat (n : Nat) := Fin n -> Fin n -> F3

def switchMat {n : Nat} (A : Mat n) (s : Fin n -> Bool) : Mat n :=
  fun i j => mul3 (mul3 (sign3 (s i)) (A i j)) (sign3 (s j))

/-- The pressing update specialized to a positive F3 pivot, which is 1. -/
def pressOne {n : Nat} (A : Mat n) (v : Fin n) : Mat n :=
  fun i j => if Or (i = v) (j = v) then zero3
    else sub3 (A i j) (mul3 (A i v) (A v j))

theorem switch_diag {n : Nat} (A : Mat n) (s : Fin n -> Bool) (v : Fin n) :
    switchMat A s v v = A v v := by
  exact sign3_diag (s v) (A v v)

theorem switch_pressable_iff {n : Nat} (A : Mat n) (s : Fin n -> Bool) (v : Fin n) :
    (A v v = one3) <-> (switchMat A s v v = one3) := by
  rw [switch_diag]

/-- Pressing is equivariant under any diagonal sign switching. -/
theorem press_switch {n : Nat} (A : Mat n) (s : Fin n -> Bool) (v : Fin n) :
    pressOne (switchMat A s) v = switchMat (pressOne A v) s := by
  funext i j
  by_cases hi : i = v
  · subst i
    simp [pressOne, switchMat, mul3_zero_left, mul3_zero_right]
  · by_cases hj : j = v
    · subst j
      simp [pressOne, switchMat, mul3_zero_left, mul3_zero_right]
    · simp [pressOne, switchMat, hi, hj, switch_press_entry]
