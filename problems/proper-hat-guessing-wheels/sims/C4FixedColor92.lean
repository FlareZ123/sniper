import Std

namespace C4FixedColor92

/-- The selected player's true color is 7. Both neighbors have colors 0,...,6. -/
abbrev Board := Fin 7 → Fin 7 → Bool
abbrev Miss := Fin 8 → Fin 7 → Bool
abbrev Guess := Fin 7 → Fin 7 → List (Fin 8)

def demand (R S : Miss) (b d : Fin 7) : List (Fin 8) :=
  (List.finRange 8).filter (fun c => R c b && S c d)

def legalMiss (R : Miss) : Prop :=
  ∀ c b, R c b = true → c.val ≠ b.val

def legalGuess (V : Guess) : Prop :=
  ∀ b d c, c ∈ V b d → c.val ≠ b.val ∧ c.val ≠ d.val

def covers (U : Board) (R S : Miss) (V : Guess) : Prop :=
  ∀ b d c, R c b = true → S c d = true → U b d = true ∨ c ∈ V b d

theorem mem_demand (R S : Miss) (b d : Fin 7) (c : Fin 8) :
    c ∈ demand R S b d ↔ R c b = true ∧ S c d = true := by
  simp [demand, List.mem_finRange, Bool.and_eq_true]

/-- Exact elimination of the remaining opposite player's arbitrary guess list.
No equivariance, order, or symmetry assumptions. -/
theorem fixed_color_iff (U : Board) (R S : Miss)
    (hr : legalMiss R) (hs : legalMiss S) :
    (∃ V : Guess, (∀ b d, (V b d).length ≤ 2) ∧ legalGuess V ∧ covers U R S V) ↔
    (∀ b d, U b d = true ∨ (demand R S b d).length ≤ 2) := by
  constructor
  · rintro ⟨V, hcap, hlegal, hwin⟩ b d
    by_cases h : U b d = true
    · exact Or.inl h
    · right
      have hn : (demand R S b d).Nodup :=
        List.Nodup.sublist List.filter_sublist (List.nodup_finRange 8)
      have hsub : demand R S b d ⊆ V b d := by
        intro c hc
        obtain ⟨h1,h2⟩ := (mem_demand R S b d c).mp hc
        exact (hwin b d c h1 h2).resolve_left h
      exact Nat.le_trans (hn.length_le_of_subset hsub) (hcap b d)
  · intro h
    let V : Guess := fun b d => if U b d then [] else demand R S b d
    refine ⟨V, ?_, ?_, ?_⟩
    · intro b d
      by_cases hu : U b d = true
      · simp [V, hu]
      · simpa [V, hu] using (h b d).resolve_left hu
    · intro b d c hc
      by_cases hu : U b d = true
      · simp [V, hu] at hc
      · have hc' : c ∈ demand R S b d := by simpa [V, hu] using hc
        obtain ⟨h1,h2⟩ := (mem_demand R S b d c).mp hc'
        exact ⟨hr c b h1, hs c d h2⟩
    · intro b d c h1 h2
      by_cases hu : U b d = true
      · exact Or.inl hu
      · exact Or.inr (by simpa [V, hu] using (mem_demand R S b d c).mpr ⟨h1,h2⟩)

def needed (R S : Miss) : Board := fun b d => decide ((demand R S b d).length > 2)

theorem needed_minimal (U : Board) (R S : Miss) (h : ∀ b d, U b d = true ∨ (demand R S b d).length ≤ 2) :
    ∀ b d, needed R S b d = true → U b d = true := by
  intro b d hn
  have hn' : 2 < (demand R S b d).length := of_decide_eq_true hn
  exact (h b d).resolve_right (by omega)

theorem needed_feasible (R S : Miss) (hr : legalMiss R) (hs : legalMiss S) :
    ∃ V : Guess, (∀ b d, (V b d).length ≤ 2) ∧ legalGuess V ∧ covers (needed R S) R S V := by
  apply (fixed_color_iff (needed R S) R S hr hs).mpr
  intro b d
  by_cases h : 2 < (demand R S b d).length
  · exact Or.inl (decide_eq_true h)
  · exact Or.inr (by omega)

/-- Remaining miss sets are exact complements of two legal guesses. -/
def shape (R : Miss) : Prop := legalMiss R ∧
  ∀ c, ((List.finRange 7).filter (R c)).length = if c.val = 7 then 5 else 4

def Rvals : Fin 8 → Nat := fun c => [92,53,27,85,71,29,23,55][c.val]!
def Svals : Fin 8 → Nat := fun c => [116,29,105,23,105,29,29,31][c.val]!
def Rw : Miss := fun c b => (Rvals c / 2^b.val) % 2 == 1
def Sw : Miss := fun c b => (Svals c / 2^b.val) % 2 == 1

def maskSize (U : Board) : Nat :=
  ((List.finRange 7).flatMap (fun b => (List.finRange 7).map (fun d => (b,d)))).countP (fun p => U p.1 p.2)

theorem witness_R_shape : shape Rw := by
  unfold shape legalMiss
  decide
theorem witness_S_shape : shape Sw := by
  unfold shape legalMiss
  decide
theorem witness_size : maskSize (needed Rw Sw) = 14 := by decide

theorem literal_fixed_color_witness :
    ∃ U : Board, ∃ R S : Miss, shape R ∧ shape S ∧ maskSize U = 14 ∧
      ∃ V : Guess, (∀ b d, (V b d).length ≤ 2) ∧ legalGuess V ∧ covers U R S V := by
  exact ⟨needed Rw Sw, Rw, Sw, witness_R_shape, witness_S_shape, witness_size,
    needed_feasible Rw Sw witness_R_shape.1 witness_S_shape.1⟩

/-- Exact row lower-bound table: e indicates the special-color rectangle. -/
def rowMin (r : Nat) (e : Bool) : Nat :=
  if e then [0,0,0,0,2,3,3,4][r]! else [0,0,0,0,1,2,3,4][r]!

theorem row_bound_arithmetic : ∀ (r : Fin 8) (e : Bool) (k : Fin 8),
    (if e then 1 else 0) ≤ r.val → r.val ≤ 6 + (if e then 1 else 0) →
    4*r.val + (if e then 1 else 0) ≤ 14 + (r.val-2)*k.val - (k.val-(7-r.val+(if e then 1 else 0))) →
    rowMin r.val e ≤ k.val := by decide

#print axioms fixed_color_iff
#print axioms needed_minimal
#print axioms needed_feasible
#print axioms literal_fixed_color_witness
#print axioms row_bound_arithmetic
end C4FixedColor92
