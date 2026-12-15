import Std

set_option linter.unusedSimpArgs false

namespace EndpointBernstein72

def addCoeffs : List Nat → List Nat → List Nat
  | [], ys => ys
  | xs, [] => xs
  | x :: xs, y :: ys => (x + y) :: addCoeffs xs ys

def scaleCoeffs (a : Nat) (cs : List Nat) : List Nat :=
  cs.map (fun c => a * c)

def shiftCoeffs (cs : List Nat) : List Nat := 0 :: cs

def mulAffine (a b : Nat) (cs : List Nat) : List Nat :=
  addCoeffs (scaleCoeffs a cs) (shiftCoeffs (scaleCoeffs b cs))

def evalCoeffs : List Nat → Nat → Nat
  | [], _ => 0
  | c :: cs, x => c + x * evalCoeffs cs x

def wordCoeffs : List (Nat × Nat) → List Nat
  | [] => [1]
  | (a, b) :: rest => mulAffine a b (wordCoeffs rest)

def wordEval : List (Nat × Nat) → Nat → Nat
  | [], _ => 1
  | (a, b) :: rest, x => (a + b * x) * wordEval rest x

theorem eval_addCoeffs (xs ys : List Nat) (x : Nat) :
    evalCoeffs (addCoeffs xs ys) x = evalCoeffs xs x + evalCoeffs ys x := by
  induction xs generalizing ys with
  | nil => simp [addCoeffs, evalCoeffs]
  | cons a as ih =>
    cases ys with
    | nil => simp [addCoeffs, evalCoeffs]
    | cons b bs => simp [addCoeffs, evalCoeffs, ih, Nat.add_assoc, Nat.add_left_comm, Nat.mul_add]

theorem eval_scaleCoeffs (a : Nat) (cs : List Nat) (x : Nat) :
    evalCoeffs (scaleCoeffs a cs) x = a * evalCoeffs cs x := by
  induction cs with
  | nil => simp [scaleCoeffs, evalCoeffs]
  | cons c rest ih =>
    change a * c + x * evalCoeffs (scaleCoeffs a rest) x = a * (c + x * evalCoeffs rest x)
    rw [ih]
    calc
      a * c + x * (a * evalCoeffs rest x) = a * c + a * (x * evalCoeffs rest x) := by
        simp [Nat.mul_assoc, Nat.mul_comm, Nat.mul_left_comm]
      _ = a * (c + x * evalCoeffs rest x) := by rw [Nat.mul_add]

theorem eval_shiftCoeffs (cs : List Nat) (x : Nat) :
    evalCoeffs (shiftCoeffs cs) x = x * evalCoeffs cs x := by
  simp [shiftCoeffs, evalCoeffs]

theorem eval_mulAffine (a b : Nat) (cs : List Nat) (x : Nat) :
    evalCoeffs (mulAffine a b cs) x = (a + b * x) * evalCoeffs cs x := by
  rw [mulAffine, eval_addCoeffs, eval_scaleCoeffs, eval_shiftCoeffs, eval_scaleCoeffs]
  calc
    a * evalCoeffs cs x + x * (b * evalCoeffs cs x) = a * evalCoeffs cs x + (b * x) * evalCoeffs cs x := by
      simp [Nat.mul_assoc, Nat.mul_comm, Nat.mul_left_comm]
    _ = (a + b * x) * evalCoeffs cs x := by rw [Nat.add_mul]

theorem eval_wordCoeffs (pairs : List (Nat × Nat)) (x : Nat) :
    evalCoeffs (wordCoeffs pairs) x = wordEval pairs x := by
  induction pairs with
  | nil => simp [wordCoeffs, wordEval, evalCoeffs]
  | cons pair rest ih =>
    rcases pair with ⟨a, b⟩
    simp [wordCoeffs, wordEval, eval_mulAffine, ih]

theorem wordCoeffs_nonnegative (pairs : List (Nat × Nat)) :
    ∀ c, c ∈ wordCoeffs pairs → 0 ≤ c := by
  intro c _
  exact Nat.zero_le c

def endpointPairs (C : Nat) (shifts : List Nat) : List (Nat × Nat) :=
  shifts.map (fun s => (C - s, s))

def endpointEval (C : Nat) (shifts : List Nat) (x : Nat) : Nat :=
  shifts.foldr (fun s acc => ((C - s) + s * x) * acc) 1

theorem endpoint_pair_sum (C s : Nat) (hs : s ≤ C) :
    (C - s) + s = C := by
  exact Nat.sub_add_cancel hs

theorem endpoint_factor_coefficients (C s : Nat) (hs : s ≤ C) :
    0 ≤ C - s ∧ 0 ≤ C ∧ (C - s) + s = C := by
  exact ⟨Nat.zero_le _, Nat.zero_le _, endpoint_pair_sum C s hs⟩

theorem eval_endpoint_word (C : Nat) (shifts : List Nat) (x : Nat) :
    evalCoeffs (wordCoeffs (endpointPairs C shifts)) x = endpointEval C shifts x := by
  induction shifts with
  | nil => simp [endpointPairs, wordCoeffs, wordEval, endpointEval, evalCoeffs]
  | cons s rest ih =>
    change evalCoeffs (mulAffine (C - s) s (wordCoeffs (endpointPairs C rest))) x =
      ((C - s) + s * x) * endpointEval C rest x
    rw [eval_mulAffine, ih]

theorem endpointCoefficients_nonnegative (C : Nat) (shifts : List Nat) :
    ∀ c, c ∈ wordCoeffs (endpointPairs C shifts) → 0 ≤ c := by
  exact wordCoeffs_nonnegative (endpointPairs C shifts)

end EndpointBernstein72
