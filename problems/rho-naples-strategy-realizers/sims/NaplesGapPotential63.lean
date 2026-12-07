import Std

namespace NaplesGapPotential63

/-- The gap list has a fixed order until a component merger. -/
def colourSum (b : Bool) : List Nat → Nat
  | [] => 0
  | x :: xs => (if b then x else 0) + colourSum (!b) xs

def colourAt (b : Bool) : Nat → Bool
  | 0 => b
  | j+1 => colourAt (!b) j

def gapAt : List Nat → Nat → Nat
  | [], _ => 0
  | x :: _, 0 => x
  | _ :: xs, j+1 => gapAt xs j

def decGap : List Nat → Nat → List Nat
  | [], _ => []
  | x :: xs, 0 => (x-1) :: xs
  | x :: xs, j+1 => x :: decGap xs j

theorem decGap_length (xs : List Nat) (j : Nat) :
    (decGap xs j).length = xs.length := by
  induction xs generalizing j with
  | nil => simp [decGap]
  | cons x xs ih =>
    cases j <;> simp [decGap, ih]

theorem decGap_colour (xs : List Nat) (j : Nat) (b : Bool)
    (h : 0 < gapAt xs j) :
    colourSum b xs = colourSum b (decGap xs j) +
      (if colourAt b j then 1 else 0) := by
  induction xs generalizing j b with
  | nil => simp [gapAt] at h
  | cons x xs ih =>
    cases j with
    | zero =>
      simp only [gapAt] at h
      cases b <;> simp [colourSum, decGap, colourAt] <;> omega
    | succ j =>
      simp only [gapAt] at h
      have hh := ih j (!b) h
      simp only [colourSum, decGap, colourAt]
      rw [hh]
      ac_rfl

theorem adjacent_colours (b : Bool) (j : Nat) :
    colourAt b (j+1) = !(colourAt b j) := by
  induction j generalizing b with
  | zero => simp [colourAt]
  | succ j ih => simp only [colourAt]; exact ih (!b)

def selectedColours (b : Bool) : List Nat → Nat
  | [] => 0
  | j :: js => (if colourAt b j then 1 else 0) + selectedColours b js

def applyGaps : List Nat → List Nat → List Nat
  | xs, [] => xs
  | xs, j :: js => applyGaps (decGap xs j) js

def legalGaps : List Nat → List Nat → Prop
  | _, [] => True
  | xs, j :: js => 0 < gapAt xs j ∧ legalGaps (decGap xs j) js

theorem noMerger_colour_budget (xs js : List Nat) (b : Bool)
    (h : legalGaps xs js) :
    colourSum b xs = colourSum b (applyGaps xs js) + selectedColours b js := by
  induction js generalizing xs with
  | nil => simp [applyGaps, selectedColours]
  | cons j js ih =>
    simp only [legalGaps] at h
    have h₁ := decGap_colour xs j b h.1
    have h₂ := ih (decGap xs j) h.2
    simp only [applyGaps, selectedColours]
    omega

theorem colour_remaining_range (xs js : List Nat) (b : Bool) (M : Nat)
    (h : legalGaps xs js) (hM : colourSum b (applyGaps xs js) ≤ M) :
    selectedColours b js ≤ colourSum b xs ∧
    colourSum b xs ≤ selectedColours b js + M := by
  have hh := noMerger_colour_budget xs js b h
  omega

/-- Squared irrational potential: (sqrt 2)^c has square 2^c. -/
def wSq (c : Nat) : Nat := 2^c

theorem wSq_succ (c : Nat) : wSq (c+1) = 2*wSq c := by
  simp [wSq, Nat.pow_succ, Nat.mul_comm]

theorem wSq_mono {a b : Nat} (h : a ≤ b) : wSq a ≤ wSq b := by
  induction b generalizing a with
  | zero =>
    have he : a=0 := by omega
    subst a
    exact Nat.le_refl _
  | succ b ih =>
    by_cases he : a=b+1
    · subst a; exact Nat.le_refl _
    · have ha : a≤b := by omega
      have hb := ih ha
      rw [wSq_succ]
      omega

/-- Squared comparison for the lucky-event factor: after the single
    accepted bit, (W_d/(2 W_c))² ≤ 1/2. -/
theorem lucky_squared_bound {c d : Nat} (h : d≤c+1) :
    wSq d ≤ 2*wSq c := by
  have hh := wSq_mono h
  rw [wSq_succ] at hh
  exact hh

/-- A merger has exact squared ratio 1/2. -/
theorem merger_squared_ratio {c d : Nat} (h : d+1=c) :
    2*wSq d = wSq c := by rw [← h, wSq_succ]

/-- Each merge can be charged to a previous lucky increase, up to
    the initial component inventory. -/
theorem event_credit (c₀ c₁ L M : Nat) (h : c₁+M≤c₀+L) :
    (L+M)+c₁ ≤ 2*L+c₀ := by omega

#print axioms decGap_length
#print axioms decGap_colour
#print axioms adjacent_colours
#print axioms noMerger_colour_budget
#print axioms colour_remaining_range
#print axioms wSq_succ
#print axioms wSq_mono
#print axioms lucky_squared_bound
#print axioms merger_squared_ratio
#print axioms event_credit
end NaplesGapPotential63
