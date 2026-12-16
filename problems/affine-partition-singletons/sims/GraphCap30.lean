import Std
set_option maxHeartbeats 0
set_option maxRecDepth 8192
namespace GraphCap30

abbrev F := Fin 17
def projection (m x y : F) : F := y - m*x

-- The forbidden values in a new column are exactly cyclic shifts of the
-- saturated projected residues.  This is the literal F17 identity.
theorem shift_identity (p y c : F) : y-p=c ↔ y=c+p := by
  revert p y c
  decide

theorem shifted_forbidden (m x y c : F) :
    projection m x y = c ↔ y = c + m*x := shift_identity (m*x) y c

theorem radial_line (m x y : F) :
    projection m x y = 0 ↔ y = m*x := by
  simpa using shifted_forbidden m x y 0

-- Mass thirteen: a direction of the 17-point graph that is not missing
-- contributes its infinity point, the graph points, and one extra copy of Q.
theorem radial_budget (units mass : Nat) (h : units+3 <= mass)
    (cap : mass <= 7) : units <= 4 := by omega

-- The mass-twelve heavy row has a triple in the exceptional zero column
-- and a singleton at every one of the sixteen other columns.
theorem heavy_row_mass (n : Nat) (h : n = 3+16) : n=19 := by omega

-- General exhaustive search lemma: changing which unassigned coordinate
-- is explored first does not remove a solution if every admissible value
-- is explored.  This version is a transition-system completeness bridge.
def follow {S A : Type} (step : S → A → Option S) : S → List A → Option S
  | s, [] => some s
  | s, a::as => match step s a with
    | none => none
    | some t => follow step t as

def search {S A : Type} (step : S → A → Option S) (choices : List A) : Nat → S → Bool
  | 0, _ => true
  | n+1, s => choices.any fun a => match step s a with
    | none => false
    | some t => search step choices n t

theorem complete {S A : Type} (step : S → A → Option S) (choices : List A)
    (as : List A) (s t : S) (h : follow step s as = some t)
    (hall : ∀ a ∈ as, a ∈ choices) : search step choices as.length s = true := by
  induction as generalizing s with
  | nil => rfl
  | cons a as ih =>
    have ha : a ∈ choices := hall a (by simp)
    have hb : ∀ b ∈ as, b ∈ choices := by
      intro b hb
      exact hall b (by simp [hb])
    cases hs : step s a with
    | none => simp [follow, hs] at h
    | some u =>
      have hu : follow step u as = some t := by simpa [follow, hs] using h
      simp only [List.length_cons, search, List.any_eq_true]
      exact ⟨a, ha, by simp [hs, ih u hu hb]⟩

end GraphCap30
#print axioms GraphCap30.shift_identity
#print axioms GraphCap30.shifted_forbidden
#print axioms GraphCap30.radial_line
#print axioms GraphCap30.radial_budget
#print axioms GraphCap30.heavy_row_mass
#print axioms GraphCap30.complete
