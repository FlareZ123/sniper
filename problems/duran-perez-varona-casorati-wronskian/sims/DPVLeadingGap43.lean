import Std

/-! Algebraic and combinatorial core of leading-index Wronskian induction.
Real-root localization, moment transversality, and spectral realization are
proved in the accompanying manuscript, not assumed in Lean. -/
namespace DPVLeadingGap43
open Lean.Grind

section Scalar
variable {K : Type} [Field K]

-- A polynomial represented by its coefficient function. The identities
-- hold without a finite-support assumption and hence for all polynomials.
def scale (c p : Nat → K) : Nat → K := fun n => c n * p n

def mulX (p : Nat → K) : Nat → K
  | 0 => 0
  | n+1 => p n

def natK : Nat → K
  | 0 => 0
  | n+1 => natK n + 1

def deriv (p : Nat → K) : Nat → K := fun n => (natK (n+1) : K) * p (n+1)

def shifted (c : Nat → K) : Nat → K := fun n => c (n+1)

def selectedShift (c : Nat → K) : Nat → K := fun n => (natK (n+1) : K) * c (n+1)

theorem unselected_shift (c p : Nat → K) :
    scale c (mulX p) = mulX (scale (shifted c) p) := by
  funext n
  cases n <;> simp [scale,mulX,shifted] <;> grind

theorem selected_shift (c p : Nat → K) :
    deriv (scale c (mulX p)) = scale (selectedShift c) p := by
  funext n
  simp [deriv,scale,mulX,selectedShift]
  grind

def fact : Nat → K
  | 0 => 1
  | n+1 => (natK (n+1) : K) * fact n

def jet (p : Nat → K) (n : Nat) : K := fact n * p n

theorem jet_scale (c p : Nat → K) (n : Nat) :
    jet (scale c p) n = c n * jet p n := by
  simp [jet,scale]; grind

theorem jet_mulX_zero (p : Nat → K) : jet (mulX p) 0 = 0 := by
  simp [jet,mulX,fact]; grind

theorem jet_mulX_succ (p : Nat → K) (n : Nat) :
    jet (mulX p) (n+1) = (natK (n+1) : K) * jet p n := by
  simp [jet,mulX,fact]; grind

-- Column expansion gives an actual determinant on square list-indexed
-- matrices (and zero for mismatched dimensions). The recursion consumes
-- one column and one row at each term.
def det (M : Nat → Nat → K) (rows : List Nat) : List Nat → K
  | [] => if rows.isEmpty then 1 else 0
  | col::cols => ((rows.zipIdx).map fun (r,i) =>
      (-1 : K)^i * M r col * det M (rows.eraseIdx i) cols).sum

theorem sum_mul (a : K) (l : List K) : (l.map (a * ·)).sum = a*l.sum := by
  induction l with
  | nil => simp; grind
  | cons x xs ih => simp [ih]; grind

theorem determinant_column_scale (M : Nat → Nat → K) (c : Nat → K)
    (rows cols : List Nat) :
    det (fun r j => c j * M r j) rows cols =
      (cols.map c).prod * det M rows cols := by
  induction cols generalizing rows with
  | nil => simp [det]; grind
  | cons j js ih =>
    simp only [det,List.map_cons,List.prod_cons]
    rw [← sum_mul]
    rw [List.map_map]
    apply congrArg List.sum
    apply List.map_congr_left
    intro ri hri
    rcases ri with ⟨r,i⟩
    simp only [Function.comp_apply]
    rw [ih]
    grind

-- At zero the diagonal coefficient operator rescales the entire jet
-- determinant, including a jet matrix with its last derivative replaced.
theorem scaled_jet_minor (p : Nat → Nat → K) (c : Nat → K)
    (rows cols : List Nat) :
    det (fun r j => jet (scale c (p r)) j) rows cols =
      (cols.map c).prod * det (fun r j => jet (p r) j) rows cols := by
  simp only [jet_scale]
  exact determinant_column_scale _ _ _ _
end Scalar

-- A degree set is a Boolean word starting at degree 0. Trailing false
-- bits do not affect any count below. Odd runs count maximal true blocks.
def bit (b : Bool) : Nat := if b then 1 else 0

def oddRunsAux : Bool → List Bool → Nat
  | b, [] => bit b
  | b, true::xs => oddRunsAux (!b) xs
  | b, false::xs => bit b + oddRunsAux false xs

def oddRuns (xs : List Bool) : Nat := oddRunsAux false xs

def trueCount : List Bool → Nat
  | [] => 0
  | b::xs => bit b + trueCount xs

def weight (m : Nat) : Nat := if m = 0 then 0 else if m%2=1 then 1 else 2

def budget : List Bool → Nat
  | [] => 0
  | true::xs => budget xs
  | false::xs => weight (oddRuns xs) + budget xs

