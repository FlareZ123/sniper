import Lean

/-!
Exact rational subcertificate for the angular maximal-PF-order argument.

This file kernel-checks the finite rational inequalities used in the
root-separation, phase, angular-tail, and RSK-tail estimates of
pf-angular-classification-agent60.md (manuscript blob
d63d0f3af5659a7066a6ef36da3ea7ed9cc92f4a).

Q is an explicit numerator/positive-denominator representation. qLt
compares by cross multiplication; the accompanying denominator lemmas certify
that these comparisons have their ordinary rational meaning. The file does
not formalize the trigonometric inequalities, root-location arguments,
Schur/RSK identities, or the interval-cover certificate; those remain
separate mathematical obligations.
-/

structure Q where
  num : Int
  den : Nat
  deriving Repr

def qNat (n : Nat) : Q := ⟨Int.ofNat n, 1⟩
def qFrac (n d : Nat) : Q := ⟨Int.ofNat n, d⟩
def qZero : Q := qNat 0
def qOne : Q := qNat 1

def qAdd (a b : Q) : Q := ⟨a.num * Int.ofNat b.den + b.num * Int.ofNat a.den, a.den * b.den⟩
def qNeg (a : Q) : Q := ⟨-a.num, a.den⟩
def qSub (a b : Q) : Q := ⟨a.num * Int.ofNat b.den - b.num * Int.ofNat a.den, a.den * b.den⟩
def qMul (a b : Q) : Q := ⟨a.num * b.num, a.den * b.den⟩
def qInv (a : Q) : Q := ⟨Int.ofNat a.den, a.num.natAbs⟩
def qDiv (a b : Q) : Q := qMul a (qInv b)
def qPow (a : Q) : Nat → Q
  | 0 => qOne
  | n+1 => qMul a (qPow a n)
def qSum (xs : List Q) : Q := xs.foldl qAdd qZero
def qProd (xs : List Q) : Q := xs.foldl qMul qOne

def qEq (a b : Q) : Prop := a.num * Int.ofNat b.den = b.num * Int.ofNat a.den
def qLt (a b : Q) : Prop := a.num * Int.ofNat b.den < b.num * Int.ofNat a.den
def qDenPos (a : Q) : Prop := 0 < a.den

theorem qFrac_den_positive (n d : Nat) (hd : 0 < d) : qDenPos (qFrac n d) := by
  change 0 < d
  exact hd

theorem qInv_correct_for_positive (a : Q) (h : 0 < a.num) :
    qEq (qMul a (qInv a)) qOne := by
  cases a with
  | mk n d =>
    dsimp [qEq, qMul, qInv, qOne, qNat]
    have h0 : 0 ≤ n := by omega
    have hn : Int.ofNat n.natAbs = n := Int.natAbs_of_nonneg h0
    rw [← hn]
    simp [Int.mul_comm]

/- The exact multiset B from the angular tail estimates. -/
def B : List Q :=
  [qFrac 9 20, qFrac 13 100, qFrac 1 4, qFrac 1 8, qFrac 1 16,
   qFrac 1 32, qFrac 1 64, qFrac 1 128, qFrac 1 256, qFrac 1 512,
   qFrac 1 512]

def bSum : Q := qSum B
def bVal (c : Q) : Q := qProd (B.map fun b => qInv (qSub qOne (qMul c b)))
def bPhase (c : Q) : Q := qSum (B.map fun b => qDiv (qMul c b) (qSub qOne (qMul c b)))

theorem B_sum_exact : qEq bSum (qFrac 27 25) := by
  change (qSum B).num * Int.ofNat 25 = (27 : Int) * Int.ofNat (qSum B).den
  decide

theorem B_sum_den_positive : qDenPos bSum := by
  change 0 < bSum.den
  decide

theorem B_value_one_lt_four : qLt (bVal qOne) (qNat 4) := by
  change (bVal qOne).num * Int.ofNat 1 < (4 : Int) * Int.ofNat (bVal qOne).den
  decide

