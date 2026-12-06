import Std

namespace ObservedBandsAgent23

def start (a b : Bool) : Nat := if !a && b then 1 else 0

def runs (a : Bool) : List Bool → Nat
  | [] => 0
  | b :: bs => start a b + runs b bs

def selected : List Bool → List Bool → List Bool
  | [], _ => []
  | _, [] => []
  | b :: bs, keep :: ks => if keep then b :: selected bs ks else selected bs ks

def credit (a c : Bool) : Nat := if a && !c then 1 else 0

/-- Filtering cannot create more starts than the original sequence, except
    for one initial run when the two incoming membership bits disagree. -/
theorem filtered_runs_credit (xs mask : List Bool) (a c : Bool) :
    runs c (selected xs mask) ≤ runs a xs + credit a c := by
  induction xs generalizing mask a c with
  | nil => simp [runs, selected]
  | cons b bs ih =>
      cases mask with
      | nil => simp [runs, selected]
      | cons keep ks =>
          have h00 := ih ks false false
          have h01 := ih ks false true
          have h10 := ih ks true false
          have h11 := ih ks true true
          simp [credit] at h00 h01 h10 h11
          cases a <;> cases b <;> cases c <;> cases keep <;>
            simp [runs, selected, start, credit] <;> omega

theorem filtered_runs (xs mask : List Bool) :
    runs false (selected xs mask) ≤ runs false xs := by
  simpa [credit] using filtered_runs_credit xs mask false false

/-- Exact per-row rank-band index, counting selected boundaries below rank x. -/
def idx (B : List Nat) (x : Nat) : Nat :=
  B.countP (fun h => h < x)

def gap (B : List Nat) (a b : Nat) : Nat :=
  B.countP (fun h => a ≤ h && h < b)

theorem band_index_split (B : List Nat) (a b : Nat) (hab : a ≤ b) :
    idx B b = idx B a + gap B a b := by
  induction B with
  | nil => simp [idx, gap]
  | cons h hs ih =>
      by_cases ha : h < a
      · have hb : h < b := by omega
        have hn : ¬ a ≤ h := by omega
        simp [idx, gap, ha, hb, hn] at *
        omega
      · have hl : a ≤ h := by omega
        by_cases hb : h < b
        · simp [idx, gap, ha, hb, hl] at *
          omega
        · simp [idx, gap, ha, hb, hl] at *
          exact ih

theorem band_change_iff_gap (B : List Nat) (a b : Nat) (hab : a ≤ b) :
    idx B a ≠ idx B b ↔ 0 < gap B a b := by
  have h := band_index_split B a b hab
  omega

/-- Charging a lifetime only once, to the first chosen boundary it crosses. -/
theorem first_hit (a h l r : Nat) (ah : a < h) (_hl : l ≤ h)
    (hr : h ≤ r) (avoid : ¬ (l ≤ a ∧ a ≤ r)) : a < l := by omega

/-- Per-transition clipping: each row contributes at most one hit per shift. -/
theorem sum_min_bound (counts : List Nat) (b : Nat) :
    (counts.map (fun x => min b x)).sum ≤ min (counts.length * b) counts.sum := by
  induction counts with
  | nil => simp
  | cons x xs ih =>
      simp only [List.map_cons, List.sum_cons, List.length_cons]
      have h₁ : min b x ≤ b := Nat.min_le_left ..
      have h₂ : min b x ≤ x := Nat.min_le_right ..
      have h₃ : (xs.map (fun x => min b x)).sum ≤ xs.length * b :=
        Nat.le_trans ih (Nat.min_le_left ..)
      have h₄ : (xs.map (fun x => min b x)).sum ≤ xs.sum :=
        Nat.le_trans ih (Nat.min_le_right ..)
      rw [Nat.add_mul, Nat.one_mul]
      exact Nat.le_min.mpr ⟨by omega, by omega⟩

/-- For a partition into two disjoint classes, counting new runs separately
    never exceeds the sum of the uncompressed original run budgets. -/
theorem two_filtered_budgets (xs ys m n : List Bool) :
    runs false (selected xs m) + runs false (selected ys n) ≤
      runs false xs + runs false ys :=
  Nat.add_le_add (filtered_runs xs m) (filtered_runs ys n)

#print axioms filtered_runs_credit
#print axioms filtered_runs
#print axioms band_index_split
#print axioms band_change_iff_gap
#print axioms first_hit
#print axioms sum_min_bound
#print axioms two_filtered_budgets

end ObservedBandsAgent23