theorem oddRuns_parity_aux (xs : List Bool) (b : Bool) :
    oddRunsAux b xs % 2 = (bit b + trueCount xs) % 2 := by
  induction xs generalizing b with
  | nil => simp [oddRunsAux,trueCount]
  | cons a xs ih =>
    cases a <;> cases b
    case false.false => simpa [oddRunsAux,bit,trueCount] using ih false
    case false.true =>
      have hi := ih false
      simp [oddRunsAux,bit,trueCount] at *
      omega
    case true.false => simpa [oddRunsAux,bit,trueCount] using ih true
    case true.true =>
      have hi := ih false
      simp [oddRunsAux,bit,trueCount] at *
      omega

theorem oddRuns_parity (xs : List Bool) : oddRuns xs % 2 = trueCount xs % 2 := by
  simpa [oddRuns,bit] using oddRuns_parity_aux xs false

theorem weight_zero_iff (m : Nat) : weight m = 0 ↔ m=0 := by
  simp [weight]; split <;> simp_all <;> split <;> simp_all

theorem budget_zero_oddRuns_aux (xs : List Bool) (b : Bool) (h : budget xs = 0) :
    oddRunsAux b xs ≤ 1 := by
  induction xs generalizing b with
  | nil => cases b <;> decide
  | cons a xs ih =>
    cases a with
    | true => exact ih (!b) (by simpa [budget] using h)
    | false =>
      simp only [budget] at h
      have hw : weight (oddRuns xs) = 0 := by omega
      have hr : oddRuns xs = 0 := (weight_zero_iff _).1 hw
      change bit b + oddRuns xs ≤ 1
      rw [hr]
      cases b <;> decide

-- At a missing leading degree with a positive even number of selected
-- blocks of odd size, the tail has a positive budget and hence an anchor.
theorem even_gap_has_anchor (xs : List Bool) (h : 0 < oddRuns xs)
    (he : trueCount xs % 2 = 0) : 0 < budget xs := by
  by_cases hz : budget xs = 0
  · have hb : oddRuns xs ≤ 1 := budget_zero_oddRuns_aux xs false hz
    have hp := oddRuns_parity xs
    omega
  · omega

-- The distance to admissibility ignores the initial selected block.
def distance : List Bool → Nat
  | [] => 0
  | true::xs => distance xs
  | false::xs => oddRuns xs

def gapBound (m : Nat) : List Bool → Prop
  | [] => True
  | true::xs => gapBound m xs
  | false::xs => oddRuns xs ≤ m ∧ gapBound m xs

theorem bound_from_runs_aux (xs : List Bool) (b : Bool) (m : Nat)
    (h : oddRunsAux b xs ≤ m) : gapBound m xs := by
  induction xs generalizing b with
  | nil => trivial
  | cons a xs ih =>
    cases a with
    | true => exact ih (!b) h
    | false =>
      change bit b + oddRuns xs ≤ m at h
      have ht : oddRuns xs ≤ m := by omega
      exact ⟨ht,ih false ht⟩

theorem distance_bounds_gaps (xs : List Bool) : gapBound (distance xs) xs := by
  induction xs with
  | nil => trivial
  | cons a xs ih =>
    cases a with
    | true => exact ih
    | false => exact ⟨Nat.le_refl _,bound_from_runs_aux xs false _ (Nat.le_refl _)⟩

def gapCount (r : Nat) : List Bool → Nat
  | [] => 0
  | true::xs => gapCount r xs
  | false::xs => (if oddRuns xs=r then 1 else 0) + gapCount r xs

-- For distance two, gapCount 2 is xi_1 and gapCount 1 is xi_2.
theorem budget_two_bound (xs : List Bool) (h : gapBound 2 xs) :
    budget xs = 2*gapCount 2 xs + gapCount 1 xs := by
  induction xs with
  | nil => rfl
  | cons a xs ih =>
    cases a with
    | true => exact ih h
    | false =>
      change oddRuns xs ≤ 2 ∧ gapBound 2 xs at h
      have hb := ih h.2
      have hc : oddRuns xs = 0 ∨ oddRuns xs = 1 ∨ oddRuns xs = 2 := by omega
      rcases hc with h0|h1|h2
      · simp [budget,gapCount,weight,h0,hb]
      · simp [budget,gapCount,weight,h1,hb]; omega
      · simp [budget,gapCount,weight,h2,hb]; omega

theorem distance_two_budget (xs : List Bool) (h : distance xs = 2) :
    budget xs = 2*gapCount 2 xs + gapCount 1 xs := by
  apply budget_two_bound
  simpa [h] using distance_bounds_gaps xs

#print axioms unselected_shift
#print axioms selected_shift
#print axioms jet_scale
#print axioms jet_mulX_zero
#print axioms jet_mulX_succ
#print axioms determinant_column_scale
#print axioms scaled_jet_minor
#print axioms oddRuns_parity
#print axioms even_gap_has_anchor
#print axioms distance_bounds_gaps
#print axioms distance_two_budget
end DPVLeadingGap43