theorem B_phase_one_lt_eight_fifths : qLt (bPhase qOne) (qFrac 8 5) := by
  change (bPhase qOne).num * Int.ofNat 5 < (8 : Int) * Int.ofNat (bPhase qOne).den
  decide

theorem bval_den_positive_one : qDenPos (bVal qOne) := by
  change 0 < (bVal qOne).den
  decide

theorem bval_den_positive_093 : qDenPos (bVal (qFrac 93 100)) := by
  change 0 < (bVal (qFrac 93 100)).den
  decide

theorem bphase_den_positive_one : qDenPos (bPhase qOne) := by
  change 0 < (bPhase qOne).den
  decide

def scaledB (c : Q) : List Q := B.map (qMul c)
def invFactorsPos (c : Q) : Bool :=
  (scaledB c).all fun b => decide (0 < (qSub qOne b).num)

theorem inverse_factors_positive_at_one : invFactorsPos qOne = true := by decide
theorem inverse_factors_positive_at_half : invFactorsPos (qFrac 1 2) = true := by decide
theorem inverse_factors_positive_at_071 : invFactorsPos (qFrac 71 100) = true := by decide
theorem inverse_factors_positive_at_081 : invFactorsPos (qFrac 81 100) = true := by decide
theorem inverse_factors_positive_at_087 : invFactorsPos (qFrac 87 100) = true := by decide
theorem inverse_factors_positive_at_093 : invFactorsPos (qFrac 93 100) = true := by decide

theorem invFactorsPositive_of_bool (c : Q) (h : invFactorsPos c = true) :
    ∀ b, b ∈ scaledB c → 0 < (qSub qOne b).num := by
  intro b hb
  have hmem := (List.all_eq_true.mp h) b hb
  exact of_decide_eq_true hmem

theorem inverse_factors_at_one_are_positive :
    ∀ b, b ∈ scaledB qOne → 0 < (qSub qOne b).num :=
  invFactorsPositive_of_bool qOne inverse_factors_positive_at_one

theorem inverse_factors_at_093_are_positive :
    ∀ b, b ∈ scaledB (qFrac 93 100) → 0 < (qSub qOne b).num :=
  invFactorsPositive_of_bool (qFrac 93 100) inverse_factors_positive_at_093

/- Coefficients of product_j (1 - w_j t)^(-1), truncated at degree n.
   Updating b_i = a_i + w*b_(i-1) is the geometric-series recurrence. -/
def coeffUpdateAux : List Q → Q → Q → List Q
  | [], _, _ => []
  | a :: rest, prev, w =>
      let next := qAdd a (qMul w prev)
      next :: coeffUpdateAux rest next w

def coeffUpdate (xs : List Q) (w : Q) : List Q :=
  match xs with
  | [] => []
  | a :: rest => a :: coeffUpdateAux rest a w

def coeffs (weights : List Q) (n : Nat) : List Q :=
  weights.foldl coeffUpdate (qOne :: List.replicate n qZero)

def coeffAt (xs : List Q) (i : Nat) : Q := xs.getD i qZero

def edgeFinite (r : Nat) (c : Q) : Q :=
  qSum ((List.range (r+1)).map fun i =>
    qMul (qNat (r+1-i)) (coeffAt (coeffs (scaledB c) r) i))

def edgeTail (r : Nat) (c : Q) : Q :=
  qAdd (qMul (bVal c) (qSub (bPhase c) (qNat (r+1)))) (edgeFinite r c)

def schurTail (n : Nat) (c : Q) : Q :=
  qSub (qMul (bVal c) (bVal c))
    (qSum ((List.range n).map fun i =>
      coeffAt (coeffs ((scaledB c) ++ (scaledB c)) (n-1)) i))

