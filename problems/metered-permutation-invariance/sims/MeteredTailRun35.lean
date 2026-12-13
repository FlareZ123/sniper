import Lean

/-!
Core-only Lean lemmas for the positive tail of a common-completion transfer.
The same successor-value vector is evaluated against each *whole* physical
completion before taking the minimum. This formalizes positivity propagation;
it does not claim to formalize the finite-state quotient construction or its
computed n=35 certificates.
-/

namespace MeteredTailRun35

/-- The nonnegative physical transfer row for one fixed completion. -/
def dot : List Nat → List Nat → Nat
  | [], _ => 0
  | _, [] => 0
  | w :: ws, v :: vs => w * v + dot ws vs

def robustRow (completions : List (List Nat)) (values : List Nat) : Option Nat :=
  match completions with
  | [] => none
  | w :: ws => some (ws.foldl (fun z w' => Nat.min z (dot w' values)) (dot w values))

theorem dot_ge_sum_of_values_ge_one
    (w v : List Nat)
    (hlen : w.length = v.length)
    (hval : ∀ i, i < v.length → 1 ≤ v[i]!) :
    w.sum ≤ dot w v := by
  induction w generalizing v with
  | nil =>
      cases v with
      | nil => simp [dot]
      | cons b bs => simp at hlen
  | cons a as ih =>
      cases v with
      | nil => simp at hlen
      | cons b bs =>
          have htailLen : as.length = bs.length := by simpa using hlen
          have hb : 1 ≤ b := by
            have := hval 0 (by simp)
            simpa using this
          have htail : ∀ i, i < bs.length → 1 ≤ bs[i]! := by
            intro i hi
            have := hval (i + 1) (by simp [hi])
            simpa using this
          have hrec := ih bs htailLen htail
          have hab : a ≤ a * b := Nat.le_mul_of_pos_right (m := b) a (by omega)
          have hsum : a + as.sum ≤ a * b + dot as bs := Nat.add_le_add hab hrec
          simpa [dot, List.sum_cons] using hsum


theorem dot_ge_mul_mass
    (w v : List Nat) (floor : Nat)
    (hlen : w.length = v.length)
    (hval : ∀ i, i < v.length → floor ≤ v[i]!) :
    floor * w.sum ≤ dot w v := by
  induction w generalizing v with
  | nil =>
      cases v with
      | nil => simp [dot]
      | cons b bs => simp at hlen
  | cons a as ih =>
      cases v with
      | nil => simp at hlen
      | cons b bs =>
          have htailLen : as.length = bs.length := by simpa using hlen
          have hb : floor ≤ b := by
            have := hval 0 (by simp)
            simpa using this
          have htail : ∀ i, i < bs.length → floor ≤ bs[i]! := by
            intro i hi
            have := hval (i + 1) (by simp [hi])
            simpa using this
          have hrec := ih bs htailLen htail
          have hhead : floor * a ≤ a * b := by
            have h := Nat.mul_le_mul_left a hb
            simpa [Nat.mul_comm] using h
          have hsum : floor * (a + as.sum) ≤ a * b + dot as bs := by
            rw [Nat.mul_add]
            exact Nat.add_le_add hhead hrec
          simpa [dot, List.sum_cons] using hsum

theorem dot_pos_of_pos_mass
    (w v : List Nat)
    (hlen : w.length = v.length)
    (hval : ∀ i, i < v.length → 0 < v[i]!)
    (hmass : 0 < w.sum) :
    0 < dot w v := by
  have hge := dot_ge_sum_of_values_ge_one w v hlen (by
    intro i hi
    have h := hval i hi
    omega)
  omega

theorem fold_min_pos
    (values : List Nat) (ws : List (List Nat))
    (hpos : ∀ w, w ∈ ws → 0 < dot w values)
    (acc : Nat) (hacc : 0 < acc) :
    0 < ws.foldl (fun z w => Nat.min z (dot w values)) acc := by
  induction ws generalizing acc with
  | nil => simpa using hacc
  | cons w ws ih =>
      have hw : 0 < dot w values := hpos w (by simp)
      have htail : ∀ w', w' ∈ ws → 0 < dot w' values := by
        intro w' hmem
        exact hpos w' (by simp [hmem])
      have hmin : 0 < Nat.min acc (dot w values) := by
        by_cases h : acc ≤ dot w values
        · simpa [Nat.min_def, h] using hacc
        · simpa [Nat.min_def, h] using hw
      simpa [List.foldl] using ih htail (Nat.min acc (dot w values)) hmin

