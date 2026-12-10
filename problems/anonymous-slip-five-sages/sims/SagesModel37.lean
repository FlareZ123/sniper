import Std
namespace SagesModel37

abbrev Color := Fin 3
abbrev Rule := Nat → Color
abbrev Seat := List Nat
abbrev Histogram := Color → Nat

def words (n : Nat) : List (List Nat) :=
  match n with
  | 0 => [[]]
  | k+1 => (List.range 5).flatMap fun x => (words k).map (x::·)
def arrangements (n : Nat) : List (List Nat) := (words n).filter fun w => decide w.Nodup
def seats := arrangements 5
def pairIDs := arrangements 2
def tripleIDs := arrangements 3

def endpoints (s : Seat) : List Nat :=
  [pairIDs.idxOf (s.take 2), 20 + pairIDs.idxOf (s.drop 3)]
def interiors (s : Seat) : List Nat :=
  [40 + tripleIDs.idxOf (s.take 3), 40 + tripleIDs.idxOf ((s.drop 1).take 3),
   40 + tripleIDs.idxOf ((s.drop 2).take 3)]
def views (s : Seat) : List Nat := endpoints s ++ interiors s

def hist (f : Rule) (vs : List Nat) : Histogram := fun c => (vs.map f).count c
def H (f : Rule) (s : Seat) : Histogram := hist f (views s)

def Shares (s t : Seat) : Prop := ∃ j, j ∈ views s ∧ j ∈ views t

-- The literal decoding property: every observer's local view and the
-- anonymous symbol histogram determine the unique seating.
def Decodable (f : Rule) : Prop :=
  ∀ s ∈ seats, ∀ j ∈ views s, ∀ t ∈ seats,
    j ∈ views t → H f s = H f t → t = s

def Valid (f : Rule) : Prop :=
  ∀ s ∈ seats, ∀ t ∈ seats, s ≠ t → Shares s t → H f s ≠ H f t

theorem decode_iff_valid (f : Rule) : Decodable f ↔ Valid f := by
  constructor
  · intro h s hs t ht hn hsht he
    obtain ⟨j,hj,hj'⟩ := hsht
    exact hn (h s hs j hj t ht hj' he).symm
  · intro h s hs j hj t ht hj' he
    by_cases hn : t = s
    · exact hn
    · exact False.elim (h s hs t ht (Ne.symm hn) ⟨j,hj,hj'⟩ he)

-- Constant means the endpoint multiset is identical in every occurrence
-- of the interior view, not that individual endpoint symbols are fixed.
def Constant (f : Rule) (j : Nat) : Prop :=
  ∀ s ∈ seats, ∀ t ∈ seats,
    j ∈ interiors s → j ∈ interiors t → hist f (endpoints s) = hist f (endpoints t)

def residual (s : Seat) (j : Nat) := (interiors s).erase j

-- This is the model-level necessary condition used by the selected-class
-- clauses in both CNF encodings, proved directly from the decoding property.
theorem constant_residual_separation (f : Rule) (j : Nat) (s t : Seat)
    (hv : Valid f) (hc : Constant f j) (hs : s ∈ seats) (ht : t ∈ seats)
    (hne : s ≠ t) (hjs : j ∈ interiors s) (hjt : j ∈ interiors t) :
    hist f (residual s j) ≠ hist f (residual t j) := by
  intro hr
  have hshare : Shares s t := ⟨j, by simp [views, hjs], by simp [views, hjt]⟩
  apply hv s hs t ht hne hshare
  funext c
  have he := congrFun (hc s hs t ht hjs hjt) c
  have hr' := congrFun hr c
  have hs' := ((List.perm_cons_erase hjs).map f).count_eq c
  have ht' := ((List.perm_cons_erase hjt).map f).count_eq c
  simp [H, hist, views, List.map_append, List.count_append, List.count_cons] at *
  unfold residual at hr'
  omega

-- The target in the ordered-neighbor model: does such a rule exist?
def ThreeSagesPossible : Prop := ∃ f : Rule, Decodable f

theorem three_sages_iff_coloring : ThreeSagesPossible ↔ ∃ f : Rule, Valid f := by
  unfold ThreeSagesPossible
  exact exists_congr decode_iff_valid

#print axioms decode_iff_valid
#print axioms constant_residual_separation
#print axioms three_sages_iff_coloring
end SagesModel37