theorem edge_tail_2_lt_1_8 : qLt (edgeTail 2 (qFrac 1 2)) (qFrac 1 8) := by
  change (edgeTail 2 (qFrac 1 2)).num * Int.ofNat 8 < (1 : Int) * Int.ofNat (edgeTail 2 (qFrac 1 2)).den
  decide

theorem edge_tail_3_lt_1_8 : qLt (edgeTail 3 (qFrac 71 100)) (qFrac 1 8) := by
  change (edgeTail 3 (qFrac 71 100)).num * Int.ofNat 8 < (1 : Int) * Int.ofNat (edgeTail 3 (qFrac 71 100)).den
  decide

theorem edge_tail_4_lt_1_8 : qLt (edgeTail 4 (qFrac 81 100)) (qFrac 1 8) := by
  change (edgeTail 4 (qFrac 81 100)).num * Int.ofNat 8 < (1 : Int) * Int.ofNat (edgeTail 4 (qFrac 81 100)).den
  decide

theorem edge_tail_5_lt_1_8 : qLt (edgeTail 5 (qFrac 87 100)) (qFrac 1 8) := by
  change (edgeTail 5 (qFrac 87 100)).num * Int.ofNat 8 < (1 : Int) * Int.ofNat (edgeTail 5 (qFrac 87 100)).den
  decide

theorem edge_tail_6_lt_1_10 : qLt (edgeTail 6 qOne) (qFrac 1 10) := by
  change (edgeTail 6 qOne).num * Int.ofNat 10 < (1 : Int) * Int.ofNat (edgeTail 6 qOne).den
  decide

theorem edge_tail_den_positive_2 : qDenPos (edgeTail 2 (qFrac 1 2)) := by
  change 0 < (edgeTail 2 (qFrac 1 2)).den
  decide
theorem edge_tail_den_positive_3 : qDenPos (edgeTail 3 (qFrac 71 100)) := by
  change 0 < (edgeTail 3 (qFrac 71 100)).den
  decide
theorem edge_tail_den_positive_4 : qDenPos (edgeTail 4 (qFrac 81 100)) := by
  change 0 < (edgeTail 4 (qFrac 81 100)).den
  decide
theorem edge_tail_den_positive_5 : qDenPos (edgeTail 5 (qFrac 87 100)) := by
  change 0 < (edgeTail 5 (qFrac 87 100)).den
  decide
theorem edge_tail_den_positive_6 : qDenPos (edgeTail 6 qOne) := by
  change 0 < (edgeTail 6 qOne).den
  decide

theorem schur_tail_7_lt_one : qLt (schurTail 7 (qFrac 93 100)) qOne := by
  change (schurTail 7 (qFrac 93 100)).num < Int.ofNat (schurTail 7 (qFrac 93 100)).den
  decide

theorem schur_tail_8_lt_one : qLt (schurTail 8 qOne) qOne := by
  change (schurTail 8 qOne).num < Int.ofNat (schurTail 8 qOne).den
  decide

theorem schur_tail_den_positive_7 : qDenPos (schurTail 7 (qFrac 93 100)) := by
  change 0 < (schurTail 7 (qFrac 93 100)).den
  decide
theorem schur_tail_den_positive_8 : qDenPos (schurTail 8 qOne) := by
  change 0 < (schurTail 8 qOne).den
  decide

/- Root-ratio and small-reciprocal mass bounds from Section 3. -/
theorem large_ratio_bound :
    qLt (qMul (qFrac 200 199) (qFrac 48 109)) (qFrac 9 20) := by
  change (Int.ofNat 200 * Int.ofNat 48) * Int.ofNat 20 <
    (Int.ofNat 9) * (Int.ofNat 199 * Int.ofNat 109)
  decide

theorem geometric_ratio_bound :
    qLt (qMul (qFrac 200 199) (qFrac 27 109)) (qFrac 1 4) := by
  change (Int.ofNat 200 * Int.ofNat 27) * Int.ofNat 4 <
    (Int.ofNat 1) * (Int.ofNat 199 * Int.ofNat 109)
  decide