theorem robustRow_pos
    (completions : List (List Nat)) (values : List Nat)
    (hne : completions ≠ [])
    (hlen : ∀ w, w ∈ completions → w.length = values.length)
    (hmass : ∀ w, w ∈ completions → 0 < w.sum)
    (hval : ∀ i, i < values.length → 0 < values[i]!) :
    ∃ r, robustRow completions values = some r ∧ 0 < r := by
  cases completions with
  | nil => contradiction
  | cons w ws =>
      have hwLen : w.length = values.length := hlen w (by simp)
      have hwMass : 0 < w.sum := hmass w (by simp)
      have hwPos : 0 < dot w values := dot_pos_of_pos_mass w values hwLen hval hwMass
      have htailPos : ∀ w', w' ∈ ws → 0 < dot w' values := by
        intro w' hmem
        have hLen := hlen w' (by simp [hmem])
        have hMass := hmass w' (by simp [hmem])
        exact dot_pos_of_pos_mass w' values hLen hval hMass
      have hfold := fold_min_pos values ws htailPos (dot w values) hwPos
      refine ⟨ws.foldl (fun z w' => Nat.min z (dot w' values)) (dot w values), ?_, hfold⟩
      rfl

theorem fold_min_ge
    (values : List Nat) (ws : List (List Nat))
    (floor : Nat) (hge : ∀ w, w ∈ ws → floor ≤ dot w values)
    (acc : Nat) (hacc : floor ≤ acc) :
    floor ≤ ws.foldl (fun z w => Nat.min z (dot w values)) acc := by
  induction ws generalizing acc with
  | nil => simpa using hacc
  | cons w ws ih =>
      have hw : floor ≤ dot w values := hge w (by simp)
      have htail : ∀ w', w' ∈ ws → floor ≤ dot w' values := by
        intro w' hmem
        exact hge w' (by simp [hmem])
      have hmin : floor ≤ Nat.min acc (dot w values) := by
        by_cases h : acc ≤ dot w values
        · simpa [Nat.min_def, h] using hacc
        · simpa [Nat.min_def, h] using hw
      simpa [List.foldl] using ih htail (Nat.min acc (dot w values)) hmin

theorem robustRow_ge
    (completions : List (List Nat)) (values : List Nat)
    (valueFloor massFloor : Nat)
    (hne : completions ≠ [])
    (hlen : ∀ w, w ∈ completions → w.length = values.length)
    (hmass : ∀ w, w ∈ completions → massFloor ≤ w.sum)
    (hval : ∀ i, i < values.length → valueFloor ≤ values[i]!) :
    ∃ r, robustRow completions values = some r ∧ valueFloor * massFloor ≤ r := by
  cases completions with
  | nil => contradiction
  | cons w ws =>
      have hwLen : w.length = values.length := hlen w (by simp)
      have hwMass : massFloor ≤ w.sum := hmass w (by simp)
      have hwDot : valueFloor * massFloor ≤ dot w values := by
        have h1 := dot_ge_mul_mass w values valueFloor hwLen hval
        have h2 := Nat.mul_le_mul_left valueFloor hwMass
        exact Nat.le_trans h2 h1
      have htail : ∀ w', w' ∈ ws → valueFloor * massFloor ≤ dot w' values := by
        intro w' hmem
        have hLen := hlen w' (by simp [hmem])
        have hMass := hmass w' (by simp [hmem])
        have h1 := dot_ge_mul_mass w' values valueFloor hLen hval
        have h2 := Nat.mul_le_mul_left valueFloor hMass
        exact Nat.le_trans h2 h1
      have hfold := fold_min_ge values ws (valueFloor * massFloor) htail (dot w values) hwDot
      refine ⟨ws.foldl (fun z w' => Nat.min z (dot w' values)) (dot w values), ?_, hfold⟩
      rfl

theorem positive_floor_div
    (x divisor : Nat) (hdivisor : 0 < divisor) (hlower : divisor ≤ x) :
    0 < x / divisor :=
  Nat.div_pos hlower hdivisor

theorem robustRow_div_pos
    (completions : List (List Nat)) (values : List Nat)
    (valueFloor massFloor divisor : Nat)
    (hne : completions ≠ [])
    (hlen : ∀ w, w ∈ completions → w.length = values.length)
    (hmass : ∀ w, w ∈ completions → massFloor ≤ w.sum)
    (hval : ∀ i, i < values.length → valueFloor ≤ values[i]!)
    (hdivisor : 0 < divisor)
    (hscale : divisor ≤ valueFloor * massFloor) :
    ∃ r, robustRow completions values = some r ∧ 0 < r / divisor := by
  obtain ⟨r, hr, hbound⟩ := robustRow_ge completions values valueFloor massFloor hne hlen hmass hval
  exact ⟨r, hr, positive_floor_div r divisor hdivisor (Nat.le_trans hscale hbound)⟩

/-- A positive physical transfer row preserves strict positivity. -/
theorem physical_step_preserves_positive
    (completions : List (List Nat)) (values : List Nat)
    (hne : completions ≠ [])
    (hlen : ∀ w, w ∈ completions → w.length = values.length)
    (hmass : ∀ w, w ∈ completions → 0 < w.sum)
    (hval : ∀ i, i < values.length → 0 < values[i]!) :
    ∃ r, robustRow completions values = some r ∧ 0 < r :=
  robustRow_pos completions values hne hlen hmass hval

end MeteredTailRun35

#print axioms MeteredTailRun35.dot_ge_mul_mass
#print axioms MeteredTailRun35.robustRow_ge
#print axioms MeteredTailRun35.physical_step_preserves_positive
#print axioms MeteredTailRun35.robustRow_div_pos
