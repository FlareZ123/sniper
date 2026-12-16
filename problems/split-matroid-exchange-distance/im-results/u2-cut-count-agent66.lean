import Lean

open Lean

def posGap (a b : Nat) : Nat := a - b
def negGap (a b : Nat) : Nat := b - a
def absGap (a b : Nat) : Nat := posGap a b + negGap a b

def qTerm (a b : Nat) : Nat :=
  if a = b ∧ (a = 0 ∨ a = 2) then 1 else 0

def monoTerm (a b : Nat) : Nat :=
  (if a = 1 then 0 else 1) + (if b = 1 then 0 else 1)

theorem monoTerm_identity (a b : Nat) (ha : a ≤ 2) (hb : b ≤ 2) :
    monoTerm a b = absGap a b + 2 * qTerm a b := by
  unfold monoTerm absGap posGap negGap qTerm
  split_ifs <;> omega

def sumA : List (Nat × Nat) → Nat
  | [] => 0
  | (a, b) :: xs => a + sumA xs

def sumB : List (Nat × Nat) → Nat
  | [] => 0
  | (a, b) :: xs => b + sumB xs

def sumPos : List (Nat × Nat) → Nat
  | [] => 0
  | (a, b) :: xs => posGap a b + sumPos xs

def sumNeg : List (Nat × Nat) → Nat
  | [] => 0
  | (a, b) :: xs => negGap a b + sumNeg xs

def sumAbs : List (Nat × Nat) → Nat
  | [] => 0
  | (a, b) :: xs => absGap a b + sumAbs xs

def sumQ : List (Nat × Nat) → Nat
  | [] => 0
  | (a, b) :: xs => qTerm a b + sumQ xs

def sumMono : List (Nat × Nat) → Nat
  | [] => 0
  | (a, b) :: xs => monoTerm a b + sumMono xs

theorem sumBalance (xs : List (Nat × Nat)) :
    sumA xs + sumNeg xs = sumB xs + sumPos xs := by
  induction xs with
  | nil => simp [sumA, sumB, sumPos, sumNeg]
  | cons p xs ih =>
    rcases p with ⟨a, b⟩
    simp [sumA, sumB, sumPos, sumNeg]
    omega

theorem sumAbs_eq_sumPos_add_sumNeg (xs : List (Nat × Nat)) :
    sumAbs xs = sumPos xs + sumNeg xs := by
  induction xs with
  | nil => simp [sumAbs, sumPos, sumNeg, absGap, posGap, negGap]
  | cons p xs ih =>
    rcases p with ⟨a, b⟩
    simp [sumAbs, sumPos, sumNeg, absGap, posGap, negGap, ih]
    omega

theorem sumMono_identity (xs : List (Nat × Nat))
    (h : xs.Forall (fun p => p.1 ≤ 2 ∧ p.2 ≤ 2)) :
    sumMono xs = sumAbs xs + 2 * sumQ xs := by
  induction xs with
  | nil => simp [sumMono, sumAbs, sumQ]
  | cons p xs ih =>
    rcases p with ⟨a, b⟩
    cases h with
    | cons hp htail =>
      have hterm := monoTerm_identity a b hp.1 hp.2
      have htail' := ih htail
      simp [sumMono, sumAbs, sumQ, hterm, htail']
      omega

theorem sumNeg_eq_sumPos_add_two (xs : List (Nat × Nat))
    (hbalance : sumB xs = sumA xs + 2) :
    sumNeg xs = sumPos xs + 2 := by
  have h := sumBalance xs
  omega

/--
If the two unique labels are source-only in the chosen cut, then the
repeated-label signed count is -2.  The two unique labels contribute +2
to the cut defect, yielding M = 2*sumPos + 2 + 2*q.
-/
theorem u2_mono_count (xs : List (Nat × Nat))
    (hbound : xs.Forall (fun p => p.1 ≤ 2 ∧ p.2 ≤ 2))
    (hbalance : sumB xs = sumA xs + 2) :
    sumMono xs = 2 * sumPos xs + 2 + 2 * sumQ xs := by
  have hneg := sumNeg_eq_sumPos_add_two xs hbalance
  have habs := sumAbs_eq_sumPos_add_sumNeg xs
  have hmono := sumMono_identity xs hbound
  omega

/--
Pure degree-count identity for two multigraphs on the same vertex set,
partitioned into F and R.  xF/xR/yF/yR count internal repeated-label
edges with multiplicity; xCross/yCross count crossing edges.
-/
theorem partition_edge_identity
    (xF xR yF yR xCross yCross dX dY : Nat)
    (htotal : xF + xR + xCross = yF + yR + yCross)
    (hdX : dX = 2 * xF + xCross)
    (hdY : dY = 2 * yF + yCross) :
    (xF + xR + yF + yR : Int) =
      2 * (yF + xR) + (dX : Int) - (dY : Int) := by
  omega

theorem u2_partition_edge_identity
    (xF xR yF yR xCross yCross : Nat)
    (htotal : xF + xR + xCross = yF + yR + yCross)
    (hdX : 4 = 2 * xF + xCross)
    (hdY : 6 = 2 * yF + yCross) :
    (xF + xR + yF + yR : Int) =
      2 * (yF + xR) - 2 := by
  have h := partition_edge_identity xF xR yF yR xCross yCross 4 6 htotal hdX hdY
  omega