theorem small_mass_bound :
    qLt
      (qAdd
        (qMul (qFrac 200 199)
          (qMul (qFrac 2 1)
            (qMul (qFrac 5 144) (qMul (qFrac 7 3) (qFrac 80 109)))))
        (qMul (qFrac 2 1) (qMul (qPow (qFrac 200 199) 2) (qFrac 1 225))))
      (qFrac 13 100) := by
  change
    ((qAdd
      (qMul (qFrac 200 199)
        (qMul (qFrac 2 1)
          (qMul (qFrac 5 144) (qMul (qFrac 7 3) (qFrac 80 109)))))
      (qMul (qFrac 2 1) (qMul (qPow (qFrac 200 199) 2) (qFrac 1 225)))).num * Int.ofNat 100)
      < (Int.ofNat 13 * Int.ofNat
        (qAdd
          (qMul (qFrac 200 199)
            (qMul (qFrac 2 1)
              (qMul (qFrac 5 144) (qFrac 7 3) (qFrac 80 109))))
          (qMul (qFrac 2 1) (qMul (qPow (qFrac 200 199) 2) (qFrac 1 225)))).den)
  decide

theorem small_mass_bound_den_positive :
    qDenPos
      (qAdd
        (qMul (qFrac 200 199)
          (qMul (qFrac 2 1)
            (qMul (qFrac 5 144) (qMul (qFrac 7 3) (qFrac 80 109)))))
        (qMul (qFrac 2 1) (qMul (qPow (qFrac 200 199) 2) (qFrac 1 225)))) := by
  change 0 <
    (qAdd
      (qMul (qFrac 200 199)
        (qMul (qFrac 2 1)
          (qMul (qFrac 5 144) (qMul (qFrac 7 3) (qFrac 80 109)))))
      (qMul (qFrac 2 1) (qMul (qPow (qFrac 200 199) 2) (qFrac 1 225)))).den
  decide

/- Taylor-polynomial rational checks used to bound cos(pi/(N+1)). -/
def cosTaylorUpper (x : Q) : Q :=
  qAdd (qSub qOne (qDiv (qPow x 2) (qNat 2))) (qDiv (qPow x 4) (qNat 24))

theorem cosine_cut_3 : qLt (cosTaylorUpper (qFrac 157 200)) (qFrac 71 100) := by
  change (cosTaylorUpper (qFrac 157 200)).num * Int.ofNat 100 <
    Int.ofNat 71 * Int.ofNat (cosTaylorUpper (qFrac 157 200)).den
  decide

theorem cosine_cut_4 : qLt (cosTaylorUpper (qFrac 157 250)) (qFrac 81 100) := by
  change (cosTaylorUpper (qFrac 157 250)).num * Int.ofNat 100 <
    Int.ofNat 81 * Int.ofNat (cosTaylorUpper (qFrac 157 250)).den
  decide

theorem cosine_cut_5 : qLt (cosTaylorUpper (qFrac 157 300)) (qFrac 87 100) := by
  change (cosTaylorUpper (qFrac 157 300)).num * Int.ofNat 100 <
    Int.ofNat 87 * Int.ofNat (cosTaylorUpper (qFrac 157 300)).den
  decide

theorem cosine_cut_6 : qLt (cosTaylorUpper (qFrac 157 350)) (qFrac 91 100) := by
  change (cosTaylorUpper (qFrac 157 350)).num * Int.ofNat 100 <
    Int.ofNat 91 * Int.ofNat (cosTaylorUpper (qFrac 157 350)).den
  decide

theorem cosine_cut_7 : qLt (cosTaylorUpper (qFrac 157 400)) (qFrac 93 100) := by
  change (cosTaylorUpper (qFrac 157 400)).num * Int.ofNat 100 <
    Int.ofNat 93 * Int.ofNat (cosTaylorUpper (qFrac 157 400)).den
  decide
